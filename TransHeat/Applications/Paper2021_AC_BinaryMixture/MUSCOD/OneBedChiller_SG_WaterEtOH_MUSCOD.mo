within TransHeat.Applications.Paper2021_AC_BinaryMixture.MUSCOD;
model OneBedChiller_SG_WaterEtOH_MUSCOD
  "One-bed adsorption chiller using working pair silica gel / water & ethanol for MUSCOD"

  //
  // Definition of inputs
  //
  input Modelica.SIunits.Temperature T_input_ads(start=293.15)
    "Input temperature of adsorber"
    annotation(Dialog(tab="General",group="Inputs"));

  //
  // Definition of parameters
  //
  parameter Real COP_min(unit="J/J") = 0.1
    "Minimum coefficient of performance";

  parameter Modelica.SIunits.MoleFraction x_error = 1e-4
    "Error that is allowed for setpoint";
  parameter Modelica.SIunits.MoleFraction x_comp2_set = 0.14
    "Overall set mole fraction of second component";
  parameter Modelica.SIunits.MoleFraction x_comp2_min = 0.08375
    "Minimum mole fraction of second component in liquid phases to ensure antifreeze:
    0.023925 @ -2.5 °C | 0.04807 @ -5 °C | 0.0661 @ -7.5 °C | 0.08375 @ -10 °C |
    0.10424 @ -12.5 °C | 0.11363 @ -15 °C | 0.12951 @ -17.5 °C | 0.14354 @ -20 °C";

  parameter Modelica.SIunits.Temperature T_low=283.15
    "Start value for low-temperature level";
  parameter Modelica.SIunits.Temperature T_med=293.15
    "Start value for medium-temperature level";
  parameter Modelica.SIunits.Temperature T_hot=358.15
    "Start value for hot-temperature level";

  parameter Modelica.SIunits.VolumeFlowRate V_flow_evp = 11.5/60/1000
    "Volume flow rate of evaporator";
  parameter Modelica.SIunits.VolumeFlowRate V_flow_ads = 10/60/1000
    "Volume flow rate of adsorbers";
  parameter Modelica.SIunits.VolumeFlowRate V_flow_cond = 6.7/60/1000
    "Volume flow rate of condenser";

  parameter Modelica.SIunits.Mass m_sorbent=2.236
    "Mass of dry sorbent per adsorber";

  parameter Modelica.SIunits.ThermalConductance alphaA_evp=176
    "Constant value for alphaA at VLE-side in evaporator";
  parameter Modelica.SIunits.ThermalConductance alphaA_adsorber=331
    "Constant value for alphaA at sorbent-side in adsorbers";
  parameter Modelica.SIunits.ThermalConductance alphaA_cond=3174
    "Constant value for alphaA at VLE-side in condenser";

  parameter Real D_des_comp1=1.8e-10 "Diffusion coefficient during desorption";
  parameter Real D_des_comp2=1.8e-10 "Diffusion coefficient during desorption";
  parameter Real D_ads_comp1=1.8e-10 "Diffusion coefficient during adsorption";
  parameter Real D_ads_comp2=1.8e-10 "Diffusion coefficient during adsorption";

  parameter Modelica.SIunits.Temperature T_low_start=T_low
    "Start value for low-temperature level";
  parameter Modelica.SIunits.Temperature T_med_start=T_med
    "Start value for low-temperature level";

  parameter Modelica.SIunits.MoleFraction z_i_start_evap[2 - 1]={0.78}
    "Start values for overall molar composition of independent components in VLE";
  parameter Modelica.SIunits.MoleFraction z_i_start_cond[2 - 1]={0.78}
    "Start values for overall molar composition of independent components in VLE";

  //
  // Definition of system information manager
  //
  inner TIL.SystemInformationManager sim(
    redeclare TILMedia.VLEFluidTypes.TILMedia_Ethanol vleFluidType2,
                                                     redeclare
      TILMedia.VLEFluidTypes.TILMedia_Water vleFluidType1,
    redeclare TILMedia.LiquidTypes.TILMedia_Water liquidType2,
    redeclare TILMedia.LiquidTypes.TILMedia_Water liquidType3,
    redeclare TILMedia.LiquidTypes.TILMedia_Propylenglykol_40 liquidType1)
    "System Information Manager"
    annotation (Placement(transformation(extent={{80,80},{100,100}})));

  //
  // Definition of model
  //
  AdsorptionChiller.OneBedAdsorptionChiller_BinaryMixture
    oneBedAdsorptionChiller(
    M={0.01801528,0.04607},
    redeclare model ActivityModel =
        Media.VLE.ActivityCoefficient.Wilson.ParametrizedModels.binaryMixture_AspenApproach_WaterEthanol,

    vleType1=sim.vleFluidType1,
    vleType2=sim.vleFluidType2,
    liquidType_adsorber=sim.liquidType2,
    redeclare final model WallMaterial_adsorber =
        TILMedia.SolidTypes.TILMedia_Aluminum,
    final liquidType_evap=sim.liquidType1,
    redeclare final model WallMaterial_evap =
        TILMedia.SolidTypes.TILMedia_Copper,
    final liquidType_cond=sim.liquidType3,
    redeclare final model WallMaterial_cond =
        TILMedia.SolidTypes.TILMedia_Copper,
    final nCells_wall_evap=oneBedAdsorptionChiller.nCells_liquid_evap,
    final nCells_liquid_evap=10,
    final z_i_start_evap=z_i_start_evap,
    T_guess_evap=T_low_start,
    redeclare final model MassTransfer_comp1_portA_adsorber =
        Components.MassTransfers.MassTransferPhenomena.dx_Glueckauf (
        final m_sorbent=m_sorbent,
        final r_sorbent(displayUnit="mm") = 0.00045,
        final D=D_des_comp1),
    redeclare final model MassTransfer_comp2_portA_adsorber =
        Components.MassTransfers.MassTransferPhenomena.dx_Glueckauf (
        final m_sorbent=m_sorbent,
        final r_sorbent(displayUnit="mm") = 0.00045,
        final D=D_des_comp2),
    redeclare final model MassTransfer_comp1_portB_adsorber =
        Components.MassTransfers.MassTransferPhenomena.dx_Glueckauf (
        final m_sorbent=m_sorbent,
        final r_sorbent(displayUnit="mm") = 0.00045,
        final D=D_ads_comp1),
    redeclare final model MassTransfer_comp2_portB_adsorber =
        Components.MassTransfers.MassTransferPhenomena.dx_Glueckauf (
        final m_sorbent=m_sorbent,
        final r_sorbent(displayUnit="mm") = 0.00045,
        final D=D_ads_comp2),
    final z_i_start_cond=z_i_start_cond,
    redeclare final Geometry.PhDThesis_Lanzerath_evp evpGeometry,
    redeclare final model VLESideHeatTransferModel_evap =
        Components.HeatTransfers.HeatTransferPhenomena.ConstantAlphaA (final
          constantAlphaA=alphaA_evp),
    final balancingWallElement_evap=TransHeat.Internals.Types.BalancingWallElement.NS,

    redeclare final model HeatTransferModel_NS_evap =
        Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Wall.LambdaCircular_GeometryBased,

    redeclare final model HeatTransferModel_WE_evap =
        Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Wall.ConstantR
        (final constantR=1e12),
    redeclare final model TubeSideHeatTransferModel_evap =
        Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Liquid.SiederTate
        (final SiederTateConstant=0.05),
    redeclare final model PressureDropModel_evap =
        Components.HeatExchangers.Liquid.TransportPhenomena.PressureDrop.ZeroPressureDrop,

    TInitial_wallCell1_evap=T_low_start,
    TInitial_wallCellN_evap=T_low_start,
    TInitial_liquidCell1_evap=T_low_start,
    TInitial_liquidCellN_evap=T_low_start,
    final nCells_sorbent_adsorber=1,
    redeclare final Geometry.PhDThesis_Lanzerath_ads adsorberGeometry,
    m_sorbent=m_sorbent,
    final c_sorbent=1000,
    final balancingWallElement_adsorber=TransHeat.Internals.Types.BalancingWallElement.NS,

    redeclare final model WorkingPairHeatTransfer_adsorber =
        Components.HeatTransfers.HeatTransferPhenomena.ConstantAlphaA (final
          constantAlphaA=alphaA_adsorber),
    redeclare final model WallHeatTransferModel_NS_adsorber =
        Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Wall.LambdaCircular_GeometryBased,

    redeclare final model WallHeatTransferModel_WE_adsorber =
        Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Wall.ConstantR
        (final constantR=1e12),
    redeclare final model TubeSideHeatTransferModel_adsorber =
        Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Liquid.SiederTate
        (final SiederTateConstant=0.033885),
    redeclare final model PressureDropModel_adsorber =
        Components.HeatExchangers.Liquid.TransportPhenomena.PressureDrop.ZeroPressureDrop,

    TInitial_adsorber=T_med_start,
    xInitial={0.1,0.1},
    TInitial_wallCell1_adsorber=T_med_start,
    TInitial_wallCellN_adsorber=T_med_start,
    TInitial_liquidCell1_adsorber=T_med_start,
    TInitial_liquidCellN_adsorber=T_med_start,
    final nCells_wall_cond=oneBedAdsorptionChiller.nCells_liquid_cond,
    final nCells_liquid_cond=10,
    final volumeVLE_cond(displayUnit="l") = 0.003373677811,
    redeclare final Geometry.PhDThesis_Lanzerath_cond condGeometry,
    redeclare final model VLESideHeatTransferModel_cond =
        Components.HeatTransfers.HeatTransferPhenomena.ConstantAlphaA (final
          constantAlphaA=alphaA_cond),
    final balancingWallElement_cond=TransHeat.Internals.Types.BalancingWallElement.NS,

    redeclare final model HeatTransferModel_NS_cond =
        Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Wall.LambdaCircular_GeometryBased,

    redeclare final model HeatTransferModel_WE_cond =
        Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Wall.ConstantR
        (final constantR=1e12),
    redeclare final model TubeSideHeatTransferModel_cond =
        Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Liquid.Schmidt,

    redeclare final model PressureDropModel_cond =
        Components.HeatExchangers.Liquid.TransportPhenomena.PressureDrop.ZeroPressureDrop,

    TInitial_wallCell1_cond=T_med_start,
    TInitial_wallCellN_cond=T_med_start,
    TInitial_liquidCell1_cond=T_med_start,
    TInitial_liquidCellN_cond=T_med_start,
    final volumeVLE_evap(displayUnit="l") = 0.003,
    final nCells_wall_adsorber=20,
    final nCells_liquid_adsorber=20,
    T_guess_cond=T_med_start,
    redeclare model WorkingPair_comp1 =
        Media.WorkingPair.WillBeRemovedSoon.H2O_Silicagel_LambertEtAl_Toth,
    redeclare model WorkingPair_comp2 =
        Media.WorkingPair.WillBeRemovedSoon.EtOH_Silicagel_LambertEtAl_Toth)
    "Model of the one-bed adsorption chiller"
    annotation (Placement(transformation(extent={{-20,-20},{20,20}})));

  //
  // Definition of boundaries
  //

