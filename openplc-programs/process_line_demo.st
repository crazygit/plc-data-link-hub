PROGRAM ProcessLineDemo
  VAR
    temperature AT %MW0 : UINT := 20;
    pressure AT %MW1 : UINT := 140;
    motor_running AT %MW2 : UINT := 1;
  END_VAR

  IF temperature >= 80 THEN
    temperature := 20;
  ELSE
    temperature := temperature + 1;
  END_IF;

  pressure := temperature * 2 + 100;

  IF temperature >= 65 THEN
    motor_running := 0;
  ELSE
    motor_running := 1;
  END_IF;
END_PROGRAM


CONFIGURATION Config0

  RESOURCE Res0 ON PLC
    TASK Main(INTERVAL := T#1s, PRIORITY := 0);
    PROGRAM Inst0 WITH Main : ProcessLineDemo;
  END_RESOURCE
END_CONFIGURATION
