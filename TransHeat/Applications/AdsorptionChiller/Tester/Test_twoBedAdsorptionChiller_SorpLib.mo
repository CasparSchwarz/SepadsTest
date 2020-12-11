within TransHeat.Applications.AdsorptionChiller.Tester;
model Test_twoBedAdsorptionChiller_SorpLib
  "Test and compare two-bed adsorption chiller modell with SorpLib model"
  extends Modelica.Icons.Example;

  //
  // Definition of system information manager
  //
  inner TIL.SystemInformationManager sim(redeclare
    TILMedia.LiquidTypes.TILMedia_Water liquidType1, redeclare
      TILMedia.VLEFluidTypes.TILMedia_Water vleFluidType1,
    redeclare TILMedia.LiquidTypes.TILMedia_Water liquidType2,
    redeclare TILMedia.LiquidTypes.TILMedia_Water liquidType3)
    "System Information Manager"
    annotation (Placement(transformation(extent={{80,80},{100,100}})));

  //
  // Definition of models
  //
  TwoBedAdsorptionChiller twoBedAdsorptionChiller(
    redeclare model WallMaterial_adsorber =
        TILMedia.SolidTypes.TILMedia_Aluminum,
    redeclare model WallMaterial_evap = TILMedia.SolidTypes.TILMedia_Copper,
    redeclare model WallMaterial_cond = TILMedia.SolidTypes.TILMedia_Copper,
    redeclare model HeatTransferModel_NS_evap =
        Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Wall.ConstantR
        (constantR=3.31745e-5),
    xInitial=0.1,
    volumeVLE_evap(displayUnit="l") = 0.003,
    redeclare model VLESideHeatTransferModel_evap =
        Components.HeatTransfers.HeatTransferPhenomena.ConstantAlphaA (
          constantAlphaA=3000),
    redeclare model HeatTransferModel_WE_evap =
        Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Wall.ConstantR
        (constantR=1e12),
    redeclare model TubeSideHeatTransferModel_evap =
        Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Liquid.SiederTate,

    evpGeometry(
      length=3,
      d_inner=0.01467,
      d_outer=0.017675),
    volumeVLE_cond(displayUnit="l") = 0.002,
    areaVLE_cond=4.5*0.01,
    redeclare model VLESideHeatTransferModel_cond =
        Components.HeatTransfers.HeatTransferPhenomena.ConstantAlphaA (
          constantAlphaA=3000),
    redeclare model HeatTransferModel_NS_cond =
        Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Wall.ConstantR
        (constantR=2.64835e-05),
    redeclare model HeatTransferModel_WE_cond =
        Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Wall.ConstantR
        (constantR=1e12),
    redeclare model TubeSideHeatTransferModel_cond =
        Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Liquid.Schmidt,

    areaVLE_evap=3*0.017675,
    nCells_wall_adsorber=10,
    nCells_liquid_adsorber=10,
    m_sorbent=2,
    redeclare model WorkingPairHeatTransfer_adsorber =
        Components.HeatTransfers.HeatTransferPhenomena.ConstantAlphaA (
          constantAlphaA=150),
    redeclare model WallHeatTransferModel_NS_adsorber =
        Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Wall.LambdaCircular_GeometryBased,

    redeclare model WallHeatTransferModel_WE_adsorber =
        Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Wall.ConstantR
        (constantR=1e12),
    adsorberGeometry(
      d_inner_hx=0.01288,
      d_outer_hx=0.02086,
      length_hx=7.355),
    redeclare model MassTransfer_portA_adsorber =
        Components.MassTransfers.MassTransferPhenomena.dx_Glueckauf (
        m_sorbent=2,
        r_sorbent=0.00045,
        D=1.8e-10),
    redeclare model MassTransfer_portB_adsorber =
        Components.MassTransfers.MassTransferPhenomena.dx_Glueckauf (
        m_sorbent=2,
        r_sorbent=0.00045,
        D=1.8e-10),
    condGeometry(
      d_outer=0.01,
      length=4.5,
      d_inner=0.008),
    dInitial_VLE_evap=175,
    redeclare model WorkingPair =
        Media.WorkingPair.WillBeRemovedSoon.H2O_Silicagel123_Schawe,
    dInitial_VLE_cond=351,
    adsorberBed1(calculate_equilibriumPropertiesInternally=true),
    TInitial_VLE_evap=283.15,
    TInitial_VLE_cond=303.15,
    adsorberBed2(calculate_equilibriumPropertiesInternally=true))
    "Model of a two-bed adsorption chiller"
    annotation (Placement(transformation(extent={{-20,20},{20,60}})));

  Internal.twoBedChiller_SorpLib twoBedChiller_SorpLib "SorpLib model"
    annotation (Placement(transformation(extent={{-20,-60},{20,-20}})));

  //
  // Definition of boundaries
  //
