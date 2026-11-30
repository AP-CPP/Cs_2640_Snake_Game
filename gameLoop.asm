#  Bishop Avila, Simon Ho, Andrew Pahomi, Alexander Pedro# Course CS2640
# Date 11-15-2026
# GamePlay Setup for Final Project v1.0.2


.data
tutorial_message: .asciiz "\nTo move the snake use W A S D\n"
game_over_screen: .asciiz  "\n~~~~~~~~Game Over~~~~~~~~\n"

.text

# Game loop play a full game unit the main menu calls it again which saves all the addresses and resets the game food etc
game_loop:
	addi $sp, $sp, -4
	sw $ra, 0($sp)
	animated_str(tutorial_message, 1, 10)
	jal reset_score
	jal snake_initialization

# Is used for each keyboard input and then redraws the frame while waiting 70 ms 
frame:
	jal keyboard_input
	move $a0, $v0
	jal snake_movement_update
	bnez $v0, game_over
	
	li $v0, 32
	li $a0, 70
	syscall
	
	j frame

# Used for when the snake has collided with its self or the wall it shows the final score and game over message
game_over:
	animated_str(game_over_screen, 1, 40)
	jal print_out_score
	jal high_score
	lw $ra, 0($sp)
	addi $sp, $sp, 4
	jr $ra
