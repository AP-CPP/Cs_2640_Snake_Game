#  Bishop Avila, Simon Ho, Andrew Pahomi, Alexander Pedro
# Course CS2640
# Date 11-14-2026
# Final Project Frame v1.0.8
#


.eqv frameBuffer 0x10040000 # This will be used for the heap alloc in the bitmap display which is the heap

.data 

xVel:		.word	0		#x velocity start 0
yVel:		.word	-1		#y velocity start 0
xPos:		.word	50		#x position
yPos:		.word	27		#y position
tail:		.word	7624		#tail location
foodX:		.word	32		#food x
foodY:		.word	16		#food y
snakeUp:	.word	0x0000ff00	#green pixel up top byte 01
snakeDown:	.word	0x0100ff00	#green pixel down top byte 02
snakeRight:	.word	0x0300ff00	#green pixel right top byte 03
snakeLeft:	.word	0x0200ff00	#green pixel left top byte 04
xConversion:	.word	64		#x value for converting xPos to bitmap
yConversion:	.word	4		#y value for converting x, y to bitmap
direction_tracking_keyboard: .word 1 # using this for storing the direction  which the user inputed with input keys
termination: .word 0 # used to store state if the snake crashes


.text

snake_initialization: # Setting up the board in the display used to redraw game board as well
	addi $sp, $sp, -4 # Using the stack ptr and creating room on the stack for the return address
	sw $ra, 0($sp) # Storing the return address in the base address of the stack this will be rewritten

 	# Next lines will create the snake, food and border
	li $t0, 50 
	sw $t0, xPos 
	
	li $t0, 27
	sw $t0, yPos
	
	li $t0, 7624 # Represents the 29 rows and 50 columns
	sw $t0, tail
	
	li $t0, 32
	sw $t0, foodX
	
	li $t0, 16 
	sw $t0, foodY

	# Addressing the movement so the snake will start moving up when the usr starts the program and 57 stores if a crash with its self occurred
	sw $zero, xVel
	li $t0, -1
	sw $t0, yVel
	li $t0, direction_up
	sw $t0, direction_tracking_keyboard
	sw $zero, termination

	# Loading the pixels into mem with and removing any previous state the display was in and the 0x000... is being use to set all the squares to black
	li $t0, frameBuffer
	li $t1, 2048 # Calculated by 64x32 
	li $t2, 0x00000000


l1: # This is where the actual clear loop happens
	sw $t2, 0($t0) # So this is storing the 0x00... into a temporary ptr which is $t0  
	addi $t0, $t0, 4 # Moving the ptr
	addi $t1, $t1, -1 # Decrementing the number of total squares left so it start off at 2048 and then with each square being filled in it subtracts the total by 1
	bnez $t1, l1 # Continues until all square are black

	# Being use to indicate the next starting position and loading the color green into t2 for the next label
	la $t0, frameBuffer 
	addi $t1, $zero, 64
	li $t2, 0x0000FF00
	
topBorder:
	
	sw $t2, 0($t0) # Setting the square to green
	addi $t0, $t0, 4 # Moving to the right by one square
	addi $t1, $t1, -1 # Decrementing total squares by 1
	bnez $t1, topBorder # Checking if any square remain that are supposed to be colored green 

	# Similar to previous label where this is being used to setup the next label 
	la $t0, frameBuffer
	addi $t0, $t0, 7936	#set pixelt to near bottom left its a row of 31 which is the bottom row
	addi $t1, $zero, 64 

# Same process as previous two labels
bottomBorder:

	sw $t2, 0($t0)
	addi $t0, $t0, 4
	addi $t1, $t1, -1
	bnez $t1, bottomBorder
	
	la $t0, frameBuffer
	addi $t1, $zero, 32	# 32 rows
	
leftBorder:

	sw $t2, 0($t0)
	addi $t0, $t0, 256		#print limits of border and is the same amount of bytes
	addi $t1, $t1, -1
	bnez $t1, leftBorder	
	
	la $t0, frameBuffer
	addi $t0, $t0, 252 # This is the column and rows so 63 x 4
	addi $t1, $zero, 32
	
rightBorder:

	sw $t2, 0($t0)
	addi $t0, $t0, 256		#print limits of border
	addi $t1, $t1, -1
	bnez $t1, rightBorder
	
	#snake section
	la $t0, frameBuffer	#load buffer
	lw $s2, tail		#s2 = snake tail
	lw $s3, snakeUp		#s3 = direction of snake
	
	add $t1, $s2, $t0	#t1 = tail start on bit map
	sw $s3, 0($t1)		#draw pixel where the snake is
	addi $t1, $t1, -256	#set t1 to where the snake is currently
	sw $s3, 0($t1)		#draw where snake is
	
	jal drawFood
	
	lw $ra, 0($sp)
	addi $sp, $sp, 4
	jr $ra
