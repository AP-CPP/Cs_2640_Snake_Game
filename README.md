Snake in MIPS Assembly

Goal of Our Program:

Creating a simple snake game by integrating a bitmap display (map) and MMIO keyboard input to allow the player to interact with the snake. The user will be able to control the snake, enabling it to eat food and grow while trying to avoid crashing into walls or its own body.

Setup
1. Install the MARS simulator alongside the Java JDK
2. Download all the files from our repository
3. Open the MARS IDE, only open up the mainMenu file, and click Assemble; however, ensure that all files in your directory are assembled
4. Open up the Tools menu in MARS and select Bitmap Display
5. In the Bitmap Display, set the unit width and height to 8
6. For the base address, set it to the heap (0x10040000)
7. Then, in the same Tools menu, select the Keyboard and Display MMIO Simulator and set the delay slider to 1
8. Ensure that both tools are connected to MIPS by clicking the Connect to MIPS button on the bottom left
9. Run only the mainMenu program

Gameplay
To play the game, type 1 in the I/O window and press Enter
To exit the game, type 2 in the I/O window and press Enter
Once the program has started running, shift over to the MMIO sim and click on the lower box to move the snake with W, A, S, and D
The goal of the game is to collect as many red blocks (food) as possible without running into the borders or colliding with yourself

Photo guide
