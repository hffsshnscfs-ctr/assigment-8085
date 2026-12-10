Name: ABDULLAH EHAB MAHMOUD
Student ID: 2025003758
Section: Lab S6
Question: Q2 1's and 2's Complement

        ORG 2000H
        LXI H, 2500H     ; Load memory address 2500H into HL
        MOV A, M         ; Move input number to Accumulator

        ; Calculate 1's Complement
        CMA              ; Complement Accumulator

        ; Store 1's Complement at 2501H
        LXI H, 2501H
        MOV M, A         

        ; Calculate 2's Complement (1's complement + 1)
        ADI 01H          ; Add 1 to Accumulator

        ; Store 2's Complement at 2502H
        LXI H, 2502H
        MOV M, A         

        HLT