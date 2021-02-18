within TransHeat.Components.HeatExchangers.Recooler.BaseClasses;
partial model partialDryCooler
  "Base model for all dry coolers cooling liquid media against ambient air"
  extends HeatExchangers.BaseClasses.partialHeatExchanger(
    final type_overallMassBalance=
      Internals.Types.BalanceEquations.SteadyState_FreeInitial,
    final type_independentMassBalances=
      Internals.Types.BalanceEquations.SteadyState_FreeInitial,
    final type_energyBalance=
      Internals.Types.BalanceEquations.SteadyState_FreeInitial,
    final xiInitial);

  //
  // Definition of general parameters
  //
  parameter Modelica.SIunits.Pressure p_air = 1.01325e5
    "Ambient pressure (i.e., used to calculate properties of air)"
    annotation (Dialog(tab="General", group="Ambient Conditions"));
  parameter Modelica.SIunits.Temperature T_air_in = 273.15 + 25
    "Ambient temperature (i.e., used to calculate properties of air)"
    annotation (Dialog(tab="General", group="Ambient Conditions"));

  replaceable parameter Recooler.Parametrization.DryCooler_Guenther_GFHC_WD_063
    typeDryRecooler constrainedby
    Recooler.BaseClasses.partialParametrizationRecord
    "Paremetrization record of recooler"
    annotation (Dialog(tab="General", group="Recooler Specifications"),
                Evaluate=true,
                choicesAllMatching = true);
  parameter Real scaleFactor = 1
    "Scaling factor for recooler: In reality, only integers are sound since
    they correspond to number of fans"
    annotation (Dialog(tab="General", group="Recooler Specifications"));
  parameter Integer flowDirection = 1
    "Definition of flow direction of liquid stream: Relevant for energy
     balance"
    annotation (Dialog(tab="General", group="Recooler Specifications"),
                choices(choice=1 "A_to_B",
                        choice=2 "B_to_A",
                        choice=3 "Actual flow direction"));

  //
  // Definition of scaled specification parameters
  //
protected
  final parameter Modelica.SIunits.MassFlowRate m_flow_nom=
    typeDryRecooler.m_flow_nom * scaleFactor
    "Scaled nominal mass flow rate of liquid"
    annotation (HideResult=true);
  final parameter Modelica.SIunits.VolumeFlowRate V_flow_air_max=
    typeDryRecooler.V_flow_air_max * scaleFactor
    "Scaled maximum volume flow rate of air"
    annotation (HideResult=true);
  final parameter Modelica.SIunits.Power  P_fan_max=
    typeDryRecooler.P_fan_max * scaleFactor
    "Scaled maximum electrical power consumption of fan unit"
    annotation (HideResult=true);
  //
  // Definition of variables
  //
public
  Modelica.SIunits.ThermalConductance UA_internal
    "Internal effective heat trasfer coefficient (i.e., liquid side)";
  Modelica.SIunits.ThermalConductance UA_external
    "External effective heat trasfer coefficient (i.e., air side)";

  Real C_air(unit="W/K")
    "Heat capacity rate of air";
  Real C_liquid(unit="W/K")
    "Heat capacity rate of liquid";
  Real C_min(unit="W/K") = min(C_air, C_liquid)
    "Minimum heat capacity rate";
  Real C_max(unit="W/K") = max(C_air, C_liquid)
    "Maximum heat capacity rate";
  Real C_ratio(unit="W/K") = C_min/C_max
    "Ratio between minimum and maximum heat capacity rates";

  Real NTU(unit="1")
    "Number of transfer units";
  Real efficiency(unit="1")
    "Efficiency of dry cooler";

  Modelica.SIunits.HeatFlowRate Q_flow_max
    "Maximum heat flow rate that could be transferred";
  Modelica.SIunits.HeatFlowRate Q_flow
    "Actual heat flow rate that is transferred from liquid to air";

  Modelica.SIunits.MassFlowRate m_flow_air
    "Mass flow rate of air";
  Modelica.SIunits.VolumeFlowRate V_flow_air
    "Volume flow rate of air";

  Modelica.SIunits.PressureDifference dp
    "Pressure drop at liquid side";

  Modelica.SIunits.Power P_el_fans
    "Total electrical power consumption of fan unit";

