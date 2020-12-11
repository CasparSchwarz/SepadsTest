within TransHeat.Media.WorkingPair.WillBeRemovedSoon;
model H2O_Silicagel123_Schawe "H2O / Silicagel 123, published by Schawe (1999)"
  extends WillBeRemovedSoon.partialVolumetricWorkingPair(
    final c={5.072313e-4,1.305531e5,-8.492403e4,4.128962e-6},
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

end H2O_Silicagel123_Schawe;
