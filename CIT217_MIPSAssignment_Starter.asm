# ============================================================
# CIT-217 - First MIPS Program
# Student Starter File
#
# Goal:
#   Practice using the .data and .text sections, strings,
#   registers, and basic MARS syscalls for input and output.
#
# Program Requirements:
#   1. Display a welcome message.
#   2. Ask the user to enter their name.
#   3. Read the name as a string.
#   4. Ask the user to enter a favorite number.
#   5. Read the number as an integer.
#   6. Display the user's name and favorite number.
#
# Complete the TODO sections below.
# ============================================================

.data

welcome:        .asciiz "Welcome to my first MIPS program!\n\n"
namePrompt:     .asciiz "Enter your name: "
numberPrompt:   .asciiz "Enter your favorite number: "
helloMessage:   .asciiz "\nHello, "
numberMessage:  .asciiz "Your favorite number is: "
newline:        .asciiz "\n"

# Space reserved for the name entered by the user.
# 64 bytes allows room for a reasonably short name.
nameBuffer:     .space 64


.text
.globl main

main:

    # --------------------------------------------------------
    # TODO 1: Print the welcome message.
    #
    # Hint:
    #   syscall 4 prints a string.
    #   $v0 = syscall number
    #   $a0 = address of the string
    # --------------------------------------------------------

	li $v0, 4
	la $a0, welcome
	syscall


    # --------------------------------------------------------
    # TODO 2: Print the prompt asking for the user's name.
    # --------------------------------------------------------

	li $v0, 4
	la $a0, namePrompt
	syscall

    # --------------------------------------------------------
    # TODO 3: Read the user's name into nameBuffer.
    #
    # Hint:
    #   syscall 8 reads a string.
    #   $a0 = address of the buffer
    #   $a1 = maximum number of characters to read
    # --------------------------------------------------------

	li $v0, 8
	la $a0, nameBuffer
	li $a1, 64
	syscall

    # --------------------------------------------------------
    # TODO 4: Print the prompt asking for a favorite number.
    # --------------------------------------------------------

	li $v0, 4
	la $a0, numberPrompt
	syscall

    # --------------------------------------------------------
    # TODO 5: Read an integer from the keyboard.
    #
    # Hint:
    #   syscall 5 reads an integer.
    #   The integer is returned in $v0.
    #
    # IMPORTANT:
    #   You will need to save the integer before using $v0
    #   for another syscall.
    #
    # Hint:
    #   move $t0, $v0
    # --------------------------------------------------------

	li $v0, 5
	syscall
	move $t0, $v0
	# the hint was useful thank you

    # --------------------------------------------------------
    # TODO 6: Print "\nHello, "
    # --------------------------------------------------------
	
	li $v0, 4
	la $a0, helloMessage
	syscall

    # --------------------------------------------------------
    # TODO 7: Print the user's name from nameBuffer.
    # --------------------------------------------------------

	li $v0, 4
	la $a0, nameBuffer
	syscall

    # --------------------------------------------------------
    # TODO 8: Print "Your favorite number is: "
    # --------------------------------------------------------

	li $v0, 4
	la $a0, numberMessage
	syscall

    # --------------------------------------------------------
    # TODO 9: Print the favorite number.
    #
    # Hint:
    #   syscall 1 prints an integer.
    #   Place the integer in $a0 before calling syscall.
    # --------------------------------------------------------

	li $v0, 1
	move $a0, $t0
	syscall

    # --------------------------------------------------------
    # OPTIONAL: Print a final newline for clean output.
    # --------------------------------------------------------

	li $v0, 4
	la $a0, newline
	syscall

    # --------------------------------------------------------
    # Exit the program.
    #
    # syscall 10 ends the program.
    # This section is completed for you.
    # --------------------------------------------------------
    li $v0, 10
    syscall
