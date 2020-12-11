within TransHeat.Applications.HPC2021_AdHT_RecoverySchemes.MUSCOD;
model TwoBedAdHT_MR_8Phases_SG_Water_MUSCOD
  "Two-bed adsorption heat transformer with mass recovery with 8 phases using working pair silica gel / water for MUSCOD"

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
  input Real V_input_ads1(start=0)
    "Status of input volume flow rate of adsorber 1"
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
  input Real V_input_ads2(start=0)
    "Status of input volume flow rate of adsorber 2"
    annotation(Dialog(tab="General",group="Inputs"));

  input Real openMassRecoveryValves(start=0)
    "Status of valves between adsorber 1 and adsorber 2"
    annotation(Dialog(tab="General",group="Inputs"));

  //
  // Definition of parameters
  //
  parameter Boolean use_LanzerathAdsorber = true
    "= true, if adsorber is used from Lanzerath; otherwise, use finned-tube adsorber heat exchanger";

  parameter Real COP_min(unit="J/J") = 0.1
    "Minimum coefficient of performance";

  parameter Modelica.SIunits.Temperature T_amb=T_low
    "Start value for ambient temperature required for exergy calculations";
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

  parameter Real scale_cond = 1
    "Factor to scale condenser";
  parameter Real scale_evap = 1
    "Factor to scale evaporator";

  parameter Modelica.SIunits.Length l_tube_wFins = 0.475
    "Length of heat exchang containing outer fins";
  parameter Real n_fin_outer=400
    "Number of fins";
  parameter Modelica.SIunits.Length t_fin_outer=0.12/1000
    "Thickness of fins: Production possible down to 0.12 mm";
  parameter Modelica.SIunits.Length h_fin_outer=5/1000
    "Length of fins: Pitch between two core tubes is d_outer * h_fin_outer";

  final parameter Geometry.PhDThesis_Lanzerath_ads adsorberGeometryLanzerath
    "Adsorber geometry";

  final parameter Modelica.SIunits.Mass m_sorbent=
    if use_LanzerathAdsorber then 2.236 else geometry_finnedTubeAdsorberHeatExchanger.m_sor
    "Mass of dry sorbent per adsorber";
  replaceable model WorkingPair =
      Media.WorkingPair.WillBeRemovedSoon.H2O_Silicagel123_Schawe
      constrainedby Media.WorkingPair.WillBeRemovedSoon.partialWorkingPair
    annotation(choicesAllMatching = true);

  parameter Modelica.SIunits.Density rho_bulk = 761
    "Bulk density of sorbent";
  parameter Modelica.SIunits.Diameter d_sorbent=0.9/1000
    "Diameter of sorbent";
  parameter Modelica.SIunits.CoefficientOfHeatTransfer alpha=153
    "Constant coefficient of heat transfer between heat exchanger wall and sorbent";

  parameter Modelica.SIunits.ThermalConductance alphaA_evp=176
    "Constant value for alphaA at VLE-side in evaporator";
  final parameter Modelica.SIunits.ThermalConductance alphaA_adsorber=
    if use_LanzerathAdsorber then 331 else geometry_finnedTubeAdsorberHeatExchanger.alphaA
    "Constant value for alphaA at sorbent-side in adsorbers";
  parameter Modelica.SIunits.ThermalConductance alphaA_cond=3174
    "Constant value for alphaA at VLE-side in condenser";

  parameter Real D_des=1.8e-10
    "Diffusion coefficient during desorption";
  parameter Real D_ads=1.8e-10
    "Diffusion coefficient during adsorption";
  parameter Real D_MR=1.8e-10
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
  Geometry.CalcGeometry_FinnedTubedHeatExchanger
    geometry_finnedTubeAdsorberHeatExchanger(
    final n_tube=10,
    final d_inner=0.010,
    final t_wall=0.001,
    final l_tube=0.5,
    final l_tube_wFins=l_tube_wFins,
    final n_fin_outer=n_fin_outer,
    final t_fin_outer=t_fin_outer,
    final h_fin_outer=h_fin_outer,
    final rho_hx=2700,
    final c_hx=920,
    final lambda_hx=215,
    final rho_hx_fluid=1000,
    final c_hx_fluid=4200,
    final rho_bulk=rho_bulk,
    final d_sorbent=d_sorbent,
    final alpha=alpha)
    "Parameter model that calculates all parameters of a finned-tube adsorber heat exchanger"
    annotation (Placement(transformation(extent={{-100,60},{-60,100}})));


  AdsorptionHeatTransformer.TwoBedAdsorptionHeatTransformer_MR twoBedAdHT(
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
    redeclare final Geometry.PhDThesis_Lanzerath_evp evpGeometry(final length=2.31*scale_evap),
    redeclare final model VLESideHeatTransferModel_evap =
        Components.HeatTransfers.HeatTransferPhenomena.ConstantAlphaA (
         final constantAlphaA=alphaA_evp),
    final balancingWallElement_evap=TransHeat.Internals.Types.BalancingWallElement.NS,
    redeclare final model HeatTransferModel_NS_evap =
        Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Wall.LambdaCircular_GeometryBased,
    redeclare final model HeatTransferModel_WE_evap =
        Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Wall.ConstantR
        (                                                                                final constantR=1e12),
    redeclare final model TubeSideHeatTransferModel_evap =
        Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Liquid.SiederTate
        (                                                                                   final SiederTateConstant=0.05),
    redeclare final model PressureDropModel_evap =
        Components.HeatExchangers.Liquid.TransportPhenomena.PressureDrop.ZeroPressureDrop,
    final nCells_sorbent_adsorber=1,
    final nCells_wall_adsorber=20,
    final nCells_liquid_adsorber=20,
    final adsorberGeometry(
      final d_inner_hx= if use_LanzerathAdsorber then adsorberGeometryLanzerath.d_inner_hx else
        geometry_finnedTubeAdsorberHeatExchanger.d_inner,
      final d_outer_hx=if use_LanzerathAdsorber then adsorberGeometryLanzerath.d_outer_hx else
        geometry_finnedTubeAdsorberHeatExchanger.d_outer,
      final length_hx=if use_LanzerathAdsorber then adsorberGeometryLanzerath.length_hx else
        geometry_finnedTubeAdsorberHeatExchanger.l_hx,
      final length_heatTransfer_hx=if use_LanzerathAdsorber then adsorberGeometryLanzerath.length_heatTransfer_hx else
        geometry_finnedTubeAdsorberHeatExchanger.n_tube*geometry_finnedTubeAdsorberHeatExchanger.l_tube_wFins,
      final nParallelTubes_hx=1,
      final wallVolume_hx=if use_LanzerathAdsorber then adsorberGeometryLanzerath.wallVolume_hx else
        geometry_finnedTubeAdsorberHeatExchanger.m_hx/geometry_finnedTubeAdsorberHeatExchanger.rho_hx),
    final m_sorbent=m_sorbent,
    final c_sorbent=1000,
    redeclare final model WorkingPair = WorkingPair (final use_CharCurveLimiter=true, final A_min=0),
    redeclare final model MassTransfer_portA_adsorber =
        Components.MassTransfers.MassTransferPhenomena.dx_Glueckauf (
        final m_sorbent=m_sorbent/twoBedAdHT.nCells_sorbent_adsorber,
        final r_sorbent = if use_LanzerathAdsorber then 0.00045 else d_sorbent/2,
        final D=D_des),
    redeclare final model MassTransfer_portB_adsorber =
        Components.MassTransfers.MassTransferPhenomena.dx_Glueckauf (
        final m_sorbent=m_sorbent/twoBedAdHT.nCells_sorbent_adsorber,
        final r_sorbent = if use_LanzerathAdsorber then 0.00045 else d_sorbent/2,
        final D=D_ads),
    redeclare final model MassTransfer_portMR_adsorber =
        Components.MassTransfers.MassTransferPhenomena.dx_Glueckauf (
        final m_sorbent=m_sorbent/twoBedAdHT.nCells_sorbent_adsorber,
        final r_sorbent = if use_LanzerathAdsorber then 0.00045 else d_sorbent/2,
        final D=D_MR),
    final balancingWallElement_adsorber=TransHeat.Internals.Types.BalancingWallElement.NS,
    redeclare final model WorkingPairHeatTransfer_adsorber =
        Components.HeatTransfers.HeatTransferPhenomena.ConstantAlphaA (final constantAlphaA=alphaA_adsorber),
    redeclare final model WallHeatTransferModel_NS_adsorber =
        Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Wall.LambdaCircular_GeometryBased,
    redeclare final model WallHeatTransferModel_WE_adsorber =
        Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Wall.ConstantR
        (                                                                                final constantR=1e12),
    redeclare final model TubeSideHeatTransferModel_adsorber =
        Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Liquid.SiederTate
        (                                                                                   final SiederTateConstant=0.033885),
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
    redeclare final Geometry.PhDThesis_Lanzerath_cond condGeometry(final length=4.55*scale_cond),
    redeclare final model VLESideHeatTransferModel_cond =
        Components.HeatTransfers.HeatTransferPhenomena.ConstantAlphaA (
         final constantAlphaA=alphaA_cond),
    final balancingWallElement_cond=TransHeat.Internals.Types.BalancingWallElement.NS,
    redeclare final model HeatTransferModel_NS_cond =
        Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Wall.LambdaCircular_GeometryBased,
    redeclare final model HeatTransferModel_WE_cond =
        Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Wall.ConstantR
        (                                                                                final constantR=1e12),
    redeclare final model TubeSideHeatTransferModel_cond =
        Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Liquid.Schmidt
        (                                                                                final coilDiameter=0.05),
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
    TInitial_liquidCellN_cond=T_low_start) "Model of the two-bed adsorption heat transformer"
    annotation (Placement(transformation(extent={{-20,-20},{20,20}})));

  //
  // Definition of boundaries
  //