protected
  Modelica.Blocks.Sources.Pulse inletTemperatureAdsorber1(
    amplitude=60,
    offset=303.15,
    period=1000) "Inlet temperature of adsorber 1"
    annotation (Placement(transformation(extent={{-84,24},{-74,34}})));
  Modelica.Blocks.Sources.Pulse inletTemperatureAdsorber2(
    period=1000,
    amplitude=-60,
    offset=363.15) "Inlet temperature of adsorber 2"
    annotation (Placement(transformation(extent={{84,22},{74,32}})));

  TIL.LiquidComponents.Boundaries.Boundary liquidBoundaryOutlet_evap(
      boundaryType="p") "Fluid properties at outlet port of evaporator"
    annotation (Placement(transformation(extent={{36,10},{44,30}})));
  TIL.LiquidComponents.Boundaries.Boundary liquidBoundaryInlet_evap(
    boundaryType="V_flow",
    V_flowFixed(displayUnit="l/min") = -0.00016666666666667,
    TFixed=283.15) "Fluid properties at inlet port of evaporator"
    annotation (Placement(transformation(extent={{-44,10},{-36,30}})));

  TIL.LiquidComponents.Boundaries.Boundary liquidBoundaryInlet_cond(
    boundaryType="V_flow",
    V_flowFixed(displayUnit="l/min") = -0.00016666666666667,
    liquidType=sim.liquidType3,
    TFixed=303.15) "Fluid properties at inlet port of condenser"
    annotation (Placement(transformation(extent={{-44,70},{-36,50}})));
  TIL.LiquidComponents.Boundaries.Boundary liquidBoundaryOutlet_cond(
      boundaryType="p", liquidType=sim.liquidType3)
                        "Fluid properties at outlet port of condenser"
    annotation (Placement(transformation(extent={{36,70},{44,50}})));

  TIL.LiquidComponents.Boundaries.Boundary liquidBoundaryInlet_ads1(
    boundaryType="V_flow",
    V_flowFixed(displayUnit="l/min") = -0.00016666666666667,
    use_temperatureInput=true,
    liquidType=sim.liquidType2,
    TFixed=283.15) "Fluid properties at inlet port of adsorber 1"
    annotation (Placement(transformation(extent={{-64,20},{-56,40}})));
  TIL.LiquidComponents.Boundaries.Boundary liquidBoundaryOutlet_ads1(
      boundaryType="p",
    liquidType=sim.liquidType2,
    pFixed=1000000)
    "Fluid properties at outlet port of adsorber 1"
    annotation (Placement(transformation(extent={{-64,60},{-56,40}})));

  TIL.LiquidComponents.Boundaries.Boundary liquidBoundaryInlet_ads2(
    boundaryType="V_flow",
    V_flowFixed(displayUnit="l/min") = -0.00016666666666667,
    use_temperatureInput=true,
    liquidType=sim.liquidType2,
    TFixed=283.15) "Fluid properties at inlet port of adsorber 2"
    annotation (Placement(transformation(extent={{64,20},{56,40}})));
 TIL.LiquidComponents.Boundaries.Boundary liquidBoundaryOutlet_ads2(
      boundaryType="p",
    liquidType=sim.liquidType2,
    pFixed=1000000)
    "Fluid properties at outlet port of adsorber 2"
    annotation (Placement(transformation(extent={{64,60},{56,40}})));

  //
  // Definition of variables
  //
