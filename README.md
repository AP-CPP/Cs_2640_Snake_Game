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

Concepts were learned from these videos alongside the lectures in class

https://www.youtube.com/watch?v=k0vSvJB8k3I&list=PLbocrCqD3FS60CqO9L9_VZO3P7QlMIR7v&index=16 

https://www.youtube.com/watch?v=A34tNyoWL2w 

https://www.youtube.com/watch?v=Wyx5wUXG-i0

https://cim.mcgill.ca/~langer/273/20-slides.pdf

https://asm-editor.specy.app/learn/courses/mips/talking-to-the-outside-world/the-bitmap-display-and-the-keyboard

Photo guide
<img width="1849" height="1135" alt="Step_1" src="https://github.com/user-attachments/assets/7ee0ea38-cc5e-4daa-997b-f0394a924127" />
<img width="1849" height="1135" alt="Step_2" src="https://github.com/user-attachments/assets/1dd287ae-1202-4202-b280-80d7d2fd604b" />
<img width="1849" height="1135" alt="Step_3" src="https://github.com/user-attachments/assets/3ea912b4-dd89-4d7e-a3df-7dacbeaf6b19" />
<img width="1849" height="1135" alt="Step_4" src="https://github.com/user-attachments/assets/96c876ca-e83c-4d61-8a6b-c2ec14a7ba86" />
<img width="1849" height="1135" alt="Step-5" src="https://github.com/user-attachments/assets/fe4bd178-92cf-457b-a986-2a695f965ea7" />


https://github.com/user-attachments/assets/2ccabe22-f897-407e-8661-eb5aeca9d742

