within TransHeat.WillBeRemoved.Media_RS;
model test_N2_Zeolite13X_Dantas_Gas
  "Test model for working pair N2 / Zeolite 13X published by Dantas (2011)"
  extends partialTester_gas(
    redeclare final model WorkingPair = N2_Zeolite13X_Dantas_Gas,
    workingPair(calculate_caloric_properties=true, type_isotherm=Internals.Types.Isotherm.Inverse),
    sim(redeclare Media.TILMediaDefinition.Gas.TILMedia_N2 gasType1));

  annotation (experiment(StopTime=0.5));
end test_N2_Zeolite13X_Dantas_Gas;
