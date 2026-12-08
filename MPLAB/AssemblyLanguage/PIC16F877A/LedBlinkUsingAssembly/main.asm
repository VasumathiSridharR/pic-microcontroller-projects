        LIST    P=16F877A
        #include <P16F877A.INC>

; Configuration bits
        __CONFIG _XT_OSC & _WDT_OFF & _PWRTE_ON & _LVP_OFF & _BODEN_ON & _CP_OFF

; Variable declaration
        CBLOCK  0x20
            OUTER_COUNT
            MIDDLE_COUNT
            INNER_COUNT
        ENDC

; Reset vector
        ORG     0x0000
        GOTO    INITIALIZE

; Initialize PIC
INITIALIZE:
        BANKSEL TRISB
        BCF     TRISB,0       ; RB0 as output

        BANKSEL PORTB
        BCF     PORTB,0       ; LED initially OFF

; Main program
MAIN:

LED_ON:
        BSF     PORTB,0       ; LED ON
        CALL    DELAY_500MS

LED_OFF:
        BCF     PORTB,0       ; LED OFF
        CALL    DELAY_500MS

        GOTO    MAIN

; Approximately 500 ms delay
DELAY_500MS:
        MOVLW   D'3'
        MOVWF   OUTER_COUNT

OUTER_LOOP:
        MOVLW   D'250'
        MOVWF   MIDDLE_COUNT

MIDDLE_LOOP:
        MOVLW   D'220'
        MOVWF   INNER_COUNT

INNER_LOOP:
        DECFSZ  INNER_COUNT,F
        GOTO    INNER_LOOP

        DECFSZ  MIDDLE_COUNT,F
        GOTO    MIDDLE_LOOP

        DECFSZ  OUTER_COUNT,F
        GOTO    OUTER_LOOP

        RETURN

        END