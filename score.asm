# Bishop Avila, Simon Ho, Andrew Pahomi, Alexander Pedro
# Course CS2640
# Date 11-10-2026
# Score Tracker for Final Project v1.0.0
# Snake Score tracker:
# Will need to call/ or be called so will need  a macro 

.data
scoremeg: .asciiz "Score: "
score: .word 0 #current score
high: .word 0 #highest score of users

.text	
main: 

	#reset the score:
	sw $zero, score
	jr $ra
	#Load score in memory
	lw $t0, score #load the score into temporary memory
	
	#Add to score by 10
	addi $t0, $t0,  10 
	
	#Save the updated score 
	sw  $s0, score
	jr $ra
	
	#Print score
	print:
	li, $v0, 4
	la, $a0, scoremeg
	syscall
	
	#Print the numbers
	li, $v0, 1
	lw, $a0, score
	syscall
	jr $ra
	
	#Final score 
	end_score: 
	
	#set score to 0 
	li $v0, 0 
	#loads the current scor einto t0
	lw $t0, score
	#loads the high score into $t1
	lw $t1, high
	#is the score is less than or equal to the igh score 
	ble $t0, $t1, final
	#if score earned beats the highest score a new one is stores
	sw $t0, high
	#Makes it true for a new high score 
	li $v0, 1
	
	final: 
	jr $ra
