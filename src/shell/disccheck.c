/*
 * shell: disc check. Reads the licence sector (mode 1, LBA 0x16 + 150) and the ID string from the
 * CD, compares the 0x3278-byte licence image with the copy in RAM, and decodes the status bytes
 * ("Not PS Disk" / "Audio Disk" / "Shell Opened" paths). Uses CD-ROM library calls.
 */
#include "common.h"

extern void shell_set_post_code();
extern int cd_cmd_seekl();     /* CdControl-style: send command, nonzero when accepted */
extern int CdRead();     /* CdRead-style: read sector */
extern int cd_cmd_getid();
extern void printf();    /* puts */
extern int B_TestEvent();     /* event test */
extern void SystemError();

extern char *disc_sector_buffer;
extern int disc_license_lba;
extern int shell_strict_license_check;
extern char disc_license_ref[];
extern int cdp_event_complete, cdp_event_data_end, cdp_event_error;
extern char disc_region_id, disc_region_id_end;
extern unsigned char disc_region_id_1, disc_region_id_2, disc_region_id_3;   /* GetID bytes 5-7: "SCEx" after disc_region_id */
extern char disc_license_text[];
extern char disc_not_ps_disk_msg[], disc_audio_disk_msg[], disc_shell_opened_msg[];

#ifndef SHELL_JP10
char disc_not_ps_disk_msg[] = "!!!WARNING!!! : Not PS Disk \n";
char disc_audio_disk_msg[] = "Audio Disk !!\n";
char disc_shell_opened_msg[] = "Shell Opened !!\n";
#endif

extern int disc_poll_status();
extern int disc_read_sector();

#ifdef SHELL_JP10
extern int cd_get_error();
extern int cdp_event_ack;

/*
 * (v1.0: debugging printfs and POST codes 4-8, a SystemError when a read fails, no clearing of
 * the status bytes; the CD error status is examined: a shell opened retries, a seek error
 * stops in SystemError)
 */
int disc_check_license()
{
    int i;
    int unused[3];
    int r;
    int unused2[1];
    char *src, *ref;
    unsigned char info[8];
    unsigned char sp44;

    shell_set_post_code(4);
    disc_sector_buffer = (char *)0xA0010000;
    if ((r = disc_read_sector(1, 4, disc_sector_buffer)) < 0) {
        printf("_cd_read Error !! : ret = %d\n", r);
        SystemError(0x42, 0x38D);
    }
    shell_set_post_code(5);
    for (i = 0; i < 0x40; i++)
        disc_license_text[i] = disc_sector_buffer[i];
    disc_license_text[0x40] = '\0';
    printf("wiz_text : %s\n", disc_license_text);
    if ((r = disc_read_sector(7, 5, disc_sector_buffer)) < 0) {
        printf("_cd_read Error !! : ret = %d\n", r);
        SystemError(0x42, 0x38D);
    }
    shell_set_post_code(6);
    src = disc_sector_buffer;
    ref = disc_license_ref;
    i = 0;
    do {
        if (*src++ != *ref++)
            SystemError(0x42, 0x38D);
        i++;
    } while (i != 0x3278);
    printf("Polygon Data is O.K.\n");
    r = disc_poll_status(&info[0], &sp44);
    if (r < 0) {
        if ((info[0] & 0x80) && (sp44 & 0x80))
            printf("!!!WARNING!!! : Not PS Disk \n");
        else if ((info[0] & 0x80) && (sp44 & 0x10))
            printf("Audio Disk !!\n");
        if (info[0] & 0x10)
            printf("Shell Opened !!\n");
        shell_set_post_code(7);
        return r;
    }
    disc_region_id = info[4];
    disc_region_id_1 = info[5];
    disc_region_id_2 = info[6];
    disc_region_id_3 = info[7];
    disc_region_id_end = 0;
    printf("Wiz Charcter is O.K.\n");
    shell_set_post_code(8);
    return 1;
}

int disc_poll_status(a, b)
    unsigned char *a, *b;
{
    int r;

    r = 1;
retry:
    while (cd_cmd_getid(a, b) == 0)
        ;
    while (1) {
        if (B_TestEvent(cdp_event_complete) == r)
            break;
        if (B_TestEvent(cdp_event_error) == r) {
            unsigned char st[8];

            while (cd_get_error(st, &a) == 0)
                ;
            if ((st[0] & 1) && (*a & 0x80))
                goto retry;
            if ((st[0] & 4) && (*a & 8)) {
                SystemError(0x42, 0x38D);
                continue;
            }
            break;
        }
    }
}

