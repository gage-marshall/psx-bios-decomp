/*
 * shell: v4.x, the sound scope's capture request (its own object, between the PsyQ GCC graphics
 * code that calls it and libmcrd): the next frame copies the SPU's capture buffers to
 * scope_capture_data (framequeue.c, gfx_capture_spu).
 */
#include "common.h"

extern void gfx_set_capture_buf();
extern char scope_capture_data[];

void scope_request_capture()
{
    gfx_set_capture_buf(scope_capture_data);
}
