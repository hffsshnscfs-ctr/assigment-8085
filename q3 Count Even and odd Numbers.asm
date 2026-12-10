Name: ABDULLAH EHAB MAHMOUD
Student ID: 2025003758
Section: Lab S6
Question: Q3 Count Even and Odd Numbers

        ORG 2000H
        LXI H, 2500H     ; Point to 2500H (holds array length N)
        MOV B, M         ; Store N in register B (loop counter)

        LXI H, 2600H     ; Initialize Even count storage at 2600H
        MVI M, 00H
        INX H            ; Initialize Odd count storage at 2601H
        MVI M, 00H

        LXI H, 2501H     ; Point to start of array elements

CHECK_LOOP:
        MOV A, M         ; Load array element into Accumulator
        ANI 01H          ; Mask all bits except the least significant bit (LSB)
        JNZ IS_ODD       ; If LSB == 1, it's an odd number

        ; Increment Even Count at 2600H
        PUSH H           ; Save current array pointer
        LXI H, 2600H
        INR M            ; Increment even counter
        POP H            ; Restore array pointer
        JMP NEXT_ELEM

IS_ODD:
        ; Increment Odd Count at 2601H
        PUSH H           ; Save current array pointer
        LXI H, 2601H
        INR M            ; Increment odd counter
        POP H            ; Restore array pointer

NEXT_ELEM:
        INX H            ; Move to next array element
        DCR B            ; Decrement loop counter B
        JNZ CHECK_LOOP   ; If B != 0, repeat loop

        HLT