int disc_read_sector(mode, lba, buf)
    int mode, lba;
    char *buf;
{
    char msf[8];
    int tries, n, ret, retries;
    int unused;
    unsigned char st[4];
    unsigned char res[4];
    volatile int t;

    retries = 0;
    lba += 150;
retry:
    if (retries++ >= 10)
        return -1;
    t = lba / 4500;
    msf[0] = (t % 10) + (t / 10) * 16;
    lba -= t * 4500;
    t = lba / 75;
    msf[1] = (t % 10) + (t / 10) * 16;
    t = lba - t * 75;
    msf[2] = (t % 10) + (t / 10) * 16;
    while (cd_cmd_seekl(msf) == 0)
        ;
    do {
        if (B_TestEvent(cdp_event_complete) == 1)
            break;
        if (B_TestEvent(cdp_event_error) == 1) {
            while (cd_get_error(st, res) == 0)
                ;
            if ((st[0] & 1) && (res[0] & 0x80))
                goto retry;
            if ((st[0] & 4) && (res[0] & 8)) {
                SystemError(0x42, 0x38D);
                continue;
            }
            break;
        }
    } while (1);
    tries = 99999;
    n = 0;
    ret = CdRead(mode, buf, 0x80);
    if (ret == 0) {
        do {
            if (--tries <= 0)
                break;
            ret = CdRead(mode, buf, 0x80);
        } while (ret == 0);
    }
    if (tries > 0) {
        do {
            if (B_TestEvent(cdp_event_complete) == 1 && ++n >= 2) {
                ret = mode;
                break;
            }
            if (B_TestEvent(cdp_event_ack) == 1 && ++n >= 2) {
                ret = mode;
                break;
            }
            if (B_TestEvent(cdp_event_error) == 1) {
                while ((ret = cd_get_error(st, res)) == 0)
                    ;
                if ((st[0] & 1) && (res[0] & 0x80))
                    goto retry;
                if ((st[0] & 4) && (res[0] & 8)) {
                    SystemError(0x42, 0x38D);
                } else {
                    ret = -1;
                    break;
                }
            }
            if (B_TestEvent(cdp_event_data_end) == 1)
                return -1;
        } while (tries > 0);
    }
    return ret;
}
#elif defined(SHELL_V1X)
/*
 * (v1.x: the licence text is read from LBA 4 and copied whole, the licence image is always
 * compared, the region byte is stored as read)
 */
