# Bishop Avila, Simon Ho, Andrew Pahomi, Alexander Pedro
# Course CS2640
# Date 11-15-2026
# Keyboard and MMIO Link for Final Project v1.0.4

.data
.text
keyboard_input:
	li $t0,  0xffff0000 # According to the help in the MMIO detecting keystrokes are stored in 
		           # 0xffff0004 (default address) the low byte order while the ready bit will be stored in 
		           # 0xffff0000 (another default address) after getting an input the bit will be reset back to zero
		           # which will be checked with a bitwise op
	lw $t1, 0($t0) # Getting the status of the MMIO  will be loading 
	andi $t1, $t1, 1 # Comparing the bits to one in order to check if the ready bit is one or zero
	beqz $t1, menu_return # If the bit was zero then it will branch to na_in since it did not detected any input
	
	lw $t2, 4($t0)
	andi $t2, $t2, 0xFF
	blt $t2, 65, check_input
	bgt $t2, 90, check_input
	addi $t2, $t2, 32		# Caps error checking and any other checks for MMIO 
	
check_input:
	# Using the ascii values for aswd
	beq $t2, 100, right 
	beq $t2, 97, left
	beq $t2, 119, up
	beq $t2, 115, down
	j menu_return
right:
	li $v0, direction_right
	jr $ra
left:
	li $v0, direction_left
	jr $ra
up:
	li $v0, direction_up
	jr $ra
down: 
	li $v0, direction_down
	jr $ra
# Error handling for keys that aren't aswd
menu_return:
	li $v0, 0
	jr $ra
