within TransHeat.Applications.Paper2021_AC_BinaryMixture.MUSCOD;
model TwoBedChiller_SG_WaterEtOH_MUSCOD
  "One-bed adsorption chiller using working pair silica gel / water & ethanol for MUSCOD"

  //
  // Definition of inputs
  //
  input Modelica.SIunits.Temperature T_input_ads1(start=303.15)
    "Input temperature of adsorber 1"
    annotation(Dialog(tab="General",group="Inputs"));
  input Modelica.SIunits.Temperature T_input_ads2(start=363.15)
    "Input temperature of adsorber 2"
    annotation(Dialog(tab="General",group="Inputs"));

  //
  // Definition of parameters
  //
  parameter Real COP_min(unit="J/J") = 0.1
    "Minimum coefficient of performance"
    annotation (Dialog(tab="General", group="Evaluation"));

  parameter Modelica.SIunits.Temperature T_low=288.15
    "Start value for low-temperature level";
  parameter Modelica.SIunits.Temperature T_med=303.15
    "Start value for medium-temperature level";
  parameter Modelica.SIunits.Temperature T_hot=363.15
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
    redeclare TILMedia.LiquidTypes.TILMedia_Water liquidType1)
    "System Information Manager"
    annotation (Placement(transformation(extent={{80,80},{100,100}})));

  //
  // Definition of model
  //
  AdsorptionChiller.TwoBedAdsorptionChiller_BinaryMixture twoBedAdsorptionChiller(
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
    final nCells_wall_evap=twoBedAdsorptionChiller.nCells_liquid_evap,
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
    redeclare model WorkingPair_comp1 =
        Media.WorkingPair.SingleComponent.H2O_Silicagel123_Schawe,
    redeclare model WorkingPair_comp2 =
        Media.WorkingPair.SingleComponent.EtOH_Silicagel_LambertEtAl,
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
    final nCells_wall_cond=twoBedAdsorptionChiller.nCells_liquid_cond,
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
    T_guess_cond=T_med_start)
    "Model of the one-bed adsorption chiller"
    annotation (Placement(transformation(extent={{-20,-20},{20,20}})));

  //
  // Definition of boundaries
  //

