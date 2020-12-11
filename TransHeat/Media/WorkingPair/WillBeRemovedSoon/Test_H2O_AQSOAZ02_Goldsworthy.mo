within TransHeat.Media.WorkingPair.WillBeRemovedSoon;
model Test_H2O_AQSOAZ02_Goldsworthy
  "Test model for working pair H2O / AQSOA Z02 published by Goldsworthy (2014)"
  extends WillBeRemovedSoon.partialTester(redeclare final model WorkingPair =
        WillBeRemovedSoon.H2O_AQSOAZ02_Goldsworthy, workingPair(
      use_pInitial=false,
      use_stateLimiter=true,
      type_isotherm=Internals.Types.Isotherm.Inverse,
      type_AdsorptionEnthalpy=TransHeat.Internals.Types.AdsorptionEnthalpy.ClausiusClapeyron,

      use_state_pT=false,
      calculate_caloric_properties=true,
      dT=0.1,
      A_min=Modelica.Constants.small,
      W_max=(workingPair.c[1]/Modelica.Constants.pi*(Modelica.Math.atan(
          Modelica.Constants.small - workingPair.c[2]/workingPair.c[3]) +
          Modelica.Constants.pi/2) + workingPair.c[4])));

  annotation (experiment(StopTime=20));
end Test_H2O_AQSOAZ02_Goldsworthy;
