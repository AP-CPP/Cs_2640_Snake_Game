# Bishop Avila, Simon Ho, Andrew Pahomi, Alexander Pedro
# Course CS2640
# Date 11-10-2026
# Score Tracker for Final Project v1.0.2
# Snake Score tracker:
# Will need to call/ or be called so will need  a macro 

.data
scoremeg: .asciiz "Score: "
high_score_meg: .asciiz "High score: "
new_high_score: .asciiz "You have reached a new high score!!!\n"
score: .word 0 #current score
high: .word 0 #highest score of users

.text
# Used to update the score when the snake eats a food block by 10 points and then falls through into the print out label instead of jumping somewhere else
increment_score: 
	lw $t0, score
	addi $t0, $t0, 10
	sw $t0, score
# Printing out the score on a new line each time and when the game is over
print_out_score: 
	li $v0, 4
	la $a0, scoremeg
	syscall
	
	lw $t0, score
	print_int($t0)
	
	li $v0, 11
	li $a0, 10
	syscall
	
	jr $ra

# Called when the player has beaten their old score which then is saved for future reference and is called at game over
high_score:
	lw $t0, score
	lw $t1,high 
	ble $t0, $t1, print_high_score
	sw $t0, high
	li $v0, 4
	la $a0, new_high_score
	syscall
# Prints out the new hight score
print_high_score:
	li $v0, 4
	la $a0, high_score_meg
	syscall
	lw $t0, high
	print_int($t0)
	li $v0, 11
	li $a0, 10
	syscall 
	jr $ra
# Is used to set the score to zero at the start of a new game but the high score is not affected
reset_score:
	sw $zero, score
	jr $ra

