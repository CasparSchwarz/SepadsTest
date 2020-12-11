within TransHeat.Media.WorkingPair.WillBeRemovedSoon;
model test_H2O_Zeolite5A_Wang_Gas
  "Test model for working pair H2O / Zeolite 5A published by Wang (2009)"
  extends WillBeRemovedSoon.partialTester_gas(
    redeclare final model WorkingPair =
        WillBeRemovedSoon.H2O_Zeolite5A_Wang_Gas,
    workingPair(type_isotherm=Internals.Types.Isotherm.Inverse),
    sim(redeclare TILMediaDefinition.Gas.TILMedia_H2O gasType1));

  annotation (experiment(StopTime=20));
end test_H2O_Zeolite5A_Wang_Gas;
