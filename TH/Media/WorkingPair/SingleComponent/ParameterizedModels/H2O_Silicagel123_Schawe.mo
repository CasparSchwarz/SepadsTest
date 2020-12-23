within TransHeat.Media.WorkingPair.SingleComponent.ParameterizedModels;
partial model H2O_Silicagel123_Schawe
  "H2O / AQSOA Z02, published by Schawe (1991)"
  extends BaseClasses.partialSingleWPair_Volumetric(
    final M_adsorpt = 0.018015267,
    final c={5.072313e-4,1.305531e5,-8.492403e4,4.128962e-6},
    redeclare final function func_W_A =
        Function.SingleComponent.Equilibrium.VolumetricApproach.CharCurve_Arctan,
    redeclare final function func_A_W =
        Function.SingleComponent.Equilibrium.VolumetricApproach.CharCurve_Arctan_inverse,
    redeclare final function func_dW_dA_A =
        Function.SingleComponent.Equilibrium.VolumetricApproach.CharCurve_Arctan__dWdA,
    redeclare final function func_dA_dW_W =
        Function.SingleComponent.Equilibrium.VolumetricApproach.CharCurve_Arctan__dAdW,
    redeclare final model CharCurve =
      Function.SingleComponent.Equilibrium.VolumetricApproach.CharCurve_Arctan_Summary,
    use_CharCurveLimiter=true,
    A_min=Modelica.Constants.small,
    W_max=(c[1]/Modelica.Constants.pi*(Modelica.Math.atan(
      Modelica.Constants.small-c[2]/c[3]) + Modelica.Constants.pi/2) + c[4]));

end H2O_Silicagel123_Schawe;