snake_movement_update: # Is being called by gameLoop which generates each new frame
	addi $sp, $sp, -4 # Creating room on the stack again
	sw $ra, 0($sp) # Saving the return address
	beqz $a0, use_direction # if it is zero then the user didn't input a new keystroke
	sw $a0, direction_tracking_keyboard # Storing the keystroke which was just entered
use_direction:
	lw $t3, direction_tracking_keyboard # Is the last direction which the user inputed and allows the snake to continue in that directions

	# Self explanatory however this are being import from macros
	beq $t3, direction_right, moveRight
	beq $t3, direction_left, moveLeft
	beq $t3, direction_up, moveUp
	beq $t3, direction_down, moveDown

# Next few labels are used for movement and checking collision
moveUp:

	lw $t0, yVel
	beq $t0, 1, moveDown		#prevents down movement

	lw $s3 snakeUp		#direction of snake
	add $a0, $s3, $zero 	#direction of snake goes up
	jal updateSnake
	
	#moves snake
	jal updateSnakeHeadPosition
	
	j exitMoving

moveDown:
	lw $t0, yVel
	beq $t0, -1, moveUp		#prevents up movement

	lw $s3, snakeDown
	add $a0, $s3, $zero
	jal updateSnake
	
	jal updateSnakeHeadPosition
	
	j exitMoving

moveRight:

	lw $t0, xVel
	beq $t0, -1, moveLeft		#prevents left movement

	lw $s3, snakeRight
	add $a0, $s3, $zero
	jal updateSnake
	
	jal updateSnakeHeadPosition
	
	j exitMoving
	
moveLeft:

	lw $t0, xVel
	beq $t0, 1, moveRight		#prevents right movement

	lw $s3, snakeLeft
	add $a0, $s3, $zero
	jal updateSnake
	
	jal updateSnakeHeadPosition
	
	j exitMoving
	
exitMoving: # Using this to check if the snake crashed and if it did it will return
	lw $v0, termination 
	lw $ra, 0($sp)
	addi $sp, $sp, 4
	jr $ra

# Updating the snake
updateSnake:

	addiu $sp, $sp, -24		#updates upon where the snake is by creating room on the stack
	sw $fp, 0($sp) # Saving both the frame and return address
	sw $ra, 4($sp)
	addiu $fp, $sp, 20 # Using the frame ptr to point at the current place in memory on the stack
	
	
	#Draw Head offset which is calculated by (yPos * 64 + xPos) * 4
	lw $t0, xPos # Save whats on the square before drawing the snake
	lw $t1, yPos
	lw $t2 xConversion		#loads from array
	mult $t1, $t2
	mflo $t3
	add $t3, $t3, $t0
	lw $t2, yConversion
	mult $t3, $t2
	mflo $t0
	
	la $t1, frameBuffer
	add $t0, $t1, $t0
	lw $t4, 0($t0)
	sw $a0, 0($t0)
	
	
	#Velocity initialization 
	lw $t2, snakeUp
	beq $a0, $t2, setVelocityUp
	
	lw $t2, snakeDown
	beq $a0, $t2, setVelocityDown
	
	lw $t2, snakeLeft
	beq $a0, $t2, setVelocityLeft

	lw $t2, snakeRight
	beq $a0, $t2, setVelocityRight

# Velocity movement are being declared in the next few lines
setVelocityUp:

	addi $t5, $zero, 0
	addi $t6, $zero, -1
	sw $t5, xVel
	sw $t6, yVel
	j exitVelocity
	
setVelocityDown:

	addi $t5, $zero, 0
	addi $t6, $zero, 1
	sw $t5, xVel
	sw $t6, yVel
	j exitVelocity
	
setVelocityRight:
	
	addi $t5, $zero, 1
	addi $t6, $zero, 0
	sw $t5, xVel
	sw $t6, yVel
	j exitVelocity

setVelocityLeft:

	addi $t5, $zero, -1
	addi $t6, $zero, 0
	sw $t5, xVel
	sw $t6, yVel
	j exitVelocity
	
exitVelocity:

	li $t2, 0x00ff0000 # Food 
	bne $t2, $t4, headNotFood # A check to see if there is an empty square or a crash

    # Creating the food and incrementing the score if the food was eaten so the points get increased by 10 and then a new food block appears
	jal newFood
	jal drawFood
	jal increment_score
	j exitUpdateSnake
	