protected
  Modelica.Blocks.Sources.RealExpression indicator_T_ads(y=T_input_ads)
    "Input for inlet temperature of adsorber"
    annotation (Placement(transformation(extent={{-100,0},{-80,-20}})));

  TIL.LiquidComponents.Boundaries.Boundary liquidBoundaryOutlet_evap(
      boundaryType="p") "Fluid properties at outlet port of evaporator"
    annotation (Placement(transformation(extent={{36,-30},{44,-10}})));
  TIL.LiquidComponents.Boundaries.Boundary liquidBoundaryInlet_evap(
    boundaryType="V_flow",
    V_flowFixed(displayUnit="l/min") = -V_flow_evp,
    final TFixed=T_low)
                   "Fluid properties at inlet port of evaporator"
    annotation (Placement(transformation(extent={{-44,-30},{-36,-10}})));

  TIL.LiquidComponents.Boundaries.Boundary liquidBoundaryInlet_cond(
    boundaryType="V_flow",
    V_flowFixed(displayUnit="l/min") = -V_flow_cond,
    liquidType=sim.liquidType3,
    TFixed=T_med)  "Fluid properties at inlet port of condenser"
    annotation (Placement(transformation(extent={{-44,30},{-36,10}})));
  TIL.LiquidComponents.Boundaries.Boundary liquidBoundaryOutlet_cond(
      boundaryType="p", liquidType=sim.liquidType3)
                        "Fluid properties at outlet port of condenser"
    annotation (Placement(transformation(extent={{36,30},{44,10}})));

  TIL.LiquidComponents.Boundaries.Boundary liquidBoundaryInlet_ads(
    boundaryType="V_flow",
    V_flowFixed(displayUnit="l/min") = -V_flow_ads,
    use_temperatureInput=true,
    liquidType=sim.liquidType2,
    TFixed=283.15) "Fluid properties at inlet port of adsorber"
    annotation (Placement(transformation(extent={{-64,-20},{-56,0}})));
  TIL.LiquidComponents.Boundaries.Boundary liquidBoundaryOutlet_ads(
    boundaryType="p",
    liquidType=sim.liquidType2,
    pFixed=1000000) "Fluid properties at outlet port of adsorber"
    annotation (Placement(transformation(extent={{-64,20},{-56,0}})));

  //
  // Definition of variables to calculate performance indicators
  //
