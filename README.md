# CIT217 Computer Organization
# Fall 2026
# This repository contains my work for CIT-217


# Student Grade Tracker
# A console-based MIPS assembly program for the MARS simulator that collects 1–10 numerical grades (0–100) with input validation,
# computes the truncated whole-number average using integer division, and assigns a corresponding letter grade (A–F) via conditional branching.


# Basic I/O - Greeting Program
# My first MIPS assembly program demonstrating data memory allocation, register management, and MARS system calls (syscall)
# to read a user's name and favorite number and output a preformatted greeting.

# Through this class I learned many things, but a notable thing would be the register lifecycle and state management in MIPS.
# Since MIPS relies on a small set of general purpose registers and uses $v0 and $a0 for syscalls, I had to preserve values across operations before
# any subsequent syscalls overwrote them.

# In the future I would like to explore storing entered grades, for example, in a .data array using memory offsets to calculate extra stats,
# like the highest/lowest scores, standard deviation, etc.
