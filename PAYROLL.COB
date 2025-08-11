       IDENTIFICATION DIVISION.
       PROGRAM-ID. PAYROLL-CALCULATOR.
       AUTHOR. DESENVOLVEDOR.
       DATE-WRITTEN. 2025-01-08.
       
       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT EMPLOYEE-FILE ASSIGN TO "EMPLOYEES.DAT"
               ORGANIZATION IS LINE SEQUENTIAL.
           SELECT PAYROLL-REPORT ASSIGN TO "PAYROLL.RPT"
               ORGANIZATION IS LINE SEQUENTIAL.
       
       DATA DIVISION.
       FILE SECTION.
       FD EMPLOYEE-FILE.
       01 EMPLOYEE-RECORD.
           05 EMP-ID           PIC 9(5).
           05 EMP-NAME         PIC X(30).
           05 EMP-HOURS        PIC 9(3)V99.
           05 EMP-RATE         PIC 9(3)V99.
           05 EMP-DEPARTMENT   PIC X(20).
       
       FD PAYROLL-REPORT.
       01 REPORT-LINE          PIC X(80).
       
       WORKING-STORAGE SECTION.
       01 WS-EOF               PIC X VALUE 'N'.
       01 WS-GROSS-PAY         PIC 9(6)V99.
       01 WS-TAX               PIC 9(6)V99.
       01 WS-NET-PAY           PIC 9(6)V99.
       01 WS-TOTAL-GROSS       PIC 9(8)V99 VALUE ZERO.
       01 WS-TOTAL-TAX         PIC 9(8)V99 VALUE ZERO.
       01 WS-TOTAL-NET         PIC 9(8)V99 VALUE ZERO.
       01 WS-EMPLOYEE-COUNT    PIC 9(4) VALUE ZERO.
       
       01 WS-HEADER-LINE.
           05 FILLER           PIC X(5) VALUE "ID".
           05 FILLER           PIC X(5) VALUE SPACES.
           05 FILLER           PIC X(20) VALUE "NOME".
           05 FILLER           PIC X(10) VALUE "HORAS".
           05 FILLER           PIC X(10) VALUE "TAXA/H".
           05 FILLER           PIC X(10) VALUE "BRUTO".
           05 FILLER           PIC X(10) VALUE "IMPOSTO".
           05 FILLER           PIC X(10) VALUE "LIQUIDO".
       
       01 WS-DETAIL-LINE.
           05 DET-ID           PIC 9(5).
           05 FILLER           PIC X(5) VALUE SPACES.
           05 DET-NAME         PIC X(20).
           05 DET-HOURS        PIC ZZ9.99.
           05 FILLER           PIC X(4) VALUE SPACES.
           05 DET-RATE         PIC ZZ9.99.
           05 FILLER           PIC X(4) VALUE SPACES.
           05 DET-GROSS        PIC ZZZ9.99.
           05 FILLER           PIC X(3) VALUE SPACES.
           05 DET-TAX          PIC ZZZ9.99.
           05 FILLER           PIC X(3) VALUE SPACES.
           05 DET-NET          PIC ZZZ9.99.
       
       01 WS-TOTAL-LINE.
           05 FILLER           PIC X(30) VALUE "TOTAL GERAL:".
           05 FILLER           PIC X(20) VALUE SPACES.
           05 TOT-GROSS        PIC ZZZZ9.99.
           05 FILLER           PIC X(3) VALUE SPACES.
           05 TOT-TAX          PIC ZZZZ9.99.
           05 FILLER           PIC X(3) VALUE SPACES.
           05 TOT-NET          PIC ZZZZ9.99.
       
       PROCEDURE DIVISION.
       MAIN-PROCEDURE.
           PERFORM INITIALIZE-PROGRAM
           PERFORM PROCESS-EMPLOYEES UNTIL WS-EOF = 'Y'
           PERFORM FINALIZE-PROGRAM
           STOP RUN.
       
       INITIALIZE-PROGRAM.
           OPEN INPUT EMPLOYEE-FILE
           OPEN OUTPUT PAYROLL-REPORT
           MOVE WS-HEADER-LINE TO REPORT-LINE
           WRITE REPORT-LINE
           MOVE SPACES TO REPORT-LINE
           WRITE REPORT-LINE.
       
       PROCESS-EMPLOYEES.
           READ EMPLOYEE-FILE
               AT END MOVE 'Y' TO WS-EOF
               NOT AT END PERFORM CALCULATE-PAY
           END-READ.
       
       CALCULATE-PAY.
           COMPUTE WS-GROSS-PAY = EMP-HOURS * EMP-RATE
           
           IF WS-GROSS-PAY > 1000
               COMPUTE WS-TAX = WS-GROSS-PAY * 0.15
           ELSE
               IF WS-GROSS-PAY > 500
                   COMPUTE WS-TAX = WS-GROSS-PAY * 0.10
               ELSE
                   COMPUTE WS-TAX = WS-GROSS-PAY * 0.05
               END-IF
           END-IF
           
           COMPUTE WS-NET-PAY = WS-GROSS-PAY - WS-TAX
           
           ADD WS-GROSS-PAY TO WS-TOTAL-GROSS
           ADD WS-TAX TO WS-TOTAL-TAX
           ADD WS-NET-PAY TO WS-TOTAL-NET
           ADD 1 TO WS-EMPLOYEE-COUNT
           
           MOVE EMP-ID TO DET-ID
           MOVE EMP-NAME TO DET-NAME
           MOVE EMP-HOURS TO DET-HOURS
           MOVE EMP-RATE TO DET-RATE
           MOVE WS-GROSS-PAY TO DET-GROSS
           MOVE WS-TAX TO DET-TAX
           MOVE WS-NET-PAY TO DET-NET
           
           MOVE WS-DETAIL-LINE TO REPORT-LINE
           WRITE REPORT-LINE.
       
       FINALIZE-PROGRAM.
           MOVE SPACES TO REPORT-LINE
           WRITE REPORT-LINE
           
           MOVE WS-TOTAL-GROSS TO TOT-GROSS
           MOVE WS-TOTAL-TAX TO TOT-TAX
           MOVE WS-TOTAL-NET TO TOT-NET
           
           MOVE WS-TOTAL-LINE TO REPORT-LINE
           WRITE REPORT-LINE
           
           CLOSE EMPLOYEE-FILE
           CLOSE PAYROLL-REPORT
           
           DISPLAY "PROCESSAMENTO CONCLUIDO"
           DISPLAY "FUNCIONARIOS PROCESSADOS: " WS-EMPLOYEE-COUNT
           DISPLAY "TOTAL BRUTO: " WS-TOTAL-GROSS
           DISPLAY "TOTAL IMPOSTOS: " WS-TOTAL-TAX
           DISPLAY "TOTAL LIQUIDO: " WS-TOTAL-NET.

