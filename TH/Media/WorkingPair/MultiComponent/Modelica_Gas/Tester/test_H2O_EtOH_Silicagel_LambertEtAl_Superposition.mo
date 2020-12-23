within TransHeat.Media.WorkingPair.MultiComponent.Modelica_Gas.Tester;
model test_H2O_EtOH_Silicagel_LambertEtAl_Superposition
  "Test model for superposition of H2O or EtOH / Silicagel, measured by 
   Lambrecht et al. (1931)and fitted by Postweiler (2020)"
  extends BaseClasses.partialTester(
    redeclare final model WorkingPair =
      H2O_EtOH_Silicagel_LambertEtAl_Superposition,
    workingPair(
      type_isotherm=
        TransHeat.Internals.Types.Isotherm.Inverse,
      calculate_caloric_properties=true,
      type_SpecEnthalpySorptive=
        TransHeat.Internals.Types.SpecificEnthalpySorptive.Media_pT,
      type_SpecHeatCapacityAdsorpt=
        TransHeat.Internals.Types.SpecificHeatCapacityAdsorpt.GasVapor));

equation
  //
  // Change equilibrium properties wrt. time
  //
  x_adsorpt = {1e-3 + 0.01*time,
               1e-3 + 0.01*time};
  T_adsorpt = (273.15 + 30) + 0.25*time^2;

  //
  // Annotations
  //
  annotation (experiment(StopTime=10));
end test_H2O_EtOH_Silicagel_LambertEtAl_Superposition;
