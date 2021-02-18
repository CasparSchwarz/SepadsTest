within TransHeat.Components.PhaseSeperators.BaseClasses;
partial model partialBinaryPhaseSeperator_GE
  "Base model for all phase seperator models of binary mixtures using GE-models"
  extends partialPhaseSeperator(
    p(start=pInitial),
    T(start=TInitial),
    no_components = 2,
    redeclare final Connectors.GenericMediaLibrary.Port_a vaporPort,
    redeclare final Connectors.GenericMediaLibrary.Port_a liquidPort);

  //
  // Definition of general parameters
  //
  parameter Integer nPorts_Vapor_comp1 = 0
    "Number of vapor ports of component 1"
    annotation (Dialog(connectorSizing=true),
                HideResult = true);
  parameter Integer nPorts_Vapor_comp2 = 0
    "Number of vapor ports of component 2"
    annotation (Dialog(connectorSizing=true),
                HideResult = true);

  //
  // Definition of parameters describing the medium
  //
  parameter Modelica.SIunits.MolarMass[no_components] M=
    {0.01801528, 0.04607}
    "Molar masses of all components"
    annotation (Dialog(tab="Media", group="General"),
                Evaluate = true,
                HideResult = true);

  replaceable model ActivityModel =
    Media.VLE.GibbsExcess.ActivityCoefficient.BaseClasses.partialActivityModel
    constrainedby
    Media.VLE.GibbsExcess.ActivityCoefficient.BaseClasses.partialActivityModel
    "Activity model"
    annotation (Dialog(tab="Media", group="VLE Model"),
                choicesAllMatching=true,
                Evaluate = true,
                HideResult = true);
  replaceable model FlashCalculation =
    Media.VLE.BaseClasses.partialFlash
    constrainedby Media.VLE.BaseClasses.partialFlash
    "Flash model (i.e., defining idenpendent states)"
    annotation (Dialog(tab="Media", group="VLE Model"),
                choicesAllMatching=true,
                Evaluate = true,
                HideResult = true);

  //
  // Definition of parameters deschribing the initialisation
  //
  parameter Modelica.SIunits.Pressure pInitial = 5000
    "Initial value for pressure at initialization"
    annotation (Dialog(tab="Initialisation", group="Initial Values"),
                HideResult = true);
  parameter Modelica.SIunits.Temperature TInitial = 303.15
    "Initial value for pressure at initialization"
    annotation (Dialog(tab="Initialisation", group="Initial Values"),
                HideResult = true);
  parameter Modelica.SIunits.MolarVolume v_mInitial = 0.2666245
    "Start value for molar volume"
    annotation (Dialog(tab="Initialisation", group="Initial Values"),
                HideResult = true);

  parameter Modelica.SIunits.MolarInternalEnergy u_mInitial = 23660.6
    "Start value for molar internal energy"
    annotation (Dialog(tab="Initialisation", group="Initial Values"),
                HideResult = true);

  parameter Modelica.SIunits.MoleFraction[no_components-1] z_iInitial=
    {0.90901}
    "Start values for overall molar composition of independent components"
    annotation (Dialog(tab="Initialisation", group="Initial Values"),
                HideResult = true);

  parameter Real K_start[no_components]=fill(1, no_components)
    "Guess values for K-values"
    annotation (Dialog(tab="Initialisation", group="Start Values"),
                HideResult = true);
  parameter Real q_start=1e-4
    "Guess value for vaporized fraction"
    annotation (Dialog(tab="Initialisation", group="Start Values"),
                HideResult = true);

  //
  // Definition of parameters describing advanced options
  //
  parameter Internals.Types.BalanceEquations type_independentMassBalances=
    Internals.Types.BalanceEquations.Transient_FixedInitial
    "Handling of the independent mass equations and corresponding initialisation"
    annotation(Dialog(tab = "Advanced", group = "Conservation Equations"),
                Evaluate=true,
                HideResult = true);

  //
  // Definition of variables
  //
  Modelica.SIunits.MolarVolume v_m(
    start=v_mInitial)
    "Molar volume of fluid in phase seperator";
  Modelica.SIunits.MolarEnthalpy h_m(
    start=u_mInitial-pInitial*v_mInitial)
    "Molar enthalpy of fluid in phase seperator";
  Modelica.SIunits.MolarInternalEnergy u_m(
    start=u_mInitial)
    "Molar internal energy of fluid in phase seperator";
  Modelica.SIunits.MoleFraction[no_components-1] z_i(
    start=z_iInitial,
    stateSelect=StateSelect.prefer)
    "Overall molar composition of independent components in phase seperator";

  Modelica.SIunits.Mass[no_components] mass_i
    "Total masses of all components";

  Modelica.SIunits.AmountOfSubstance n
    "Total amount of substances";
  Modelica.SIunits.AmountOfSubstance n_liq=
    (1-flash_calculation.q) * n
    "Total amount of substances in liquid phase";
  Modelica.SIunits.AmountOfSubstance n_vap=
    flash_calculation.q * n
    "Total amount of substances in vapor phase";

  Modelica.SIunits.AmountOfSubstance[no_components]
    n_i(nominal=0.1*ones(no_components))
    "Total amounts of substances of all components";

  Modelica.SIunits.SpecificEnthalpy Dh_vap=
    Dh_vap_m/flash_calculation.M_avg
    "Specific enthalpy of vaporization";
  Modelica.SIunits.MolarEnthalpy Dh_vap_m=
    flash_calculation.h_vap_avg_m - flash_calculation.h_liq_avg_m
    "Molar enthalpy of vaporization";

  //
  // Instanziation of models
  //
  FlashCalculation flash_calculation(
    final no_components=no_components,
    final M=M,
    final z_m=z_m)
    "Model to perform flash calculation"
    annotation (Placement(transformation(extent={{-16,-16},{16,16}})));

  //
  // Auxillary variables used for reasons of clearity
  //
