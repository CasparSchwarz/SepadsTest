within TransHeat.Media.WorkingPair.MultiComponent.TIL_VLE.Tester;
model test_H2O_EtOH_Silicagel_LambertEtAl_MultiSips
  "Test model for working pair H2O and EtOH / Silicagel, individually measured
   by Lambrecht et al. (1931), individually fitted by Postweiler (2020), 
   multi-component equilibrium calculated via IAST by Postweiler (2020), and 
   finally fitted by Engelpracht (2020)"
  extends BaseClasses.partialTester(
    redeclare final model WorkingPair =
      H2O_EtOH_Silicagel_LambertEtAl_MultiSips,
    workingPair(
      type_isotherm=
        TransHeat.Internals.Types.Isotherm.Inverse,
      calculate_caloric_properties=true,
      type_SpecEnthalpySorptive=
        TransHeat.Internals.Types.SpecificEnthalpySorptive.Media_VLE,
      type_SpecHeatCapacityAdsorpt=
        TransHeat.Internals.Types.SpecificHeatCapacityAdsorpt.SatLiq,
      use_SpecVolumeAdsorpt=true,
      use_singleAdsorptionEnthalpy=false,
      use_du_avgi_dxj=true,
      use_du_avgi_dxj_diag=false,
      no_integral=100,
      dx_adsorpt=1e-6));

equation
  //
  // Change equilibrium properties wrt. time
  //
  x_adsorpt = {1e-3 + 0.02*time,
               1e-3 + 0.0025*time};
  T_adsorpt = (273.15 + 30) + 0.25*time^2;

  //
  // Annotations
  //
  annotation (experiment(StopTime=10));
end test_H2O_EtOH_Silicagel_LambertEtAl_MultiSips;
