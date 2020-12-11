within TransHeat.Media.WorkingPair.SingleComponent.TIL_VLE;
model H2O_AQSOAZ02_Goldsworthy
  "H2O / AQSOA Z02, published by Goldsworthy (2014)"
  extends BaseClasses.partialSingleWPair_Volumetric_TIL_VLE(
    final c={3.466e-4,3.094e5,-9.765e4,7.312e-7},
    redeclare final model CharCurve =
        Function.SingleComponent.Equilibrium.VolumetricApproach.CharCurve_Arctan_Summary,
    final M_adsorpt = 0.018015267,
    redeclare final TILMedia.VLEFluidTypes.TILMedia_Water vleType,
    final avoid_events = true,
    use_CharCurveLimiter=true,
    A_min=Modelica.Constants.small,
    W_max=(c[1]/Modelica.Constants.pi*(Modelica.Math.atan(
      Modelica.Constants.small-c[2]/c[3]) + Modelica.Constants.pi/2) + c[4]));

equation
  //
  // Check form of characteristic curve
  //
  if type_isotherm == Internals.Types.Isotherm.Classical then
    //
    // Classical form of characteristic curve: W(A) with A(p,T).
    // Thus, p and T are known and x shall be calculated1
    //
    W =
      Function.SingleComponent.Equilibrium.VolumetricApproach.CharCurve_Arctan(
      A, c)
      "Specific volume of adsorbat";

    dh_bond = if calculate_caloric_properties then
      -A + T_adsorpt*beta_adsorpt_liq*W /
      Function.SingleComponent.Equilibrium.VolumetricApproach.CharCurve_Arctan__dWdA(
      A, c) else -1
      "Bonding enthalpy";

  else
    //
    // Inverse form of characteristic curve: A(W)
    //
    A =
      Function.SingleComponent.Equilibrium.VolumetricApproach.CharCurve_Arctan_inverse(
      W, c)
      "Adsorption potential";

    dh_bond = if calculate_caloric_properties then
      -A + T_adsorpt*beta_adsorpt_liq*W*
      Function.SingleComponent.Equilibrium.VolumetricApproach.CharCurve_Arctan__dAdW(
      W, c) else -1
      "Bonding enthalpy";

  end if;

end H2O_AQSOAZ02_Goldsworthy;
