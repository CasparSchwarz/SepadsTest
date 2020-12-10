within TransHeat.Media.WorkingPair.SingleComponent;
package Tester "Package containing test models"
  extends Internals.ClassTypes.ApplicationPackage;


  model Test_H2O_Silicagel123_Schawe
    "Test model for working pair H2O / Silicagel 123, published by Schawe (1999)"
    extends BaseClasses_UC.partialTester(
                          redeclare final model WorkingPair =
          SingleComponent.H2O_Silicagel123_Schawe, workingPair(
      use_pInitial=false,
        use_stateLimiter=true,
        type_isotherm=TransHeat.Internals.Types.Isotherm.Inverse,
      type_AdsorptionEnthalpy=Internals.Types.AdsorptionEnthalpy.ClausiusClapeyron,
        use_state_pT=false,
        calculate_caloric_properties=true));

    annotation (experiment(StartTime=2, StopTime=20));
  end Test_H2O_Silicagel123_Schawe;
end Tester;
