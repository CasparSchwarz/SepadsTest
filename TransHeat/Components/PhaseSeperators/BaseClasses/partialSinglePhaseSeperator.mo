within TransHeat.Components.PhaseSeperators.BaseClasses;
partial model partialSinglePhaseSeperator
  "Base model for all phase seperators of a pure fluid"
  extends partialPhaseSeperator(
    T(start=TInitial, stateSelect=StateSelect.prefer),
    rho(start=rhoInitial, stateSelect=StateSelect.prefer));

  //
  // Definition of parameters deschribing the initialisation
  //
  parameter Modelica.SIunits.Temperature TInitial= 293.15
    "Initial value for temperature"
    annotation (Dialog(tab="Initialisation", group="Initial Values"),
                HideResult = true);
  parameter Modelica.SIunits.Density rhoInitial= 500
    "Initial value for density"
    annotation (Dialog(tab="Initialisation", group="Initial Values"),
                HideResult = true);

  //
  // Definition of variables
  //
protected
  Real dudrho(unit="J.m3/kg2")
    "Derivative of internal energy of fluid with respect to density"
    annotation (HideResult=true);

  Modelica.SIunits.SpecificHeatCapacity cv
    "Specific heat capacity of fluid in phase seperator"
    annotation (HideResult=true);

  Modelica.SIunits.Density rho_liq
    "Density at saturated liquid line"
    annotation (HideResult=true);
  Modelica.SIunits.Density rho_vap
    "Density at saturated vapor line"
    annotation (HideResult=true);

public
  Modelica.SIunits.SpecificEnthalpy h_liq
    "Specific enthalpy at saturated liquid line";
  Modelica.SIunits.SpecificEnthalpy h_vap
    "Specific enthalpy at saturated vapor line";

initial equation
  if type_overallMassBalance ==
    Internals.Types.BalanceEquations.Transient_FixedInitial then
    rho = rhoInitial
      "Fixed initial value";

  elseif type_overallMassBalance ==
    Internals.Types.BalanceEquations.Transient_SteadyStateInitial then
    der(rho) = 0
      "Steady-state initialisation of mass balance";

  end if;

  if type_energyBalance ==
    Internals.Types.BalanceEquations.Transient_FixedInitial then
    T = TInitial
      "Fixed initial value";

  elseif type_energyBalance ==
    Internals.Types.BalanceEquations.Transient_SteadyStateInitial then
    der(T) = 0
      "Steady-state initialisation of energy balance";

  end if;

equation
  //
  // Mass balance
  //
  mass = rho*V
    "Overall mass in phase seperator";

  mass_liq = (1-q) * mass
    "Liquid mass in phase seperator";
  mass_vap = q * mass
    "Vapor mass in phase seperator";

  if type_overallMassBalance ==
    Internals.Types.BalanceEquations.SteadyState_FreeInitial then
    0 = sum(liquidPort[:].m_flow) + sum(vaporPort[:].m_flow)
      "Steady-state mass balance";

  else
    V*der(rho) = sum(liquidPort[:].m_flow) + sum(vaporPort[:].m_flow)
      "Transient mass balance";

  end if;

  //
  // Energy balance
  //
  u = h - p/rho
    "Specific enthalpy of fluid in phase seperator";
  U = mass*u
    "Internal energy of fluid in phase seperator";

  if type_energyBalance ==
    Internals.Types.BalanceEquations.SteadyState_FreeInitial then
    if avoid_events then
      0 = sum(vaporPort.m_flow.*noEvent(actualStream(vaporPort.h_outflow))) +
        sum(liquidPort.m_flow.*noEvent(actualStream(liquidPort.h_outflow))) +
        heatPort.Q_flow
        "Steady-state energy balance";

    else
      0 = sum(vaporPort.m_flow.*actualStream(vaporPort.h_outflow)) +
        sum(liquidPort.m_flow.*actualStream(liquidPort.h_outflow)) +
        heatPort.Q_flow
        "Steady-state energy balance";

    end if;

  else
    if avoid_events then
      u*V*der(rho) + mass*(dudrho*der(rho) + cv*der(T)) =
        sum(vaporPort.m_flow.*noEvent(actualStream(vaporPort.h_outflow))) +
        sum(liquidPort.m_flow.*noEvent(actualStream(liquidPort.h_outflow))) +
        heatPort.Q_flow
        "Transient energy balance";

    else
      u*V*der(rho) + mass*(dudrho*der(rho) + cv*der(T)) =
        sum(vaporPort.m_flow.*actualStream(vaporPort.h_outflow)) +
        sum(liquidPort.m_flow.*actualStream(liquidPort.h_outflow)) +
        heatPort.Q_flow
        "Transient energy balance";

    end if;

  end if;

  dudrho = 1/rho^2 * (-p + (h_vap - h_liq) / (1/rho_vap - 1/rho_liq))
    "Calculation of du/drho using Bridgeman table and Clausius-Clayperon equation";

  for i in 1:nPorts_Liquid loop
    liquidPort[i].h_outflow = if use_stateLimiter then
      h_liq - dh else h_liq
      "Homogeneous phase seperator";
  end for;

  for i in 1:nPorts_Vapor loop
    vaporPort[i].h_outflow = if use_stateLimiter then
      h_vap + dh else h_vap
      "Homogeneous phase seperator";
  end for;

  //
  // Calculation of further variables
  //
  q = (1/rho - 1/rho_liq) / (1/rho_vap - 1/rho_liq)
    "Vapor mass fraction";

  l_liq = mass_liq / (rho_liq*A)
    "Liquid filling height";

end partialSinglePhaseSeperator;
