/*
 * scope_card_save: NON_MATCHING in src/shell/scope.c; its words as the ROM has them (v40).
 * Spliced in place of the compiled C draft by tools/splicecc.py. Calls and jumps are by
 * name, so the code around it can move; data addresses are fixed words.
 * Made by tools/splicecc.py --update-nonmatching; a C version that matches replaces it.
 */
	.set	noreorder
	.ent	scope_card_save 2
scope_card_save:
	.frame	$sp, 0, $31
	.word	0x27BDFFC0	# addiu       $sp, $sp, -0x40
	.word	0xAFB10020	# sw          $s1, 0x20($sp)
	.word	0x00808821	# addu        $s1, $a0, $zero
	.word	0xAFBF0024	# sw          $ra, 0x24($sp)
	.word	0xAFB0001C	# sw          $s0, 0x1C($sp)
	jal	gfx_set_capture_buf
	.word	0x00002021	# addu        $a0, $zero, $zero
	.word	0x00008021	# addu        $s0, $zero, $zero
	jal	MemCardAccept
	.word	0x02202021	# addu        $a0, $s1, $zero
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	.word	0x00002821	# addu        $a1, $zero, $zero
	jal	MemCardSync
	.word	0x27A6003C	# addiu       $a2, $sp, 0x3C
	.word	0x1440000B	# bnez        $v0, . + 4 + (0xB << 2)
	.word	0x8FAE003C	# lw          $t6, 0x3C($sp)
	.word	0x24040003	# addiu       $a0, $zero, 0x3
	jal	scope_card_frame
	.word	0x00002821	# addu        $a1, $zero, $zero
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	.word	0x00002821	# addu        $a1, $zero, $zero
	jal	MemCardSync
	.word	0x27A6003C	# addiu       $a2, $sp, 0x3C
	.word	0x1040FFF9	# beqz        $v0, . + 4 + (-0x7 << 2)
	.word	0x24040003	# addiu       $a0, $zero, 0x3
	.word	0x8FAE003C	# lw          $t6, 0x3C($sp)
	.word	0x24010004	# addiu       $at, $zero, 0x4
	.word	0x15C10009	# bne         $t6, $at, . + 4 + (0x9 << 2)
	.word	0x00000000	# nop
	jal	MemCardFormat
	.word	0x02202021	# addu        $a0, $s1, $zero
	.word	0x26100001	# addiu       $s0, $s0, 0x1
	.word	0x2A010003	# slti        $at, $s0, 0x3
	.word	0x14200004	# bnez        $at, . + 4 + (0x4 << 2)
	.word	0xAFA2003C	# sw          $v0, 0x3C($sp)
	.word	0x10000005	# b           . + 4 + (0x5 << 2)
	.word	0x8FAF003C	# lw          $t7, 0x3C($sp)
	.word	0x00008021	# addu        $s0, $zero, $zero
	.word	0x1600FFE1	# bnez        $s0, . + 4 + (-0x1F << 2)
	.word	0x00000000	# nop
	.word	0x8FAF003C	# lw          $t7, 0x3C($sp)
	.word	0x00000000	# nop
	.word	0x11E00005	# beqz        $t7, . + 4 + (0x5 << 2)
	.word	0x24010003	# addiu       $at, $zero, 0x3
	.word	0x11E10003	# beq         $t7, $at, . + 4 + (0x3 << 2)
	.word	0x00000000	# nop
	.word	0x1000005B	# b           . + 4 + (0x5B << 2)
	.word	0x01E01021	# addu        $v0, $t7, $zero
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0x24A597FC	# addiu       $a1, $a1, -0x6804
	.word	0x02202021	# addu        $a0, $s1, $zero
	jal	MemCardCreateFile
	.word	0x24060001	# addiu       $a2, $zero, 0x1
	.word	0x24030006	# addiu       $v1, $zero, 0x6
	.word	0x10400003	# beqz        $v0, . + 4 + (0x3 << 2)
	.word	0xAFA2003C	# sw          $v0, 0x3C($sp)
	.word	0x14430050	# bne         $v0, $v1, . + 4 + (0x50 << 2)
	.word	0x8FA2003C	# lw          $v0, 0x3C($sp)
	.word	0x24180053	# addiu       $t8, $zero, 0x53
	.word	0x3C018012	# lui         $at, 0x8012
	.word	0x3C088009	# lui         $t0, 0x8009
	.word	0x8D08BDAC	# lw          $t0, -0x4254($t0)
	.word	0xA038F864	# sb          $t8, -0x79C($at)
	.word	0x3C018012	# lui         $at, 0x8012
	.word	0x24190043	# addiu       $t9, $zero, 0x43
	.word	0x11000005	# beqz        $t0, . + 4 + (0x5 << 2)
	.word	0xA039F865	# sb          $t9, -0x79B($at)
	.word	0x24090013	# addiu       $t1, $zero, 0x13
	.word	0x3C018012	# lui         $at, 0x8012
	.word	0x10000004	# b           . + 4 + (0x4 << 2)
	.word	0xA029F866	# sb          $t1, -0x79A($at)
	.word	0x240A0011	# addiu       $t2, $zero, 0x11
	.word	0x3C018012	# lui         $at, 0x8012
	.word	0xA02AF866	# sb          $t2, -0x79A($at)
	.word	0x240B0001	# addiu       $t3, $zero, 0x1
	.word	0x3C018012	# lui         $at, 0x8012
	.word	0x3C048012	# lui         $a0, 0x8012
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0xA02BF867	# sb          $t3, -0x799($at)
	.word	0x24A5980C	# addiu       $a1, $a1, -0x67F4
	jal	A_strcpy
	.word	0x2484F868	# addiu       $a0, $a0, -0x798
	.word	0x3C048012	# lui         $a0, 0x8012
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0x24A595C4	# addiu       $a1, $a1, -0x6A3C
	.word	0x2484F8C4	# addiu       $a0, $a0, -0x73C
	jal	A_memcpy
	.word	0x24060020	# addiu       $a2, $zero, 0x20
	.word	0x3C048012	# lui         $a0, 0x8012
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0x24A595F0	# addiu       $a1, $a1, -0x6A10
	.word	0x2484F8E4	# addiu       $a0, $a0, -0x71C
	jal	A_memcpy
	.word	0x24060080	# addiu       $a2, $zero, 0x80
	.word	0x3C048012	# lui         $a0, 0x8012
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0x24A596B0	# addiu       $a1, $a1, -0x6950
	.word	0x2484F964	# addiu       $a0, $a0, -0x69C
	jal	A_memcpy
	.word	0x24060080	# addiu       $a2, $zero, 0x80
	.word	0x3C048012	# lui         $a0, 0x8012
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0x24A59770	# addiu       $a1, $a1, -0x6890
	.word	0x2484F9E4	# addiu       $a0, $a0, -0x61C
	jal	A_memcpy
	.word	0x24060080	# addiu       $a2, $zero, 0x80
	.word	0x3C0C0001	# lui         $t4, 0x1
	.word	0x3C018012	# lui         $at, 0x8012
	.word	0x3C048012	# lui         $a0, 0x8012
	.word	0xAC2CFA64	# sw          $t4, -0x59C($at)
	jal	scope_checksum
	.word	0x2484FA68	# addiu       $a0, $a0, -0x598
	.word	0x3C058008	# lui         $a1, 0x8008
	.word	0x3C068012	# lui         $a2, 0x8012
	.word	0x240D1E80	# addiu       $t5, $zero, 0x1E80
	.word	0xAFAD0010	# sw          $t5, 0x10($sp)
	.word	0x24C6F864	# addiu       $a2, $a2, -0x79C
	.word	0x24A59824	# addiu       $a1, $a1, -0x67DC
	.word	0x02202021	# addu        $a0, $s1, $zero
	jal	MemCardWriteFile
	.word	0x00003821	# addu        $a3, $zero, $zero
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	.word	0x00002821	# addu        $a1, $zero, $zero
	jal	MemCardSync
	.word	0x27A6003C	# addiu       $a2, $sp, 0x3C
	.word	0x1440000B	# bnez        $v0, . + 4 + (0xB << 2)
	.word	0x8FA2003C	# lw          $v0, 0x3C($sp)
	.word	0x24040003	# addiu       $a0, $zero, 0x3
	jal	scope_card_frame
	.word	0x24050001	# addiu       $a1, $zero, 0x1
	.word	0x24040001	# addiu       $a0, $zero, 0x1
	.word	0x00002821	# addu        $a1, $zero, $zero
	jal	MemCardSync
	.word	0x27A6003C	# addiu       $a2, $sp, 0x3C
	.word	0x1040FFF9	# beqz        $v0, . + 4 + (-0x7 << 2)
	.word	0x24040003	# addiu       $a0, $zero, 0x3
	.word	0x8FA2003C	# lw          $v0, 0x3C($sp)
	.word	0x00000000	# nop
	.word	0x8FBF0024	# lw          $ra, 0x24($sp)
	.word	0x8FB0001C	# lw          $s0, 0x1C($sp)
	.word	0x8FB10020	# lw          $s1, 0x20($sp)
	.word	0x03E00008	# jr          $ra
	.word	0x27BD0040	# addiu       $sp, $sp, 0x40
	.end	scope_card_save
	.set	reorder
