         IDENTIFICATION DIVISION.
       PROGRAM-ID. CALC.
       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT INPUT-FILE ASSIGN TO 'INP'
           ORGANIZATION IS SEQUENTIAL
           ACCESS MODE IS SEQUENTIAL
           FILE STATUS IS FS-CODE.
           SELECT OUTPUT-FILE ASSIGN TO 'OUT'
           ORGANIZATION IS SEQUENTIAL
           ACCESS MODE IS SEQUENTIAL
           FILE STATUS IS FS-CODE.
       DATA DIVISION.
       FILE SECTION.
       FD  INPUT-FILE.
       COPY CUSTCOPY.
       FD  OUTPUT-FILE.
       01  OUT-REC.
           05 OUT-ID       PIC X(5).
           05 OUT-NAME     PIC X(20).
           05 OUT-BAL      PIC 9(07)V99.
           05 OUT-INT      PIC 9(07)V99.

       WORKING-STORAGE SECTION.
       01  WS-EOF          PIC X VALUE 'N'.
       01  FS-CODE         PIC 9(2).
       01  WS-INTEREST     PIC 9(07)V99.

       PROCEDURE DIVISION.

       MAIN-PARA.
           OPEN INPUT INPUT-FILE
                OUTPUT OUTPUT-FILE
           IF FS-CODE = '00'
             PERFORM 200-PARA UNTIL WS-EOF = 'Y'
           ELSE
             DISPLAY 'CRITICAL FILE STATUS ERROR:' FS-CODE
           END-IF.
           CLOSE INPUT-FILE
                 OUTPUT-FILE
           STOP RUN.
         200-PARA.
               READ INPUT-FILE
                   AT END
                       MOVE 'Y' TO WS-EOF
                   NOT AT END
                       PERFORM CALC-PARA
               END-READ.
         CALC-PARA.
           COMPUTE WS-INTEREST = (BAL * 9) / 100
           MOVE CUST-ID TO OUT-ID
           MOVE CUST-NAME TO OUT-NAME
           MOVE BAL  TO OUT-BAL
           MOVE WS-INTEREST TO OUT-INT

           WRITE OUT-REC.
