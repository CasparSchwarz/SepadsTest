within TransHeat.Components.Cells.BaseClasses;
partial model PartialMultiWPairCell
  "Base model for all working pair cells describing multi-component adsorption"
  extends PartialWorkingPairCell(
    no_components = 2,
    redeclare final model WorkingPair = MultiWPair);

  //
  // Definition of general parameters
  //
  replaceable model MultiWPair =
    Media.WorkingPair.MultiComponent.BaseClasses.PartialMultiWPair
    constrainedby
    Media.WorkingPair.MultiComponent.BaseClasses.PartialMultiWPair(
      final T_adsorpt=T,
      final p_adsorpt=p,
      final x_adsorpt=x)
    "Working pair model"
    annotation (Dialog(tab="General",group="Working Pair"),
                choicesAllMatching = true,
                Evaluate=true,
                HideResult=true);

  //
  // Definition of parameters describing the initialisation
  //
  parameter Real[no_components] xInitial(unit="kg/kg")=
    fill(0.2, no_components)
    "Initial values for equilibrium loadings"
    annotation (Dialog(group = "Initial Values", tab = "Initialisation"),
                HideResult=true);

  parameter Modelica.SIunits.MassFlowRate[no_components] m_flowInitial=
    fill(1e-4, no_components)
    "Start values for mass flow rates"
    annotation (Dialog(tab="Initialisation", group="Start Values"),
                HideResult = true);
  parameter Modelica.SIunits.Pressure[no_components] pStart=
    fill(100, no_components)
    "Start values for equilibrium pressures"
    annotation (Dialog(group = "Start Values", tab = "Initialisation"),
                HideResult=true);

  //
  // Definition of outputs
  //
  output Modelica.SIunits.Pressure[no_components] p(
    start = pStart)
    "Equilibrium pressures of adsorbate"
    annotation (Dialog(tab="General",group="Outputs",enable=false));
  output Real[no_components] x(
    unit="kg/kg",
    start=xInitial)
    "Equilibrium loadings of adsorbate"
    annotation (Dialog(tab="General",group="Outputs",enable=false));

  //
  // Definition of ports
  //
  replaceable Connectors.BaseClasses.PartialMediaConnector[no_components] port_a(
    each final no_components=1,
    m_flow(start = m_flowInitial))
    "Inlet fluid ports at design direction"
    annotation (Placement(transformation(extent={{-80,-10},{-60,10}})));
  replaceable Connectors.BaseClasses.PartialMediaConnector[no_components] port_b(
    each final no_components=1,
    m_flow(start = -m_flowInitial))
    "Outlet fluid ports at design direction"
    annotation (Placement(transformation(extent={{42,-10},{62,10}})));

initial equation
  if type_massBalance ==
    Internals.Types.BalanceEquations.Transient_FixedInitial then
    x = xInitial
      "Equilibrium loadings of adsorbate";

  elseif type_massBalance ==
    Internals.Types.BalanceEquations.Transient_SteadyStateInitial then
    der(x) = fill(0, no_components)
      "Equilibrium loadings of adsorbate";

  end if;

equation
  //
  // Assertations
  //
  assert(no_components >= 2, "At least two components are required for
    multicimponent-adsorption working pair cell!");

  //
  // Momentum balance
  //
  port_a.p = p
    "Homogeneous working pair cell";
  port_b.p = p
    "Homogeneous working pair cell";

  //
  // Energy balance
  //
  if type_energyBalance ==
    Internals.Types.BalanceEquations.SteadyState_FreeInitial then
    if avoid_events then
      0 = sum(port_a.m_flow.*noEvent(actualStream(port_a.h_outflow))) +
        sum(port_b.m_flow.*noEvent(actualStream(port_b.h_outflow))) +
        heatPort_a.Q_flow + heatPort_b.Q_flow
        "Steady-state energy balance assuming adsorbate = sorbens + adsorpt";

    else
      0 = sum(port_a.m_flow.*actualStream(port_a.h_outflow)) +
        sum(port_b.m_flow.*actualStream(port_b.h_outflow)) +
        heatPort_a.Q_flow + heatPort_b.Q_flow
        "Steady-state energy balance assuming adsorbate = sorbens + adsorpt";

    end if;

  else
    if avoid_events then
      sum(workingPair.du_avg_dT_x)*der(T) =
        (sum(port_a.m_flow.*noEvent(actualStream(port_a.h_outflow))) +
        sum(port_b.m_flow.*noEvent(actualStream(port_b.h_outflow))) +
        heatPort_a.Q_flow + heatPort_b.Q_flow) / m_sorbent -
        sum(workingPair.du_avg_dx_T*der(x))
        "Transient energy balance assuming adsorbate = sorbens + adsorpt";

    else
      sum(workingPair.du_avg_dT_x)*der(T) =
        (sum(port_a.m_flow.*actualStream(port_a.h_outflow)) +
        sum(port_b.m_flow.*actualStream(port_b.h_outflow)) +
        heatPort_a.Q_flow + heatPort_b.Q_flow) / m_sorbent -
        sum(workingPair.du_avg_dx_T*der(x))
        "Transient energy balance assuming adsorbate = sorbens + adsorpt";

    end if;

  end if;

  port_a.h_outflow = workingPair.h_sorptive
    "Homogeneous working pair cell";
  port_b.h_outflow = workingPair.h_sorptive
    "Homogeneous working pair cell";

  //
  // Mass balance
  //
  if type_massBalance ==
    Internals.Types.BalanceEquations.SteadyState_FreeInitial then
    fill(0, no_components) = 1./m_sorbent .* (port_a.m_flow .+ port_b.m_flow)
      "Steady-state mass balance";

  else
    der(x) = 1./m_sorbent .* (port_a.m_flow .+ port_b.m_flow)
      "Transient mass balance with loading as differential state";
  end if;

  //
  // Annotations
  //
  annotation (Documentation(revisions="<html>
<ul>
  <li>
  January 12, 2021, by Mirko Engelpracht:<br/>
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
end PartialMultiWPairCell;
