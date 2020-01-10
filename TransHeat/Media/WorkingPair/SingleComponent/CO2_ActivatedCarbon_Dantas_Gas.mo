within TransHeat.Media.WorkingPair.SingleComponent;
model CO2_ActivatedCarbon_Dantas_Gas
  "CO2 / Activated Carbon, published by Dantas (2011)"
  extends BaseClasses.partialSurfaceWorkingPair_Gas(
    dT=1e-2);

  //
  // Definition of paramters
  //
  final parameter Real[4] c={10.05*0.04409, 0.678, 7.62e-5/(1e5), -21.84e3}
    "Coefficients for Toth isotherm (qm, n, K0, DHads)";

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
      {c[1] * c[3] * Modelica.Math.exp(-c[4]/Modelica.Constants.R/T_adsorpt),
       c[3] * Modelica.Math.exp(-c[4]/Modelica.Constants.R/T_adsorpt),
       c[2]})
      "Calculate equlibrium loading of adsorpt";

  else
    //
    // Inverse form (i.e. p(x,T))
    //
    p_adsorpt = Functions.SingleComponent.SurfaceApproach.TothIsotherm_inverse(
      x_adsorpt,
      {c[1] * c[3] * Modelica.Math.exp(-c[4]/Modelica.Constants.R/T_adsorpt),
       c[3] * Modelica.Math.exp(-c[4]/Modelica.Constants.R/T_adsorpt),
       c[2]})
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
      {c[1] * c[3] * Modelica.Math.exp(-c[4]/Modelica.Constants.R/T_mdT),
       c[3] * Modelica.Math.exp(-c[4]/Modelica.Constants.R/T_mdT),
       c[2]})
      "Calculate equlibrium pressure of adsorpt that is required for calculation
       of adsorption enthalpy";
    p_pdT = Functions.SingleComponent.SurfaceApproach.TothIsotherm_inverse(
      x_adsorpt,
      {c[1] * c[3] * Modelica.Math.exp(-c[4]/Modelica.Constants.R/T_pdT),
       c[3] * Modelica.Math.exp(-c[4]/Modelica.Constants.R/T_pdT),
       c[2]})
      "Calculate equlibrium pressure of adsorpt that is required for calculation
       of adsorption enthalpy";

    dp_mdT_dT_mdT =
      Functions.SingleComponent.SurfaceApproach.TothIsotherm_inverse_dpdT(
        x_adsorpt,
        {c[1] * c[3] * Modelica.Math.exp(-c[4]/Modelica.Constants.R/T_mdT),
         c[3] * Modelica.Math.exp(-c[4]/Modelica.Constants.R/T_mdT),
         c[2]},
        {c[1] * c[3] * Modelica.Math.exp(-c[4]/Modelica.Constants.R/T_mdT) *
           c[4]/Modelica.Constants.R/T_mdT^2,
         c[3] * Modelica.Math.exp(-c[4]/Modelica.Constants.R/T_mdT) *
           c[4]/Modelica.Constants.R/T_mdT^2,
         0})
      "Calculate derivative of saturation pressure of adsorpt calculated at 
       x_adsorpt and T_mdT wrt T_mdT";
    dp_pdT_dT_pdT =
      Functions.SingleComponent.SurfaceApproach.TothIsotherm_inverse_dpdT(
        x_adsorpt,
        {c[1] * c[3] * Modelica.Math.exp(-c[4]/Modelica.Constants.R/T_pdT),
         c[3] * Modelica.Math.exp(-c[4]/Modelica.Constants.R/T_pdT),
         c[2]},
        {c[1] * c[3] * Modelica.Math.exp(-c[4]/Modelica.Constants.R/T_pdT) *
           c[4]/Modelica.Constants.R/T_pdT^2,
         c[3] * Modelica.Math.exp(-c[4]/Modelica.Constants.R/T_pdT) *
           c[4]/Modelica.Constants.R/T_pdT^2,
         0})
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

end CO2_ActivatedCarbon_Dantas_Gas;
