within TransHeat.Media.WorkingPair.SingleComponent;
model H2O_AQSOAZ02_Goldsworthy
  "H2O / AQSOA Z02, published by Goldsworthy (2014)"
  extends BaseClasses.partialVolumetricWorkingPair(
    final c={3.466e-4,3.094e5,-9.765e4,7.312e-7},
    redeclare final model CharCurve =
        Functions.SingleComponent.Equilibrium.VolumetricApproach.CharCurve_Arctan_Summary,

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
      Functions.SingleComponent.Equilibrium.VolumetricApproach.CharCurve_Arctan(
      A_eff, c)
       "Specific volume of adsorbat";
     dh_bond =if calculate_caloric_properties then -A + T_adsorpt*beta_adsorpt*
      W/
      Functions.SingleComponent.Equilibrium.VolumetricApproach.CharCurve_Arctan_dWdA(
      A_eff, c) else -1
       "Bonding enthalpy";

   else
     //
     // Inverse form of characteristic curve: A(W)
     //
     A =
      Functions.SingleComponent.Equilibrium.VolumetricApproach.CharCurve_Arctan_inverse(
      W_eff, c)
       "Adsorption potential";
     dh_bond =if calculate_caloric_properties then -A + T_adsorpt*beta_adsorpt*
      W*
      Functions.SingleComponent.Equilibrium.VolumetricApproach.CharCurve_Arctan_dAdW(
      W_eff, c) else -1
       "Bonding enthalpy";

   end if;

end H2O_AQSOAZ02_Goldsworthy;
