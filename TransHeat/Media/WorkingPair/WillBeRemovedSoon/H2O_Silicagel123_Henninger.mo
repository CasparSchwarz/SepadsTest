within TransHeat.Media.WorkingPair.WillBeRemovedSoon;
model H2O_Silicagel123_Henninger
  "H2O / Silicagel 123, measured by Henninger (2020)"
  extends WillBeRemovedSoon.partialVolumetricWorkingPair(
    final c={0.391281246025161e-3,150.046558488528e3,-99.0176385679672e3,
        0.0117762579561623e-3},
    redeclare final model CharCurve =
        Function.SingleComponent.Equilibrium.VolumetricApproach.CharCurve_Arctan_Summary,
    use_CharCurveLimiter=true,
    A_min=0,
    W_max=(c[1]/Modelica.Constants.pi*(Modelica.Math.atan(-c[2]/c[3]) +
        Modelica.Constants.pi/2) + c[4]),
    dT=0.1);

equation
   //
   // Check form of characteristic curve
   //
  if type_isotherm == Internals.Types.Isotherm.Classical then
     //
     // Classical form of characteristic curve: W(A)
     //
     W =
      Function.SingleComponent.Equilibrium.VolumetricApproach.CharCurve_Arctan(
      A_eff, c)
       "Specific volume of adsorbat";
     dh_bond =if calculate_caloric_properties then -A + T_adsorpt*beta_adsorpt*
      W/
      Function.SingleComponent.Equilibrium.VolumetricApproach.CharCurve_Arctan__dWdA(
      A_eff, c) else -1
       "Bonding enthalpy";

   else
     //
     // Inverse form of characteristic curve: A(W)
     //
     A =
      Function.SingleComponent.Equilibrium.VolumetricApproach.CharCurve_Arctan_inverse(
      W_eff, c)
       "Adsorption potential";
     dh_bond =if calculate_caloric_properties then -A + T_adsorpt*beta_adsorpt*
      W*
      Function.SingleComponent.Equilibrium.VolumetricApproach.CharCurve_Arctan__dAdW(
      W_eff, c) else -1
       "Bonding enthalpy";

   end if;

end H2O_Silicagel123_Henninger;
