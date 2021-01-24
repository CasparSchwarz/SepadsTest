within TransHeat.WillBeRemoved.A_old.Paper2019_AdHT_AdsorberDesign;
model IdealAdsorptionHeatTransformer_5X
  "Model of ideal adsorption heat transformer used with MUSCOD"

  //
  // Definition of parameters
  //
  parameter Integer nCells_sorbent(min=1)=15
    "Discretization number of working pair cells (must be a facotr of nCells_wall)"
    annotation(Dialog(tab = "General", group = "Discretisation"));
  parameter Integer nCells_wall(min=1)=5
    "Discretization number of wall cells (must be a facotr of nCells_liquid)"
    annotation(Dialog(tab = "General", group = "Discretisation"));
  parameter Integer nCells_liquid(min=2)=30
    "Discretization number of liquid cells"
    annotation(Dialog(tab = "General", group = "Discretisation"));

  parameter Modelica.SIunits.Temperature T_low = 273.15 + 35
    "Fixed value for low temperature"
    annotation (Dialog(tab="General", group="Settings"));
  parameter Modelica.SIunits.Temperature T_medium = 273.15 + 90
    "Fixed value for medium temperature"
    annotation (Dialog(tab="General", group="Settings"));
  parameter Modelica.SIunits.Temperature T_hot = 273.15 + 110
    "Fixed value for hot temperature"
    annotation (Dialog(tab="General", group="Settings"));
  parameter Modelica.SIunits.MassFlowRate m_flow_ads = 0.158352
    "Mass flow of adsorber heat exchanger during adsorption"
    annotation (Dialog(tab="General", group="Settings"));
  parameter Modelica.SIunits.MassFlowRate m_flow_des = 0.160948
    "Mass flow of adsorber heat exchanger during desorption"
    annotation (Dialog(tab="General", group="Settings"));

  parameter Modelica.SIunits.Time t_ph = 5
    "Adsorption-based pre-heating time"
    annotation (Dialog(tab="General", group="Control"));
  parameter Modelica.SIunits.Time t_use = 250
    "Use time"
    annotation (Dialog(tab="General", group="Control"));
  parameter Modelica.SIunits.Time t_pc = 3
    "Use time"
    annotation (Dialog(tab="General", group="Control"));
  parameter Modelica.SIunits.Time t_des = 250
    "Desorption"
    annotation (Dialog(tab="General", group="Control"));

  parameter Real n_fin_outer=600
    "Number of fins"
    annotation (Dialog(tab="General", group="Geometry"));
  parameter Modelica.SIunits.Length t_fin_outer=0.00005
    "Thickness of fins"
    annotation (Dialog(tab="General", group="Geometry"));
  parameter Modelica.SIunits.Length h_fin_outer=0.005
    "Length of fins"
    annotation (Dialog(tab="General", group="Geometry"));

  //
  // Definition of models
  //
  Components.Controller.PhaseTimeController.AdsorptionHeatTransformer.IdealAdsorptionHeatTransformer_CycleCount
    phaseTimeController(
    final T_low=T_low,
    final T_medium=T_medium,
    final T_hot=T_hot,
    final m_flow_ads=m_flow_ads,
    final m_flow_des=m_flow_des,
    final t_ph=t_ph,
    final t_use=t_use,
    final t_pc=t_pc,
    final t_des=t_des) "Phase time controller for adsorption heat transformer"
    annotation (Placement(transformation(extent={{-70,-30},{-10,30}})));

  MUSCOD.IdealAdsorptionHeatTransformer_MUSCOD_5X
    idealAdsorptionHeatTransformer(
    final T_low=T_low,
    final T_medium=T_medium,
    final n_fin_outer=n_fin_outer,
    final t_fin_outer=t_fin_outer,
    final h_fin_outer=h_fin_outer,
    final m_flow_ads=phaseTimeController.m_flow_A,
    final T_ads=phaseTimeController.T_A,
    final cycle=phaseTimeController.cycle,
    nCells_sorbent=nCells_sorbent,
    nCells_wall=nCells_wall,
    nCells_liquid=nCells_liquid,
    final openEvaporator=if noEvent(phaseTimeController.openEvaporator) then
        1 else 0,
    final openCondenser=if noEvent(phaseTimeController.openCondenser) then 1
         else 0)                 "Adsorption heat transformer"
    annotation (Placement(transformation(extent={{10,-30},{70,30}})));

  //
  // Annotations
  //
  annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
        Rectangle(
          extent={{-60,60},{60,-60}},
          lineColor={0,0,0},
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid),
        Text(
          extent={{-50,50},{50,-50}},
          lineColor={0,0,0},
          fillColor={255,255,255},
          fillPattern=FillPattern.None,
          textString="AdHT"),
        Line(
          points={{-110,0},{-70,0}},
          color={244,125,35},
          arrow={Arrow.None,Arrow.Filled},
          thickness=1),
        Line(
          points={{0,70},{0,110}},
          color={238,46,47},
          arrow={Arrow.None,Arrow.Filled},
          thickness=1),
        Line(
          points={{0,-70},{0,-110}},
          color={28,108,200},
          arrow={Arrow.None,Arrow.Filled},
          thickness=1),
        Text(
          extent={{-120,30},{-60,10}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid,
          textString="T_m"),
        Text(
          extent={{0,-80},{60,-100}},
          lineColor={28,108,200},
          lineThickness=1,
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid,
          textString="T_l"),
        Text(
          extent={{0,100},{60,80}},
          lineColor={238,46,47},
          lineThickness=1,
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid,
          textString="T_h")}),                                   Diagram(
        coordinateSystem(preserveAspectRatio=false)),
    experiment(StopTime=1100));
end IdealAdsorptionHeatTransformer_5X;
