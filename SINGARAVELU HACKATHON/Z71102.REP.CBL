         IDENTIFICATION DIVISION.
       PROGRAM-ID. REP.

       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT INPUTFILE ASSIGN TO 'OUT'
               ORGANIZATION IS SEQUENTIAL.

           SELECT REPORTFILE ASSIGN TO 'REPORT'
            ORGANIZATION IS SEQUENTIAL.

       DATA DIVISION.

       FILE SECTION.

       FD  INPUTFILE.
       01  IN-REC.
           05 IN-ID       PIC X(05).
           05 IN-NAME     PIC X(20).
           05 IN-BAL      PIC 9(07)V99.
           05 IN-INT      PIC 9(07)V99.

       FD  REPORTFILE.
       01  REP-REC        PIC X(80).

       WORKING-STORAGE SECTION.
       01  WS-EOF         PIC X VALUE 'N'.
       01  WS-PAGE        PIC 9(03) VALUE 1.
       01  WS-BAL-DISP    PIC Z(7).99.
       01  WS-INT-DISP    PIC Z(7).99.

       PROCEDURE DIVISION.

       MAIN-PARA.
           OPEN INPUT INPUTFILE
                OUTPUT REPORTFILE

           PERFORM WRITE-HEADER

           PERFORM UNTIL WS-EOF = 'Y'
               READ INPUTFILE
                   AT END
                       MOVE 'Y' TO WS-EOF
                   NOT AT END
                       PERFORM WRITE-DETAIL
               END-READ
           END-PERFORM

           PERFORM WRITE-FOOTER

           CLOSE INPUTFILE
                 REPORTFILE

           STOP RUN.

       WRITE-HEADER.
           MOVE SPACES TO REP-REC
           STRING "BANK INTEREST REPORT"
               DELIMITED BY SIZE
               INTO REP-REC
           END-STRING
           WRITE REP-REC

           MOVE "----------------------------------------"
               TO REP-REC
           WRITE REP-REC

           MOVE "ID    NAME               BALANCE    INTEREST"
               TO REP-REC
           WRITE REP-REC

           MOVE "----------------------------------------"
               TO REP-REC
           WRITE REP-REC.

       WRITE-DETAIL.
           MOVE SPACES TO REP-REC
           MOVE IN-BAL TO WS-BAL-DISP
           MOVE IN-INT TO WS-INT-DISP

           STRING IN-ID DELIMITED BY SIZE
                  " "   DELIMITED BY SIZE
                  IN-NAME DELIMITED BY SIZE
                  " "   DELIMITED BY SIZE
                  WS-BAL-DISP DELIMITED BY SIZE
                  " "   DELIMITED BY SIZE
                  WS-INT-DISP DELIMITED BY SIZE
                  " "   DELIMITED BY SIZE
           INTO REP-REC
           END-STRING

           WRITE REP-REC.

       WRITE-FOOTER.
           MOVE SPACES
               TO REP-REC

           STRING "PAGE: " DELIMITED BY SIZE
                 WS-PAGE DELIMITED BY SIZE
               INTO REP-REC
           END-STRING
           WRITE REP-REC.
