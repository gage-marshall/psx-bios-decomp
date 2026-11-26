# Old GNU as / ASPSX encode "move" as addu; modern binutils uses or.
.macro move rd, rs
	addu \rd, \rs, $zero
.endm
