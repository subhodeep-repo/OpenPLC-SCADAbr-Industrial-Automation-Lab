
PROGRAM Demo

VAR
    Test_Coil AT %QX0.0 : BOOL := FALSE;
    Test_Value AT %MW0 : INT := 123;
END_VAR

Test_Coil := NOT Test_Coil;
Test_Value := 123;

END_PROGRAM


CONFIGURATION Config0

    RESOURCE Res0 ON PLC
        TASK Main(INTERVAL := T#50ms, PRIORITY := 0);
        PROGRAM Inst0 WITH Main : Demo;
    END_RESOURCE

END_CONFIGURATION
