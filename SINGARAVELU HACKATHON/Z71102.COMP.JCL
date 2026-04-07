//COBCIMP JOB 'ACCT','COBOL COMPILER',CLASS=A,MSGCLASS=X,               00010034
//          TIME=(0,5),NOTIFY=&SYSUID                                   00020001
//***************INITIALIZE*************************                    00030001
// SET MEMBER=CALC                                                      00040036
// SET SOURCE=Z71102.VEL.SOURCE1                                        00050024
// SET LOAD=Z71102.VEL.LOADLIB                                          00060001
//COBSTEP      EXEC PROC=IGYWCL                                         00070028
//COBOL.SYSIN  DD DSN=&SOURCE(&MEMBER),DISP=SHR                         00072028
//LKED.SYSLMOD  DD DSN=&LOAD(&MEMBER),DISP=SHR                          00100001
