within TransHeat.Applications.HPC2021_AdHT_RecoverySchemes.MUSCOD;
model TwoBedAdHT_PHR_8Phases_SG_Water_MUSCOD
  "Two-bed adsorption heat transformer with passive heat recovery with 8 phases using working pair silica gel / water for MUSCOD"

  //
  // Definition of inputs
  //
  input Real openEvaporator_ads1(start=1)
    "Status of valve between evaporator and adsorber 1"
    annotation(Dialog(tab="General",group="Inputs"));
  input Real openCondenser_ads1(start=0)
    "Status of valve between adsorber 1 and condenser"
    annotation(Dialog(tab="General",group="Inputs"));
  input Modelica.SIunits.Temperature T_input_ads1(start=388.15)
    "Input temperature of adsorber 1"
    annotation(Dialog(tab="General",group="Inputs"));
  input Modelica.SIunits.VolumeFlowRate V_input_ads1(start=0)
    "Input volume flow rate of adsorber 1"
    annotation(Dialog(tab="General",group="Inputs"));

  input Real openEvaporator_ads2(start=0)
    "Status of valve between evaporator and adsorber 2"
    annotation(Dialog(tab="General",group="Inputs"));
  input Real openCondenser_ads2(start=1)
    "Status of valve between adsorber 2 and condenser"
    annotation(Dialog(tab="General",group="Inputs"));
  input Modelica.SIunits.Temperature T_input_ads2(start=358.15)
    "Input temperature of adsorber 2"
    annotation(Dialog(tab="General",group="Inputs"));
  input Modelica.SIunits.VolumeFlowRate V_input_ads2(start=0)
    "Input volume flow rate of adsorber 2"
    annotation(Dialog(tab="General",group="Inputs"));

  //
  // Definition of parameters
  //
  parameter Real COP_min(unit="J/J") = 0.1
    "Minimum coefficient of performance"
    annotation (Dialog(tab="General", group="Evaluation"));

  parameter Modelica.SIunits.Temperature T_low=298.15
    "Start value for low-temperature level";
  parameter Modelica.SIunits.Temperature T_med=363.15
    "Start value for medium-temperature level";
  parameter Modelica.SIunits.Temperature T_hot=388.15
    "Start value for hot-temperature level";

  parameter Modelica.SIunits.VolumeFlowRate V_flow_evp = 11.5/60/1000
    "Volume flow rate of evaporator";
  parameter Modelica.SIunits.VolumeFlowRate V_flow_ads = 10/60/1000
    "Volume flow rate of adsorbers";
  parameter Modelica.SIunits.VolumeFlowRate V_flow_cond = 6.7/60/1000
    "Volume flow rate of condenser";

  parameter Modelica.SIunits.Mass m_sorbent=2.236
    "Mass of dry sorbent per adsorber";
  replaceable model WorkingPair =
      Media.WorkingPair.SingleComponent.H2O_Silicagel123_Schawe
      constrainedby Media.WorkingPair.BaseClasses.partialWorkingPair
    annotation(choicesAllMatching = true);

  parameter Modelica.SIunits.ThermalConductance alphaA_evp=176
    "Constant value for alphaA at VLE-side in evaporator";
  parameter Modelica.SIunits.ThermalConductance alphaA_adsorber=331
    "Constant value for alphaA at sorbent-side in adsorbers";
  parameter Modelica.SIunits.ThermalConductance alphaA_cond=3174
    "Constant value for alphaA at VLE-side in condenser";

  parameter Real D_des=1.8e-10
    "Diffusion coefficient during desorption";
  parameter Real D_ads=1.8e-10
    "Diffusion coefficient during adsorption";

  parameter Modelica.SIunits.Temperature T_low_start=T_low
    "Start value for low-temperature level";
  parameter Modelica.SIunits.Temperature T_med_start=T_med
    "Start value for low-temperature level";

  final parameter Modelica.SIunits.Density d_evap=
    TILMedia.LiquidFunctions.density_Txi(sim.liquidType1, T_med)
    "Fixed value for desnity of evaporator's heat transfer fluid at medium temperature";
  final parameter Modelica.SIunits.Density d_ads_med=
    TILMedia.LiquidFunctions.density_Txi(sim.liquidType2, T_med)
    "Fixed value for desnity of adsorber's heat transfer fluid at medium temperature";
  final parameter Modelica.SIunits.Density d_ads_hot=
    TILMedia.LiquidFunctions.density_Txi(sim.liquidType2, T_hot)
    "Fixed value for desnity of adsorber's heat transfer fluid at medium temperature";
  final parameter Modelica.SIunits.Density d_cond=
    TILMedia.LiquidFunctions.density_Txi(sim.liquidType3, T_low)
    "Fixed value for desnity of condenser's heat transfer fluid at low temperature";

  //
  // Definition of system information manager
  //
  inner TIL.SystemInformationManager sim(
    redeclare TILMedia.LiquidTypes.TILMedia_Water liquidType1,
    redeclare TILMedia.VLEFluidTypes.TILMedia_Water vleFluidType1,
    redeclare TILMedia.LiquidTypes.TILMedia_Water liquidType2,
    redeclare TILMedia.LiquidTypes.TILMedia_Water liquidType3)
    "System Information Manager"
    annotation (Placement(transformation(extent={{80,80},{100,100}})));

  //
  // Definition of model
  //
  AdsorptionHeatTransformer.TwoBedAdsorptionHeatTransformer twoBedAdHT(
    final vleType=sim.vleFluidType1,
    liquidType_adsorber=sim.liquidType2,
    redeclare final model WallMaterial_adsorber =
        TILMedia.SolidTypes.TILMedia_Aluminum,
    final liquidType_evap=sim.liquidType1,
    redeclare final model WallMaterial_evap =
        TILMedia.SolidTypes.TILMedia_Copper,
    final liquidType_cond=sim.liquidType3,
    redeclare final model WallMaterial_cond =
        TILMedia.SolidTypes.TILMedia_Copper,
    final nCells_wall_evap=twoBedAdHT.nCells_liquid_evap,
    final nCells_liquid_evap=10,
    final volumeVLE_evap(displayUnit="l") = 0.003,
    final areaVLE_evap=0.051,
    redeclare final Paper2021_AC_BinaryMixture.Geometry.PhDThesis_Lanzerath_evp
      evpGeometry,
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
    final nCells_sorbent_adsorber=1,
    final nCells_wall_adsorber=20,
    final nCells_liquid_adsorber=20,
    redeclare final Paper2021_AC_BinaryMixture.Geometry.PhDThesis_Lanzerath_ads
      adsorberGeometry,
    m_sorbent=m_sorbent,
    final c_sorbent=1000,
    redeclare final model WorkingPair = WorkingPair,
    redeclare final model MassTransfer_portA_adsorber =
        Components.MassTransfers.MassTransferPhenomena.dx_Glueckauf (
        final m_sorbent=m_sorbent,
        final r_sorbent(displayUnit="mm") = 0.00045,
        final D=D_des),
    redeclare final model MassTransfer_portB_adsorber =
        Components.MassTransfers.MassTransferPhenomena.dx_Glueckauf (
        final m_sorbent=m_sorbent,
        final r_sorbent(displayUnit="mm") = 0.00045,
        final D=D_ads),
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
    xInitial=0.1,
    TInitial_wallCell1_adsorber=T_med_start,
    TInitial_wallCellN_adsorber=T_med_start,
    TInitial_liquidCell1_adsorber=T_med_start,
    TInitial_liquidCellN_adsorber=T_med_start,
    final nCells_wall_cond=twoBedAdHT.nCells_liquid_cond,
    final nCells_liquid_cond=10,
    final volumeVLE_cond(displayUnit="l") = 0.003373677811,
    final areaVLE_cond=9.503317777e-3,
    redeclare final
      Paper2021_AC_BinaryMixture.Geometry.PhDThesis_Lanzerath_cond condGeometry,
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
    TInitial_VLE_evap=T_med_start,
    TInitial_wallCell1_evap=T_med_start,
    TInitial_wallCellN_evap=T_med_start,
    TInitial_liquidCell1_evap=T_med_start,
    TInitial_liquidCellN_evap=T_med_start,
    TInitial_VLE_cond=T_low_start,
    TInitial_wallCell1_cond=T_low_start,
    TInitial_wallCellN_cond=T_low_start,
    TInitial_liquidCell1_cond=T_low_start,
    TInitial_liquidCellN_cond=T_low_start)
    "Model of the two-bed adsorption heat transformer"
    annotation (Placement(transformation(extent={{-20,-20},{20,20}})));

  //
  // Definition of boundaries
  //
