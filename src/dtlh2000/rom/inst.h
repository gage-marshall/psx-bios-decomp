/* MIPS instruction formats (the ROM monitor's disassembler and breakpoints) */
#ifndef INST_H
#define INST_H

/* an instruction word, little-endian bitfield order (low bits first) */
union mips_instruction {
    unsigned long word;
    struct {
        unsigned target : 26;
        unsigned opcode : 6;
    } j_format;
    struct {
        short simmediate : 16;
        unsigned rt : 5;
        unsigned rs : 5;
        unsigned opcode : 6;
    } i_format;
    struct {
        unsigned uimmediate : 16;
        unsigned rt : 5;
        unsigned rs : 5;
        unsigned opcode : 6;
    } u_format;
    struct {
        unsigned func : 6;
        unsigned re : 5;
        unsigned rd : 5;
        unsigned rt : 5;
        unsigned rs : 5;
        unsigned opcode : 6;
    } r_format;
    struct {
        unsigned func : 6;
        unsigned fd : 5;
        unsigned fs : 5;
        unsigned ft : 5;
        unsigned fmt : 4;
        unsigned rs : 1;
        unsigned opcode : 6;
    } f_format;
};

#endif
