within TransHeat.Media.WorkingPair.SingleComponent.Modelica_VLE;
model H2O_Silicagel123_Henninger
  "H2O / Silicagel 123, measured by Henninger (2020)"
  extends BaseClasses.partialSingleWPair_Volumetric_Modelica_VLE(
    final c={0.391281246025161e-3,150.046558488528e3,-99.0176385679672e3,
        0.0117762579561623e-3},
    redeclare final model CharCurve =
        Function.SingleComponent.Equilibrium.VolumetricApproach.CharCurve_Arctan_Summary,
    final M_adsorpt = 0.018015267,
    redeclare final package Medium = Modelica.Media.Water.WaterIF97_ph,
    final avoid_events = true,
    final use_stateLimiter=true,
    final p_min=611.657+1,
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

end H2O_Silicagel123_Henninger;
