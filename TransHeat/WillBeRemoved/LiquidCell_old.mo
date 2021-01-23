within TransHeat.WillBeRemoved;
model LiquidCell_old
  "Model of a homogenous liquid cell using an incompressible fluid"
  extends partialLiquidFluidCell(redeclare final
      Components.Connectors.ModelicaMediaLibrary.LiquidPort_a port_a,
      redeclare final Components.Connectors.ModelicaMediaLibrary.LiquidPort_b
      port_b);

  //
  // Definition of parameters Modelica.Media.Water.ConstantPropertyLiquidWater
  //
  replaceable package Medium = Modelica.Media.Water.WaterIF97_pT
    constrainedby Modelica.Media.Interfaces.PartialMedium
    "Liquid media (i.e., incompressible fluid)"
    annotation (Dialog(tab = "Media", group = "Media Model"),
                choicesAllMatching=true,
                Evaluate=true,
                Hide=true);

  //
  // Definition of medium models
  //
  Medium.ThermodynamicState stateProperties = if state_phxi then
    Medium.setState_phX(
      p=p,
      h=h,
      X=if no_components==1 then {1} else cat(1, xi, {1-sum(xi)})) else
    Medium.setState_pTX(
      p=p,
      T=T,
      X=if no_components==1 then {1} else cat(1, xi, {1-sum(xi)}))
    "Thermodynamic state calculated with independent state variables"
    annotation (Placement(transformation(extent={{-10,14},{10,34}})));

equation
  //
  // Calculate thermodynamic state properties
  //
  rho = Medium.density(stateProperties)
    "Density of fluid in cell";

  //
  // Calculate partial derivatives
  //
  if state_phxi then
    T = Medium.temperature(stateProperties)
      "Temperature of fluid in cell";

    drho_dh_pxi = Medium.density_derh_p(stateProperties); //0, wenn pT-explizit

    /* Not required for state variables p, h, and xi */
    dv_dT_pxi = 0;
    dh_dp_Txi = 0;
    dh_dT_pxi = 0;

  else
    h = Medium.specificEnthalpy(stateProperties)
      "Specific enthalpy of fluid in cell";

    dv_dT_pxi = Medium.isobaricExpansionCoefficient(stateProperties) / rho;
    dh_dp_Txi = 1/rho - T * dv_dT_pxi;
    dh_dT_pxi = Medium.specificHeatCapacityCp(stateProperties);

    /* Not required for state variables p, T, and xi */
    drho_dh_pxi = 0;

  end if;
//   if state_phxi then
//     drho_dh_pxi = Medium.density_derh_p(stateProperties); //0, wenn pT-explizit
//
//     /* Not required for state variables p, h, and xi */
//     dv_dT_pxi = 0;
//     dh_dp_Txi = 0;
//     dh_dT_pxi = 0;
//
//   else
//     dv_dT_pxi = Medium.isobaricExpansionCoefficient(stateProperties) / rho;
//     dh_dp_Txi = 1/rho - T * dv_dT_pxi;
//     dh_dT_pxi = Medium.specificHeatCapacityCp(stateProperties);
//
//     /* Not required for state variables p, T, and xi */
//     drho_dh_pxi = 0;
//
//   end if;

end LiquidCell_old;
