PROGRAM ProgramSwitchDemo
  VAR
    mode_code AT %MW0 : UINT := 1;
    tank_level AT %MW1 : UINT := 10;
    high_level_alarm AT %MW2 : UINT := 0;
  END_VAR

  IF mode_code >= 3 THEN
    mode_code := 1;
  ELSE
    mode_code := mode_code + 1;
  END_IF;

  IF tank_level >= 90 THEN
    tank_level := 10;
  ELSE
    tank_level := tank_level + 10;
  END_IF;

  IF tank_level >= 70 THEN
    high_level_alarm := 1;
  ELSE
    high_level_alarm := 0;
  END_IF;
END_PROGRAM


CONFIGURATION Config0

  RESOURCE Res0 ON PLC
    TASK Main(INTERVAL := T#1s, PRIORITY := 0);
    PROGRAM Inst0 WITH Main : ProgramSwitchDemo;
  END_RESOURCE
END_CONFIGURATION