int disc_check_license()
{
    int unused[4];
    char *src, *ref;
    int i, r;
    unsigned char info[8];
    unsigned char sp44;

    shell_set_post_code(0);
    disc_sector_buffer = (char *)0xA0010000;
    if (disc_read_sector(1, 4, disc_sector_buffer) <= 0)
        return -1;
    for (i = 0; i < 0x40; i++)
        disc_license_text[i] = disc_sector_buffer[i];
    disc_license_text[0x40] = '\0';
    if (disc_read_sector(7, 5, disc_sector_buffer) <= 0)
        return -1;
    src = disc_sector_buffer;
    ref = disc_license_ref;
    i = 0;
    do {
        if (*src++ != *ref++) {
            shell_set_post_code(7);
            SystemError(0x42, 0x38D);
        }
        i++;
    } while (i != 0x3278);
    for (i = 0; i < 8; i++)
        info[i] = 0;
    r = disc_poll_status(&info[0], &sp44);
    if (r < 0) {
        if ((info[0] & 0x80) && (sp44 & 0x80))
            printf(disc_not_ps_disk_msg);
        else if ((info[0] & 0x80) && (sp44 & 0x10))
            printf(disc_audio_disk_msg);
        if (info[0] & 0x10)
            printf(disc_shell_opened_msg);
        return r;
    }
    disc_region_id = info[4];
    disc_region_id_1 = info[5];
    disc_region_id_2 = info[6];
    disc_region_id_3 = info[7];
    disc_region_id_end = 0;
    return 1;
}
#else
#ifdef SHELL_V20
int disc_check_license()
{
    int unused[2];
    char newline, c;
    int r;
    char *src, *ref;
    int i;
#else
/*
 * DTL-H1100 (the debugging station) is NOT built from different source here. Its shell is the
 * Japanese v2.2 shell with instructions overwritten by nops in the binary, so that it boots
 * discs without a valid license sector. In this function the whole comparison loop below
 * (`if (shell_strict_license_check != 0) { ... SystemError(0x42, 0x38D) ... }`) is nops in its
 * ROM, all but the two `sw` that save $s0/$s1 for the loop's pointers (left so that the
 * epilogue's restores still read what was saved). No source compiles to that. So the build does
 * what was done to the ROM: it compiles this function for DTL-H1100 as for the Japanese v2.2
 * shell, and tools/binpatch.py then writes the nops into the built shell (configure.py's
 * BIN_PATCHES; every word is checked to be the compiled one first). The same was done to
 * shell_check_disc_and_show_logo (main.c). See docs/matching.md, "Hand-patched ROM code".
 */
int disc_check_license(arg0)
    int arg0;
{
    int unused[3];
    char newline;
    char *src, *ref;
    int i, r;
#endif
    unsigned char info[8];
    unsigned char sp44;
#ifndef SHELL_V20
    char c;
#endif

    shell_set_post_code(0);
    disc_sector_buffer = (char *)0xA0010000;
    if (disc_read_sector(1, disc_license_lba, disc_sector_buffer) <= 0)
        return -1;
    newline = '\n';
    for (i = 0; i < 0x48; i++) {
        c = disc_sector_buffer[i];
        if (newline == c)
            break;
        if (c == '\0')
            break;
        disc_license_text[i] = c;
    }
    disc_license_text[i] = '\0';
    if (disc_read_sector(7, 5, disc_sector_buffer) <= 0)
        return -1;
    i = 0;
#ifndef SHELL_V20   /* (v2.0: no strict check yet; DTL-H1100: nops in its ROM, see above) */
    if (shell_strict_license_check != 0) {
        src = disc_sector_buffer;
        ref = disc_license_ref;
        do {
            if (*src++ != *ref++) {
                shell_set_post_code(7);
                SystemError(0x42, 0x38D);
            }
            i++;
        } while (i != 0x3278);
    }
#endif
    for (i = 0; i < 8; i++)
        info[i] = 0;
    r = disc_poll_status(&info[0], &sp44);
    if (r < 0) {
        if ((info[0] & 0x80) && (sp44 & 0x80))
            printf(disc_not_ps_disk_msg);
        else if ((info[0] & 0x80) && (sp44 & 0x10))
            printf(disc_audio_disk_msg);
        if (info[0] & 0x10)
            printf(disc_shell_opened_msg);
        return r;
    }
    disc_region_id = info[4];
    disc_region_id_1 = info[5];
    disc_region_id_2 = info[6];
    disc_region_id_3 = info[7];
    disc_region_id_end = 0;
    if (disc_region_id == 0)
        disc_region_id = ' ';
    return 1;
}
#endif

#ifndef SHELL_JP10
int disc_poll_status(a, b)
    unsigned char *a, *b;
{
    while (cd_cmd_getid(a, b) == 0)
        ;
    while (1) {
        if (B_TestEvent(cdp_event_complete) == 1)
            break;
        if (B_TestEvent(cdp_event_error) == 1)
            return -1;
    }
}

int disc_read_sector(mode, lba, buf)
    int mode, lba;
    char *buf;
{
    char msf[8];
    int unused[4];
    int tries, n, ret;
    volatile int t;

    lba += 150;
    t = lba / 4500;
    msf[0] = (t % 10) + (t / 10) * 16;
    lba -= t * 4500;
    t = lba / 75;
    msf[1] = (t % 10) + (t / 10) * 16;
    t = lba - t * 75;
    msf[2] = (t % 10) + (t / 10) * 16;
    while (cd_cmd_seekl(msf) == 0)
        ;
    for (;;) {
        if (B_TestEvent(cdp_event_complete) == 1)
            break;
        if (B_TestEvent(cdp_event_error) == 1)
            return -1;
    }
    tries = 99999;
    ret = CdRead(mode, buf, 0x80);
    if (ret == 0) {
        do {
            if (--tries <= 0)
                break;
            ret = CdRead(mode, buf, 0x80);
        } while (ret == 0);
    }
    n = 0;
    while (tries > 0) {
        if (B_TestEvent(cdp_event_complete) == 1 && ++n > 0) {
            ret = mode;
            break;
        }
        if (B_TestEvent(cdp_event_error) == 1)
            return -1;
        if (B_TestEvent(cdp_event_data_end) == 1)
            return -1;
    }
    return ret;
}
#endif
