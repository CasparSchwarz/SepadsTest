within TransHeat.Publications.Paper2019_AdHT_AdsorberDesign.BasesClasses;
partial model PartialIdealHeatTransformer_FHP "Base model for alle ideal, one-bed adsorption heat transformer models used 
   to optimize the flex-hand Pareto Frontier"
  extends PartialIdealHeatTransformer;

  //
  // Definition of inputs
  //
  input Real cycle(start=0)
    "Actual cycle"
    annotation(Dialog(tab="General",group="Inputs"));

  //
  // Definition of parameters for transition stages
  //
  parameter Real p_1_1 = 363.15;  // Wall cell
  parameter Real p_1_2 = 363.15;  // Wall cell
  parameter Real p_1_3 = 363.15;  // Wall cell
  parameter Real p_1_4 = 363.15;  // Wall cell
  parameter Real p_1_5 = 363.15;  // Wall cell
  parameter Real p_1_6 = 363.15;  // Wall cell
  parameter Real p_1_7 = 363.15;  // Wall cell
  parameter Real p_1_8 = 363.15;  // Wall cell
  parameter Real p_1_9 = 363.15;  // Wall cell
  parameter Real p_1_10 = 363.15;  // Wall cell
  parameter Real p_1_11 = 363.15;  // Fluid cell
  parameter Real p_1_12 = 363.15;  // Fluid cell
  parameter Real p_1_13 = 363.15;  // Fluid cell
  parameter Real p_1_14 = 363.15;  // Fluid cell
  parameter Real p_1_15 = 363.15;  // Fluid cell
  parameter Real p_1_16 = 363.15;  // Fluid cell
  parameter Real p_1_17 = 363.15;  // Fluid cell
  parameter Real p_1_18 = 363.15;  // Fluid cell
  parameter Real p_1_19 = 363.15;  // Fluid cell
  parameter Real p_1_20 = 363.15;  // Fluid cell
  parameter Real p_1_21 = 363.15;  // Fluid cell
  parameter Real p_1_22 = 363.15;  // Fluid cell
  parameter Real p_1_23 = 363.15;  // Fluid cell
  parameter Real p_1_24 = 363.15;  // Fluid cell
  parameter Real p_1_25 = 363.15;  // Fluid cell
  parameter Real p_1_26 = 363.15;  // Fluid cell
  parameter Real p_1_27 = 363.15;  // Fluid cell
  parameter Real p_1_28 = 363.15;  // Fluid cell
  parameter Real p_1_29 = 363.15;  // Fluid cell
  parameter Real p_1_30 = 363.15;  // Fluid cell
  parameter Real p_1_31 = 363.15;  // Fluid cell
  parameter Real p_1_32 = 363.15;  // Fluid cell
  parameter Real p_1_33 = 363.15;  // Fluid cell
  parameter Real p_1_34 = 363.15;  // Fluid cell
  parameter Real p_1_35 = 363.15;  // Fluid cell
  parameter Real p_1_36 = 363.15;  // Fluid cell
  parameter Real p_1_37 = 363.15;  // Fluid cell
  parameter Real p_1_38 = 363.15;  // Fluid cell
  parameter Real p_1_39 = 363.15;  // Fluid cell
  parameter Real p_1_40 = 363.15;  // Fluid cell
  parameter Real p_1_41 = 363.15;  // Sorbent cell
  parameter Real p_1_42 = 0.1;  // Sorbent cell
  parameter Real p_1_43 = 363.15;  // Sorbent cell
  parameter Real p_1_44 = 0.1;  // Sorbent cell
  parameter Real p_1_45 = 363.15;  // Sorbent cell
  parameter Real p_1_46 = 0.1;  // Sorbent cell
  parameter Real p_1_47 = 363.15;  // Sorbent cell
  parameter Real p_1_48 = 0.1;  // Sorbent cell
  parameter Real p_1_49 = 363.15;  // Sorbent cell
  parameter Real p_1_50 = 0.1;  // Sorbent cell

  parameter Real p_2_1 = 363.15;  // Wall cell
  parameter Real p_2_2 = 363.15;  // Wall cell
  parameter Real p_2_3 = 363.15;  // Wall cell
  parameter Real p_2_4 = 363.15;  // Wall cell
  parameter Real p_2_5 = 363.15;  // Wall cell
  parameter Real p_2_6 = 363.15;  // Wall cell
  parameter Real p_2_7 = 363.15;  // Wall cell
  parameter Real p_2_8 = 363.15;  // Wall cell
  parameter Real p_2_9 = 363.15;  // Wall cell
  parameter Real p_2_10 = 363.15;  // Wall cell
  parameter Real p_2_11 = 363.15;  // Fluid cell
  parameter Real p_2_12 = 363.15;  // Fluid cell
  parameter Real p_2_13 = 363.15;  // Fluid cell
  parameter Real p_2_14 = 363.15;  // Fluid cell
  parameter Real p_2_15 = 363.15;  // Fluid cell
  parameter Real p_2_16 = 363.15;  // Fluid cell
  parameter Real p_2_17 = 363.15;  // Fluid cell
  parameter Real p_2_18 = 363.15;  // Fluid cell
  parameter Real p_2_19 = 363.15;  // Fluid cell
  parameter Real p_2_20 = 363.15;  // Fluid cell
  parameter Real p_2_21 = 363.15;  // Fluid cell
  parameter Real p_2_22 = 363.15;  // Fluid cell
  parameter Real p_2_23 = 363.15;  // Fluid cell
  parameter Real p_2_24 = 363.15;  // Fluid cell
  parameter Real p_2_25 = 363.15;  // Fluid cell
  parameter Real p_2_26 = 363.15;  // Fluid cell
  parameter Real p_2_27 = 363.15;  // Fluid cell
  parameter Real p_2_28 = 363.15;  // Fluid cell
  parameter Real p_2_29 = 363.15;  // Fluid cell
  parameter Real p_2_30 = 363.15;  // Fluid cell
  parameter Real p_2_31 = 363.15;  // Fluid cell
  parameter Real p_2_32 = 363.15;  // Fluid cell
  parameter Real p_2_33 = 363.15;  // Fluid cell
  parameter Real p_2_34 = 363.15;  // Fluid cell
  parameter Real p_2_35 = 363.15;  // Fluid cell
  parameter Real p_2_36 = 363.15;  // Fluid cell
  parameter Real p_2_37 = 363.15;  // Fluid cell
  parameter Real p_2_38 = 363.15;  // Fluid cell
  parameter Real p_2_39 = 363.15;  // Fluid cell
  parameter Real p_2_40 = 363.15;  // Fluid cell
  parameter Real p_2_41 = 363.15;  // Sorbent cell
  parameter Real p_2_42 = 0.1;  // Sorbent cell
  parameter Real p_2_43 = 363.15;  // Sorbent cell
  parameter Real p_2_44 = 0.1;  // Sorbent cell
  parameter Real p_2_45 = 363.15;  // Sorbent cell
  parameter Real p_2_46 = 0.1;  // Sorbent cell
  parameter Real p_2_47 = 363.15;  // Sorbent cell
  parameter Real p_2_48 = 0.1;  // Sorbent cell
  parameter Real p_2_49 = 363.15;  // Sorbent cell
  parameter Real p_2_50 = 0.1;  // Sorbent cell

  parameter Real p_3_1 = 363.15;  // Wall cell
  parameter Real p_3_2 = 363.15;  // Wall cell
  parameter Real p_3_3 = 363.15;  // Wall cell
  parameter Real p_3_4 = 363.15;  // Wall cell
  parameter Real p_3_5 = 363.15;  // Wall cell
  parameter Real p_3_6 = 363.15;  // Wall cell
  parameter Real p_3_7 = 363.15;  // Wall cell
  parameter Real p_3_8 = 363.15;  // Wall cell
  parameter Real p_3_9 = 363.15;  // Wall cell
  parameter Real p_3_10 = 363.15;  // Wall cell
  parameter Real p_3_11 = 363.15;  // Fluid cell
  parameter Real p_3_12 = 363.15;  // Fluid cell
  parameter Real p_3_13 = 363.15;  // Fluid cell
  parameter Real p_3_14 = 363.15;  // Fluid cell
  parameter Real p_3_15 = 363.15;  // Fluid cell
  parameter Real p_3_16 = 363.15;  // Fluid cell
  parameter Real p_3_17 = 363.15;  // Fluid cell
  parameter Real p_3_18 = 363.15;  // Fluid cell
  parameter Real p_3_19 = 363.15;  // Fluid cell
  parameter Real p_3_20 = 363.15;  // Fluid cell
  parameter Real p_3_21 = 363.15;  // Fluid cell
  parameter Real p_3_22 = 363.15;  // Fluid cell
  parameter Real p_3_23 = 363.15;  // Fluid cell
  parameter Real p_3_24 = 363.15;  // Fluid cell
  parameter Real p_3_25 = 363.15;  // Fluid cell
  parameter Real p_3_26 = 363.15;  // Fluid cell
  parameter Real p_3_27 = 363.15;  // Fluid cell
  parameter Real p_3_28 = 363.15;  // Fluid cell
  parameter Real p_3_29 = 363.15;  // Fluid cell
  parameter Real p_3_30 = 363.15;  // Fluid cell
  parameter Real p_3_31 = 363.15;  // Fluid cell
  parameter Real p_3_32 = 363.15;  // Fluid cell
  parameter Real p_3_33 = 363.15;  // Fluid cell
  parameter Real p_3_34 = 363.15;  // Fluid cell
  parameter Real p_3_35 = 363.15;  // Fluid cell
  parameter Real p_3_36 = 363.15;  // Fluid cell
  parameter Real p_3_37 = 363.15;  // Fluid cell
  parameter Real p_3_38 = 363.15;  // Fluid cell
  parameter Real p_3_39 = 363.15;  // Fluid cell
  parameter Real p_3_40 = 363.15;  // Fluid cell
  parameter Real p_3_41 = 363.15;  // Sorbent cell
  parameter Real p_3_42 = 0.1;  // Sorbent cell
  parameter Real p_3_43 = 363.15;  // Sorbent cell
  parameter Real p_3_44 = 0.1;  // Sorbent cell
  parameter Real p_3_45 = 363.15;  // Sorbent cell
  parameter Real p_3_46 = 0.1;  // Sorbent cell
  parameter Real p_3_47 = 363.15;  // Sorbent cell
  parameter Real p_3_48 = 0.1;  // Sorbent cell
  parameter Real p_3_49 = 363.15;  // Sorbent cell
  parameter Real p_3_50 = 0.1;  // Sorbent cell

  parameter Real p_4_1 = 363.15;  // Wall cell
  parameter Real p_4_2 = 363.15;  // Wall cell
  parameter Real p_4_3 = 363.15;  // Wall cell
  parameter Real p_4_4 = 363.15;  // Wall cell
  parameter Real p_4_5 = 363.15;  // Wall cell
  parameter Real p_4_6 = 363.15;  // Wall cell
  parameter Real p_4_7 = 363.15;  // Wall cell
  parameter Real p_4_8 = 363.15;  // Wall cell
  parameter Real p_4_9 = 363.15;  // Wall cell
  parameter Real p_4_10 = 363.15;  // Wall cell
  parameter Real p_4_11 = 363.15;  // Fluid cell
  parameter Real p_4_12 = 363.15;  // Fluid cell
  parameter Real p_4_13 = 363.15;  // Fluid cell
  parameter Real p_4_14 = 363.15;  // Fluid cell
  parameter Real p_4_15 = 363.15;  // Fluid cell
  parameter Real p_4_16 = 363.15;  // Fluid cell
  parameter Real p_4_17 = 363.15;  // Fluid cell
  parameter Real p_4_18 = 363.15;  // Fluid cell
  parameter Real p_4_19 = 363.15;  // Fluid cell
  parameter Real p_4_20 = 363.15;  // Fluid cell
  parameter Real p_4_21 = 363.15;  // Fluid cell
  parameter Real p_4_22 = 363.15;  // Fluid cell
  parameter Real p_4_23 = 363.15;  // Fluid cell
  parameter Real p_4_24 = 363.15;  // Fluid cell
  parameter Real p_4_25 = 363.15;  // Fluid cell
  parameter Real p_4_26 = 363.15;  // Fluid cell
  parameter Real p_4_27 = 363.15;  // Fluid cell
  parameter Real p_4_28 = 363.15;  // Fluid cell
  parameter Real p_4_29 = 363.15;  // Fluid cell
  parameter Real p_4_30 = 363.15;  // Fluid cell
  parameter Real p_4_31 = 363.15;  // Fluid cell
  parameter Real p_4_32 = 363.15;  // Fluid cell
  parameter Real p_4_33 = 363.15;  // Fluid cell
  parameter Real p_4_34 = 363.15;  // Fluid cell
  parameter Real p_4_35 = 363.15;  // Fluid cell
  parameter Real p_4_36 = 363.15;  // Fluid cell
  parameter Real p_4_37 = 363.15;  // Fluid cell
  parameter Real p_4_38 = 363.15;  // Fluid cell
  parameter Real p_4_39 = 363.15;  // Fluid cell
  parameter Real p_4_40 = 363.15;  // Fluid cell
  parameter Real p_4_41 = 363.15;  // Sorbent cell
  parameter Real p_4_42 = 0.1;  // Sorbent cell
  parameter Real p_4_43 = 363.15;  // Sorbent cell
  parameter Real p_4_44 = 0.1;  // Sorbent cell
  parameter Real p_4_45 = 363.15;  // Sorbent cell
  parameter Real p_4_46 = 0.1;  // Sorbent cell
  parameter Real p_4_47 = 363.15;  // Sorbent cell
  parameter Real p_4_48 = 0.1;  // Sorbent cell
  parameter Real p_4_49 = 363.15;  // Sorbent cell
  parameter Real p_4_50 = 0.1;  // Sorbent cell

  //
  // Definition of variables
  //
  Real aux = Q_flow_E * COP_min * fin_pich*
    p_1_1 * p_1_2 * p_1_3 * p_1_4 * p_1_5 * p_1_6 * p_1_7 * p_1_8 * p_1_9 * p_1_10 * p_1_11 * p_1_12 *p_1_13 *p_1_14 * p_1_15 * p_1_16 * p_1_17 * p_1_18 * p_1_19 * p_1_20 * p_1_21 * p_1_22 * p_1_23 * p_1_24 * p_1_25 * p_1_26 * p_1_27 * p_1_28 * p_1_29 * p_1_30 * p_1_31 * p_1_32 * p_1_33 * p_1_34 * p_1_35 * p_1_36 * p_1_37 * p_1_38 * p_1_39 * p_1_40 * p_1_41 * p_1_42 * p_1_43 * p_1_44 * p_1_45 * p_1_46 * p_1_47 * p_1_48 * p_1_49 * p_1_50*
    p_2_1 * p_2_2 * p_2_3 * p_2_4 * p_2_5 * p_2_6 * p_2_7 * p_2_8 * p_2_9 * p_2_10 * p_2_11 * p_2_12 *p_2_13 *p_2_14 * p_2_15 * p_2_16 * p_2_17 * p_2_18 * p_2_19 * p_2_20 * p_2_21 * p_2_22 * p_2_23 * p_2_24 * p_2_25 * p_2_26 * p_2_27 * p_2_28 * p_2_29 * p_2_30 * p_2_31 * p_2_32 * p_2_33 * p_2_34 * p_2_35 * p_2_36 * p_2_37 * p_2_38 * p_2_39 * p_2_40 * p_2_41 * p_2_42 * p_2_43 * p_2_44 * p_2_45 * p_2_46 * p_2_47 * p_2_48 * p_2_49 * p_2_50*
    p_3_1 * p_3_2 * p_3_3 * p_3_4 * p_3_5 * p_3_6 * p_3_7 * p_3_8 * p_3_9 * p_3_10 * p_3_11 * p_3_12 *p_3_13 *p_3_14 * p_3_15 * p_3_16 * p_3_17 * p_3_18 * p_3_19 * p_3_20 * p_3_21 * p_3_22 * p_3_23 * p_3_24 * p_3_25 * p_3_26 * p_3_27 * p_3_28 * p_3_29 * p_3_30 * p_3_31 * p_3_32 * p_3_33 * p_3_34 * p_3_35 * p_3_36 * p_3_37 * p_3_38 * p_3_39 * p_3_40 * p_3_41 * p_3_42 * p_3_43 * p_3_44 * p_3_45 * p_3_46 * p_3_47 * p_3_48 * p_3_49 * p_3_50*
    p_4_1 * p_4_2 * p_4_3 * p_4_4 * p_4_5 * p_4_6 * p_4_7 * p_4_8 * p_4_9 * p_4_10 * p_4_11 * p_4_12 *p_4_13 *p_4_14 * p_4_15 * p_4_16 * p_4_17 * p_4_18 * p_4_19 * p_4_20 * p_4_21 * p_4_22 * p_4_23 * p_4_24 * p_4_25 * p_4_26 * p_4_27 * p_4_28 * p_4_29 * p_4_30 * p_4_31 * p_4_32 * p_4_33 * p_4_34 * p_4_35 * p_4_36 * p_4_37 * p_4_38 * p_4_39 * p_4_40 * p_4_41 * p_4_42 * p_4_43 * p_4_44 * p_4_45 * p_4_46 * p_4_47 * p_4_48 * p_4_49 * p_4_50
    "Auxillary variable to see COP_min and fin_pich in MoBA MUSCOD";

  Modelica.SIunits.Energy Q_A(start=0, fixed=true)
    "Adsorber energy";
  Modelica.SIunits.Energy Q_C(start=0, fixed=true)
    "Condenser energy";
  Modelica.SIunits.Energy Q_E(start=0, fixed=true)
    "Evaporator energy";
  Modelica.SIunits.Energy Q_E1(start=0, fixed=true)
    "Evaporator energy";
  Modelica.SIunits.Energy Q_E2(start=0, fixed=true)
    "Evaporator energy";
  Modelica.SIunits.Energy Q_E3(start=0, fixed=true)
    "Evaporator energy";
  Modelica.SIunits.Energy Q_E4(start=0, fixed=true)
    "Evaporator energy";

  Modelica.SIunits.Energy Q_A_use(start=0, fixed=true)
    "Useful adsorber energy";
  Modelica.SIunits.Energy Q_A_use1(start=0, fixed=true)
    "Useful adsorber energy";
  Modelica.SIunits.Energy Q_A_use2(start=0, fixed=true)
    "Useful adsorber energy";
  Modelica.SIunits.Energy Q_A_use3(start=0, fixed=true)
    "Useful adsorber energy";
  Modelica.SIunits.Energy Q_A_use4(start=0, fixed=true)
    "Useful adsorber energy";
  Modelica.SIunits.Energy Q_A_input(start=0, fixed=true)
    "Input adsorber energy";
  Modelica.SIunits.Energy Q_A_input1(start=0, fixed=true)
    "Input adsorber energy";
  Modelica.SIunits.Energy Q_A_input2(start=0, fixed=true)
    "Input adsorber energy";
  Modelica.SIunits.Energy Q_A_input3(start=0, fixed=true)
    "Input adsorber energy";
  Modelica.SIunits.Energy Q_A_input4(start=0, fixed=true)
    "Input adsorber energy";

  Real COP(unit="J/J", start=0) = -Q_A_use /
    (Q_E+Q_A_input+Modelica.Constants.small)
    "Coefficient of performance";
  Real COP_num(unit="J/J", start=0, fixed=true)
    "Numerical calculated coefficient of performance";
  Real COP_num1(unit="J/J", start=0, fixed=true)
    "Numerical calculated coefficient of performance";
  Real COP_num2(unit="J/J", start=0, fixed=true)
    "Numerical calculated coefficient of performance";
  Real COP_num3(unit="J/J", start=0, fixed=true)
    "Numerical calculated coefficient of performance";
  Real COP_num4(unit="J/J", start=0, fixed=true)
    "Numerical calculated coefficient of performance";

  Real SHP_sor(unit="W/kg", start=0) = -Q_A_use /
    ((Modelica.Constants.small + time) * (geometryModel.m_sor))
    "Specific heating power";
  Real SHP_sor_hx(unit="W/kg", start=0) = -Q_A_use /
    ((Modelica.Constants.small + time) * (geometryModel.m_sor + geometryModel.m_hx))
    "Specific heating power";
  Real SHP_sor_hx_fl(unit="W/kg", start=0) = -Q_A_use /
    ((Modelica.Constants.small + time) * (geometryModel.m_sor +
    geometryModel.m_hx + geometryModel.m_hx_fluid))
    "Specific heating power";
  Real SHP_sor_hx_fl_num(unit="W/kg", start=0, fixed=true)
    "Numerical calculated specific heating power";
  Real SHP_sor_hx_fl_num1(unit="W/kg", start=0, fixed=true)
    "Numerical calculated specific heating power";
  Real SHP_sor_hx_fl_num2(unit="W/kg", start=0, fixed=true)
    "Numerical calculated specific heating power";
  Real SHP_sor_hx_fl_num3(unit="W/kg", start=0, fixed=true)
    "Numerical calculated specific heating power";
  Real SHP_sor_hx_fl_num4(unit="W/kg", start=0, fixed=true)
    "Numerical calculated specific heating power";

  Real time1(unit="s", start=0, fixed=true)
    "Actual simulation time";
  Real time2(unit="s", start=0, fixed=true)
    "Actual simulation time";
  Real time3(unit="s", start=0, fixed=true)
    "Actual simulation time";
  Real time4(unit="s", start=0, fixed=true)
    "Actual simulation time";

  //
  // Definition of outputs
  //
  output Modelica.SIunits.HeatFlowRate Q_flow_A=
    adsorberBed.liquidHeatExchanger.DH_flow
    "Adsorber heat flow rate is assumed to be differential enthalpy flow rate"
    annotation(Dialog(tab="General",group="Outputs",enable=false));
  output Modelica.SIunits.HeatFlowRate Q_flow_E=
    sensor_m_flow_evap.value*(h_evp_v-h_evp_l) +
    sensor_m_flow_cond.value*(h_evp_l-h_cond_l)
    "Evaporator heat flow rate"
    annotation(Dialog(tab="General",group="Outputs",enable=false));
  output Modelica.SIunits.HeatFlowRate Q_flow_C=
    sensor_m_flow_cond.value*(sensor_specificEnthalpy_cond.value-h_cond_l)
    "Condenser heat flow rate"
    annotation(Dialog(tab="General",group="Outputs",enable=false));

  output Modelica.SIunits.HeatFlowRate Q_flow_A_use=if
    noEvent((adsorberBed.liquidHeatExchanger.DH_flow < 0)
    and (openEvaporator >= 1)) then Q_flow_A else 0
    "Adsorber heat flow rate is assumed to be differential enthalpy flow rate"
    annotation(Dialog(tab="General",group="Outputs",enable=false));
  output Modelica.SIunits.HeatFlowRate Q_flow_A_input=if
    noEvent((adsorberBed.liquidHeatExchanger.DH_flow > 0)
    and (openCondenser >= 1)) then Q_flow_A else 0
    "Adsorber heat flow rate is assumed to be differential enthalpy flow rate"
    annotation(Dialog(tab="General",group="Outputs",enable=false));

