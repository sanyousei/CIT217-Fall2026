# ================================================================
# CIT-217 | Homework 5: MIPS Control Flow Programming Challenge
# Choose ONE: Number Analyzer / Student Grade Tracker / ATM
#
# Student name: Cody
# Selected project: Option 2 — Student Grade Tracker
#
# INSTRUCTIONS:
# 1. Keep the .data and .text sections and main label.
# 2. Replace the small DEMO below with YOUR selected project's logic.
# 3. You must implement decisions (branches) and at least one loop.
# 4. Use comments to explain register roles and control flow.
# 5. Test at least four meaningful inputs/paths.
# 6. Save using a descriptive filename for your GitHub portfolio.
# ================================================================

.data
welcomeMsg:     .asciiz "CIT-217 Homework 5 - Control Flow\n"
newline:        .asciiz "\n"

# Data labels required for the Student Grade Tracker option
prompt_count:   .asciiz "How many grades (1-10)? "
prompt_grade:   .asciiz "Grade "
prompt_colon:   .asciiz " (0-100): "
msg_avg:        .asciiz "Average (whole number): "
msg_letter:     .asciiz "Letter grade: "

# Letter grade strings
grade_A:        .asciiz "A\n"
grade_B:        .asciiz "B\n"
grade_C:        .asciiz "C\n"
grade_D:        .asciiz "D\n"
grade_F:        .asciiz "F\n"

.text
.globl main
main:
    # Display welcome message (syscall 4 = print string).
    li   $v0, 4
    la   $a0, welcomeMsg
    syscall

# ------------------------------------------------------------------------------
# Register Map for Core Logic:
#   $s0 = total number of grades to enter (1-10)
#   $s1 = current grade counter (loop index, 1 to $s0)
#   $s2 = grade accumulator (running sum of valid grades)
#   $s3 = average grade (truncated integer)
#   $t0 = temporary storage for inputs and comparisons
# ------------------------------------------------------------------------------

get_grade_count:
    # Prompt for number of grades
    li   $v0, 4
    la   $a0, prompt_count
    syscall

    # Read integer input
    li   $v0, 5
    syscall
    move $s0, $v0           # Save grade count in $s0

    # Validate count >= 1
    li   $t0, 1
    blt  $s0, $t0, get_grade_count

    # Validate count <= 10
    li   $t0, 10
    bgt  $s0, $t0, get_grade_count

    # Initialize counter and accumulator
    li   $s1, 1             # Counter starts at 1
    li   $s2, 0             # Running total starts at 0

# ------------------------------------------------------------------------------
# Counter-Controlled Loop for Grade Collection
# ------------------------------------------------------------------------------
grade_loop:
    # Check if we have collected all required grades ($s1 > $s0)
    bgt  $s1, $s0, calculate_average

    # Print "Grade "
    li   $v0, 4
    la   $a0, prompt_grade
    syscall

    # Print the current grade index number
    li   $v0, 1
    move $a0, $s1
    syscall

    # Print " (0-100): "
    li   $v0, 4
    la   $a0, prompt_colon
    syscall

    # Read the integer grade
    li   $v0, 5
    syscall
    move $t0, $v0           # Temporary store grade in $t0

    # Validate grade >= 0
    blt  $t0, $zero, grade_loop

    # Validate grade <= 100
    li   $t1, 100
    bgt  $t0, $t1, grade_loop

    # Grade is valid: add to accumulator and increment counter
    add  $s2, $s2, $t0      # sum = sum + grade
    addi $s1, $s1, 1        # index++
    j    grade_loop

# ------------------------------------------------------------------------------
# Computation Section
# ------------------------------------------------------------------------------
calculate_average:
    # Divide total sum ($s2) by count ($s0)
    div  $s2, $s0
    mflo $s3                # $s3 = truncated average integer

    # Print average message
    li   $v0, 4
    la   $a0, msg_avg
    syscall

    # Print calculated average integer
    li   $v0, 1
    move $a0, $s3
    syscall

    # Print newline
    li   $v0, 4
    la   $a0, newline
    syscall

    # Print letter grade label
    li   $v0, 4
    la   $a0, msg_letter
    syscall

# ------------------------------------------------------------------------------
# Multi-way Decision Structure for Letter Grade
# ------------------------------------------------------------------------------
check_A:
    li   $t0, 90
    blt  $s3, $t0, check_B
    la   $a0, grade_A
    j    print_letter

check_B:
    li   $t0, 80
    blt  $s3, $t0, check_C
    la   $a0, grade_B
    j    print_letter

check_C:
    li   $t0, 70
    blt  $s3, $t0, check_D
    la   $a0, grade_C
    j    print_letter

check_D:
    li   $t0, 60
    blt  $s3, $t0, check_F
    la   $a0, grade_D
    j    print_letter

check_F:
    la   $a0, grade_F

print_letter:
    # Print the selected letter grade string
    li   $v0, 4
    syscall

# ------------------------------------------------------------------------------
# Exit Path
# ------------------------------------------------------------------------------
exit_program:
    li   $v0, 10         # syscall 10 = terminate program
    syscall