protected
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
  Modelica.Blocks.Sources.RealExpression indicator_T_ads1(y=T_input_ads1)
    "Input for inlet temperature of adsorber 1"
    annotation (Placement(transformation(extent={{-100,-6},{-80,-26}})));
  Modelica.Blocks.Sources.RealExpression indicator_m_flow_ads1(y=if noEvent(
        openEvaporator_ads1 >= 0.5) then -V_input_ads1*d_ads_hot*V_flow_ads else -
        V_input_ads1*d_ads_med*V_flow_ads) "Input for inlet mass flow rate of adsorber 1"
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
  Modelica.Blocks.Sources.RealExpression indicator_T_ads2(y=T_input_ads2)
    "Input for inlet temperature of adsorber 2"
    annotation (Placement(transformation(extent={{100,-6},{80,-26}})));
  Modelica.Blocks.Sources.RealExpression indicator_m_flow_ads2(y=if noEvent(
        openEvaporator_ads2 >= 0.5) then -V_input_ads2*d_ads_hot*V_flow_ads else -
        V_input_ads2*d_ads_med*V_flow_ads) "Input for inlet mass flow rate of adsorber 2"
    annotation (Placement(transformation(extent={{100,-14},{80,6}})));

  Modelica.Blocks.Sources.RealExpression indicator_valveMR(y=
        openMassRecoveryValves)
        "Input for status of adsorber1-adsorber2 valve"
    annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=90,
        origin={0,-84})));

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
    m_flow=-d_evap*V_flow_evp*scale_evap,
    T=T_med,
    liquidType=sim.liquidType1)
    "Fluid properties at inlet port of evaporator"
    annotation (Placement(transformation(extent={{-44,-30},{-36,-10}})));

  Components.Boundaries.LiquidBoundary liquidBoundaryInlet_cond(
    boundaryType=TransHeat.Internals.Types.Boundary.MassFlow,
    use_h=false,
    m_flow=-d_cond*V_flow_cond*scale_cond,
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
    use_h=false,
    use_mFlowInput=true,
    use_TInput=true,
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
    use_h=false,
    use_mFlowInput=true,
    use_TInput=true,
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
  Real aux = Q_flow_E * COP_min * T_amb * T_low * T_med * T_hot * l_tube_wFins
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

  Modelica.SIunits.Energy E_E(start=0)
    "Integrated exergy flow of evaporator";
  Modelica.SIunits.Energy E_A1(start=0)
    "Integrated exergy flow of adsorber 1";
  Modelica.SIunits.Energy E_A2(start=0)
    "Integrated exergy flow of adsorber 2";
  Modelica.SIunits.Energy E_C(start=0)
    "Integrated exergy flow of condenser";

  Modelica.SIunits.Energy E_A1_input(start=0)
    "Provided exergy to adsorber 1 for desorption";
  Modelica.SIunits.Energy E_A2_input(start=0)
    "Provided exergy to adsorber 2 for desorption";
  Modelica.SIunits.Energy E_A1_use(start=0)
    "Useful exergy provided by adsorber 1 during adsorption";
  Modelica.SIunits.Energy E_A2_use(start=0)
    "Useful exergy provided by adsorber 2 during adsorption";

  Real COP(unit="J/J") = (Q_A1_use + Q_A2_use) /
    (Q_A1_input+Q_A2_input+Q_E+Modelica.Constants.small)
    "Coefficient of performance";

  Real SHP_sor(unit="W/kg") = (Q_A1_use + Q_A2_use) /
    ((Modelica.Constants.small + time) * (2*m_sorbent))
    "Specific heating power";
  Real SHP_sor_ads(unit="W/kg") = (Q_A1_use + Q_A2_use)/
    ((Modelica.Constants.small + time)*(2*m_sorbent +
    sum(twoBedAdHT.adsorberBed1.heatExchanger.wallCell.mass) +
    sum(twoBedAdHT.adsorberBed2.heatExchanger.wallCell.mass)))
    "Specific heating power";
  Real SHP_sor_ads_evp_cond(unit="W/kg") = (Q_A1_use + Q_A2_use)/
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

  Real COP_ex(unit="J/J") = (E_A1_use+E_A1_use) /
    (E_A1_input+E_A2_input+E_E+Modelica.Constants.small)
    "Exergy coefficient of performance";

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

  output Modelica.SIunits.HeatFlowRate E_flow_E=
    twoBedAdHT.evaporator.tube.portA.m_flow*(
    twoBedAdHT.evaporator.tube.liquidA.h -
    twoBedAdHT.evaporator.tube.liquidB.h - T_amb*(
    twoBedAdHT.evaporator.tube.liquidA.s -
    twoBedAdHT.evaporator.tube.liquidB.s))
    "Evaporator exergy flow rate: Positive value = From liquid into wall"
    annotation (Dialog(
      tab="General",
      group="Outputs",
      enable=false));

  output Modelica.SIunits.HeatFlowRate E_flow_A1=
    twoBedAdHT.adsorberBed1.heatExchanger.portA.m_flow*(
    twoBedAdHT.adsorberBed1.heatExchanger.liquidA.h -
    twoBedAdHT.adsorberBed1.heatExchanger.liquidB.h - T_amb*(
    twoBedAdHT.adsorberBed1.heatExchanger.liquidA.s -
    twoBedAdHT.adsorberBed1.heatExchanger.liquidB.s))
    "Exergy flow rate of adsorber 1: Positive value = From liquid into wall"
    annotation (Dialog(
      tab="General",
      group="Outputs",
      enable=false));

  output Modelica.SIunits.HeatFlowRate E_flow_A2=
    twoBedAdHT.adsorberBed2.heatExchanger.portA.m_flow*(
    twoBedAdHT.adsorberBed2.heatExchanger.liquidA.h -
    twoBedAdHT.adsorberBed2.heatExchanger.liquidB.h - T_amb*(
    twoBedAdHT.adsorberBed2.heatExchanger.liquidA.s -
    twoBedAdHT.adsorberBed2.heatExchanger.liquidB.s))
    "Exergy flow rate of adsorber 2: Positive value = From liquid into wall"
    annotation (Dialog(
      tab="General",
      group="Outputs",
      enable=false));

  output Modelica.SIunits.HeatFlowRate E_flow_C=
    twoBedAdHT.condenser.tube.portA.m_flow*(
    twoBedAdHT.condenser.tube.liquidB.h -
    twoBedAdHT.condenser.tube.liquidA.h - T_amb*(
    twoBedAdHT.condenser.tube.liquidA.s -
    twoBedAdHT.condenser.tube.liquidB.s))
    "Condenser exergy flow rate: Positive value = From wall into liquid"
    annotation (Dialog(
      tab="General",
      group="Outputs",
      enable=false));

  output Modelica.SIunits.HeatFlowRate E_flow_A1_input=
    if noEvent((twoBedAdHT.adsorberBed1.heatExchanger.liquidB.h
     < twoBedAdHT.adsorberBed1.heatExchanger.liquidA.h) and
     (openCondenser_ads1 >= 0.5))
     then E_flow_A1 else 0
    "Exergy flow rate of adsorber 1: Positive value = From liquid into wall"
    annotation (Dialog(
      tab="General",
      group="Outputs",
      enable=false));

  output Modelica.SIunits.HeatFlowRate E_flow_A2_input=
    if noEvent((twoBedAdHT.adsorberBed2.heatExchanger.liquidB.h
     < twoBedAdHT.adsorberBed2.heatExchanger.liquidA.h) and
     (openCondenser_ads2 >= 0.5))
     then E_flow_A2 else 0
    "Exergy flow rate of adsorber 2: Positive value = From liquid into wall"
    annotation (Dialog(
      tab="General",
      group="Outputs",
      enable=false));

  output Modelica.SIunits.HeatFlowRate E_flow_A1_use=
    if noEvent((twoBedAdHT.adsorberBed1.heatExchanger.liquidB.h
     > twoBedAdHT.adsorberBed1.heatExchanger.liquidA.h) and
     (openEvaporator_ads1 >= 0.5))
     then -E_flow_A1 else 0
    "Exergy flow rate of adsorber 1: Positive value = From wall into liquid"
    annotation (Dialog(
      tab="General",
      group="Outputs",
      enable=false));

  output Modelica.SIunits.HeatFlowRate E_flow_A2_use=
    if noEvent((twoBedAdHT.adsorberBed2.heatExchanger.liquidB.h
     > twoBedAdHT.adsorberBed2.heatExchanger.liquidA.h) and
     (openEvaporator_ads2 >= 0.5))
     then -E_flow_A2 else 0
    "Exergy flow rate of adsorber 2: Positive value = From wall into liquid"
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

  der(E_E) = E_flow_E;
  der(E_A1) = E_flow_A1;
  der(E_A2) = E_flow_A2;
  der(E_C) = E_flow_C;

  der(E_A1_input) = E_flow_A1_input;
  der(E_A2_input) = E_flow_A2_input;
  der(E_A1_use) = E_flow_A1_use;
  der(E_A2_use) = E_flow_A2_use;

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

  connect(indicator_T_ads1.y, liquidBoundaryInlet_ads1.T_input) annotation (Line(
        points={{-79,-16},{-72,-16},{-72,-10},{-60.48,-10}},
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
  connect(indicator_T_ads2.y, liquidBoundaryInlet_ads2.T_input) annotation (Line(
        points={{79,-16},{72,-16},{72,-10},{60.48,-10}},
                                                      color={0,0,127}));
  connect(indicator_valveMR.y, twoBedAdHT.adsorbers_MR)
    annotation (Line(points={{0,-73},{0,-22}}, color={0,0,127}));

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
end TwoBedAdHT_MR_8Phases_SG_Water_MUSCOD;
