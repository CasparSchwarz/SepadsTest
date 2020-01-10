within TransHeat.Media.WorkingPair.SingleComponent;
model CO2_Zeolite5A_Wang_Gas
  "CO2 / Zeolite 5A, published by Wang (2009)"
  extends BaseClasses.partialSurfaceWorkingPair_Gas(
    dT=1e-2);

  //
  // Definition of paramters
  //
  final parameter Real[5] c={9.875e-10*0.044091,6.761e-11,5.625e3,
    2.700e-1,-2.002e1}
    "Coefficients for Toth isotherm (a0, b0, E, t0, c)";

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
      {c[1] * Modelica.Math.exp(c[3]/T_adsorpt),
       c[2] * Modelica.Math.exp(c[3]/T_adsorpt),
       c[4] + c[5]/T_adsorpt})
      "Calculate equlibrium loading of adsorpt";

  else
    //
    // Inverse form (i.e. p(x,T))
    //
    p_adsorpt = Functions.SingleComponent.SurfaceApproach.TothIsotherm_inverse(
      x_adsorpt,
      {c[1] * Modelica.Math.exp(c[3]/T_adsorpt),
       c[2] * Modelica.Math.exp(c[3]/T_adsorpt),
       c[4] + c[5]/T_adsorpt})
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
      {c[1] * Modelica.Math.exp(c[3]/T_mdT),
       c[2] * Modelica.Math.exp(c[3]/T_mdT),
       c[4] + c[5]/T_mdT})
      "Calculate equlibrium pressure of adsorpt that is required for calculation
       of adsorption enthalpy";
    p_pdT = Functions.SingleComponent.SurfaceApproach.TothIsotherm_inverse(
      x_adsorpt,
      {c[1] * Modelica.Math.exp(c[3]/T_pdT),
       c[2] * Modelica.Math.exp(c[3]/T_pdT),
       c[4] + c[5]/T_pdT})
      "Calculate equlibrium pressure of adsorpt that is required for calculation
       of adsorption enthalpy";

    dp_mdT_dT_mdT =
      Functions.SingleComponent.SurfaceApproach.TothIsotherm_inverse_dpdT(
        x_adsorpt,
        {c[1] * Modelica.Math.exp(c[3]/T_mdT),
         c[2] * Modelica.Math.exp(c[3]/T_mdT),
         c[4] + c[5]/T_mdT},
        {-c[1] * Modelica.Math.exp(c[3]/T_mdT) * c[3]/T_mdT^2,
         -c[2] * Modelica.Math.exp(c[3]/T_mdT) * c[3]/T_mdT^2,
         -c[5]/T_mdT^2})
      "Calculate derivative of saturation pressure of adsorpt calculated at 
       x_adsorpt and T_mdT wrt T_mdT";
    dp_pdT_dT_pdT =
      Functions.SingleComponent.SurfaceApproach.TothIsotherm_inverse_dpdT(
        x_adsorpt,
        {c[1] * Modelica.Math.exp(c[3]/T_pdT),
         c[2] * Modelica.Math.exp(c[3]/T_pdT),
         c[4] + c[5]/T_pdT},
        {-c[1] * Modelica.Math.exp(c[3]/T_pdT) * c[3]/T_pdT^2,
         -c[2] * Modelica.Math.exp(c[3]/T_pdT) * c[3]/T_pdT^2,
         -c[5]/T_pdT^2})
      "Calculate derivative of saturation pressure of adsorpt calculated at 
       x_adsorpt and T_pdT wrt T_pdT";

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

    dp_mdT_dT_mdT = 0
      "Calculate derivative of saturation pressure of adsorpt calculated at 
       x_adsorpt and T_mdT wrt T_mdT";
    dp_pdT_dT_pdT = 0
      "Calculate derivative of saturation pressure of adsorpt calculated at 
       x_adsorpt and T_pdT wrt T_pdT";

  end if;

end CO2_Zeolite5A_Wang_Gas;
