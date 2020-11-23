within TransHeat.Media.WorkingPair.SingleComponent;
model H2O_Silicagel_LambertEtAl_Toth
  "H2O / Silicagel, measured by Lambrecht et al. (1931) and fitted by Postweiler (2020)"
  extends BaseClasses.partialSurfaceWorkingPair(
    dT=0.0001);

  //
  // Definition of paramters
  //
  final parameter Real[8] c={0.018015,
                             22.54842241457792,
                             -3.279692381400645,
                             274,
                             4.030856793652395e-11,
                             5028.074785958699,
                             1,
                             7.212267157959195}
    "Coefficients for Toth isotherm (M, q0, kappa, T0, b0, Q, t0, alpha)";

equation
  //
  // Check form of isotherm
  //
  if type_isotherm == Internals.Types.Isotherm.Classical then
    //
    // Classical form (i.e. x(p,T))
    //
    x_adsorpt = Functions.SingleComponent.SurfaceApproach.TothIsotherm(
      p_adsorpt,
      {c[1] * (c[2] * Modelica.Math.exp(c[3] * (1 - c[4]/T_adsorpt))) *
         (c[5] * Modelica.Math.exp(c[6]/T_adsorpt)),
       c[5] * Modelica.Math.exp(c[6]/T_adsorpt),
       c[7] + c[8] * (1 - c[4]/T_adsorpt)})
      "Calculate equlibrium loading of adsorpt";

  else
    //
    // Inverse form (i.e. p(x,T))
    //
    p_adsorpt = Functions.SingleComponent.SurfaceApproach.TothIsotherm_inverse(
      x_adsorpt,
      {c[1] * (c[2] * Modelica.Math.exp(c[3] * (1 - c[4]/T_adsorpt))) *
         (c[5] * Modelica.Math.exp(c[6]/T_adsorpt)),
       c[5] * Modelica.Math.exp(c[6]/T_adsorpt),
       c[7] + c[8] * (1 - c[4]/T_adsorpt)})
      "Calculate equlibrium pressure of adsorpt";

  end if;

  //
  // Calculate pressures used for calculation of adsorption enthalpy
  //
  if calculate_caloric_properties then
    //
    // Calculate pressures for Clausius-Clapyeron approach
    //
    p_mdT = Functions.SingleComponent.SurfaceApproach.TothIsotherm_inverse(
      x_adsorpt,
      {c[1] * (c[2] * Modelica.Math.exp(c[3] * (1 - c[4]/T_mdT))) *
         (c[5] * Modelica.Math.exp(c[6]/T_mdT)),
       c[5] * Modelica.Math.exp(c[6]/T_mdT),
       c[7] + c[8] * (1 - c[4]/T_mdT)})
      "Calculate equlibrium pressure of adsorpt that is required for calculation
       of adsorption enthalpy";
    p_pdT = Functions.SingleComponent.SurfaceApproach.TothIsotherm_inverse(
      x_adsorpt,
      {c[1] * (c[2] * Modelica.Math.exp(c[3] * (1 - c[4]/T_pdT))) *
         (c[5] * Modelica.Math.exp(c[6]/T_pdT)),
       c[5] * Modelica.Math.exp(c[6]/T_pdT),
       c[7] + c[8] * (1 - c[4]/T_pdT)})
      "Calculate equlibrium pressure of adsorpt that is required for calculation
       of adsorption enthalpy";

  else
    //
    // Set dummy values
    //
    p_mdT = 0
      "Calculate equlibrium pressure of adsorpt that is required for calculation
       of adsorption enthalpy";
    p_pdT = 0
      "Calculate equlibrium pressure of adsorpt that is required for calculation
       of adsorption enthalpy";

  end if;

end H2O_Silicagel_LambertEtAl_Toth;
