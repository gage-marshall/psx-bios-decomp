/*
 * DTL-H2000 ROM monitor: the command table (name, handler), searched by cmd_parse
 * (monitor.c). A file of its own: its data starts 16-byte aligned after memreg.c's.
 */
#include "common.h"

struct cmd {
    char *name;
    void (*func)();
};

extern void B_PrintInstalledDevices();
extern void C_14();
extern void C_FlushStdInOutPut();
extern void EnterCriticalSection();
extern void ExitCriticalSection();
extern void FlushCache();
extern void Step_cmd();
extern void boot_init();
extern void bp_cmd();
extern void cdfs_wait_ready();
extern void cmd_ad();
extern void cmd_addcom();
extern void cmd_boot();
extern void cmd_break();
extern void cmd_call();
extern void cmd_ccs();
extern void cmd_cd();
extern void cmd_console();
extern void cmd_db();
extern void cmd_dbc();
extern void cmd_dc();
extern void cmd_dc0();
extern void cmd_dd();
extern void cmd_delcom();
extern void cmd_delete();
extern void cmd_dh();
extern void cmd_dhc();
extern void cmd_dir();
extern void cmd_dirdel();
extern void cmd_dr();
extern void cmd_ds();
extern void cmd_dw();
extern void cmd_dwc();
extern void cmd_exec();
extern void cmd_exit();
extern void cmd_fb();
extern void cmd_fh();
extern void cmd_format();
extern void cmd_fw();
extern void cmd_help();
extern void cmd_help2();
extern void cmd_hot();
extern void cmd_led();
extern void cmd_load();
extern void cmd_mem();
extern void cmd_memtest1();
extern void cmd_memtest2();
extern void cmd_qdebug();
extern void cmd_readfile();
extern void cmd_readsect();
extern void cmd_rename();
extern void cmd_sb();
extern void cmd_sbc();
extern void cmd_sc();
extern void cmd_sh();
extern void cmd_shc();
extern void cmd_showcom();
extern void cmd_sload();
extern void cmd_sr();
extern void cmd_sw();
extern void cmd_swc();
extern void cmd_syscall();
extern void cmd_undelete();
extern void color_bars();
extern void cont_cmd();
extern void dev_pc_init();
extern void dis_cmd();
extern void go_cmd();
extern void mon_boot();
extern void print_dip_switch();
extern void step_cmd();
extern void test_pad6_new();
extern void test_pad6_quick();
extern void ub_cmd();

static int cmdtab_unused = 0;

struct cmd cmdtab[] = {
    { "help", cmd_help },
    { "?", cmd_help },
    { "help2", cmd_help2 },
    { "restart", mon_boot },
    { "re", mon_boot },
    { "exit", cmd_exit },
    { "quit", boot_init },
    { "hot", cmd_hot },
    { "dr", cmd_dr },
    { "sr", cmd_sr },
    { "ds", cmd_ds },
    { "ca", cmd_call },
    { "call", cmd_call },
    { "go", cont_cmd },
    { "db", cmd_db },
    { "dh", cmd_dh },
    { "dw", cmd_dw },
    { "sb", cmd_sb },
    { "sh", cmd_sh },
    { "sw", cmd_sw },
    { "fb", cmd_fb },
    { "fh", cmd_fh },
    { "fw", cmd_fw },
    { "di", dis_cmd },
    { "dis", dis_cmd },
    { "ld2", cmd_sload },
    { "bp", bp_cmd },
    { "ub", ub_cmd },
    { "s", step_cmd },
    { "step", step_cmd },
    { "S", Step_cmd },
    { "Step", Step_cmd },
    { "c", go_cmd },
    { "cont", go_cmd },
    { "mem1", cmd_memtest1 },
    { "mem2", cmd_memtest2 },
    { "smon", cmd_ccs },
    { "sbc", cmd_sbc },
    { "shc", cmd_shc },
    { "swc", cmd_swc },
    { "dbc", cmd_dbc },
    { "dhc", cmd_dhc },
    { "dwc", cmd_dwc },
    { "fc", FlushCache },
    { "led", cmd_led },
    { "dip", print_dip_switch },
    { "break", cmd_break },
    { "syscall", cmd_syscall },
    { "dc0", cmd_dc0 },
    { "pad1", test_pad6_new },
    { "pad2", test_pad6_quick },
    { "cb", color_bars },
    { "boot", cmd_boot },
    { "exec", cmd_exec },
    { "load", cmd_load },
    { "read", cmd_readfile },
    { "sector", cmd_readsect },
    { "server", dev_pc_init },
    { "dir", cmd_dir },
    { "udir", cmd_dirdel },
    { "cd", cmd_cd },
    { "del", cmd_delete },
    { "undel", cmd_undelete },
    { "format", cmd_format },
    { "ren", cmd_rename },
    { "stop", cdfs_wait_ready },
    { "sio", C_14 },
    { "tty", C_FlushStdInOutPut },
    { "enable", ExitCriticalSection },
    { "disable", EnterCriticalSection },
    { "showcom", cmd_showcom },
    { "addcom", cmd_addcom },
    { "delcom", cmd_delcom },
    { "dc", cmd_dc },
    { "sc", cmd_sc },
    { "mem", cmd_mem },
    { "console", cmd_console },
    { "sd", B_PrintInstalledDevices },
    { "ad", cmd_ad },
    { "dd", cmd_dd },
    { "qdebug", cmd_qdebug },
    { 0, 0 },
};
