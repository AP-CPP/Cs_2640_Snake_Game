#  Bishop Avila, Simon Ho, Andrew Pahomi, Alexander Pedro
# Course CS2640
# Date 11-14-2026
# Final Project Frame v1.0.8
#


.eqv frameBuffer 0x10040000

.data 

xVel:		.word	0		#x velocity start 0
yVel:		.word	-1		#y velocity start 0
xPos:		.word	50		#x position
yPos:		.word	27		#y position
tail:		.word	7624		#tail location
foodX:		.word	32		#food x
foodY:		.word	16		#food y
snakeUp:	.word	0x0000ff00	#green pixel up
snakeDown:	.word	0x0100ff00	#green pixel down
snakeRight:	.word	0x0300ff00	#green pixel right
snakeLeft:	.word	0x0200ff00	#green pixel left
xConversion:	.word	64		#x value for converting xPos to bitmap
yConversion:	.word	4		#y valuce for converting x, y to bitmap
direction_tracking_keyboard: .word 1
termination: .word 0


.text

snake_initialization:
	addi $sp, $sp, -4
	sw $ra, 0($sp)
	
	li $t0, 50
	sw $t0, xPos 
	
	li $t0, 27
	sw $t0, yPos
	
	li $t0, 7624
	sw $t0, tail
	
	li $t0, 32
	sw $t0, foodX
	
	li $t0, 16 
	sw $t0, foodY
	
	sw $zero, xVel
	li $t0, -1
	sw $t0, yVel
	li $t0, direction_up
	sw $t0, direction_tracking_keyboard
	sw $zero, termination
	
	li $t0, frameBuffer
	li $t1, 2048
	li $t2, 0x00000000
	
l1:
	sw $t2, 0 ($t0)
	addi $t0, $t0, 4
	addi $t1, $t1, -1
	bnez $t1, l1
	
	la $t0, frameBuffer
	addi $t1, $zero, 64
	li $t2, 0x0000FF00
	
topBorder:

	sw $t2, 0($t0)
	addi $t0, $t0, 4
	addi $t1, $t1, -1
	bnez $t1, topBorder
	
	la $t0, frameBuffer
	addi $t0, $t0, 7936	#set pixelt to near bottom left
	addi $t1, $zero, 64
	
bottomBorder:

	sw $t2, 0($t0)
	addi $t0, $t0, 4
	addi $t1, $t1, -1
	bnez $t1, bottomBorder
	
	la $t0, frameBuffer
	addi $t1, $zero, 32	#length of column t1 = 512
	
leftBorder:

	sw $t2, 0($t0)
	addi $t0, $t0, 256		#print limits of border
	addi $t1, $t1, -1
	bnez $t1, leftBorder	
	
	la $t0, frameBuffer
	addi $t0, $t0, 252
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
snake_movement_update:
	addi $sp, $sp, -4
	sw $ra, 0($sp)
	beqz $a0, use_direction
	sw $a0, direction_tracking_keyboard
use_direction:
	lw $t3, direction_tracking_keyboard
	
	beq $t3, direction_right, moveRight
	beq $t3, direction_left, moveLeft
	beq $t3, direction_up, moveUp
	beq $t3, direction_down, moveDown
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
	
exitMoving:
	lw $v0, termination
	lw $ra, 0($sp)
	addi $sp, $sp, 4
	jr $ra
	
updateSnake:

	addiu $sp, $sp, -24		#updates upon where the snake is
	sw $fp, 0($sp)
	sw $ra, 4($sp)
	addiu $fp, $sp, 20
	
	
	#Draw Head
	lw $t0, xPos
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
	
	
	#Velocity
	lw $t2, snakeUp
	beq $a0, $t2, setVelocityUp
	
	lw $t2, snakeDown
	beq $a0, $t2, setVelocityDown
	
	lw $t2, snakeLeft
	beq $a0, $t2, setVelocityLeft

	lw $t2, snakeRight
	beq $a0, $t2, setVelocityRight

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

	li $t2, 0x00ff0000
	bne $t2, $t4, headNotFood
	
	jal newFood
	jal drawFood
	jal increment_score
	j exitUpdateSnake
	
headNotFood:

	li $t2, 0x00000000		#load gray square
	beq $t2, $t4, validHeadSquare	#if head location is background branch away
	
	li $t2, 1
	sw $t2, termination
	j exitUpdateSnake
	
validHeadSquare:

	#removes tail
	lw $t0, tail
	la $t1, frameBuffer
	add $t2, $t0, $t1
	li $t3, 0x00000000
	lw $t4, 0($t2)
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
	
	
newFood:
	addiu $sp, $sp, -24
	sw $fp, 0($sp)
	sw $ra, 4($sp)
	addiu $fp, $sp, 20
	
redoRandom:
	li $v0, 42
	li $a0, 0
	li $a1, 62		#food spawns between x = 0 - 62 
	syscall
	addi $t1, $a0, 1
	
	li $v0, 42
	li $a0, 0
	li $a1, 30		#food spawns beteen y = 1 -  30
	syscall
	addi $t2, $a0, 1
	
	lw $t3, xConversion
	mult $t2, $t3
	mflo $t4
	add $t4, $t4, $t1
	lw $t3, yConversion
	mult $t3, $t4
	mflo $t4
	
	la $t0, frameBuffer
	add $t0, $t4, $t0
	lw $t5, 0($t0)
	
	li $t6, 0x00000000
	beq $t5, $t6, goodFood
	j redoRandom
	
goodFood:
	sw $t1, foodX
	sw $t2, foodY
	
	lw $ra, 4($sp)
	lw $fp, 0($sp)
	addiu $sp, $sp, 24
	jr $ra
	
