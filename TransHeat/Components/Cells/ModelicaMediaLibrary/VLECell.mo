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
