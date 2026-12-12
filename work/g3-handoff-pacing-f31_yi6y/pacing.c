#define _POSIX_C_SOURCE 200809L
#include "vista_rx_handoff.h"
#include <errno.h>
#include <inttypes.h>
#include <pthread.h>
#include <stdatomic.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>

/* A paced memory-copy test only. Every block and stamp originates in this
 * process. No device node, external sample source or media decoder is used. */
enum { BLOCKS = 1000, SAMPLES = VISTA_RX_MAX_BLOCK_SAMPLES, BYTES = SAMPLES * VISTA_RX_SAMPLE_BYTES };
static uint8_t source[BYTES], destination[BYTES];
static vista_rx_handoff *queue;
static atomic_int finished;
static uint64_t start_ns, max_late_ns;
static unsigned late_blocks;

static uint64_t now_ns(void) {
    struct timespec ts;
    if (clock_gettime(CLOCK_MONOTONIC, &ts)) abort();
    return (uint64_t)ts.tv_sec * 1000000000 + ts.tv_nsec;
}

static void wait_until(uint64_t deadline) {
    struct timespec ts = { deadline / 1000000000, deadline % 1000000000 };
    int result;
    do { result = clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, &ts, NULL); } while (result == EINTR);
    if (result) abort();
}

static void *feed(void *unused) {
    (void)unused;
    for (unsigned i = 0; i < BLOCKS; i++) {
        uint64_t deadline = start_ns + i * UINT64_C(1000000);
        wait_until(deadline);
        uint64_t late = now_ns() - deadline;
        if (late > max_late_ns) max_late_ns = late;
        if (late >= 1000000) late_blocks++;
        vista_rx_event event = { .sequence = i, .first_sample = (uint64_t)i*SAMPLES,
            .first_tick = (uint64_t)i*SAMPLES, .ticks_per_second = VISTA_RX_RATE_HZ,
            .stream_id = 1, .clock_id = 1, .sample_count = SAMPLES };
        memcpy(source, &i, sizeof(i));
        memcpy(source+BYTES-sizeof(i), &i, sizeof(i));
        vista_rx_result result = vista_rx_submit(queue, &event, source, BYTES);
        if (result != VISTA_RX_OK && result != VISTA_RX_FULL) abort();
    }
    atomic_store(&finished, 1);
    return NULL;
}

int main(void) {
    queue = vista_rx_create();
    if (!queue) return 2;
    start_ns = now_ns() + 10000000;
    pthread_t producer;
    if (pthread_create(&producer, NULL, feed, NULL)) return 2;
    unsigned taken = 0;
    for (;;) {
        int done = atomic_load(&finished);
        vista_rx_block block;
        vista_rx_result result = vista_rx_take(queue, &block, destination, BYTES);
        if (result == VISTA_RX_OK) {
            unsigned first, last;
            memcpy(&first, destination, sizeof(first));
            memcpy(&last, destination+BYTES-sizeof(last), sizeof(last));
            if (first != block.event.sequence || first != last) abort();
            taken++;
        } else if (result == VISTA_RX_EMPTY || result == VISTA_RX_AWAITING_SOURCE) {
            if (done) break;
            wait_until(now_ns() + 50000);
        } else abort();
    }
    uint64_t elapsed = now_ns() - start_ns;
    pthread_join(producer, NULL);
    uint64_t drops = vista_rx_queue_drops(queue);
    printf("{\"source\":\"paced on-device fixture\",\"offered_blocks\":%d,\"delivered_blocks\":%u,"
           "\"block_bytes\":%d,\"queue_drop_blocks\":%" PRIu64 ",\"queue_drop_samples\":%" PRIu64 ","
           "\"elapsed_ns\":%" PRIu64 ",\"producer_wakes_at_least_1ms_late\":%u,\"max_wake_lateness_ns\":%" PRIu64 "}\n",
           BLOCKS, taken, BYTES, drops, vista_rx_queue_dropped_samples(queue), elapsed, late_blocks, max_late_ns);
    vista_rx_destroy(queue);
    return taken + drops == BLOCKS ? 0 : 1;
}
