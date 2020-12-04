within TransHeat.Applications.HPC2021_AdHT_RecoverySchemes;
model TwoBedAdHT_MR_8Phases_PHgPD_SG_Water
  "Two-bed adsorption heat transformer with mass recovery using working pair silica gel / water | Pre-heating >= Pre-desorption"

  //
  // Definition of parameters
  //
  parameter Boolean use_LanzerathAdsorber = true
    "= true, if adsorber is used from Lanzerath; otherwise, use finned-tube adsorber heat exchanger";

  parameter Real n_fin_outer=400
    "Number of fins";
  parameter Modelica.SIunits.Length t_fin_outer=0.12/1000
    "Thickness of fins: Production possible down to 0.12 mm";
  parameter Modelica.SIunits.Length h_fin_outer=5/1000
    "Length of fins: Pitch between two core tubes is d_outer * h_fin_outer";

  parameter Real scale_cond = 1
    "Factor to scale condenser";
  parameter Real scale_evap = 1
    "Factor to scale evaporator";

  parameter Modelica.SIunits.Temperature T_amb=273.15 + 25
    "Start value for ambient level";
  parameter Modelica.SIunits.Temperature T_low=273.15 + 25
    "Start value for low-temperature level";
  parameter Modelica.SIunits.Temperature T_med=273.15 + 85
    "Start value for medium-temperature level";
  parameter Modelica.SIunits.Temperature T_hot=273.15 + 115
    "Start value for hot-temperature level";

  parameter Modelica.SIunits.VolumeFlowRate V_flow_ads = 10/60/1000
    "Volume flow rate of adsorbers";

  parameter Modelica.SIunits.Time t_ph_pc = 25
    "Time for adsorption-based pre-heating (ADS1) and pre-desorption (ADS2)";
  parameter Modelica.SIunits.Time t_ph_des = 25
    "Time for adsorption-based pre-heating (ADS1) and desorption (ADS2)";
  parameter Modelica.SIunits.Time t_use_des = 450
    "Time for heat generation (ADS1) and desorption (ADS2)";
  parameter Modelica.SIunits.Time t_MR_A1tA2 = 25
    "Time for mass recovery from adsorber 1 to adsorber 2";

  parameter Modelica.SIunits.Time t_pc_ph = 25
    "Time for pre-desorption (ADS1) and adsorption-based pre-heating (ADS2)";
  parameter Modelica.SIunits.Time t_des_ph = 25
    "Time for desorption (ADS1) and adsorption-based pre-heating (ADS2)";
  parameter Modelica.SIunits.Time t_des_use = 450
    "Time for desorption (ADS1) and heat generation (ADS2)";
  parameter Modelica.SIunits.Time t_MR_A2tA1= 25
    "Time for mass recovery from adsorber 2 to adsorber 1";

  final parameter Modelica.SIunits.Time t_cycle = t_ph_pc+t_ph_des+t_use_des+
    t_MR_A1tA2+t_pc_ph+t_des_ph+t_des_use+t_MR_A2tA1
    "Cycle time";

  //
  // Definition of models
  //
  MUSCOD.TwoBedAdHT_MR_8Phases_SG_Water_MUSCOD AdHT(
    use_LanzerathAdsorber=use_LanzerathAdsorber,
    T_amb=T_amb,
    T_low=T_low,
    T_med=T_med,
    T_hot=T_hot,
    T_input_ads1=cycleController.T_A1,
    V_input_ads1=cycleController.V_flow_A1,
    openEvaporator_ads1=cycleController.openEvaporator_ads1,
    openCondenser_ads1=cycleController.openCondenser_ads1,
    T_input_ads2=cycleController.T_A2,
    V_input_ads2=cycleController.V_flow_A2,
    openEvaporator_ads2=cycleController.openEvaporator_ads2,
    openCondenser_ads2=cycleController.openCondenser_ads2,
    openMassRecoveryValves=cycleController.openMassRecoveryValves,
    scale_cond=scale_cond,
    scale_evap=scale_evap,
    n_fin_outer=n_fin_outer,
    t_fin_outer=t_fin_outer,
    h_fin_outer=h_fin_outer,
    Q_E(fixed=true),
    Q_C(fixed=true),
    Q_A1(fixed=true),
    Q_A2(fixed=true),
    Q_A1_input(fixed=true),
    Q_A2_input(fixed=true),
    Q_A1_use(fixed=true),
    Q_A2_use(fixed=true),
    Q_A_SHP_sor(fixed=true),
    Q_A_SHP_sor_ads(fixed=true),
    Q_A_SHP_sor_ads_evp_cond(fixed=true),
    E_E(fixed=true),
    E_C(fixed=true),
    E_A1(fixed=true),
    E_A2(fixed=true),
    E_A1_input(fixed=true),
    E_A2_input(fixed=true),
    E_A1_use(fixed=true),
    E_A2_use(fixed=true))
    "Model of the two-bed adsorption heat transformer"
    annotation (Placement(transformation(extent={{20,-20},{60,20}})));

  Components.Controller.PhaseTimeController.TwoBedlAdsorptionHeatTransformer_MR_8Phases_PHgPD_CycleCount
    cycleController(
    T_low=T_low,
    T_medium=T_med,
    T_hot=T_hot,
    V_flow_ads=V_flow_ads,
    t_ph_pc=t_ph_pc,
    t_ph_des=t_ph_des,
    t_use_des=t_use_des,
    t_MR_A1tA2=t_MR_A1tA2,
    t_pc_ph=t_pc_ph,
    t_des_ph=t_des_ph,
    t_des_use=t_des_use,
    t_MR_A2tA1=t_MR_A2tA1)
    "Model of the cycle controller"
    annotation (Placement(transformation(extent={{-60,-20},{-20,20}})));

  //
  // For dymola optimization
  //
  Integer integrate(start=0)
    " = 1, if ready for integration";

  Modelica.SIunits.Energy Q_E(start=0, fixed=true)
    "Integrated heat flow of evaporator";
  Modelica.SIunits.Energy Q_A1_input(start=0, fixed=true)
    "Provided energy to adsorber 1 for desorption";
  Modelica.SIunits.Energy Q_A2_input(start=0, fixed=true)
    "Provided energy to adsorber 2 for desorption";
  Modelica.SIunits.Energy Q_A1_use(start=0, fixed=true)
    "Provided usful energy of adsorber 1 during adsorption";
  Modelica.SIunits.Energy Q_A2_use(start=0, fixed=true)
    "Provided usful energy of adsorber 2 during adsorption";

  Modelica.SIunits.Energy E_E(start=0, fixed=true)
    "Integrated exergy flow of evaporator";
  Modelica.SIunits.Energy E_A1_input(start=0, fixed=true)
    "Provided exergy to adsorber 1 for desorption";
  Modelica.SIunits.Energy E_A2_input(start=0, fixed=true)
    "Provided exergy to adsorber 2 for desorption";
  Modelica.SIunits.Energy E_A1_use(start=0, fixed=true)
    "Provided usful exergy of adsorber 1 during adsorption";
  Modelica.SIunits.Energy E_A2_use(start=0, fixed=true)
    "Provided usful exergy of adsorber 2 during adsorption";

  Real COP(unit="J/J") = -(Q_A1_use+Q_A2_use) /
    (Q_A1_input+Q_A2_input+Q_E+Modelica.Constants.small)
    "Coefficient of performance";
  Real COP_ex(unit="J/J") = -(E_A1_use+E_A2_use) /
    (E_A1_input+E_A2_input+E_E+Modelica.Constants.small)
    "Exergy coefficient of performance";
  Real SHP_sor(unit="W/kg") = -(Q_A1_use+Q_A2_use)/
    ((t_cycle)*(2*AdHT.m_sorbent))
    "Specific heating power";
  Real SHP_sor_ads(unit="W/kg") = -(Q_A1_use+Q_A2_use)/
    ((t_cycle)*(2*AdHT.m_sorbent +
    sum(AdHT.twoBedAdHT.adsorberBed1.heatExchanger.wallCell.mass) +
    sum(AdHT.twoBedAdHT.adsorberBed2.heatExchanger.wallCell.mass)))
    "Specific heating power";
  Real SHP_sor_ads_evp_cond(unit="W/kg") = -(Q_A1_use+Q_A2_use)/
    ((t_cycle)*(2*AdHT.m_sorbent +
    sum(AdHT.twoBedAdHT.adsorberBed1.heatExchanger.wallCell.mass) +
    sum(AdHT.twoBedAdHT.adsorberBed2.heatExchanger.wallCell.mass) +
    sum(AdHT.twoBedAdHT.evaporator.tube.wallCell.mass) +
    sum(AdHT.twoBedAdHT.condenser.tube.wallCell.mass)))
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
    der(Q_A1_input) =AdHT.Q_flow_A1_input;
    der(Q_A2_input) =AdHT.Q_flow_A2_input;
    der(Q_A1_use) = AdHT.Q_flow_A1_use;
    der(Q_A2_use) = AdHT.Q_flow_A2_use;
    der(E_E) =AdHT.E_flow_E;
    der(E_A1_input) =AdHT.E_flow_A1_input;
    der(E_A2_input) =AdHT.E_flow_A2_input;
    der(E_A1_use) = AdHT.E_flow_A1_use;
    der(E_A2_use) = AdHT.E_flow_A2_use;
  else
    der(Q_E) = 0;
    der(Q_A1_input) = 0;
    der(Q_A2_input) = 0;
    der(Q_A1_use) = 0;
    der(Q_A2_use) = 0;
    der(E_E) =0;
    der(E_A1_input) =0;
    der(E_A2_input) =0;
    der(E_A1_use) = 0;
    der(E_A2_use) = 0;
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
    experiment(StopTime=10000, __Dymola_Algorithm="Dassl"));
end TwoBedAdHT_MR_8Phases_PHgPD_SG_Water;
