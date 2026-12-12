#include <stdint.h>

#define CTRL_ADDR       0x733d7570u
#define CTRL_MAGIC      0x3930354fu /* "O509" little-endian marker */
#define SOURCE_MAX      0x6000u
#define DESC_MAX        0x1000u
#define LOCAL_RAM_MIN   0x20000000u
#define LOCAL_RAM_MAX   0x20100000u
#define SHARED_MIN      0x73000000u
#define SHARED_MAX      0x73400000u

struct capture_control {
    volatile uint32_t magic;
    volatile uint32_t state;
    volatile uint32_t seen;
    volatile uint32_t capture_ptr;
    volatile uint32_t capture_size;
    volatile uint32_t source_ptr;
    volatile uint32_t source_len;
    volatile uint32_t source_copy_len;
    volatile uint32_t result;
    volatile uint32_t context_ptr;
    volatile uint32_t descriptor_ptr;
    volatile uint32_t descriptor_count;
    volatile uint32_t descriptor_copy_len;
    volatile uint32_t record_ptr;
    volatile uint32_t flags;
    volatile uint8_t record[16];
    volatile uint8_t context_before[32];
    volatile uint8_t context_after[32];
};

typedef int (*parser_fn)(void *record, void *context);
typedef void *(*alloc_fn)(uint32_t pool, uint32_t size);

static inline void barrier(void)
{
    __asm__ volatile("dsb sy\n\tisb sy" ::: "memory");
}

static void copy_bytes(volatile uint8_t *dst, const volatile uint8_t *src, uint32_t count)
{
    for (uint32_t i = 0; i < count; i++) dst[i] = src[i];
}

__attribute__((section(".text.entry"), used))
int cp905_capture_hook(void *record_arg, void *context_arg)
{
    parser_fn original = (parser_fn)(uintptr_t)0x00022519u;
    alloc_fn allocate = (alloc_fn)(uintptr_t)0x000010e3u;
    volatile struct capture_control *ctrl =
        (volatile struct capture_control *)(uintptr_t)CTRL_ADDR;
    volatile uint8_t *record = (volatile uint8_t *)record_arg;
    volatile uint8_t *context = (volatile uint8_t *)context_arg;

    ctrl->seen++;
    uint32_t source_ptr = *(volatile uint32_t *)(record + 0u);
    uint32_t source_len = *(volatile uint16_t *)(record + 4u);
    int valid = source_ptr >= SHARED_MIN && source_ptr < SHARED_MAX &&
                source_len > 0u;

    if (ctrl->state == 0u && valid) {
        uint32_t source_copy = source_len > SOURCE_MAX ? SOURCE_MAX : source_len;
        uint32_t source_aligned = (source_copy + 15u) & ~15u;
        uint32_t total = source_aligned + DESC_MAX;
        volatile uint8_t *capture = (volatile uint8_t *)allocate(1u, total);

        ctrl->magic = CTRL_MAGIC;
        ctrl->state = 1u;
        ctrl->capture_ptr = (uint32_t)(uintptr_t)capture;
        ctrl->capture_size = total;
        ctrl->source_ptr = source_ptr;
        ctrl->source_len = source_len;
        ctrl->source_copy_len = capture ? source_copy : 0u;
        ctrl->context_ptr = (uint32_t)(uintptr_t)context;
        ctrl->record_ptr = (uint32_t)(uintptr_t)record;
        ctrl->flags = source_len > SOURCE_MAX ? 1u : 0u;
        copy_bytes(ctrl->record, record, 16u);
        copy_bytes(ctrl->context_before, context, 32u);
        if (capture) {
            copy_bytes(capture, (const volatile uint8_t *)(uintptr_t)source_ptr,
                       source_copy);
        }
        barrier();

        int result = original(record_arg, context_arg);
        ctrl->result = (uint32_t)result;
        copy_bytes(ctrl->context_after, context, 32u);

        uint32_t descriptor_ptr = *(volatile uint32_t *)(context + 0x1cu);
        uint32_t count_a = context[4u];
        uint32_t count_b = context[5u];
        uint32_t descriptor_count = count_a > count_b ? count_a : count_b;
        uint32_t descriptor_len = descriptor_count << 4;
        if (descriptor_len > DESC_MAX) descriptor_len = DESC_MAX;
        ctrl->descriptor_ptr = descriptor_ptr;
        ctrl->descriptor_count = descriptor_count;
        ctrl->descriptor_copy_len = 0u;
        if (capture && descriptor_ptr >= LOCAL_RAM_MIN &&
            descriptor_ptr < LOCAL_RAM_MAX && descriptor_len > 0u) {
            copy_bytes(capture + source_aligned,
                       (const volatile uint8_t *)(uintptr_t)descriptor_ptr,
                       descriptor_len);
            ctrl->descriptor_copy_len = descriptor_len;
        }
        barrier();
        ctrl->state = 2u;
        barrier();
        return result;
    }

    return original(record_arg, context_arg);
}
