within TransHeat.Applications.HPC2021_AdHT_RecoverySchemes;
model OneBedAdHT_4Phases_SG_Water
  "One-bed adsorption heat transformer using working pair silica gel / water"

  //
  // Definition of parameters
  //
  parameter Modelica.SIunits.Temperature T_low=273.15 + 25
    "Start value for low-temperature level";
  parameter Modelica.SIunits.Temperature T_med=273.15 + 80
    "Start value for medium-temperature level";
  parameter Modelica.SIunits.Temperature T_hot=273.15 + 120
    "Start value for hot-temperature level";

  parameter Modelica.SIunits.VolumeFlowRate V_flow_ads = 10/60/1000
    "Volume flow rate of adsorbers";

  parameter Modelica.SIunits.Time t_ph = 25
    "Adsorption-based pre-heating time";
  parameter Modelica.SIunits.Time t_use = 475
    "Use time";
  parameter Modelica.SIunits.Time t_pc = 25
    "Pre-cooling time for desorption without heat supply";
  parameter Modelica.SIunits.Time t_des = 475
    "Desorption";
  final parameter Modelica.SIunits.Time t_cycle = t_ph+t_use+t_pc+t_des
    "Cycle time";

  //
  // Definition of models
  //
  MUSCOD.OneBedAdHT_4Phases_SG_Water_MUSCOD AdHT(
    T_low=T_low,
    T_med=T_med,
    T_hot=T_hot,
    T_input_ads=cycleController.T_A,
    V_input_ads=cycleController.V_flow_A,
    openEvaporator=cycleController.openEvaporator,
    openCondenser=cycleController.openCondenser)
    "Model of the one-bed adsorption heat transformer"
    annotation (Placement(transformation(extent={{20,-20},{60,20}})));

  Components.Controller.PhaseTimeController.OneBedlAdsorptionHeatTransformer_4Phases_CycleCount
    cycleController(
    T_low=T_low,
    T_medium=T_med,
    T_hot=T_hot,
    V_flow_ads=V_flow_ads,
    t_ph=t_ph,
    t_use=t_use,
    t_des=t_des,
    t_pc=t_pc) "Model of the cycle controller"
    annotation (Placement(transformation(extent={{-60,-20},{-20,20}})));

  //
  // For dymola optimization
  //
  Integer integrate(start=0)
    " = 1, if ready for integration";

  Modelica.SIunits.Energy Q_E(start=0, fixed=true)
    "Integrated heat flow of evaporator";
  Modelica.SIunits.Energy Q_A_input(start=0, fixed=true)
    "Provided energy to adsorber for desorption";
  Modelica.SIunits.Energy Q_A_use(start=0, fixed=true)
    "Provided usful energy of adsorber during adsorption";

  Real COP(unit="J/J") = -Q_A_use /
    (Q_A_input+Q_E+Modelica.Constants.small)
    "Coefficient of performance";
  Real SCP_sor(unit="W/kg") = -Q_A_use/
    ((t_cycle)*(AdHT.m_sorbent))
    "Specific heating power";
  Real SCP_sor_ads(unit="W/kg") = -Q_A_use/
    ((t_cycle)*(AdHT.m_sorbent +
    sum(AdHT.oneBedAdHT.adsorberBed.heatExchanger.wallCell.mass)))
    "Specific heating power";
  Real SCP_sor_ads_evp_cond(unit="W/kg") = -Q_A_use/
    ((t_cycle)*(AdHT.m_sorbent +
    sum(AdHT.oneBedAdHT.adsorberBed.heatExchanger.wallCell.mass) +
    sum(AdHT.oneBedAdHT.evaporator.tube.wallCell.mass) +
    sum(AdHT.oneBedAdHT.condenser.tube.wallCell.mass)))
    "Specific heating power";

algorithm
  when (cycleController.cou==50) then
    integrate :=1;
  end when;
  when not (cycleController.cou==50) then
    integrate :=0;
  end when;
equation
  if (integrate==1) then
    der(Q_E) =AdHT.Q_flow_E;
    der(Q_A_input) =AdHT.Q_flow_A_input;
    der(Q_A_use) = AdHT.Q_flow_A_use;
  else
    der(Q_E) = 0;
    der(Q_A_input) = 0;
    der(Q_A_use) = 0;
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
          textString="Adsorption
Chiller"),
        Line(
          points={{68,0},{108,0}},
          color={244,125,35},
          arrow={Arrow.None,Arrow.Filled},
          thickness=1),
        Line(
          points={{0,110},{0,70}},
          color={238,46,47},
          arrow={Arrow.None,Arrow.Filled},
          thickness=1),
        Line(
          points={{0,-110},{0,-70}},
          color={28,108,200},
          arrow={Arrow.None,Arrow.Filled},
          thickness=1),
        Text(
          extent={{58,30},{118,10}},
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
          textString="T_h")}), Diagram(coordinateSystem(preserveAspectRatio=false)),
    experiment(StopTime=346800, __Dymola_Algorithm="Dassl"));
end OneBedAdHT_4Phases_SG_Water;