protected
  Modelica.SIunits.Temperature T_fluid_in
    "Inlet temperature of liquid fluid";
  Modelica.SIunits.SpecificHeatCapacity cp_fluid_in
    "Specific heat capacity of liquid fluid at inlet";
  Modelica.SIunits.DynamicViscosity eta_fluid_in
    "Dynamic viscosity of liquid fluid at inlet";

  Modelica.SIunits.Temperature T_air_out
    "Outlet temperature of air";
  Modelica.SIunits.Density d_air_in
    "Density of air at inlet";
  Modelica.SIunits.SpecificHeatCapacity cp_air_in
    "Specific heat capacity of air at inlet";

  //
  // Definition of connectors
  //
public
  Modelica.Blocks.Interfaces.RealInput relativeFanSpeed
    "Input defining volume flow rate of air related to its maximum value"
    annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=90,
        origin={0,-60}), iconTransformation(
        extent={{-10,-10},{10,10}},
        rotation=90,
        origin={0,-60})));

equation
  //
  // Momentum balance
  //
  dp = port_a.p - port_b.p
    "Momentum balance";

  //
  // Mass balance
  //
  0 = port_a.m_flow + port_b.m_flow
    "Steady state mass balance of liquid stream";

  port_a.xi_outflow = inStream(port_b.xi_outflow)
    "Stream variable: Trivial equation since no change of mass fractions";
  port_b.xi_outflow = inStream(port_a.xi_outflow)
    "Stream variable: Trivial equation since no change of mass fractions";

  //
  // Energy balance
  //
  port_a.h_outflow = inStream(port_b.h_outflow) - Q_flow / port_b.m_flow
    "Steady-state energy balance depends on the flow direction";
  port_b.h_outflow = inStream(port_a.h_outflow) - Q_flow / port_a.m_flow
    "Steady-state energy balance depends on the flow direction";

  T_air_out = T_air_in + Q_flow/scaleFactor/C_air
    "Outlet temperature of air: Rescaling (see calculation of C_air)";

  //
  // NTU-method for heat exchangers
  //
  V_flow_air = V_flow_air_max * relativeFanSpeed
    "Calculate actual volume flow of air (i.e., corresponds to load of dry
     cooler)";
  m_flow_air = V_flow_air * d_air_in
    "Mass flow rate of air";

  UA_internal = 2*typeDryRecooler.delta *
    (((abs(port_a.m_flow)/scaleFactor)^0.8)/(eta_fluid_in^0.5))
    "Internal effective heat transfer coefficient: Division by scaling factor
     since mass flow rate is devided equally between fan units";
  UA_external = 0.35*typeDryRecooler.gamma*cp_air_in *
    ((m_flow_air/scaleFactor)^0.8)
    "External effective heat transfer coefficient: Division by scaling factor
     since mass flow rate is devided equally between fan units";

  C_air = m_flow_air/scaleFactor * cp_air_in
    "Heat capacity rate of air: Division by scaling factor
     since mass flow rate is devided equally between fan units";
  C_liquid = abs(port_a.m_flow)/scaleFactor * cp_fluid_in
    "Heat capacity rate of liquid: Division by scaling factor
     since mass flow rate is devided equally between fan units";

  NTU = (UA_external*UA_internal/(UA_external+UA_internal))/C_min
    "Number of transfer units";
  efficiency = (1-exp(-NTU*(1-C_ratio)))/(1-C_ratio*exp(-NTU*(1-C_ratio)))
    "Efficiency of dry cooler: Counter-flow arrangement";

  Q_flow_max = C_min*(T_fluid_in-T_air_in)*scaleFactor
    "Maximum heat flow rate that could be transferred theoretically:
     Rescaling (see calculation of C_i)";
  Q_flow = Q_flow_max*efficiency
    "Actual heat flow rate that is transferred";

  //
  // Apply affinity laws for pressure drop and power consumption calculations
  //
  dp = typeDryRecooler.pressureDrop_nom *
    Internals.Numerics.squareFunction_noEvent(abs(port_a.m_flow), m_flow_nom/100) /
    (m_flow_nom^2)
    "Pressure drop of liquid stream";

  P_el_fans = ((V_flow_air/V_flow_air_max)^3) * P_fan_max
    "Total electrical power consumption of fan unit";

  //
  // Annotations
  //
  annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
        Polygon(
          points={{-100,40},{-100,-40},{-60,-60},{60,-60},{100,-40},{100,40},{60,
              60},{-60,60},{-100,40}},
          lineColor={0,0,0},
          lineThickness=0.5,
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid),
        Line(
          points={{-100,0},{-80,60},{-60,-60},{-40,60},{-20,-60},{0,60},{20,-60},
              {40,60},{60,-60},{80,60},{98,0}},
          color={28,108,200},
          thickness=1,
          smooth=Smooth.Bezier),
        Line(
          points={{0,-10},{0,10}},
          color={244,125,35},
          thickness=0.5,
          smooth=Smooth.Bezier,
          arrow={Arrow.Filled,Arrow.None},
          origin={-60,-46},
          rotation=180),
        Line(
          points={{0,-10},{0,10}},
          color={244,125,35},
          thickness=0.5,
          smooth=Smooth.Bezier,
          arrow={Arrow.Filled,Arrow.None},
          origin={-40,-46},
          rotation=180),
        Line(
          points={{0,-10},{0,10}},
          color={244,125,35},
          thickness=0.5,
          smooth=Smooth.Bezier,
          arrow={Arrow.Filled,Arrow.None},
          origin={-20,-46},
          rotation=180),
        Line(
          points={{0,-10},{0,10}},
          color={244,125,35},
          thickness=0.5,
          smooth=Smooth.Bezier,
          arrow={Arrow.Filled,Arrow.None},
          origin={0,-46},
          rotation=180),
        Line(
          points={{0,-10},{0,10}},
          color={244,125,35},
          thickness=0.5,
          smooth=Smooth.Bezier,
          arrow={Arrow.Filled,Arrow.None},
          origin={20,-46},
          rotation=180),
        Line(
          points={{0,-10},{0,10}},
          color={244,125,35},
          thickness=0.5,
          smooth=Smooth.Bezier,
          arrow={Arrow.Filled,Arrow.None},
          origin={40,-46},
          rotation=180),
        Line(
          points={{0,-10},{0,10}},
          color={244,125,35},
          thickness=0.5,
          smooth=Smooth.Bezier,
          arrow={Arrow.Filled,Arrow.None},
          origin={60,-46},
          rotation=180),
        Line(
          points={{0,-10},{0,10}},
          color={238,46,47},
          thickness=0.5,
          smooth=Smooth.Bezier,
          arrow={Arrow.Filled,Arrow.None},
          origin={-60,46},
          rotation=180),
        Line(
          points={{0,-10},{0,10}},
          color={238,46,47},
          thickness=0.5,
          smooth=Smooth.Bezier,
          arrow={Arrow.Filled,Arrow.None},
          origin={-40,46},
          rotation=180),
        Line(
          points={{0,-10},{0,10}},
          color={238,46,47},
          thickness=0.5,
          smooth=Smooth.Bezier,
          arrow={Arrow.Filled,Arrow.None},
          origin={-20,46},
          rotation=180),
        Line(
          points={{0,-10},{0,10}},
          color={238,46,47},
          thickness=0.5,
          smooth=Smooth.Bezier,
          arrow={Arrow.Filled,Arrow.None},
          origin={0,46},
          rotation=180),
        Line(
          points={{0,-10},{0,10}},
          color={238,46,47},
          thickness=0.5,
          smooth=Smooth.Bezier,
          arrow={Arrow.Filled,Arrow.None},
          origin={20,46},
          rotation=180),
        Line(
          points={{0,-10},{0,10}},
          color={238,46,47},
          thickness=0.5,
          smooth=Smooth.Bezier,
          arrow={Arrow.Filled,Arrow.None},
          origin={40,46},
          rotation=180),
        Line(
          points={{0,-10},{0,10}},
          color={238,46,47},
          thickness=0.5,
          smooth=Smooth.Bezier,
          arrow={Arrow.Filled,Arrow.None},
          origin={60,46},
          rotation=180),
        Ellipse(
          extent={{-60,64},{0,58}},
          lineColor={0,0,0},
          fillColor={0,0,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{0,64},{60,58}},
          lineColor={0,0,0},
          fillColor={0,0,0},
          fillPattern=FillPattern.Solid)}),                      Diagram(
        coordinateSystem(preserveAspectRatio=false)),
    Documentation(revisions="<html>
<ul>
  <li>
  January 14, 2021, by Mirko Engelpracht:<br/>
  First implementation, using the basic model developed by Andrej Gibelhaus in 2018.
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
end partialDryCooler;