protected
  Modelica.Blocks.Sources.RealExpression indicator_T_ads1(y=T_input_ads1)
    "Input for inlet temperature of adsorber 1"
    annotation (Placement(transformation(extent={{-100,0},{-80,-20}})));
  Modelica.Blocks.Sources.RealExpression indicator_T_ads2(y=T_input_ads2)
    "Input for inlet temperature of adsorber 2"
    annotation (Placement(transformation(extent={{100,0},{80,-20}})));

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

  TIL.LiquidComponents.Boundaries.Boundary liquidBoundaryInlet_ads1(
    boundaryType="V_flow",
    V_flowFixed(displayUnit="l/min") = -V_flow_ads,
    use_temperatureInput=true,
    liquidType=sim.liquidType2,
    TFixed=283.15) "Fluid properties at inlet port of adsorber 1"
    annotation (Placement(transformation(extent={{-64,-20},{-56,0}})));
  TIL.LiquidComponents.Boundaries.Boundary liquidBoundaryOutlet_ads1(
      boundaryType="p",
    liquidType=sim.liquidType2,
    pFixed=1000000)
    "Fluid properties at outlet port of adsorber 1"
    annotation (Placement(transformation(extent={{-64,20},{-56,0}})));

  TIL.LiquidComponents.Boundaries.Boundary liquidBoundaryInlet_ads2(
    boundaryType="V_flow",
    V_flowFixed(displayUnit="l/min") = -V_flow_ads,
    use_temperatureInput=true,
    liquidType=sim.liquidType2,
    TFixed=283.15) "Fluid properties at inlet port of adsorber 2"
    annotation (Placement(transformation(extent={{64,-20},{56,0}})));
 TIL.LiquidComponents.Boundaries.Boundary liquidBoundaryOutlet_ads2(
      boundaryType="p",
    liquidType=sim.liquidType2,
    pFixed=1000000)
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
    "Provided energy to adsorber 1 for isosteric heating and desorption";
  Modelica.SIunits.Energy Q_A2_input(start=0)
    "Provided energy to adsorber 2 for isosteric heating and desorption";

  Real Q_E_SCP_sor(unit="J/kg", start=0)
    "Integrated heat flow of evaporator for SCP_sor";
  Real Q_E_SCP_sor_ads(unit="J/kg", start=0)
    "Integrated heat flow of evaporator for SCP_sor_ads";
  Real Q_E_SCP_sor_ads_evp_cond(unit="J/kg", start=0)
    "Integrated heat flow of evaporator for SCP_sor_ads_evp_cond";

  Real COP(unit="J/J", start=0) = Q_E /
    (Q_A1_input+Q_A2_input+Modelica.Constants.small)
    "Coefficient of performance";
  Real SCP_sor(unit="W/kg", start=0) = Q_E /
    ((Modelica.Constants.small + time) * (m_sorbent))
    "Specific cooling power";
  Real SCP_sor_ads(unit="W/kg", start=0) = Q_E /
    ((Modelica.Constants.small + time) * (m_sorbent +
    sum(twoBedAdsorptionChiller.adsorberBed1.heatExchanger.wallCell.mass) +
    sum(twoBedAdsorptionChiller.adsorberBed2.heatExchanger.wallCell.mass)))
    "Specific cooling power";
  Real SCP_sor_ads_evp_cond(unit="W/kg", start=0) = Q_E /
    ((Modelica.Constants.small + time) * (m_sorbent +
    sum(twoBedAdsorptionChiller.adsorberBed1.heatExchanger.wallCell.mass) +
    sum(twoBedAdsorptionChiller.adsorberBed2.heatExchanger.wallCell.mass) +
    sum(twoBedAdsorptionChiller.evaporator.tube.wallCell.mass) +
    sum(twoBedAdsorptionChiller.condenser.tube.wallCell.mass)))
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
  // Definition of outputs
  //
  output Modelica.SIunits.HeatFlowRate Q_flow_E=
    twoBedAdsorptionChiller.evaporator.tube.portA.m_flow *
    (twoBedAdsorptionChiller.evaporator.tube.liquidA.h-
     twoBedAdsorptionChiller.evaporator.tube.liquidB.h)
    "Evaporator heat flow rate: Positive value = From liquid into wall"
    annotation(Dialog(tab="General",group="Outputs",enable=false));

  output Modelica.SIunits.HeatFlowRate Q_flow_A1=
    twoBedAdsorptionChiller.adsorberBed1.heatExchanger.portA.m_flow *
    (twoBedAdsorptionChiller.adsorberBed1.heatExchanger.liquidA.h-
     twoBedAdsorptionChiller.adsorberBed1.heatExchanger.liquidB.h)
    "Heat flow rate of adsorber 1: Positive value = From liquid into wall"
    annotation(Dialog(tab="General",group="Outputs",enable=false));
  output Modelica.SIunits.HeatFlowRate Q_flow_A2=
    twoBedAdsorptionChiller.adsorberBed2.heatExchanger.portA.m_flow *
    (twoBedAdsorptionChiller.adsorberBed2.heatExchanger.liquidA.h-
     twoBedAdsorptionChiller.adsorberBed2.heatExchanger.liquidB.h)
    "Heat flow rate of adsorber 2: Positive value = From liquid into wall"
    annotation(Dialog(tab="General",group="Outputs",enable=false));

  output Modelica.SIunits.HeatFlowRate Q_flow_C=
    twoBedAdsorptionChiller.condenser.tube.portA.m_flow *
    (twoBedAdsorptionChiller.condenser.tube.liquidB.h-
     twoBedAdsorptionChiller.condenser.tube.liquidA.h)
    "Condenser heat flow rate: Positive value = From wall into liquid"
    annotation(Dialog(tab="General",group="Outputs",enable=false));

  output Modelica.SIunits.HeatFlowRate Q_flow_A1_input=if
    noEvent(twoBedAdsorptionChiller.adsorberBed1.heatExchanger.liquidB.h<
            twoBedAdsorptionChiller.adsorberBed1.heatExchanger.liquidA.h) then
    Q_flow_A1 else 0
    "Heat flow rate of adsorber 1: Positive value = From liquid into wall"
    annotation(Dialog(tab="General",group="Outputs",enable=false));
  output Modelica.SIunits.HeatFlowRate Q_flow_A2_input=if
    noEvent(twoBedAdsorptionChiller.adsorberBed2.heatExchanger.liquidB.h<
            twoBedAdsorptionChiller.adsorberBed2.heatExchanger.liquidA.h) then
    Q_flow_A2 else 0
    "Heat flow rate of adsorber 2: Positive value = From liquid into wall"
    annotation(Dialog(tab="General",group="Outputs",enable=false));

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

  der(Q_E_SCP_sor) = Q_flow_E/m_sorbent;
  der(Q_E_SCP_sor_ads) = Q_flow_E/(m_sorbent + sum(
    twoBedAdsorptionChiller.adsorberBed1.heatExchanger.wallCell.mass) + sum(
    twoBedAdsorptionChiller.adsorberBed2.heatExchanger.wallCell.mass));
  der(Q_E_SCP_sor_ads_evp_cond) = Q_flow_E/(m_sorbent + sum(
    twoBedAdsorptionChiller.adsorberBed1.heatExchanger.wallCell.mass) + sum(
    twoBedAdsorptionChiller.adsorberBed2.heatExchanger.wallCell.mass) + sum(
    twoBedAdsorptionChiller.evaporator.tube.wallCell.mass) + sum(
    twoBedAdsorptionChiller.condenser.tube.wallCell.mass));

  //
  // Connections
  //
  connect(liquidBoundaryInlet_evap.port, twoBedAdsorptionChiller.portA_evap)
    annotation (Line(
      points={{-40,-20},{-30,-20},{-30,-14},{-17.6,-14}},
      color={0,170,238},
      thickness=0.5));
  connect(twoBedAdsorptionChiller.portB_evap, liquidBoundaryOutlet_evap.port)
    annotation (Line(
      points={{17.6,-14},{30,-14},{30,-20},{40,-20}},
      color={0,170,238},
      thickness=0.5));
  connect(liquidBoundaryInlet_cond.port, twoBedAdsorptionChiller.portA_cond)
    annotation (Line(
      points={{-40,20},{-30,20},{-30,14},{-17.6,14}},
      color={0,170,238},
      thickness=0.5));
  connect(twoBedAdsorptionChiller.portB_cond, liquidBoundaryOutlet_cond.port)
    annotation (Line(
      points={{17.6,14},{30,14},{30,20},{40,20}},
      color={0,170,238},
      thickness=0.5));
  connect(liquidBoundaryInlet_ads1.port, twoBedAdsorptionChiller.portA_bed1)
    annotation (Line(
      points={{-60,-10},{-40,-10},{-40,-2},{-18,-2}},
      color={0,170,238},
      thickness=0.5));
  connect(twoBedAdsorptionChiller.portB_bed1, liquidBoundaryOutlet_ads1.port)
    annotation (Line(
      points={{-18,2},{-40,2},{-40,10},{-60,10}},
      color={0,170,238},
      thickness=0.5));
  connect(liquidBoundaryInlet_ads2.port, twoBedAdsorptionChiller.portA_bed2)
    annotation (Line(
      points={{60,-10},{40,-10},{40,-2},{18,-2}},
      color={0,170,238},
      thickness=0.5));
  connect(twoBedAdsorptionChiller.portB_bed2, liquidBoundaryOutlet_ads2.port)
    annotation (Line(
      points={{18,2},{40,2},{40,10},{60,10}},
      color={0,170,238},
      thickness=0.5));

  connect(indicator_T_ads1.y, liquidBoundaryInlet_ads1.T_in) annotation (Line(
        points={{-79,-10},{-70,-10},{-70,-12},{-64,-12}}, color={0,0,127}));
  connect(indicator_T_ads2.y, liquidBoundaryInlet_ads2.T_in) annotation (Line(
        points={{79,-10},{70,-10},{70,-12},{64,-12}}, color={0,0,127}));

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
end TwoBedChiller_SG_WaterEtOH_MUSCOD;