headNotFood:

	li $t2, 0x00000000		#load gray square
	beq $t2, $t4, validHeadSquare	#if head location is background branch away
	
	li $t2, 1 # Is used if a wall was hit or the snakes body 
	sw $t2, termination # Ends the current game
	j exitUpdateSnake # Stops game
	
validHeadSquare:

	#removes tail
	lw $t0, tail
	la $t1, frameBuffer
	add $t2, $t0, $t1
	li $t3, 0x00000000
	lw $t4, 0($t2) # This is the tails color which helps determine where the body will go
	sw $t3, 0($t2) 
	
	#update new tail
	lw $t5, snakeUp
	beq $t5, $t4, setNextTailUp
	
	lw $t5, snakeDown
	beq $t5, $t4, setNextTailDown
	
	lw $t5, snakeRight
	beq $t5, $t4, setNextTailRight
	
	lw $t5, snakeLeft
	beq $t5, $t4, setNextTailLeft
	
setNextTailUp:

	addi $t0, $t0, -256
	sw $t0, tail
	j exitUpdateSnake

setNextTailDown:

	addi $t0, $t0, 256
	sw $t0, tail
	j exitUpdateSnake
	
setNextTailRight:

	addi $t0, $t0, 4
	sw $t0, tail
	j exitUpdateSnake
	
setNextTailLeft:
	
	addi $t0, $t0, -4
	sw $t0, tail
	j exitUpdateSnake
	
exitUpdateSnake:

	lw $ra, 4($sp)
	lw $fp, 0($sp)
	addiu $sp, $sp, 24
	jr $ra
	
	
	
updateSnakeHeadPosition:
	
	addiu $sp, $sp, -24
	sw $fp, 0($sp) 
	sw $ra, 4($sp)
	addiu $fp, $sp, 20
	
	lw $t3, xVel
	lw $t4, yVel
	lw $t5, xPos
	lw $t6, yPos
	add $t5, $t5, $t3
	add $t6, $t6, $t4
	sw $t5, xPos
	sw $t6, yPos
	
	lw $ra, 4($sp)
	lw $fp, 0($sp)
	addiu $sp, $sp, 24
	jr $ra
	
drawFood:
	addiu $sp, $sp, -24
	sw $fp, 0($sp)
	sw $ra, 4($sp)
	addiu $fp, $sp, 20
	
	lw $t0, foodX
	lw $t1, foodY
	lw $t2, xConversion
	mult $t1, $t2
	mflo $t3
	add $t3, $t3, $t0
	lw $t2, yConversion
	mult $t3, $t2
	mflo $t0
	
	li $t1, frameBuffer
	add $t0, $t1, $t0
	li $t4, 0x00ff0000
	sw $t4, 0($t0)
	
	lw $ra, 4($sp)
	lw $fp, 0($sp)
	addiu $sp, $sp, 24
	jr $ra
	
	
newFood: # Used for creating a new random food square on the board
	addiu $sp, $sp, -24 # Again creating space on the stack
	sw $fp, 0($sp) # Old frame pointer
	sw $ra, 4($sp)
	addiu $fp, $sp, 20 # Pointing the to the frame at where it is on the stack
	
redoRandom: # Is used to check random squares for the food block
	li $v0, 42 # used for random number
	li $a0, 0 
	li $a1, 62		#food spawns between x = 0 - 62 
	syscall
	addi $t1, $a0, 1 # Ensuring that it spawns inside the border
	
	li $v0, 42
	li $a0, 0
	li $a1, 30		#food spawns between y = 1 -  30
	syscall
	addi $t2, $a0, 1
	
	lw $t3, xConversion # Is 64 squares per row 
	mult $t2, $t3
	mflo $t4
	add $t4, $t4, $t1
	lw $t3, yConversion # 4 bytes per square
	mult $t3, $t4
	mflo $t4
	
	la $t0, frameBuffer
	add $t0, $t4, $t0
	lw $t5, 0($t0)
	
	li $t6, 0x00000000
	beq $t5, $t6, goodFood
	j redoRandom
	
goodFood: # Finding any empty square for the food block
	sw $t1, foodX # Saving the food column and row
	sw $t2, foodY
	
	lw $ra, 4($sp) # Getting the return address and old frame pointer 
	lw $fp, 0($sp)
	addiu $sp, $sp, 24 # Releasing the alloced stack space
	jr $ra # Returing to updatesnake
	