public
  Real aux = Q_flow_E * COP_min * x_comp2_set * x_comp2_min * x_error
    "Auxillary variable to see COP_min and fin_pich in MoBA MUSCOD";

  Modelica.SIunits.Energy Q_E(start=0)
    "Integrated heat flow of evaporator";
  Modelica.SIunits.Energy Q_A(start=0)
    "Integrated heat flow of adsorber";
  Modelica.SIunits.Energy Q_C(start=0)
    "Integrated heat flow of condenser";

  Modelica.SIunits.Energy Q_A_input(start=0)
    "Provided energy to adsorber for isosteric heating and desorption";

  Real Q_E_SCP_sor(unit="J/kg", start=0)
    "Integrated heat flow of evaporator for SCP_sor";
  Real Q_E_SCP_sor_ads(unit="J/kg", start=0)
    "Integrated heat flow of evaporator for SCP_sor_ads";
  Real Q_E_SCP_sor_ads_evp_cond(unit="J/kg", start=0)
    "Integrated heat flow of evaporator for SCP_sor_ads_evp_cond";

  Real COP(unit="J/J", start=0) = Q_E /
    (Q_A_input+Modelica.Constants.small)
    "Coefficient of performance";
  Real SCP_sor(unit="W/kg", start=0) = Q_E /
    ((Modelica.Constants.small + time) * (m_sorbent))
    "Specific cooling power";
  Real SCP_sor_ads(
    unit="W/kg",
    start=0) = Q_E/((Modelica.Constants.small + time)*(m_sorbent + sum(
    oneBedAdsorptionChiller.adsorberBed.heatExchanger.wallCell.mass)))
    "Specific cooling power";
  Real SCP_sor_ads_evp_cond(
    unit="W/kg",
    start=0) = Q_E/((Modelica.Constants.small + time)*(m_sorbent + sum(
    oneBedAdsorptionChiller.adsorberBed.heatExchanger.wallCell.mass) + sum(
    oneBedAdsorptionChiller.evaporator.tube.wallCell.mass) + sum(
    oneBedAdsorptionChiller.condenser.tube.wallCell.mass)))
    "Specific cooling power";

  Real SCP_sor_state(unit="W/kg", start=0) = Q_E_SCP_sor /
    (Modelica.Constants.small + time)
    "Specific cooling power";
  Real SCP_sor_ads_state(
    unit="W/kg",
    start=0) = Q_E_SCP_sor_ads/(Modelica.Constants.small + time)
    "Specific cooling power";
  Real SCP_sor_ads_evp_cond_state(
    unit="W/kg",
    start=0) = Q_E_SCP_sor_ads_evp_cond/(Modelica.Constants.small + time)
    "Specific cooling power";

  //
  // Definition of variables to evaluate system composition
  //
  Modelica.SIunits.Mass m_comp1=m_evap_comp1+m_ads_comp1+m_cond_comp1
    "Mass of component 1 in system";
  Modelica.SIunits.Mass m_comp2=m_evap_comp2+m_ads_comp2+m_cond_comp2
    "Mass of component 2 in system";

  Modelica.SIunits.Mass m_evap_comp1=
    oneBedAdsorptionChiller.evaporator.phaseSeperator.m_comp[1]
    "Mass of component 1 in evaporator";
  Modelica.SIunits.Mass m_evap_comp2=
    oneBedAdsorptionChiller.evaporator.phaseSeperator.m_comp[2]
    "Mass of component 2 in evaporator";
  Modelica.SIunits.Mass m_ads_comp1=
    m_sorbent*oneBedAdsorptionChiller.adsorberBed.workingPairCell[1].x[1]
    "Mass of component 1 in adsorber";
  Modelica.SIunits.Mass m_ads_comp2=
    m_sorbent*oneBedAdsorptionChiller.adsorberBed.workingPairCell[1].x[2]
    "Mass of component 2 in adsorber";
  Modelica.SIunits.Mass m_cond_comp1=
    oneBedAdsorptionChiller.condenser.phaseSeperator.m_comp[1]
    "Mass of component 1 in condenser";
  Modelica.SIunits.Mass m_cond_comp2=
    oneBedAdsorptionChiller.condenser.phaseSeperator.m_comp[2]
    "Mass of component 2 in condenser";

  Modelica.SIunits.MassFraction w_comp_1 = m_comp1 /
    (m_comp1+m_comp2)
    "Mass fraction of component 1";
  Modelica.SIunits.MassFraction w_comp_2 = m_comp2 /
    (m_comp1+m_comp2)
    "Mass fraction of component 2";
  Modelica.SIunits.MoleFraction x_comp_1 = m_comp1*0.01801528 /
    (m_comp1*0.01801528+m_comp2*0.04607)
    "Mole fraction of component 1";
  Modelica.SIunits.MoleFraction x_comp_2 = m_comp2*0.04607 /
    (m_comp1*0.01801528+m_comp2*0.04607)
    "Mole fraction of component 2";

  Modelica.SIunits.MoleFraction x_comp_2_num(start=0) = der_x_comp_2_num /
    ((Modelica.Constants.small + time))
    "Mole fraction of component 2 calculated numerically";
  Real der_x_comp_2_num
    "Fictional derivative of mole fraction of component 2 w.r.t. time";

  Modelica.SIunits.MoleFraction x_comp_2_evap_avg(start=0) = der_x_comp_2_evap_num /
    ((Modelica.Constants.small + time))
    "Mole fraction of component 2 in liquid phase of evaporator calculated numerically";
  Real der_x_comp_2_evap_num
    "Fictional derivative of mole fraction of component 2 in liquid phase of evaporator w.r.t. time";

  Modelica.SIunits.MoleFraction x_comp_2_cond_avg(start=0) = der_x_comp_2_cond_num /
    ((Modelica.Constants.small + time))
    "Mole fraction of component 2 in liquid phase of condenser calculated numerically";
  Real der_x_comp_2_cond_num
    "Fictional derivative of mole fraction of component 2 in liquid phase of condenser w.r.t. time";

  Real der_x_comp_2_flag_num
    "Flag to check if overall molar fraction of component 2 is always equal to setpoint";
  Real der_x_comp_2_evap_flag_num
    "Flag to check if molar fraction of component 2 in liiquid phase of evaporator is always greater/equal that setpoint";
  Real der_x_comp_2_cond_flag_num
    "Flag to check if molar fraction of component 2 in liiquid phase of condenser is always greater/equal that setpoint";

  //
  // Definition of variables to evaluate system composition
  //
  Modelica.SIunits.MassFlowRate m_vap_comp1 = 1
    "Mass flow rate of vaporized component 1";
  Modelica.SIunits.MassFlowRate m_vap_comp2 = 1
    "Mass flow rate of vaporized component 2";

  //
  // Definition of outputs
  //
  output Modelica.SIunits.HeatFlowRate Q_flow_E=
    oneBedAdsorptionChiller.evaporator.tube.portA.m_flow*
    (oneBedAdsorptionChiller.evaporator.tube.liquidA.h-
    oneBedAdsorptionChiller.evaporator.tube.liquidB.h)
    "Evaporator heat flow rate: Positive value = From liquid into wall"
    annotation(Dialog(tab="General",group="Outputs",enable=false));

  output Modelica.SIunits.HeatFlowRate Q_flow_A=
    oneBedAdsorptionChiller.adsorberBed.heatExchanger.portA.m_flow
    *(oneBedAdsorptionChiller.adsorberBed.heatExchanger.liquidA.h -
      oneBedAdsorptionChiller.adsorberBed.heatExchanger.liquidB.h)
    "Heat flow rate of adsorber: Positive value = From liquid into wall"
    annotation (Dialog(
      tab="General",
      group="Outputs",
      enable=false));

  output Modelica.SIunits.HeatFlowRate Q_flow_C=
    oneBedAdsorptionChiller.condenser.tube.portA.m_flow *
    (oneBedAdsorptionChiller.condenser.tube.liquidB.h-
    oneBedAdsorptionChiller.condenser.tube.liquidA.h)
    "Condenser heat flow rate: Positive value = From wall into liquid"
    annotation(Dialog(tab="General",group="Outputs",enable=false));

  output Modelica.SIunits.HeatFlowRate Q_flow_A_input=if noEvent(
      oneBedAdsorptionChiller.adsorberBed.heatExchanger.liquidB.h <
      oneBedAdsorptionChiller.adsorberBed.heatExchanger.liquidA.h) then
    Q_flow_A else 0
    "Heat flow rate of adsorber: Positive value = From liquid into wall"
    annotation (Dialog(
      tab="General",
      group="Outputs",
      enable=false));