protected
  TILMedia.Liquid_pT liquid_ads1_in(
    liquidType=sim.liquidType2,
    p=1000000,
    T=T_input_ads1)
    "Media object to calculate specific enthalpy at inlet of adsorber 1"
    annotation (Placement(transformation(extent={{-80,-60},{-60,-40}})));
  TILMedia.Liquid_pT liquid_ads2_in(
    liquidType=sim.liquidType2,
    p=1000000,
    T=T_input_ads2)
    "Media object to calculate specific enthalpy at inlet of adsorber 2"
    annotation (Placement(transformation(extent={{60,-60},{80,-40}})));

  Modelica.Blocks.Sources.RealExpression indicator_valveEvap_ads1(y=
        openEvaporator_ads1) "Input for status of evaporator-adsorber1 valve"
    annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=90,
        origin={-24,-50})));
  Modelica.Blocks.Sources.RealExpression indicator_valveCond_ads1(y=
        openCondenser_ads1) "Input for status of adsorber1-condenser valve"
    annotation (Placement(transformation(
        extent={{-10,10},{10,-10}},
        rotation=90,
        origin={-16,-50})));
  Modelica.Blocks.Sources.RealExpression indicator_h_ads1(y=if noEvent((
        openEvaporator_ads1 < 0.5) and (openCondenser_ads1 < 0.5)) then noEvent(
        actualStream(liquidBoundaryOutlet_ads2.port.h_outflow)) else
        liquid_ads1_in.h)
    "Input for inlet speific enthalpy of adsorber 1"
    annotation (Placement(transformation(extent={{-100,-6},{-80,-26}})));
  Modelica.Blocks.Sources.RealExpression indicator_m_flow_ads1(y=if noEvent((
        openEvaporator_ads1 < 0.5) and (openCondenser_ads1 < 0.5)) then -
        V_input_ads1*(d_ads_hot + d_ads_med)/2 else (if noEvent(
        openEvaporator_ads1 >= 0.5) then -V_input_ads1*d_ads_hot else -
        V_input_ads1*d_ads_med))
                                "Input for inlet mass flow rate of adsorber 1"
    annotation (Placement(transformation(extent={{-100,-14},{-80,6}})));

  Modelica.Blocks.Sources.RealExpression indicator_valveEvap_ads2(y=
        openEvaporator_ads2) "Input for status of evaporator-adsorber2 valve"
    annotation (Placement(transformation(
        extent={{-10,10},{10,-10}},
        rotation=90,
        origin={24,-50})));
  Modelica.Blocks.Sources.RealExpression indicator_valveCond_ads2(y=
        openCondenser_ads2) "Input for status of adsorber2-condenser valve"
    annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=90,
        origin={16,-50})));
  Modelica.Blocks.Sources.RealExpression indicator_h_ads2(y=if noEvent((
        openEvaporator_ads2 < 0.5) and (openCondenser_ads2 < 0.5)) then noEvent(
        actualStream(liquidBoundaryOutlet_ads1.port.h_outflow)) else
        liquid_ads2_in.h)
    "Input for inlet specific enthalpy of adsorber 2"
    annotation (Placement(transformation(extent={{100,-6},{80,-26}})));
  Modelica.Blocks.Sources.RealExpression indicator_m_flow_ads2(y=if noEvent((
        openEvaporator_ads2 < 0.5) and (openCondenser_ads2 < 0.5)) then -
        V_input_ads2*(d_ads_hot + d_ads_med)/2 else (if noEvent(
        openEvaporator_ads2 >= 0.5) then -V_input_ads2*d_ads_hot else -
        V_input_ads2*d_ads_med))
                                "Input for inlet mass flow rate of adsorber 2"
    annotation (Placement(transformation(extent={{100,-14},{80,6}})));

  Components.Boundaries.LiquidBoundary liquidBoundaryOutlet_evap(
    boundaryType=TransHeat.Internals.Types.Boundary.Pressure,
    use_h=false,
    T=T_med,
    liquidType=sim.liquidType1)
    "Fluid properties at outlet port of evaporator"
    annotation (Placement(transformation(extent={{44,-30},{36,-10}})));
  Components.Boundaries.LiquidBoundary liquidBoundaryInlet_evap(
    boundaryType=TransHeat.Internals.Types.Boundary.MassFlow,
    use_h=false,
    m_flow=-d_evap*V_flow_evp,
    T=T_med,
    liquidType=sim.liquidType1)
    "Fluid properties at inlet port of evaporator"
    annotation (Placement(transformation(extent={{-44,-30},{-36,-10}})));

  Components.Boundaries.LiquidBoundary liquidBoundaryInlet_cond(
    boundaryType=TransHeat.Internals.Types.Boundary.MassFlow,
    use_h=false,
    m_flow=-d_cond*V_flow_cond,
    T=T_low,
    liquidType=sim.liquidType3)
    "Fluid properties at inlet port of condenser"
    annotation (Placement(transformation(extent={{-44,30},{-36,10}})));
  Components.Boundaries.LiquidBoundary liquidBoundaryOutlet_cond(
    boundaryType=TransHeat.Internals.Types.Boundary.Pressure,
    use_h=false,
    T=T_low,
    liquidType=sim.liquidType3)
    "Fluid properties at outlet port of condenser"
    annotation (Placement(transformation(extent={{44,30},{36,10}})));

  Components.Boundaries.LiquidBoundary liquidBoundaryInlet_ads1(
    boundaryType=TransHeat.Internals.Types.Boundary.MassFlow,
    use_h=true,
    use_mFlowInput=true,
    use_hInput=true,
    use_TInput=false,
    liquidType=sim.liquidType2)
    "Fluid properties at inlet port of adsorber 1"
    annotation (Placement(transformation(extent={{-64,-20},{-56,0}})));
  Components.Boundaries.LiquidBoundary liquidBoundaryOutlet_ads1(
    boundaryType=TransHeat.Internals.Types.Boundary.Pressure,
    use_h=false,
    p=1000000,
    use_TInput=false,
    T=T_med,
    liquidType=sim.liquidType2)
    "Fluid properties at outlet port of adsorber 1"
    annotation (Placement(transformation(extent={{-64,20},{-56,0}})));

  Components.Boundaries.LiquidBoundary liquidBoundaryInlet_ads2(
    boundaryType=TransHeat.Internals.Types.Boundary.MassFlow,
    use_h=true,
    use_mFlowInput=true,
    use_hInput=true,
    use_TInput=false,
    liquidType=sim.liquidType2)
    "Fluid properties at inlet port of adsorber 2"
    annotation (Placement(transformation(extent={{64,-20},{56,0}})));
  Components.Boundaries.LiquidBoundary liquidBoundaryOutlet_ads2(
    boundaryType=TransHeat.Internals.Types.Boundary.Pressure,
    use_h=false,
    p=1000000,
    use_TInput=false,
    T=T_med,
    liquidType=sim.liquidType2)
    "Fluid properties at outlet port of adsorber 2"
    annotation (Placement(transformation(extent={{64,20},{56,0}})));

  //
  // Definition of variables
  //
