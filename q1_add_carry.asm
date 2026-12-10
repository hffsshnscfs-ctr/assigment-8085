Name: ABDULLAH EHAB MAHMOUD
 Student ID: 2025003758
 Section: Lab S6
 Question: Q1 8-Bit Addition with Carry

        ORG 2000H
        LXI H, 2500H     ; Load memory address 2500H into HL
        MOV A, M         ; Move first number from (2500H) to Accumulator
        INX H            ; Increment HL to point to 2501H
        ADD M            ; Add second number from (2501H) to Accumulator

        ; Store the 8-bit sum at 2502H
        LXI H, 2502H
        MOV M, A

        ; Check for Carry
        MVI A, 00H       ; Clear Accumulator
        JNC NO_CARRY     ; Jump if no carry
        MVI A, 01H       ; If carry occurred, set A to 01H

NO_CARRY:
        LXI H, 2503H
        MOV M, A         ; Store carry status (00H or 01H) at 2503H
        HLT