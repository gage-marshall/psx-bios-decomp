/*
 * Runtime for statically recompiled Sony NEWS-OS 4.x (MIPS I, big-endian ECOFF) binaries.
 *
 * Guest memory is a 4 GiB host reservation indexed by the 32-bit guest address.
 * 32-bit words are stored in host byte order, so word loads/stores are plain host
 * accesses; bytes use (addr ^ 3) and halfwords (addr ^ 2) to keep big-endian
 * semantics on a little-endian host (the ido-static-recomp layout).
 */
#ifndef NEWSCC_RUNTIME_H
#define NEWSCC_RUNTIME_H

#include <stdint.h>
#include <string.h>

extern uint8_t *mem;
extern uint32_t gr[32];         /* general registers; gr[0] is always 0 */
extern uint32_t hi, lo;
extern uint32_t fr[32];         /* FPU registers (32-bit; doubles in even/odd pairs) */
extern uint32_t fcsr;
extern int fcc;                 /* FPU condition flag */

#define MEM32(a) (*(uint32_t *)(mem + (uint32_t)(a)))
#define MEM16(a) (*(uint16_t *)(mem + ((uint32_t)(a) ^ 2)))
#define MEM8(a) (mem[(uint32_t)(a) ^ 3])

/* One recompiled function: entered at `pc` (its entry or any resume point). It
 * returns the address control should go to next; normally that's the caller's
 * return address (from `jr ra`). */
typedef uint32_t (*guest_fn)(uint32_t pc);

struct fn_entry { uint32_t start, end; guest_fn fn; };
struct section_image { uint32_t vaddr, size; const uint32_t *words; uint32_t nwords; };

/* Provided by the generated code. */
extern const struct fn_entry guest_functions[];
extern const uint32_t guest_function_count;
extern const uint32_t guest_resume_points[];   /* sorted */
extern const uint32_t guest_resume_count;
extern const struct section_image guest_sections[];
extern const uint32_t guest_section_count;
extern const uint32_t guest_entry;
extern const uint32_t guest_image_end;          /* end of loaded image: initial break */
extern const char guest_name[];

uint32_t dispatch(uint32_t pc);
void do_syscall(void);
void do_break(uint32_t code, uint32_t pc);
void bad_resume(uint32_t pc, const char *fn);

static inline uint32_t lwl(uint32_t rt, uint32_t a) {
    uint32_t s = 8 * (a & 3), w = MEM32(a & ~3u);
    return (uint32_t)(((uint64_t)w << s) | (rt & (uint32_t)((1ull << s) - 1)));
}
static inline uint32_t lwr(uint32_t rt, uint32_t a) {
    uint32_t s = 8 * (3 - (a & 3)), w = MEM32(a & ~3u);
    return (uint32_t)((w >> s) | (rt & ~(uint32_t)(0xFFFFFFFFull >> s)));
}
static inline void swl(uint32_t rt, uint32_t a) {
    uint32_t s = 8 * (a & 3), w = MEM32(a & ~3u);
    MEM32(a & ~3u) = (uint32_t)((w & ~(uint32_t)(0xFFFFFFFFull >> s)) | (rt >> s));
}
static inline void swr(uint32_t rt, uint32_t a) {
    uint32_t s = 8 * (3 - (a & 3)), w = MEM32(a & ~3u);
    MEM32(a & ~3u) = (uint32_t)(((uint64_t)rt << s) | (w & (uint32_t)((1ull << s) - 1)));
}

static inline float getf(int n) { float f; memcpy(&f, &fr[n], 4); return f; }
static inline void setf(int n, float f) { memcpy(&fr[n], &f, 4); }
static inline double getd(int n) {
    uint64_t v = ((uint64_t)fr[n + 1] << 32) | fr[n]; double d; memcpy(&d, &v, 8); return d;
}
static inline void setd(int n, double d) {
    uint64_t v; memcpy(&v, &d, 8); fr[n] = (uint32_t)v; fr[n + 1] = (uint32_t)(v >> 32);
}
int32_t cvt_w(double d);   /* honours the FCSR rounding mode */

#endif
