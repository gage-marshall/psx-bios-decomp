/*
 * scope_card_save: NON_MATCHING in src/shell/scope.c; its words as the ROM has them (v41).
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
	.word	0x3C058007	# lui         $a1, 0x8007
	.word	0x24A5594C	# addiu       $a1, $a1, 0x594C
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
	.word	0x8D08AD40	# lw          $t0, -0x52C0($t0)
	.word	0xA038EA34	# sb          $t8, -0x15CC($at)
	.word	0x3C018012	# lui         $at, 0x8012
	.word	0x24190043	# addiu       $t9, $zero, 0x43
	.word	0x11000005	# beqz        $t0, . + 4 + (0x5 << 2)
	.word	0xA039EA35	# sb          $t9, -0x15CB($at)
	.word	0x24090011	# addiu       $t1, $zero, 0x11
	.word	0x3C018012	# lui         $at, 0x8012
	.word	0x10000004	# b           . + 4 + (0x4 << 2)
	.word	0xA029EA36	# sb          $t1, -0x15CA($at)
	.word	0x240A0013	# addiu       $t2, $zero, 0x13
	.word	0x3C018012	# lui         $at, 0x8012
	.word	0xA02AEA36	# sb          $t2, -0x15CA($at)
	.word	0x240B0001	# addiu       $t3, $zero, 0x1
	.word	0x3C018012	# lui         $at, 0x8012
	.word	0x3C048012	# lui         $a0, 0x8012
	.word	0x3C058007	# lui         $a1, 0x8007
	.word	0xA02BEA37	# sb          $t3, -0x15C9($at)
	.word	0x24A5595C	# addiu       $a1, $a1, 0x595C
	jal	A_strcpy
	.word	0x2484EA38	# addiu       $a0, $a0, -0x15C8
	.word	0x3C048012	# lui         $a0, 0x8012
	.word	0x3C058007	# lui         $a1, 0x8007
	.word	0x24A55714	# addiu       $a1, $a1, 0x5714
	.word	0x2484EA94	# addiu       $a0, $a0, -0x156C
	jal	A_memcpy
	.word	0x24060020	# addiu       $a2, $zero, 0x20
	.word	0x3C048012	# lui         $a0, 0x8012
	.word	0x3C058007	# lui         $a1, 0x8007
	.word	0x24A55740	# addiu       $a1, $a1, 0x5740
	.word	0x2484EAB4	# addiu       $a0, $a0, -0x154C
	jal	A_memcpy
	.word	0x24060080	# addiu       $a2, $zero, 0x80
	.word	0x3C048012	# lui         $a0, 0x8012
	.word	0x3C058007	# lui         $a1, 0x8007
	.word	0x24A55800	# addiu       $a1, $a1, 0x5800
	.word	0x2484EB34	# addiu       $a0, $a0, -0x14CC
	jal	A_memcpy
	.word	0x24060080	# addiu       $a2, $zero, 0x80
	.word	0x3C048012	# lui         $a0, 0x8012
	.word	0x3C058007	# lui         $a1, 0x8007
	.word	0x24A558C0	# addiu       $a1, $a1, 0x58C0
	.word	0x2484EBB4	# addiu       $a0, $a0, -0x144C
	jal	A_memcpy
	.word	0x24060080	# addiu       $a2, $zero, 0x80
	.word	0x3C0C0001	# lui         $t4, 0x1
	.word	0x3C018012	# lui         $at, 0x8012
	.word	0x3C048012	# lui         $a0, 0x8012
	.word	0xAC2CEC34	# sw          $t4, -0x13CC($at)
	jal	scope_checksum
	.word	0x2484EC38	# addiu       $a0, $a0, -0x13C8
	.word	0x3C058007	# lui         $a1, 0x8007
	.word	0x3C068012	# lui         $a2, 0x8012
	.word	0x240D1E80	# addiu       $t5, $zero, 0x1E80
	.word	0xAFAD0010	# sw          $t5, 0x10($sp)
	.word	0x24C6EA34	# addiu       $a2, $a2, -0x15CC
	.word	0x24A55974	# addiu       $a1, $a1, 0x5974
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
