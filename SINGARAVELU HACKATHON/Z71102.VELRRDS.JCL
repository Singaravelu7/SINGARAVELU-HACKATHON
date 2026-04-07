//RRDSRUNA JOB (ACCT),'RRDS',CLASS=A,MSGCLASS=X,NOTIFY=&SYSUID          00010000
//***DELETE RRDS*************                                           00020000
//STEP1      EXEC PGM=IDCAMS                                            00030000
//SYSPRINT   DD SYSOUT=*                                                00040000
//SYSOUT     DD SYSOUT=*                                                00050001
//SYSIN DD *                                                            00060000
    DELETE Z71102.VEL.RRDS CLUSTER                                      00070000
/*                                                                      00080000
//***DEFINE RRDS*************                                           00090000
//STEP2      EXEC PGM=IDCAMS                                            00100000
//SYSPRINT   DD SYSOUT=*                                                00110000
//SYSOUT     DD SYSOUT=*                                                00120001
//SYSIN DD *                                                            00130000
    DEFINE CLUSTER (NAME(Z71102.VEL.RRDS) -                             00140000
    NUMBERED -                                                          00150000
    RECSZ(34,34) -                                                      00160000
    TRACKS(1,1) -                                                       00170000
    CISZ(4096) -                                                        00180000
    FREESPACE(3 3)) -                                                   00190001
    DATA (NAME(Z71102.VEL.RRDS.DATA))                                   00200000
/*                                                                      00210000
//*****LOAD RRDS*********                                               00220000
//STEP3      EXEC PGM=IDCAMS                                            00230000
//SYSPRINT   DD SYSOUT=*                                                00240000
//SYSOUT     DD SYSOUT=*                                                00250000
//IN         DD DSN=Z71102.VEL.INPUT,DISP=SHR                           00260001
//OUT        DD DSN=Z71102.VEL.RRDS,DISP=SHR                            00270000
//SYSIN DD *                                                            00280000
    REPRO INFILE(IN) -                                                  00290000
    OUTFILE(OUT)                                                        00300000
/*                                                                      00310000
