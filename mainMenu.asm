# Bishop Avila, Simon Ho, Andrew Pahomi, Alexander Pedro
# Course CS2640
# Date 11-10-2026
# Main Ascii Menu for Final Project v1.0.0


.include "macrosProject.asm"
.data
menu_screen:
    .asciiz "*~~~~~~~~~~~~~S~S~S~Snake~~~~~~~~~~~~~~*\n"
    .asciiz "|                                      |\n"
    .asciiz "|                                      |\n"
    .asciiz "|            1. Start Game             |\n"
    .asciiz "|             2. Quit Game             |\n"
    .asciiz "|       3. Customize Your Snake        |\n"
    .asciiz "|           4. Attributions            |\n"
    .asciiz "|                                      |\n"
    .asciiz "|                                      |\n"
    .asciiz "|                                      |\n"
    .asciiz "*~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~*\n"

attribution_message: .asciiz "~~Created by Bishop Avila, Simon Ho, Andrew Pahomi (=^u^=), Alexander Pedro~~\n"
invalidStr: .asciiz "Wrong input! Try again!\n"
choiceStr: .asciiz "Please enter your choice: "


.text
main:
	
loop: 
	animated_str(menu_screen, 11, 20)
	
	animated_str(choiceStr, 1, 50)
	input_int($t0)
	
	beq $t0, 1, start
	beq $t0, 2, quit
	beq $t0, 3, customize
	beq $t0, 4, attribution

	
	animated_str(invalidStr, 1, 150)
	
	j loop
	
start:
	jal game_loop
	j loop
	

quit:
	termination

customize:
	# Gets character value from user
	j loop

attribution:
	# prints the programmers
	animated_str(attribution_message, 1, 150)
	j loop


# The reason why .include files are not at the top is because MARS runs every instruction that comes first which means that it will execute all the instructions in these external files
# The keyboard input would run before the menu
# So it would fail because all the return addresses $ra would be zero so it would crash the whole program
.include "mmio_keyboard.asm"
.include "Snake.asm"
.include "score.asm"
.include "gameLoop.asm"
