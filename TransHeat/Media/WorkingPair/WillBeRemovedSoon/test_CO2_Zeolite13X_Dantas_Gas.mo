within TransHeat.Media.WorkingPair.WillBeRemovedSoon;
model test_CO2_Zeolite13X_Dantas_Gas
  "Test model for working pair CO2 / Zeolite 13X published by Dantas (2011)"
  extends WillBeRemovedSoon.partialTester_gas(
    redeclare final model WorkingPair =
        WillBeRemovedSoon.CO2_Zeolite13X_Dantas_Gas,
    workingPair(
      calculate_caloric_properties=true,
      type_isotherm=Internals.Types.Isotherm.Inverse,
      gasType=sim.gasType1),
    sim(redeclare TILMediaDefinition.Gas.TILMedia_CO2 gasType1));

  annotation (experiment(StopTime=10));
end test_CO2_Zeolite13X_Dantas_Gas;
