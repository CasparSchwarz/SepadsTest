within TransHeat.Media.WorkingPair.SingleComponent.Tester;
model Test_H2O_AQSOAZ02_Goldsworthy_SorpLib
  "Test model for working pair H2O / AQSOA Z02 published by Goldsworthy (2014)"
  extends BaseClasses_UC.partialTester(
    redeclare final model WorkingPair =
        SingleComponent.H2O_AQSOAZ02_Goldsworthy,
    workingPair(
      use_pInitial=false,
      use_stateLimiter=true,
      calculate_caloric_properties=true,
      type_isotherm=Internals.Types.Isotherm.Classical,
      use_state_pT=false,
      type_AdsorptionEnthalpy=Internals.Types.AdsorptionEnthalpy.Bonding));

  //
  // Definition of models
  //
  SorpLib.Media.AdsorbentAdsorbate.AQSOAZ02WaterGoldsworthy workingPair_SorpLib(
    final x=x,
    final T=T,
    abortion=SorpLib.Internals.Types.Abortion.Off,
    characteristicCurve=SorpLib.Internals.Types.CharacteristicCurve.Classical)
    "Working pair as modelld with SorpLib library"
    annotation (Placement(transformation(extent={{-10,-70},{10,-50}})));

  //
  // Definition of variables
  //
  Real diff_p = workingPair.p_adsorpt - workingPair_SorpLib.p
    "Difference of calculated equilibrium pressure";
  Real diff_h_adsorpt = workingPair.h_adsorpt - workingPair_SorpLib.h_ads
    "Difference of calculated specific enthalpy of adsorpt";
  Real diff_u_adsorpt = workingPair.u_adsorpt - workingPair_SorpLib.u_ads
    "Difference of calculated specific internal energy of adsorpt";
  Real diff_dudT_adsorpt = workingPair.dudT_x - workingPair_SorpLib.dudT_x
    "Difference of calculated derivative of specific internal energy with
    respect to temperature of adsorpt";

  annotation (experiment(StopTime=20));
end Test_H2O_AQSOAZ02_Goldsworthy_SorpLib;