equation
  //
  // Calculation of energies:
  // Depends on adsorption heat transformer phase
  // Numerical expressions of characteristic numbers are necessary to see
  // characteristic numbers in MUSCOD
  //
  der(Q_E) = Q_flow_E;
  der(Q_E1) = if noEvent(cycle < 0.5) then 0 else Q_flow_E;
  der(Q_E2) = if noEvent(cycle < 1.5) then 0 else Q_flow_E;
  der(Q_E3) = if noEvent(cycle < 2.5) then 0 else Q_flow_E;
  der(Q_E4) = if noEvent(cycle < 3.5) then 0 else Q_flow_E;
  der(Q_A) = Q_flow_A;
  der(Q_C) = Q_flow_C;

  der(Q_A_use) = Q_flow_A_use;
  der(Q_A_use1) = if noEvent(cycle < 0.5) then 0 else Q_flow_A_use;
  der(Q_A_use2) = if noEvent(cycle < 1.5) then 0 else Q_flow_A_use;
  der(Q_A_use3) = if noEvent(cycle < 2.5) then 0 else Q_flow_A_use;
  der(Q_A_use4) = if noEvent(cycle < 3.5) then 0 else Q_flow_A_use;
  der(Q_A_input) = Q_flow_A_input;
  der(Q_A_input1) = if noEvent(cycle < 0.5) then 0 else Q_flow_A_input;
  der(Q_A_input2) = if noEvent(cycle < 1.5) then 0 else Q_flow_A_input;
  der(Q_A_input3) = if noEvent(cycle < 2.5) then 0 else Q_flow_A_input;
  der(Q_A_input4) = if noEvent(cycle < 3.5) then 0 else Q_flow_A_input;

  der(COP_num) = -1/(Q_E+Q_A_input+Modelica.Constants.small) *
    (Q_flow_A_use - Q_A_use/(Q_E+Q_A_input+Modelica.Constants.small) *
    (Q_flow_E + Q_flow_A_input));
  der(COP_num1) = if noEvent(cycle < 0.5) then 0 else
    -1/(Q_E1+Q_A_input1+Modelica.Constants.small) *
    (Q_flow_A_use - Q_A_use1/(Q_E1+Q_A_input1+Modelica.Constants.small) *
    (Q_flow_E + Q_flow_A_input));
  der(COP_num2) = if noEvent(cycle < 1.5) then 0 else
    -1/(Q_E2+Q_A_input2+Modelica.Constants.small) *
    (Q_flow_A_use - Q_A_use2/(Q_E2+Q_A_input2+Modelica.Constants.small) *
    (Q_flow_E + Q_flow_A_input));
  der(COP_num3) = if noEvent(cycle < 2.5) then 0 else
    -1/(Q_E3+Q_A_input3+Modelica.Constants.small) *
    (Q_flow_A_use - Q_A_use3/(Q_E3+Q_A_input3+Modelica.Constants.small) *
    (Q_flow_E + Q_flow_A_input));
  der(COP_num4) = if noEvent(cycle < 3.5) then 0 else
    -1/(Q_E4+Q_A_input4+Modelica.Constants.small) *
    (Q_flow_A_use - Q_A_use4/(Q_E4+Q_A_input4+Modelica.Constants.small) *
    (Q_flow_E + Q_flow_A_input));

  der(SHP_sor_hx_fl_num) = -Q_flow_A_use /
    ((Modelica.Constants.small+time) * (geometryModel.m_sor + geometryModel.m_hx + geometryModel.m_hx_fluid)) + Q_A_use /
    ((Modelica.Constants.small+time)^2 * (geometryModel.m_sor + geometryModel.m_hx + geometryModel.m_hx_fluid)) * der(time);
  der(SHP_sor_hx_fl_num1) = if noEvent(cycle < 0.5) then 0 else -Q_flow_A_use /
    ((Modelica.Constants.small+time-(1-1e-12)*time1) * (geometryModel.m_sor + geometryModel.m_hx + geometryModel.m_hx_fluid)) + Q_A_use1 /
    ((Modelica.Constants.small+time-(1-1e-12)*time1)^2 * (geometryModel.m_sor + geometryModel.m_hx + geometryModel.m_hx_fluid)) * der(time);
  der(SHP_sor_hx_fl_num2) = if noEvent(cycle < 1.5) then 0 else -Q_flow_A_use /
    ((Modelica.Constants.small+time-(1-1e-12)*time2) * (geometryModel.m_sor + geometryModel.m_hx + geometryModel.m_hx_fluid)) + Q_A_use2 /
    ((Modelica.Constants.small+time-(1-1e-12)*time2)^2 * (geometryModel.m_sor + geometryModel.m_hx + geometryModel.m_hx_fluid)) * der(time);
  der(SHP_sor_hx_fl_num3) = if noEvent(cycle < 2.5) then 0 else -Q_flow_A_use /
    ((Modelica.Constants.small+time-(1-1e-12)*time3) * (geometryModel.m_sor + geometryModel.m_hx + geometryModel.m_hx_fluid)) + Q_A_use3 /
    ((Modelica.Constants.small+time-(1-1e-12)*time3)^2 * (geometryModel.m_sor + geometryModel.m_hx + geometryModel.m_hx_fluid)) * der(time);
  der(SHP_sor_hx_fl_num4) = if noEvent(cycle < 3.5) then 0 else -Q_flow_A_use /
    ((Modelica.Constants.small+time-(1-1e-12)*time4) * (geometryModel.m_sor + geometryModel.m_hx + geometryModel.m_hx_fluid)) + Q_A_use4 /
    ((Modelica.Constants.small+time-(1-1e-12)*time4)^2 * (geometryModel.m_sor + geometryModel.m_hx + geometryModel.m_hx_fluid)) * der(time);

  der(time1) = if noEvent(cycle < 0.5) then der(time) else 0;
  der(time2) = if noEvent(cycle < 1.5) then der(time) else 0;
  der(time3) = if noEvent(cycle < 2.5) then der(time) else 0;
  der(time4) = if noEvent(cycle < 3.5) then der(time) else 0;

  //
  // Annotations
  //
  annotation (Documentation(revisions="<html>
<ul>
  <li>
  January 28, 2021, by Mirko Engelpracht:<br/>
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
end PartialIdealHeatTransformer_FHP;
