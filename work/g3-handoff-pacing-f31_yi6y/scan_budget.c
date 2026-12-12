#define _POSIX_C_SOURCE 200809L
#include "vista_rx_consumer.h"
#include <inttypes.h>
#include <stdio.h>
#include <stdlib.h>
#include <time.h>

/* Measure only the local consume-and-search stage on a source with no grants. */
static uint8_t pattern[VISTA_RX_MAX_BLOCK_SAMPLES * VISTA_RX_SAMPLE_BYTES];

static uint64_t now_ns(void) {
    struct timespec t;
    if (clock_gettime(CLOCK_MONOTONIC, &t)) abort();
    return (uint64_t)t.tv_sec * 1000000000 + t.tv_nsec;
}

static void unexpected_grant(void *arg, const vista_rx_span_info *s, const vista_rx_compact_grant *g) {
    (void)arg; (void)s; (void)g;
    abort();
}

static void search(unsigned blocks, unsigned run) {
    vista_rx_handoff *q = vista_rx_create();
    vista_rx_consumer *c = vista_rx_consumer_create(q);
    const unsigned total = blocks * VISTA_RX_MAX_BLOCK_SAMPLES;
    if (!vista_rx_consumer_begin(c, 0, total, 0, 1, unexpected_grant, NULL)) abort();
    for (unsigned i = 0; i < blocks; ++i) {
        vista_rx_event e = {.sample_count = VISTA_RX_MAX_BLOCK_SAMPLES, .sequence = i,
            .first_sample = i * VISTA_RX_MAX_BLOCK_SAMPLES, .first_tick = i, .ticks_per_second = 1000,
            .stream_id = 1, .clock_id = 1};
        if (vista_rx_submit(q, &e, pattern, sizeof(pattern)) != VISTA_RX_OK) abort();
    }
    vista_rx_span_info info;
    uint64_t start = now_ns();
    vista_rx_span_status status = vista_rx_consumer_poll(c, 1, &info);
    uint64_t elapsed = now_ns() - start;
    if (status != VISTA_SPAN_COMPLETE || info.copied != total || info.grants || info.loss_before) abort();
    printf("{\"run\":%u,\"source_ms\":%u,\"poll_ns\":%" PRIu64 ",\"grants\":%u}\n", run, blocks, elapsed, info.grants);
    vista_rx_consumer_destroy(c);
    vista_rx_destroy(q);
}

int main(void) {
    for (size_t i = 0; i < sizeof(pattern); ++i) pattern[i] = (uint8_t)(i % 251);
    for (unsigned i = 0; i < 4; ++i) {
        search(5, i);
        search(32, i);
    }
    return 0;
}
