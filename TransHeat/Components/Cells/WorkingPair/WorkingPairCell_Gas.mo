within TransHeat.Components.Cells.WorkingPair;
model WorkingPairCell_Gas
  "Model for working pair cell using gas media models"

  //
  // Definition of parameters
  //
  parameter Modelica.SIunits.Mass m_sorbent = 2.5
    "MAss of dry sorbent"
    annotation(Dialog(tab="General",group="Working Pair"));
  parameter Modelica.SIunits.SpecificHeatCapacity c_sorbent = 1000
    "Constant heat capacity of sorbent"
    annotation(Dialog(tab="General",group="Working Pair"));

  parameter Boolean type_initial = true
    "= true, if xInitial is used otherwise pInitial is used"
    annotation(Dialog(group = "General", tab = "Initialisation"),
      choices(choice=true "Use loading (x) as initilization parameter",
      choice=false "Use pressure (p) as initilization parameter"));

  parameter Modelica.SIunits.Pressure pInitial = 100
    "Initial value for equilibrium pressure"
    annotation(Dialog(group = "Initialisation", tab = "Initialisation",
      enable = not type_initial));
  parameter Modelica.SIunits.Temperature TInitial = 298.15
    "Initial value for equilibrium temperature"
    annotation(Dialog(group = "Initialisation", tab = "Initialisation"));
  parameter Real xInitial(unit="kg/kg") = 0.2
    "Initial value for equilibrium loading"
    annotation(Dialog(group = "Initialisation", tab = "Initialisation"),
      enable = type_initial);

  parameter Boolean use_stateLimiter = true
    "= true, if limiter is used for pressure of media object *_pT"
    annotation(Dialog(group = "Numerics", tab = "Advanced",
      enable = use_state_pT));

  parameter Modelica.SIunits.Pressure p_min = 10
    "Minimal pressure used as state variable for *_pT media models"
    annotation(Dialog(tab = "Advanced", group = "Limits",
      enable = use_state_pT and use_stateLimiter));

  parameter Boolean steadyStateContinuity = false
    "Handling of the continuity equation"
    annotation(Dialog(tab = "Advanced", group = "Numerics"));

  parameter TILMedia.GasTypes.BaseGas
    gasType = sim.gasType1
    "VLE type"
    annotation(Dialog(tab = "SIM", group = "SIM"),choices(
               choice = sim.gasType1 "Gas 1 as defined in SIM",
               choice = sim.gasType2 "Gas 2 as defined in SIM",
               choice = sim.gasType3 "Gas 3 as defined in SIM"));

  //
  // Definition of system information manager
  //
protected
  outer TIL.SystemInformationManager sim
    "System information manager"
     annotation(Placement(transformation(extent={{80,80},{100,100}},
                                                                  rotation=0)));

  //
  // Definition of models
  //
public
  replaceable model WorkingPair =
    Media.WorkingPair.WillBeRemovedSoon.H2O_Zeolite5A_Wang_Gas
    constrainedby Media.WorkingPair.WillBeRemovedSoon.partialWorkingPair_Gas(
      final x_adsorpt=x,
      final T_adsorpt=T,
      final c_sorbent=c_sorbent,
      final use_pInitial= not type_initial,
      final pInitial=pInitial,
      final gasType=gasType,
      final use_stateLimiter=use_stateLimiter,
      final p_min=p_min)
    "Working pair model"
    annotation(Dialog(tab="General",group="Working Pair"),
      choicesAllMatching = true);

  //
  // Instantiation of models
  //
  WorkingPair workingPair
    "Working pair model"
    annotation (Placement(transformation(extent={{-10,-10},{10,10}})));

  //
  // Definition of connectors
  //
  TIL.Connectors.GasPort gasPortA(
    final gasType=gasType)
    "VLE port A"
    annotation (Placement(transformation(extent={{-80,-10},{-60,10}})));
  TIL.Connectors.GasPort gasPortB(
    final gasType=gasType)
    "VLE port B"
    annotation (Placement(transformation(extent={{40,-10},{60,10}})));
  TIL.Connectors.HeatPort heatPortA
    "Heat port A"
    annotation (Placement(transformation(extent={{-10,-70},{10,-50}})));
  TIL.Connectors.HeatPort heatPortB
    "Heat port B"
    annotation (Placement(transformation(extent={{-10,50},{10,70}})));

  //
  // Definition of outputs
  //
public
  output Modelica.SIunits.Pressure p
    "Equilibrium pressure of adsorbate"
    annotation(Dialog(tab="General",group="Outputs",enable=false));
  output Modelica.SIunits.Temperature T
    "Equilibrium temperature of adsorbate"
    annotation(Dialog(tab="General",group="Outputs",enable=false));
  output Real x(unit="kg/kg")
    "Equilibrium loading of adsorbate"
    annotation(Dialog(tab="General",group="Outputs",enable=false));

initial equation
  //
  // Check for initialisation type
  //
  if type_initial then
    x = xInitial;

  else
    p = pInitial;

  end if;

  T = TInitial;