public
  Modelica.SIunits.Pressure dp_ads1=
    twoBedAdsorptionChiller.adsorberBed1.workingPairCell[1].p -
    twoBedChiller_SorpLib.adsorber1.summary.p_ad
    "Pressure difference of adsorbate in adsorber 1";
  Modelica.SIunits.Pressure dp_ads2=
    twoBedAdsorptionChiller.adsorberBed2.workingPairCell[1].p -
    twoBedChiller_SorpLib.adsorber2.summary.p_ad
    "Pressure difference of adsorbate in adsorber 2";

  Modelica.SIunits.TemperatureDifference dT_ads1=
    twoBedAdsorptionChiller.adsorberBed1.workingPairCell[1].T -
    twoBedChiller_SorpLib.adsorber1.summary.T_ad
    "Temperature difference of adsorbate in adsorber 1";
  Modelica.SIunits.TemperatureDifference dT_ads2=
    twoBedAdsorptionChiller.adsorberBed2.workingPairCell[1].T -
    twoBedChiller_SorpLib.adsorber2.summary.T_ad
    "Temperature difference of adsorbate in adsorber 2";

  Real dx_ads1=
    twoBedAdsorptionChiller.adsorberBed1.workingPairCell[1].x -
    twoBedChiller_SorpLib.adsorber1.summary.x_ad
    "Loading difference of adsorbate in adsorber 1";
  Real dx_ads2=
    twoBedAdsorptionChiller.adsorberBed2.workingPairCell[1].x -
    twoBedChiller_SorpLib.adsorber2.summary.x_ad
    "Loading difference of adsorbate in adsorber 2";

  Modelica.SIunits.HeatFlowRate dQ_flow_evap=
    twoBedAdsorptionChiller.evaporator.heatTransfer_TubeVLE.heatPortA[1].Q_flow -
    twoBedChiller_SorpLib.evaporator.heatTransfer_tube_VLE.heatPortA.Q_flow
    "Heat flow rate difference in evaporator";
  Modelica.SIunits.HeatFlowRate dQ_flow_cond=
    twoBedAdsorptionChiller.condenser.heatTransfer_TubeVLE.heatPortA[1].Q_flow -
    twoBedChiller_SorpLib.condenser.heatTransfer_tube_VLE.heatPortA.Q_flow
    "Heat flow rate difference in condenser";

  Modelica.SIunits.HeatFlowRate dQ_flow_ads1=
    twoBedAdsorptionChiller.adsorberBed1.heatTransfer.heatPortA[1].Q_flow -
    twoBedChiller_SorpLib.adsorber1.heatTransfer_1_n_HX.heatPortA.Q_flow
    "Heat flow rate difference in adsorber 1";
  Modelica.SIunits.HeatFlowRate dQ_flow_ads2=
    twoBedAdsorptionChiller.adsorberBed2.heatTransfer.heatPortA[1].Q_flow -
    twoBedChiller_SorpLib.adsorber2.heatTransfer_1_n_HX.heatPortA.Q_flow
    "Heat flow rate difference in adsorber 2";

equation
  //
  // Connections
  //
  connect(liquidBoundaryInlet_evap.port, twoBedAdsorptionChiller.portA_evap)
    annotation (Line(
      points={{-40,20},{-30,20},{-30,26},{-17.6,26}},
      color={0,170,238},
      thickness=0.5));
  connect(twoBedAdsorptionChiller.portB_evap, liquidBoundaryOutlet_evap.port)
    annotation (Line(
      points={{17.6,26},{30,26},{30,20},{40,20}},
      color={0,170,238},
      thickness=0.5));
  connect(liquidBoundaryInlet_cond.port, twoBedAdsorptionChiller.portA_cond)
    annotation (Line(
      points={{-40,60},{-30,60},{-30,54},{-17.6,54}},
      color={0,170,238},
      thickness=0.5));
  connect(twoBedAdsorptionChiller.portB_cond, liquidBoundaryOutlet_cond.port)
    annotation (Line(
      points={{17.6,54},{32,54},{32,60},{40,60}},
      color={0,170,238},
      thickness=0.5));
  connect(inletTemperatureAdsorber1.y, liquidBoundaryInlet_ads1.T_in)
    annotation (Line(points={{-73.5,29},{-69.75,29},{-69.75,28},{-64,28}},
        color={0,0,127}));
  connect(liquidBoundaryInlet_ads1.port, twoBedAdsorptionChiller.portA_bed1)
    annotation (Line(
      points={{-60,30},{-40,30},{-40,38},{-18,38}},
      color={0,170,238},
      thickness=0.5));
  connect(twoBedAdsorptionChiller.portB_bed1, liquidBoundaryOutlet_ads1.port)
    annotation (Line(
      points={{-18,42},{-40,42},{-40,50},{-60,50}},
      color={0,170,238},
      thickness=0.5));
  connect(inletTemperatureAdsorber2.y, liquidBoundaryInlet_ads2.T_in)
    annotation (Line(points={{73.5,27},{68.75,27},{68.75,28},{64,28}},
        color={0,0,127}));
  connect(liquidBoundaryInlet_ads2.port, twoBedAdsorptionChiller.portA_bed2)
    annotation (Line(
      points={{60,30},{40,30},{40,38},{18,38}},
      color={0,170,238},
      thickness=0.5));
  connect(twoBedAdsorptionChiller.portB_bed2, liquidBoundaryOutlet_ads2.port)
    annotation (Line(
      points={{18,42},{40,42},{40,50},{60,50}},
      color={0,170,238},
      thickness=0.5));

  //
  // Annotations
  //
  annotation (experiment(StopTime=10000), Diagram(graphics={Text(
          extent={{-20,-60},{20,-80}},
          lineColor={0,0,0},
          textString="SorpLib model")}));
end Test_twoBedAdsorptionChiller_SorpLib;