protected
  Modelica.SIunits.MoleFraction[no_components] z_m
    "Overall molar composition"
    annotation (HideResult=true);

  Real der_n(unit="mol/s")
    "Derivative of total amount of substances"
    annotation (HideResult=true);
  Real der_U(unit="W")
    "Derivative of internal energy"
    annotation (HideResult=true);

  //
  // Definition of ports
  //
public
  replaceable Connectors.BaseClasses.partialMediaConnector[nPorts_Vapor_comp1]
    vaporPorts_comp1(each final no_components=1)
    "Individual vapor ports for component 1"
    annotation (Placement(transformation(extent={{-40,78},{-20,98}}),
                iconTransformation(extent={{-40,78},{-20,98}})));
  replaceable Connectors.BaseClasses.partialMediaConnector[nPorts_Vapor_comp2]
    vaporPorts_comp2(each final no_components=1)
    "Individual vapor ports for component 2"
    annotation (Placement(transformation(extent={{20,78},{40,98}}),
                iconTransformation(extent={{22,78},{42,98}})));

initial equation
  if type_independentMassBalances ==
    Internals.Types.BalanceEquations.Transient_FixedInitial then
    z_i = z_iInitial
      "Fixed initial value";

  elseif type_independentMassBalances ==
    Internals.Types.BalanceEquations.Transient_SteadyStateInitial then
    der(z_i) = fill(0, no_components-1)
      "Steady-state initialisation of overall mass balance";

  end if;

