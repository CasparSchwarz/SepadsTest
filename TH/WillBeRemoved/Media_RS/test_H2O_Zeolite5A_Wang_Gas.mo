within TransHeat.WillBeRemoved.Media_RS;
model test_H2O_Zeolite5A_Wang_Gas
  "Test model for working pair H2O / Zeolite 5A published by Wang (2009)"
  extends partialTester_gas(
    redeclare final model WorkingPair = H2O_Zeolite5A_Wang_Gas,
    workingPair(type_isotherm=Internals.Types.Isotherm.Inverse),
    sim(redeclare Media.TILMediaDefinition.Gas.TILMedia_H2O gasType1));

  annotation (experiment(StopTime=20));
end test_H2O_Zeolite5A_Wang_Gas;
