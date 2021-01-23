within TransHeat.WillBeRemoved;
model LiquidCell_ic1
  "Model of a homogenous liquid cell with an incompressible fluid"
  extends Components.Cells.BaseClasses.partialFluidCell(
    state_phxi=false,
    final type_independentMassBalances=Internals.Types.BalanceEquations.SteadyState_FreeInitial,
    redeclare final Components.Connectors.ModelicaMediaLibrary.LiquidPort_a
      port_a(redeclare final package Medium = Medium),
    redeclare final Components.Connectors.ModelicaMediaLibrary.LiquidPort_b
      port_b(redeclare final package Medium = Medium));

  //
  // Definition of parameters
  //
  replaceable package Medium = Modelica.Media.Water.WaterIF97_R1pT
    constrainedby Modelica.Media.Interfaces.PartialMedium
    "Liquid media (i.e., incompressible fluid)"
    annotation (Dialog(tab = "Media", group = "Media Model"),
                choicesAllMatching=true,
                Evaluate=true,
                Hide=true);

  //
  // Definition of media models
  //
  Medium.ThermodynamicState stateProperties = if state_phxi then Medium.setState_ph(p,h) else Medium.setState_pT(p,T);

equation
//   assert(false, "test");
  //
  // Connections required by the base properties model
  //
  rho = Medium.density(stateProperties)
    "Density of fluid in cell";

  if state_phxi then
  T = Medium.temperature(stateProperties)
    "Specific enthalpy of fluid in cell";
    else
  h = Medium.specificEnthalpy(stateProperties)
    "Specific enthalpy of fluid in cell";
  end if;
  //
  // Mass balance
  //
  if type_overallMassBalance <>
    Internals.Types.BalanceEquations.SteadyState_FreeInitial then
    dmass_dtau = -Medium.isobaricExpansionCoefficient(stateProperties) * der(T) * rho*cellGeometry.volume
    "Derivative of overall mass wrt time";
  end if;

  //
  // Energy balance
  //
  if type_energyBalance <>
    Internals.Types.BalanceEquations.SteadyState_FreeInitial then
    if neglectTermVp then
     dU_dtau = mass*Medium.specificHeatCapacityCp(stateProperties)*der(T)
       "Derivative of enthalpy of fluid in cell wrt time";
    else
     dU_dtau = mass*Medium.specificHeatCapacityCp(stateProperties)*der(T)
       "Derivative of internal energy of fluid in cell wrt time";
    end if;
  end if;

end LiquidCell_ic1;
