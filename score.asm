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
increment_score: 
	lw $t0, score
	addi $t0, $t0, 10
	sw $t0, score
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
	
high_score:
	lw $t0, score
	lw $t1,high 
	ble $t0, $t1, print_high_score
	sw $t0, high
	li $v0, 4
	la $a0, new_high_score
	syscall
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
reset_score:
	sw $zero, score
	jr $ra

