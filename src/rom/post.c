/* Boot progress code on the expansion-region POST display (POST_ADDR: 0x1F802041 on retail,
 * 0x1F802042 on the DTL-H2000), then a short delay. */
#include "common.h"
#include "devboard.h"

extern void delay4_rom(void);

void post_code(unsigned char code)
{
    *(volatile unsigned char *)POST_ADDR = code;
    delay4_rom();
}
