.data 
.space 256

bit_map_base: .asciiz "\nthis is the bitmap base: 0x1001000 static"
note: .asciiz "\nEach pixel is one word in memory 4 bytes"
.eqv BLUE 0x189BCC
.eqv GREEN 0xbecc41
# only for checker board .eqv RED 0x189BCC
.text
main:
	la $t0, 0x10010000
	move $s0, $zero #rows
	move $s1, $zero #columns
	li $t1, BLUE
	li $t2, GREEN
	
green_first:
	add $s1, $s1, 1
	beq $s0, 16, blue_first
	sw $t2, 0($t0) # green
	add $t0, $t0, 4
	add $s0, $s0, 1
	sw $t1, 0($t0)
	add $t0, $t0, 4
	add $s0, $s0, 1
	beq $1, 256, exit
	b green_first
blue_first:
	add $s1, $s1, 1
	beq $s0, 0, green_first
	sw $t1, 0($t0) # 
	add $t0, $t0, 4
	sub $s0, $s0, 1
	sw $t2, 0($t0)
	add $t0, $t0, 4
	sub $s0, $s0, 1
	beq $1, 256, exit
	b blue_first
exit: 
li $v0, 10
syscall