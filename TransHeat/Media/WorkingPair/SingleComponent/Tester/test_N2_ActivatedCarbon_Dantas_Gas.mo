within TransHeat.Media.WorkingPair.SingleComponent.Tester;
model test_N2_ActivatedCarbon_Dantas_Gas
  "Test model for working pair N2 / Activated Carbon published by Dantas (2011)"
  extends BaseClasses.partialTester_gas(
                            redeclare final model WorkingPair =
        N2_ActivatedCarbon_Dantas_Gas, workingPair(calculate_caloric_properties=true,
        type_isotherm=Internals.Types.Isotherm.Inverse),
    sim(redeclare TILMediaDefinitions.Gases.TILMedia_N2 gasType1));

  annotation (experiment(StopTime=10));
end test_N2_ActivatedCarbon_Dantas_Gas;