public
  Real aux = Q_flow_E * COP_min
    "Auxillary variable to see COP_min and fin_pich in MoBA MUSCOD";

  Modelica.SIunits.Energy Q_E(start=0)
    "Integrated heat flow of evaporator";
  Modelica.SIunits.Energy Q_A1(start=0)
    "Integrated heat flow of adsorber 1";
  Modelica.SIunits.Energy Q_A2(start=0)
    "Integrated heat flow of adsorber 2";
  Modelica.SIunits.Energy Q_C(start=0)
    "Integrated heat flow of condenser";

  Modelica.SIunits.Energy Q_A1_input(start=0)
    "Provided energy to adsorber 1 for desorption";
  Modelica.SIunits.Energy Q_A2_input(start=0)
    "Provided energy to adsorber 2 for desorption";
  Modelica.SIunits.Energy Q_A1_use(start=0)
    "Useful energy provided by adsorber 1 during adsorption";
  Modelica.SIunits.Energy Q_A2_use(start=0)
    "Useful energy provided by adsorber 2 during adsorption";

  Real Q_A_SHP_sor(unit="J/kg", start=0)
    "Integrated useful heat flow of adsorber for SHP_sor";
  Real Q_A_SHP_sor_ads(unit="J/kg", start=0)
    "Integrated useful heat flow of adsorber for SHP_sor_ads";
  Real Q_A_SHP_sor_ads_evp_cond(unit="J/kg", start=0)
    "Integrated useful heat flow of adsorber for SHP_sor_ads_evp_cond";

  Real COP(unit="J/J") = (Q_A1_use + Q_A2_use) /
    (Q_A1_input+Q_A2_input+Q_E+Modelica.Constants.small)
    "Coefficient of performance";
  Real SCP_sor(unit="W/kg") = (Q_A1_use + Q_A2_use) /
    ((Modelica.Constants.small + time) * (2*m_sorbent))
    "Specific heating power";
  Real SCP_sor_ads(unit="W/kg") = (Q_A1_use + Q_A2_use)/
    ((Modelica.Constants.small + time)*(2*m_sorbent +
    sum(twoBedAdHT.adsorberBed1.heatExchanger.wallCell.mass) +
    sum(twoBedAdHT.adsorberBed2.heatExchanger.wallCell.mass)))
    "Specific heating power";
  Real SCP_sor_ads_evp_cond(unit="W/kg") = (Q_A1_use + Q_A2_use)/
    ((Modelica.Constants.small + time)*(2*m_sorbent +
    sum(twoBedAdHT.adsorberBed1.heatExchanger.wallCell.mass) +
    sum(twoBedAdHT.adsorberBed2.heatExchanger.wallCell.mass) +
    sum(twoBedAdHT.evaporator.tube.wallCell.mass) +
    sum(twoBedAdHT.condenser.tube.wallCell.mass)))
    "Specific heating power";

  Real SHP_sor_state(unit="W/kg") = Q_A_SHP_sor /
    (Modelica.Constants.small + time)
    "Specific cooling power";
  Real SHP_sor_ads_state(unit="W/kg") = Q_A_SHP_sor_ads/
    (Modelica.Constants.small + time)
    "Specific heating power";
  Real SHP_sor_ads_evp_cond_state(unit="W/kg") = Q_A_SHP_sor_ads_evp_cond/
    (Modelica.Constants.small + time)
    "Specific heating power";

  //
  // Definition of outputs
  //
  output Modelica.SIunits.HeatFlowRate Q_flow_E=
    twoBedAdHT.evaporator.tube.portA.m_flow*(
    twoBedAdHT.evaporator.tube.liquidA.h-twoBedAdHT.evaporator.tube.liquidB.h)
    "Evaporator heat flow rate: Positive value = From liquid into wall"
    annotation (Dialog(
      tab="General",
      group="Outputs",
      enable=false));

  output Modelica.SIunits.HeatFlowRate Q_flow_A1=
    twoBedAdHT.adsorberBed1.heatExchanger.portA.m_flow*(
    twoBedAdHT.adsorberBed1.heatExchanger.liquidA.h-
    twoBedAdHT.adsorberBed1.heatExchanger.liquidB.h)
    "Heat flow rate of adsorber 1: Positive value = From liquid into wall"
    annotation (Dialog(
      tab="General",
      group="Outputs",
      enable=false));

  output Modelica.SIunits.HeatFlowRate Q_flow_A2=
    twoBedAdHT.adsorberBed2.heatExchanger.portA.m_flow*(
    twoBedAdHT.adsorberBed2.heatExchanger.liquidA.h-
    twoBedAdHT.adsorberBed2.heatExchanger.liquidB.h)
    "Heat flow rate of adsorber 2: Positive value = From liquid into wall"
    annotation (Dialog(
      tab="General",
      group="Outputs",
      enable=false));

  output Modelica.SIunits.HeatFlowRate Q_flow_C=
    twoBedAdHT.condenser.tube.portA.m_flow*(
    twoBedAdHT.condenser.tube.liquidB.h-twoBedAdHT.condenser.tube.liquidA.h)
    "Condenser heat flow rate: Positive value = From wall into liquid"
    annotation (Dialog(
      tab="General",
      group="Outputs",
      enable=false));

  output Modelica.SIunits.HeatFlowRate Q_flow_A1_input=
    if noEvent((twoBedAdHT.adsorberBed1.heatExchanger.liquidB.h
     <twoBedAdHT.adsorberBed1.heatExchanger.liquidA.h)  and
     (openCondenser_ads1 >= 0.5))
     then Q_flow_A1 else 0
    "Heat flow rate of adsorber 1: Positive value = From liquid into wall"
    annotation (Dialog(
      tab="General",
      group="Outputs",
      enable=false));

  output Modelica.SIunits.HeatFlowRate Q_flow_A2_input=
    if noEvent((twoBedAdHT.adsorberBed2.heatExchanger.liquidB.h
     <twoBedAdHT.adsorberBed2.heatExchanger.liquidA.h)  and
     (openCondenser_ads2 >= 0.5))
     then Q_flow_A2 else 0
    "Heat flow rate of adsorber 2: Positive value = From liquid into wall"
    annotation (Dialog(
      tab="General",
      group="Outputs",
      enable=false));

  output Modelica.SIunits.HeatFlowRate Q_flow_A1_use=
    if noEvent((twoBedAdHT.adsorberBed1.heatExchanger.liquidB.h
     >twoBedAdHT.adsorberBed1.heatExchanger.liquidA.h)  and
     (openEvaporator_ads1 >= 0.5))
     then -Q_flow_A1 else 0
    "Heat flow rate of adsorber 1: Positive value = From wall into liquid"
    annotation (Dialog(
      tab="General",
      group="Outputs",
      enable=false));

  output Modelica.SIunits.HeatFlowRate Q_flow_A2_use=
    if noEvent((twoBedAdHT.adsorberBed2.heatExchanger.liquidB.h
     >twoBedAdHT.adsorberBed2.heatExchanger.liquidA.h)  and
     (openEvaporator_ads2 >= 0.5))
     then -Q_flow_A2 else 0
    "Heat flow rate of adsorber 2: Positive value = From wall into liquid"
    annotation (Dialog(
      tab="General",
      group="Outputs",
      enable=false));

