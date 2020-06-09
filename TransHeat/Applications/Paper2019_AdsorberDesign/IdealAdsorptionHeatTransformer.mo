within TransHeat.Applications.Paper2019_AdsorberDesign;
model IdealAdsorptionHeatTransformer
  "Model of ideal adsorption heat transformer used with MUSCOD"

  //
  // Definition of parameters
  //
  parameter Integer nCells_sorbent(min=1)=5
    "Discretization number of working pair cells (must be a facotr of nCells_wall)"
    annotation(Dialog(tab = "General", group = "Discretisation"));
  parameter Integer nCells_wall(min=1)=10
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

   parameter Modelica.SIunits.Time t_ph = 5.813346554
     "Adsorption-based pre-heating time 3.291831277"
     annotation (Dialog(tab="General", group="Control"));
   parameter Modelica.SIunits.Time t_use = 80.1132368
     "Use time 260.9243054"
     annotation (Dialog(tab="General", group="Control"));
   parameter Modelica.SIunits.Time t_pc = 5.973011144
     "Use time 84.51133625"
     annotation (Dialog(tab="General", group="Control"));
   parameter Modelica.SIunits.Time t_des = 101.5246242
     "Desorption 1500"
     annotation (Dialog(tab="General", group="Control"));

//    parameter Modelica.SIunits.Time t_ph = 5.48712459
//      "Adsorption-based pre-heating time "
//      annotation (Dialog(tab="General", group="Control"));
//    parameter Modelica.SIunits.Time t_use = 81.32969789
//      "Use time "
//      annotation (Dialog(tab="General", group="Control"));
//    parameter Modelica.SIunits.Time t_pc = 5.973011144
//      "Use time "
//      annotation (Dialog(tab="General", group="Control"));
//    parameter Modelica.SIunits.Time t_des = 102.4231319
//      "Desorption "
//      annotation (Dialog(tab="General", group="Control"));

  parameter Real n_fin_outer=642.6882821
    "Number of fins"
    annotation (Dialog(tab="General", group="Geometry"));
  parameter Modelica.SIunits.Length t_fin_outer=3.90830255e-05
    "Thickness of fins"
    annotation (Dialog(tab="General", group="Geometry"));
  parameter Modelica.SIunits.Length h_fin_outer=0.004157851605
    "Length of fins"
    annotation (Dialog(tab="General", group="Geometry"));


  //
  // Mittelwerte für Transheat-Paper
  //
  Real dx_ads(start=0);
  Real dx_des(start=0);
  Real dx_ads_mean = dx_ads / (t_ph+t_use);
  Real dx_des_mean = dx_des / (t_pc+t_des);

  Real der_ads = if (phaseTimeController.phase<=1) then
    sum(abs(idealAdsorptionHeatTransformer.adsorber.massTransferDiffusion_B[i].x_Bequ-idealAdsorptionHeatTransformer.adsorber.massTransferDiffusion_B[i].workingPair_AEqu.x_adsorpt) for i in 1:5)/5 else 0;
  Real der_des = if (phaseTimeController.phase>1) then
    sum(abs(idealAdsorptionHeatTransformer.adsorber.massTransferDiffusion_A[i].x_Bequ-idealAdsorptionHeatTransformer.adsorber.massTransferDiffusion_A[i].workingPair_AEqu.x_adsorpt) for i in 1:5)/5 else 0;

  Real dp_ads(start=0);
  Real dp_des(start=0);
  Real dp_ads_mean = dp_ads / (t_ph+t_use);
  Real dp_des_mean = dp_des / (t_pc+t_des);

  Real der_p_ads = if (phaseTimeController.phase<=1) then
    sum(abs(idealAdsorptionHeatTransformer.adsorber.workingPairCell[i].p-idealAdsorptionHeatTransformer.p_evaporator) for i in 1:5)/5 else 0;
  Real der_p_des = if (phaseTimeController.phase>1) then
    sum(abs(idealAdsorptionHeatTransformer.adsorber.workingPairCell[i].p-idealAdsorptionHeatTransformer.p_condenser) for i in 1:5)/5 else 0;

  Real dT_ads(start=0);
  Real dT_des(start=0);
  Real dT_ads_mean = dT_ads / (t_use);
  Real dT_des_mean = dT_des / (t_des);

  Real der_Tads = if (phaseTimeController.phase==1) then
    sum(abs(idealAdsorptionHeatTransformer.adsorber.workingPairCell[i].T-(idealAdsorptionHeatTransformer.adsorber.heatTransfer.heatPortB[(i-1)*1+1].T + idealAdsorptionHeatTransformer.adsorber.heatTransfer.heatPortB[(i-1)*1+2].T)/2) for i in 1:5)/5 else 0;
  Real der_Tdes = if (phaseTimeController.phase==3) then
    sum(abs(idealAdsorptionHeatTransformer.adsorber.workingPairCell[i].T-(idealAdsorptionHeatTransformer.adsorber.heatTransfer.heatPortB[(i-1)*1+1].T + idealAdsorptionHeatTransformer.adsorber.heatTransfer.heatPortB[(i-1)*1+2].T)/2) for i in 1:5)/5 else 0;

  //
  // Definition of models
  //
  Components.Controller.PhaseTimeController.IdealAdsorptionHeatTransformer_X phaseTimeController(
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

  Paper2019_AdsorberDesign.IdealAdsorptionHeatTransformer_MUSCOD idealAdsorptionHeatTransformer(
    final openEvaporator=phaseTimeController.openEvaporator,
    final openCondenser=phaseTimeController.openCondenser,
    final T_low=T_low,
    final T_medium=T_medium,
    final n_fin_outer=n_fin_outer,
    final t_fin_outer=t_fin_outer,
    final h_fin_outer=h_fin_outer,
    final m_flow_ads=phaseTimeController.m_flow_A,
    final T_ads=phaseTimeController.T_A,
    nCells_sorbent=nCells_sorbent,
    nCells_wall=nCells_wall,
    nCells_liquid=nCells_liquid) "Adsorption heat transformer"
    annotation (Placement(transformation(extent={{10,-30},{70,30}})));

  Integer integrate(start=0);
algorithm

  when (phaseTimeController.cou==100) then
    integrate :=1;
  end when;
  when not
          (phaseTimeController.cou==100) then
    integrate :=0;
  end when;
equation
  if (integrate==1) then
    der(dx_ads) = der_ads;
    der(dx_des) = der_des;
    der(dp_ads) = der_p_ads;
    der(dp_des) = der_p_des;
    der(dT_ads) = der_Tads;
    der(dT_des) = der_Tdes;
  else
    der(dx_ads) = 0;
    der(dx_des) = 0;
    der(dp_ads) = 0;
    der(dp_des) = 0;
    der(dT_ads) = 0;
    der(dT_des) = 0;
  end if;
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
    experiment(StopTime=50000));
end IdealAdsorptionHeatTransformer;