equation
  //
  // Calculation of energies
  //
  der(Q_E) = Q_flow_E;
  der(Q_A) = Q_flow_A;
  der(Q_C) = Q_flow_C;

  der(Q_A_input) = Q_flow_A_input;

  der(Q_E_SCP_sor) = Q_flow_E/m_sorbent;
  der(Q_E_SCP_sor_ads) = Q_flow_E/(m_sorbent + sum(
    oneBedAdsorptionChiller.adsorberBed.heatExchanger.wallCell.mass));
  der(Q_E_SCP_sor_ads_evp_cond) = Q_flow_E/(m_sorbent + sum(
    oneBedAdsorptionChiller.adsorberBed.heatExchanger.wallCell.mass) + sum(
    oneBedAdsorptionChiller.evaporator.tube.wallCell.mass) + sum(
    oneBedAdsorptionChiller.condenser.tube.wallCell.mass));

  der(der_x_comp_2_num) = x_comp_2
    "Fictional derivative of mole fraction of component 2 w.r.t. time";
  der(der_x_comp_2_evap_num) = oneBedAdsorptionChiller.evaporator.phaseSeperator.flash_calculation.x_m[2]
    "Fictional derivative of mole fraction of component 2 in liquid phase of evaporator w.r.t. time";
  der(der_x_comp_2_cond_num) = oneBedAdsorptionChiller.condenser.phaseSeperator.flash_calculation.x_m[2]
    "Fictional derivative of mole fraction of component 2 in liquid phase of condenser w.r.t. time";

  der(der_x_comp_2_evap_flag_num) = if noEvent(oneBedAdsorptionChiller.evaporator.phaseSeperator.flash_calculation.x_m[2]>=x_comp2_min) then 0 else 50
    "Flag to check if molar fraction of component 2 in liiquid phase of evaporator is always greater/equal that setpoint";
  der(der_x_comp_2_cond_flag_num) = if noEvent(oneBedAdsorptionChiller.condenser.phaseSeperator.flash_calculation.x_m[2]>=x_comp2_min) then 0 else 50
    "Flag to check if molar fraction of component 2 in liiquid phase of condenser is always greater/equal that setpoint";

  der(der_x_comp_2_flag_num) = if noEvent(abs(x_comp_2 - x_comp2_set) > x_error) then 50 else 0
    "Flag to check if overall molar fraction of component 2 is always equal to setpoint";

  //
  // Connections
  //
  connect(liquidBoundaryInlet_evap.port,oneBedAdsorptionChiller. portA_evap)
    annotation (Line(
      points={{-40,-20},{-30,-20},{-30,-14},{-17.6,-14}},
      color={0,170,238},
      thickness=0.5));
  connect(oneBedAdsorptionChiller.portB_evap, liquidBoundaryOutlet_evap.port)
    annotation (Line(
      points={{17.6,-14},{30,-14},{30,-20},{40,-20}},
      color={0,170,238},
      thickness=0.5));
  connect(liquidBoundaryInlet_cond.port,oneBedAdsorptionChiller. portA_cond)
    annotation (Line(
      points={{-40,20},{-30,20},{-30,14},{-17.6,14}},
      color={0,170,238},
      thickness=0.5));
  connect(oneBedAdsorptionChiller.portB_cond, liquidBoundaryOutlet_cond.port)
    annotation (Line(
      points={{17.6,14},{30,14},{30,20},{40,20}},
      color={0,170,238},
      thickness=0.5));
  connect(liquidBoundaryInlet_ads.port,oneBedAdsorptionChiller. portA_bed1)
    annotation (Line(
      points={{-60,-10},{-40,-10},{-40,-2},{-18,-2}},
      color={0,170,238},
      thickness=0.5));
  connect(oneBedAdsorptionChiller.portB_bed1, liquidBoundaryOutlet_ads.port)
    annotation (Line(
      points={{-18,2},{-40,2},{-40,10},{-60,10}},
      color={0,170,238},
      thickness=0.5));

  connect(indicator_T_ads.y, liquidBoundaryInlet_ads.T_in) annotation (Line(
        points={{-79,-10},{-70,-10},{-70,-12},{-64,-12}}, color={0,0,127}));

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
          textString="T_h")}),                                   Diagram(
        coordinateSystem(preserveAspectRatio=false)));
end OneBedChiller_SG_WaterEtOH_MUSCOD;