equation
  //
  // Calculation of energies
  //
  der(Q_E) = Q_flow_E;
  der(Q_A1) = Q_flow_A1;
  der(Q_A2) = Q_flow_A2;
  der(Q_C) = Q_flow_C;

  der(Q_A1_input) = Q_flow_A1_input;
  der(Q_A2_input) = Q_flow_A2_input;
  der(Q_A1_use) = Q_flow_A1_use;
  der(Q_A2_use) = Q_flow_A2_use;

  der(Q_A_SHP_sor) = (Q_flow_A1_use+Q_flow_A2_use)/(2*m_sorbent);
  der(Q_A_SHP_sor_ads) =(Q_flow_A1_use+Q_flow_A2_use)/(2*m_sorbent +
    sum(twoBedAdHT.adsorberBed1.heatExchanger.wallCell.mass) +
    sum(twoBedAdHT.adsorberBed2.heatExchanger.wallCell.mass));
  der(Q_A_SHP_sor_ads_evp_cond) =(Q_flow_A1_use+Q_flow_A2_use)/(2*m_sorbent +
    sum(twoBedAdHT.adsorberBed1.heatExchanger.wallCell.mass) +
    sum(twoBedAdHT.adsorberBed2.heatExchanger.wallCell.mass) +
    sum(twoBedAdHT.evaporator.tube.wallCell.mass) +
    sum(twoBedAdHT.condenser.tube.wallCell.mass));

  //
  // Connections
  //
  connect(liquidBoundaryInlet_evap.port,twoBedAdHT. portA_evap) annotation (
      Line(
      points={{-40,-20},{-30,-20},{-30,-14},{-17.6,-14}},
      color={0,170,238},
      thickness=0.5));
  connect(twoBedAdHT.portB_evap, liquidBoundaryOutlet_evap.port) annotation (
      Line(
      points={{17.6,-14},{30,-14},{30,-20},{40,-20}},
      color={0,170,238},
      thickness=0.5));
  connect(liquidBoundaryInlet_cond.port,twoBedAdHT. portA_cond) annotation (
      Line(
      points={{-40,20},{-30,20},{-30,14},{-17.6,14}},
      color={0,170,238},
      thickness=0.5));
  connect(twoBedAdHT.portB_cond, liquidBoundaryOutlet_cond.port) annotation (
      Line(
      points={{17.6,14},{30,14},{30,20},{40,20}},
      color={0,170,238},
      thickness=0.5));
  connect(liquidBoundaryInlet_ads1.port, twoBedAdHT.portA_bed1) annotation (
      Line(
      points={{-60,-10},{-40,-10},{-40,-2},{-18,-2}},
      color={0,170,238},
      thickness=0.5));
  connect(twoBedAdHT.portB_bed1, liquidBoundaryOutlet_ads1.port) annotation (
      Line(
      points={{-18,2},{-40,2},{-40,10},{-60,10}},
      color={0,170,238},
      thickness=0.5));
  connect(liquidBoundaryInlet_ads2.port, twoBedAdHT.portA_bed2) annotation (
      Line(
      points={{60,-10},{40,-10},{40,-2},{18,-2}},
      color={0,170,238},
      thickness=0.5));
  connect(twoBedAdHT.portB_bed2, liquidBoundaryOutlet_ads2.port) annotation (
      Line(
      points={{18,2},{40,2},{40,10},{60,10}},
      color={0,170,238},
      thickness=0.5));

  connect(indicator_h_ads1.y, liquidBoundaryInlet_ads1.h_input) annotation (Line(
        points={{-79,-16},{-72,-16},{-72,-13},{-60.48,-13}},
                                                          color={0,0,127}));
  connect(indicator_m_flow_ads1.y, liquidBoundaryInlet_ads1.m_flow_input)
    annotation (Line(points={{-79,-4},{-72,-4},{-72,-7},{-60.48,-7}},
                                                                   color={0,0,127}));
  connect(indicator_valveEvap_ads1.y, twoBedAdHT.adsorber1_evap) annotation (
      Line(points={{-24,-39},{-24,-28},{-8,-28},{-8,-22}}, color={0,0,127}));
  connect(indicator_valveCond_ads1.y, twoBedAdHT.adsorber1_cond) annotation (
      Line(points={{-16,-39},{-16,-30},{-4,-30},{-4,-22}},
                                                       color={0,0,127}));
  connect(twoBedAdHT.adsorber2_cond, indicator_valveCond_ads2.y) annotation (
      Line(points={{4,-22},{4,-30},{16,-30},{16,-39}}, color={0,0,127}));
  connect(twoBedAdHT.adsorber2_evap, indicator_valveEvap_ads2.y) annotation (
      Line(points={{8,-22},{8,-28},{24,-28},{24,-39}}, color={0,0,127}));
  connect(indicator_m_flow_ads2.y, liquidBoundaryInlet_ads2.m_flow_input)
    annotation (Line(points={{79,-4},{72,-4},{72,-7},{60.48,-7}},
                                                               color={0,0,127}));
  connect(indicator_h_ads2.y, liquidBoundaryInlet_ads2.h_input) annotation (Line(
        points={{79,-16},{72,-16},{72,-13},{60.48,-13}},
                                                      color={0,0,127}));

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
Heat
Transforner"),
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
        coordinateSystem(preserveAspectRatio=false)));
end TwoBedAdHT_PHR_8Phases_SG_Water_MUSCOD;
