# Andrew Pahomi
# Course CS2640
# Date 11-15-2026
# GamePlay Setup for Final Project v1.0.0


.data


.text


game_loop:

	#Jump link to render.asm
	#not too sure if it ould be jal main  
	
	#Jump link to get from mmio_keyboard inpput.asm
	jal keyboard_input 
	
	#check/update on where he food is
	jal 
	
	#
	
	#Frame delay 
	li $v0, 32 #syscall sleep to pause the program 
	li $a0, 2000 #sleep for 2 secons
	syscall
	
	#loop back to gameloop function j game_loop
	j game_loop