equation
  //
  // Momentum balance
  //
  p = workingPair.p_adsorpt
    "Equilibrium pressure derived from isotherm";

  gasPortA.p = p
    "No pressure loss";
  gasPortB.p = p
    "No pressure loss";

  //
  // Energy balance
  //
  der(T) = 1 / (m_sorbent*workingPair.dudT_x) *
    (gasPortA.m_flow*noEvent(actualStream(gasPortA.h_outflow)) -
    gasPortA.m_flow*workingPair.u_adsorpt +
    gasPortB.m_flow*noEvent(actualStream(gasPortB.h_outflow)) -
    gasPortB.m_flow*workingPair.u_adsorpt +
    heatPortA.Q_flow + heatPortB.Q_flow)
    "Energy balance assuming adsorbate = sorbens + adsorpt";

  gasPortA.h_outflow = workingPair.h_sorptive
    "Assuming homogeneous working pair properties";
  gasPortB.h_outflow = workingPair.h_sorptive
    "Assuming homogeneous working pair properties";

  //
  // Mass balance
  //
  if steadyStateContinuity then
    der(x) = 0
      "Steady state balance";
  else
    der(x) = 1/m_sorbent * (gasPortA.m_flow + gasPortB.m_flow)
      "Mass balance with loading as differential state";
  end if;

  gasPortA.xi_outflow = fill(1, gasType.nc-1)
    "Assuming homogeneous working pair properties. Attention: Only pure gases!";
  gasPortB.xi_outflow = fill(1, gasType.nc-1)
    "Assuming homogeneous working pair properties. Attention: Only pure gases!";

  //
  // Heat ports
  //
  heatPortA.T = T
    "Trivial equation";
  heatPortB.T = T
    "Trivial equation";

  //
  // Annotations
  //
  annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
        Ellipse(
          extent={{-100,100},{-80,80}},
          lineColor={0,0,0},
          lineThickness=0.5,
          fillColor={0,0,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-100,-20},{-80,-40}},
          lineColor={0,0,0},
          lineThickness=0.5,
          fillColor={0,0,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-40,-80},{-20,-100}},
          lineColor={0,0,0},
          lineThickness=0.5,
          fillColor={0,0,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{80,-80},{100,-100}},
          lineColor={0,0,0},
          lineThickness=0.5,
          fillColor={0,0,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{20,100},{40,80}},
          lineColor={0,0,0},
          lineThickness=0.5,
          fillColor={0,0,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-40,40},{-20,20}},
          lineColor={0,0,0},
          lineThickness=0.5,
          fillColor={0,0,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{20,-20},{40,-40}},
          lineColor={0,0,0},
          lineThickness=0.5,
          fillColor={0,0,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{80,40},{100,20}},
          lineColor={0,0,0},
          lineThickness=0.5,
          fillColor={0,0,0},
          fillPattern=FillPattern.Solid),
        Line(
          points={{-90,90},{30,90},{90,30},{90,-90},{30,-30},{-90,-30},{-90,90},
              {-30,30},{-30,-90},{90,-90}},
          color={0,0,0},
          thickness=0.5),
        Line(
          points={{-30,30},{92,30}},
          color={0,0,0},
          thickness=0.5),
        Line(
          points={{-92,-30}},
          color={0,0,0},
          thickness=0.5),
        Line(
          points={{-90,-30},{-30,-90}},
          color={0,0,0},
          thickness=0.5),
        Line(
          points={{30,90},{30,-30}},
          color={0,0,0},
          thickness=0.5),
        Ellipse(
          extent={{-60,-40},{-48,-52}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-48,-32},{-36,-44}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-42,-48},{-30,-60}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-30,-36},{-18,-48}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-16,-32},{-4,-44}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{14,-38},{26,-50}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{32,-48},{44,-60}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{48,-64},{60,-76}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-22,-54},{-10,-66}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-74,-32},{-62,-44}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-44,-62},{-32,-74}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-28,-68},{-16,-80}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-14,-76},{-2,-88}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-2,-68},{10,-80}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{14,-76},{26,-88}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{12,-60},{24,-72}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{28,-74},{40,-86}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{26,-60},{38,-72}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{0,-36},{12,-48}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{44,-76},{56,-88}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{62,-74},{74,-86}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-76,88},{-64,76}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-50,88},{-38,76}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-62,80},{-50,68}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-44,72},{-32,60}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-46,58},{-34,46}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-30,52},{-18,40}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-24,66},{-12,54}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-32,84},{-20,72}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-18,88},{-6,76}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-2,84},{10,72}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{12,82},{24,70}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{30,72},{42,60}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{24,60},{36,48}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{10,60},{22,48}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-4,52},{8,40}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-16,44},{-4,32}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{12,44},{24,32}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{26,46},{38,34}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{42,44},{54,32}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{46,56},{58,44}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{60,46},{72,34}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid)}),                      Diagram(
        coordinateSystem(preserveAspectRatio=false), graphics={Line(
          points={{-20,20},{-20,-20}},
          color={0,0,0},
          arrow={Arrow.Open,Arrow.Open}), Text(
          extent={{-20,10},{20,-10}},
          lineColor={0,0,0},
          textString="Equilibrium",
          origin={-30,0},
          rotation=90)}));
end WorkingPairCell_Gas;
