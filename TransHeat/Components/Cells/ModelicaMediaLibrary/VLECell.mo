within TransHeat.Components.Cells.ModelicaMediaLibrary;
model VLECell "Model of a homogenous VLE cell"
  extends BaseClasses.partialFluidCell(
    final state_phxi=true,
    final type_Media=Internals.Types.MediaModel.Modelica_VLE,
    final type_independentMassBalances=
      Internals.Types.BalanceEquations.SteadyState_FreeInitial,
    redeclare final Connectors.ModelicaMediaLibrary.VLEPort_a port_a(
      redeclare final package Medium = Medium),
    redeclare final Connectors.ModelicaMediaLibrary.VLEPort_b port_b(
      redeclare final package Medium = Medium));

  //
  // Definition of parameters
  //
  replaceable package Medium = Modelica.Media.Water.WaterIF97_ph
    constrainedby Modelica.Media.Interfaces.PartialMedium
    "VLE media"
    annotation (Dialog(tab = "Media", group = "Media Model"),
                choicesAllMatching=true,
                Evaluate=true,
                Hide=true);

  //
  // Definition of outputs
  //
  output Cells.TransportPhenomena.PropertyRecord.FluidCellProperties
    fluidProperties(
      final T = T,
      final rho = rho,
      final lambda = if calc_propertyRecord then
        Medium.thermalConductivity(stateProperties) else -1,
      final eta = if calc_propertyRecord then
        Medium.dynamicViscosity(stateProperties) else -1,
      final Pr= if calc_propertyRecord then
        Medium.prandtlNumber(stateProperties) else -1,
      final m_flow_portA = port_a.m_flow,
      final m_flow_portB = port_b.m_flow)
    "Record containing fluid properties required by models of transport phenomena"
    annotation (Dialog(tab = "General", group = "Outputs",enable=false));

  //
  // Definition of media models
  //
  Medium.ThermodynamicState stateProperties=
    Medium.setState_phX(p, h, xi)
    "Record describing current thermodynamic state of homogenous volume"
    annotation (HideResult = true);

equation
  //
  // Assertations
  //
  if type_energyBalance ==
    Internals.Types.BalanceEquations.SteadyState_FreeInitial then
    assert(type_overallMassBalance ==
      Internals.Types.BalanceEquations.SteadyState_FreeInitial,
      "Steady-state energy balance is only allowed in combination with
       steady-state mass balance!");
   end if;

  //
  // Passing state variables
  //
  T = Medium.temperature(stateProperties)
    "Temperature of fluid in cell";
  rho = Medium.density(stateProperties)
    "Density of fluid in cell";

  //
  // Mass balance
  //
  if type_overallMassBalance <>
    Internals.Types.BalanceEquations.SteadyState_FreeInitial then
    dmass_dtau = der(mass)
      "Derivative of overall mass wrt time";
  end if;

  //
  // Energy balance
  //
  if type_energyBalance <>
    Internals.Types.BalanceEquations.SteadyState_FreeInitial then
    if neglectTermVp then
      dU_dtau = der(mass*h)
        "Derivative of enthalpy of fluid in cell wrt time";
    else
      dU_dtau = der(U)
        "Derivative of enthalpy of fluid in cell wrt time";
    end if;
  end if;

end VLECell;
