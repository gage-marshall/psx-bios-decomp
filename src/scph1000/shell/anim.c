/*
 * shell (v1.0J): a small animation object: a script of steps, each holding a value for some
 * frames, played once or in a loop. Its own object after dispbuf.c; the menu background
 * initialises one (menu_work.anim with menu_anim_script, menuinit.c), but nothing steps it.
 */
#include "common.h"

typedef struct {
    unsigned int active;        /* playing */
    unsigned int loop;          /* start over after the last step */
    unsigned int count;         /* the script's length */
    unsigned int step;          /* the current step */
    unsigned int timer;         /* frames in this step */
} ANIM;

typedef struct {                /* one step of a script */
    unsigned int frames;        /* how long it lasts */
    int f04;
    int value;                  /* menu_anim_value while it runs */
    int unused[9];
} ANIMSTEP;

extern int menu_anim_value, menu_anim_prev;
void anim_set_step(), anim_set_active();

void anim_init(a, count)
    ANIM *a;
    int count;
{
    a->count = count;
    anim_set_active(a, 0);
    anim_set_step(a, 0);
}

void anim_set_step(a, n)
    ANIM *a;
    int n;
{
    a->step = n;
    a->timer = 0;
}

void anim_set_active(a, on)
    ANIM *a;
    int on;
{
    if (on) {
        a->active = 1;
    } else {
        a->active = 0;
    }
}

void anim_set_loop(a, on)
    ANIM *a;
    int on;
{
    if (on) {
        a->loop = 1;
    } else {
        a->loop = 0;
    }
}

/* one frame: returns 1 when the animation has stopped */
int anim_step(a, script)
    ANIM *a;
    ANIMSTEP *script;
{
    if (a->active) {
        menu_anim_prev = menu_anim_value;
        menu_anim_value = script[a->step].value;
        a->timer++;
        if (a->timer >= script[a->step].frames) {
            a->timer = 0;
            if (a->step + 1 < a->count) {
                a->step++;
            } else if (a->loop) {
                a->step = 0;
            } else {
                a->active = 0;
            }
        }
        return a->active == 0;
    }
}