equation
  //
  // Assertions
  //
  assert(no_components==2, "Error in phase seperator model: This model is 
    only valid for two components!");

  //
  // Momentum balance
  //
  for i in 1:nPorts_Vapor_comp1 loop
    vaporPorts_comp1[i].p = flash_calculation.y_m[1]*p
    "Set partial pressure of component 1";
  end for;
  for i in 1:nPorts_Vapor_comp2 loop
    vaporPorts_comp2[i].p = flash_calculation.y_m[2]*p
    "Set partial pressure of component 2";
  end for;

  //
  // Mass balance
  //
  v_m = V /n
    "Molar volume of fluid in phase seperator";

  z_m = n_i./ n
    "Overall molar composition in phase seperator";
  z_m[1] = z_i[1]
    "Pass through overall molar composition of independent components";

  mass = sum(mass_i)
    "Overall fluid mass in phase seperator";
  mass_liq = (1-q) * mass
    "Overall liquid mass in phase seperator";
  mass_vap = q * mass
    "Overall vapor mass in phase seperator";
  mass_i = n_i .* M
    "Overall masses of each component in phase seperator";

  n = sum(n_i)
    "Total amount of substances of fluid in phase seperator";

  if type_overallMassBalance ==
    Internals.Types.BalanceEquations.SteadyState_FreeInitial then
    der_n = 0
      "Steady-state balance of overall amount of substances";

    if avoid_events then
      0 = sum(vaporPort.m_flow .* (
          noEvent(actualStream(vaporPort.xi_outflow[1]))./M[1] .+
          (1 .- noEvent(actualStream(vaporPort.xi_outflow[1])))./M[2])) +
        sum(liquidPort.m_flow .* (
          noEvent(actualStream(liquidPort.xi_outflow[1]))./M[1] .+
          (1 .- noEvent(actualStream(liquidPort.xi_outflow[1])))./M[2])) +
        sum(vaporPorts_comp1.m_flow./M[1]) +
        sum(vaporPorts_comp2.m_flow./M[2])
        "Steady-state balance of overall amount of substances";

    else
      0 = sum(vaporPort.m_flow .* (
          actualStream(vaporPort.xi_outflow[1])./M[1] .+
          (1 .- actualStream(vaporPort.xi_outflow[1]))./M[2])) +
        sum(liquidPort.m_flow .* (
          actualStream(liquidPort.xi_outflow[1])./M[1] .+
          (1 .- actualStream(liquidPort.xi_outflow[1]))./M[2])) +
        sum(vaporPorts_comp1.m_flow./M[1]) +
        sum(vaporPorts_comp2.m_flow./M[2])
        "Steady-state balance of overall amount of substances";

    end if;

  else
    if avoid_events then
      der_n = sum(vaporPort.m_flow .* (
          noEvent(actualStream(vaporPort.xi_outflow[1]))./M[1] .+
          (1 .- noEvent(actualStream(vaporPort.xi_outflow[1])))./M[2])) +
        sum(liquidPort.m_flow .* (
          noEvent(actualStream(liquidPort.xi_outflow[1]))./M[1] .+
          (1 .- noEvent(actualStream(liquidPort.xi_outflow[1])))./M[2])) +
        sum(vaporPorts_comp1.m_flow./M[1]) +
        sum(vaporPorts_comp2.m_flow./M[2])
        "Transient balance of overall amount of substances";

    else
      der_n =  sum(vaporPort.m_flow .* (
          actualStream(vaporPort.xi_outflow[1])./M[1] .+
          (1 .- actualStream(vaporPort.xi_outflow[1]))./M[2])) +
        sum(liquidPort.m_flow .* (
          actualStream(liquidPort.xi_outflow[1])./M[1] .+
          (1 .- actualStream(liquidPort.xi_outflow[1]))./M[2])) +
        sum(vaporPorts_comp1.m_flow./M[1]) +
        sum(vaporPorts_comp2.m_flow./M[2])
        "Transient balance of overall amount of substances";

    end if;

  end if;

  if type_independentMassBalances ==
    Internals.Types.BalanceEquations.SteadyState_FreeInitial then
    if avoid_events then
      0 = 1/n*(
        sum(vaporPort.m_flow.*noEvent(actualStream(vaporPort.xi_outflow[1]))./M[1]) +
        sum(liquidPort.m_flow.*noEvent(actualStream(liquidPort.xi_outflow[1]))./M[1]) +
        sum(vaporPorts_comp1.m_flow./M[1]) - z_i[1]*der_n)
        "Steady-state balance of change of independent amounts of substances";

    else
      0 = 1/n*(
        sum(vaporPort.m_flow.*actualStream(vaporPort.xi_outflow[1])./M[1]) +
        sum(liquidPort.m_flow.*actualStream(liquidPort.xi_outflow[1])./M[1]) +
        sum(vaporPorts_comp1.m_flow./M[1]) - z_i[1]*der_n)
        "Steady-state balance of change of independent amounts of substances";

    end if;

  else
    if avoid_events then
      der(z_i[1]) = 1/n*(
        sum(vaporPort.m_flow.*noEvent(actualStream(vaporPort.xi_outflow[1]))./M[1]) +
        sum(liquidPort.m_flow.*noEvent(actualStream(liquidPort.xi_outflow[1]))./M[1]) +
        sum(vaporPorts_comp1.m_flow./M[1]) - z_i[1]*der_n)
        "Transient balance of change of independent amounts of substances";

    else
      der(z_i[1]) = 1/n*(
        sum(vaporPort.m_flow.*actualStream(vaporPort.xi_outflow[1])./M[1]) +
        sum(liquidPort.m_flow.*actualStream(liquidPort.xi_outflow[1])./M[1]) +
        sum(vaporPorts_comp1.m_flow./M[1]) - z_i[1]*der_n)
        "Transient balance of change of independent amounts of substances";

    end if;

  end if;

  for j in 1:nPorts_Liquid loop
    liquidPort[j].xi_outflow = {(flash_calculation.x_m[i] * M[i] /
      sum(flash_calculation.x_m .* M)) for i in 1:no_components-1}
      "Set outflowing mass fractions of independent components at vapor port:
       Convert from molar to specific";
  end for;

  for j in 1:nPorts_Vapor loop
    vaporPort[j].xi_outflow = {(flash_calculation.y_m[i] * M[i] /
      sum(flash_calculation.y_m .* M)) for i in 1:no_components-1}
      "Set outflowing mass fractions of independent components at vapor port:
       Convert from molar to specific";
  end for;

  //
  // Belance equations for energy
  //
  U = u_m * n
    "Molar internal energy";

  if type_energyBalance ==
    Internals.Types.BalanceEquations.SteadyState_FreeInitial then
    der_U = 0
      "Steady-state energy balance";

    if avoid_events then
      0 = sum(vaporPort.m_flow.*noEvent(actualStream(vaporPort.h_outflow))) +
        sum(liquidPort.m_flow.*noEvent(actualStream(liquidPort.h_outflow))) +
        sum(vaporPorts_comp1.m_flow.*noEvent(actualStream(vaporPorts_comp1.h_outflow))) +
        sum(vaporPorts_comp2.m_flow.*noEvent(actualStream(vaporPorts_comp2.h_outflow))) +
        heatPort.Q_flow
        "Steady-state energy balance";

    else
      0 = sum(vaporPort.m_flow.*actualStream(vaporPort.h_outflow)) +
        sum(liquidPort.m_flow.*actualStream(liquidPort.h_outflow)) +
        sum(vaporPorts_comp1.m_flow.*actualStream(vaporPorts_comp1.h_outflow)) +
        sum(vaporPorts_comp2.m_flow.*actualStream(vaporPorts_comp2.h_outflow)) +
        heatPort.Q_flow
        "Steady-state energy balance";

    end if;

  else
    if avoid_events then
      der_U = sum(vaporPort.m_flow.*noEvent(actualStream(vaporPort.h_outflow))) +
        sum(liquidPort.m_flow.*noEvent(actualStream(liquidPort.h_outflow))) +
        sum(vaporPorts_comp1.m_flow.*noEvent(actualStream(vaporPorts_comp1.h_outflow))) +
        sum(vaporPorts_comp2.m_flow.*noEvent(actualStream(vaporPorts_comp2.h_outflow))) +
        heatPort.Q_flow
        "Transient energy balance";

    else
      der_U = sum(vaporPort.m_flow.*actualStream(vaporPort.h_outflow)) +
        sum(liquidPort.m_flow.*actualStream(liquidPort.h_outflow)) +
        sum(vaporPorts_comp1.m_flow.*actualStream(vaporPorts_comp1.h_outflow)) +
        sum(vaporPorts_comp2.m_flow.*actualStream(vaporPorts_comp2.h_outflow)) +
        heatPort.Q_flow
        "Transient energy balance";

    end if;

  end if;

  for j in 1:nPorts_Liquid loop
    liquidPort[j].h_outflow = if use_stateLimiter then
      flash_calculation.h_liq_avg_m / sum(flash_calculation.x_m .* M) - dh else
      flash_calculation.h_liq_avg_m / sum(flash_calculation.x_m .* M)
      "Set outflowing enthalpy at liquid port: Convert from molar to specific";
  end for;

  for j in 1:nPorts_Vapor loop
    vaporPort[j].h_outflow = if use_stateLimiter then
      flash_calculation.h_vap_avg_m / sum(flash_calculation.y_m .* M) + dh else
      flash_calculation.h_vap_avg_m / sum(flash_calculation.y_m .* M)
      "Set outflowing enthalpy at vapor port: Convert from molar to specific";
  end for;

  for i in 1:nPorts_Vapor_comp1 loop
    vaporPorts_comp1[i].h_outflow = if use_stateLimiter then
      flash_calculation.h_vap_m[1]/M[1] + dh else flash_calculation.h_vap_m[1]/M[1]
      "Set outflowing enthalpy at vapor port of component 1:
       Convert from molar to specific";
  end for;

  for i in 1:nPorts_Vapor_comp2 loop
    vaporPorts_comp2[i].h_outflow = if use_stateLimiter then
      flash_calculation.h_vap_m[2]/M[2] + dh else flash_calculation.h_vap_m[2]/M[2]
      "Set outflowing enthalpy at vapor port of component 2:
       Convert from molar to specific";
  end for;

  //
  // Calculation of further variables
  //
  rho = 1 / (v_m / flash_calculation.M_avg)
    "Density of fluid in phase seperator";

  h = h_m / flash_calculation.M_avg
    "Specific internal energy of fluid in phase seperator";
  u = u_m / flash_calculation.M_avg
    "Specific internal energy of fluid in phase seperator";

  q = (1/rho - flash_calculation.v_liq_avg_m / sum(flash_calculation.x_m .* M)) /
    (flash_calculation.v_vap_avg_m / sum(flash_calculation.y_m .* M) -
     flash_calculation.v_liq_avg_m / sum(flash_calculation.x_m .* M))
    "Vapor mass fraction";

  l_liq = n_liq * flash_calculation.v_liq_avg_m / A
    "Liquid filling height";

  //
  // Annotations
  //
  annotation (Icon(graphics={
        Ellipse(
          extent={{-24,78},{-36,66}},
          lineColor={217,67,180},
          lineThickness=0.5,
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{8,72},{-4,60}},
          lineColor={217,67,180},
          lineThickness=0.5,
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{38,72},{26,60}},
          lineColor={217,67,180},
          lineThickness=0.5,
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{58,88},{46,76}},
          lineColor={217,67,180},
          lineThickness=0.5,
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{56,56},{44,44}},
          lineColor={217,67,180},
          lineThickness=0.5,
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-14,56},{-26,44}},
          lineColor={217,67,180},
          lineThickness=0.5,
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-48,80},{-60,68}},
          lineColor={217,67,180},
          lineThickness=0.5,
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-36,-16},{-48,-28}},
          lineColor={217,67,180},
          lineThickness=0.5,
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-30,-62},{-42,-74}},
          lineColor={217,67,180},
          lineThickness=0.5,
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-10,-34},{-22,-46}},
          lineColor={217,67,180},
          lineThickness=0.5,
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{42,-10},{30,-22}},
          lineColor={217,67,180},
          lineThickness=0.5,
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{6,-14},{-6,-26}},
          lineColor={217,67,180},
          lineThickness=0.5,
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{42,-66},{30,-78}},
          lineColor={217,67,180},
          lineThickness=0.5,
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{42,-34},{30,-46}},
          lineColor={217,67,180},
          lineThickness=0.5,
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{20,-40},{8,-52}},
          lineColor={217,67,180},
          lineThickness=0.5,
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{8,-62},{-4,-74}},
          lineColor={217,67,180},
          lineThickness=0.5,
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-38,-40},{-50,-52}},
          lineColor={217,67,180},
          lineThickness=0.5,
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid)}), Documentation(revisions="<html>
<ul>
  <li>
  January 13, 2021, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>", info="<html>
<p>
A short introduction.
</p>
<h4>Main equations</h4>
<p>
xxx
</p>
<h4>Assumptions and limitations</h4>
<p>
xxx
</p>
<h4>Typical use and important parameters</h4>
<p>
xxx
</p>
<h4>Options</h4>
<p>
xxx
</p>
<h4>Dynamics</h4>
<p>
Describe which states and dynamics are present in the model
and which parameters may be used to influence them.
This need not be added in partial classes.
</p>
<h4>Validation</h4>
<p>
Describe whether the validation was done using
analytical validation, comparative model validation
or empirical validation.
</p>
<h4>Implementation</h4>
<p>
xxx
</p>
<h4>References</h4>
<p>
xxx
</p>
</html>"));
end partialBinaryPhaseSeperator_GE;
