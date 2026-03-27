PROGRAM AutoTemperature
  VAR
    temperature AT %MW0 : UINT := 20;
  END_VAR

  IF temperature >= 80 THEN
    temperature := 20;
  ELSE
    temperature := temperature + 1;
  END_IF;
END_PROGRAM


CONFIGURATION Config0

  RESOURCE Res0 ON PLC
    TASK Main(INTERVAL := T#1s, PRIORITY := 0);
    PROGRAM Inst0 WITH Main : AutoTemperature;
  END_RESOURCE
END_CONFIGURATION
