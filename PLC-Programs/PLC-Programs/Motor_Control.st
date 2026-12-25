
PROGRAM Motor_Control

VAR
    Start_PB AT %QX0.1 : BOOL := FALSE;
    Stop_PB AT %QX0.2 : BOOL := FALSE;
    Motor_Output AT %QX0.0 : BOOL := FALSE;
END_VAR

IF Stop_PB THEN
    Motor_Output := FALSE;
ELSE
    IF Start_PB THEN
        Motor_Output := TRUE;
    END_IF;
END_IF;

END_PROGRAM


CONFIGURATION Config0

    RESOURCE Res0 ON PLC
        TASK Main(INTERVAL := T#50ms, PRIORITY := 0);
        PROGRAM Inst0 WITH Main : Motor_Control;
    END_RESOURCE

END_CONFIGURATION
