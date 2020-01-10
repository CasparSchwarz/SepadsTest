within TransHeat.Components.OpenAdsorbers.Tester;
model Test_OpenAdsorber2_SorpLib "Model to test open adsorber"
  extends Modelica.Icons.Example;

  //
  // Definition of system information manager
  //
  inner TIL.SystemInformationManager sim(
    redeclare TILMedia.VLEFluidTypes.TILMedia_Water vleFluidType1,
    redeclare TILMedia.GasTypes.TILMedia_MoistAir gasType1)
    "System Information Manager"
    annotation (Placement(transformation(extent={{80,80},{100,100}})));

  //
  // Definition of models
  //
  OpenAdsorber openAdsorber(
    final nCells=10,
    final enableHeatPort=true,
    redeclare final model WorkingPair =
        Media.WorkingPair.SingleComponent.H2O_AQSOAZ02_Goldsworthy,
    redeclare final model HeatTransferModel_GasWall =
        TransportPhenomena.HeatTransfer.PackedGasWall_Kast1988,
    final balancingWallElement=
      Internals.Types.BalancingWallElement.NoResistances,
    redeclare final model HeatTransferModel_BedGas =
        TransportPhenomena.HeatTransfer.PackedBedGas_Kast1988,
    redeclare final model MassTransfer_dp =
        TransportPhenomena.MassTransfer.PackedBedGas_Kast1988,
    final m_sorbent=openAdsorber.adsorberGeometry.mass_sorbent,
    final xInitial_adsorbate=0.3,
    fixed_initialPressure_firstCell_gas=false,
    redeclare final model PressureDropModel_Gas =
        TransportPhenomena.PressureDrop.PackedBed_Kast1988,
    final m_flow_hydraulic_position="Gas port B",
    final pInitial_gas=100000,
    final TInitial_gas=293.15,
    final TInitial_wall=293.15,
    final TInitial_adsorbate=293.15)
    "Model of open adsorber"
    annotation (Placement(transformation(extent={{-10,20},{10,40}})));

  SorpLib.Components.OpenAdsorber.OpenAdsorber openAdsorber_SorpLib(
    final nCells=10,
    redeclare final model AdsorbentAdsorbate =
        SorpLib.Media.AdsorbentAdsorbate.AQSOAZ02WaterGoldsworthy,
    redeclare final model WallMaterial = TILMedia.SolidTypes.TILMedia_Aluminum,
    redeclare final model HeatTransfer_gasWall =
        SorpLib.Components.OpenAdsorber.HeatAndMassTransfer.TransportPhenomena.HeatTransfer.PackedBedWall_Kast1988,
    redeclare final model HeatTransfer_gasAdsorbent =
        SorpLib.Components.OpenAdsorber.HeatAndMassTransfer.TransportPhenomena.HeatTransfer.PackedBedGas_Kast1988,
    redeclare final model MassTransfer_diffusion_dp =
        SorpLib.Components.OpenAdsorber.HeatAndMassTransfer.TransportPhenomena.MassTransfer.PackedBedGas_Kast1988,
    final m_flowStart=1e-4,
    final abortion=SorpLib.Internals.Types.Abortion.Off,
    final includeSummaryArrays=false,
    final includeDefaultSummary=false,
    redeclare final SorpLib.Components.OpenAdsorber.Geometry.CylindricAdsorber
      adsorberGeometry(innerDiameter=0.25, outerDiameter=0.26),
    final xInitial=0.3,
    redeclare final model PressureDropModel =
        SorpLib.Components.OpenAdsorber.PressureDropCorrelations.PackedBed_Kast1988,
    fixedInitialPressure_firstCell=false,
    final HydraulicMassFlowPosition="gas port B",
    final TInitialGas=293.15,
    final pInitial=100000,
    final TInitialAdsorbent=293.15,
    final TInitialWall=293.15)
    "Model of open adsorber from SorpLib library"
    annotation (Placement(transformation(extent={{-10,-80},{10,-60}})));

  //
  // Definition of boundaries
  //
protected
  HeatTransfers.HeatTransfer heatTransfer(
    n_B=10,
    redeclare model HeatTransfer =
        HeatTransfers.HeatTransferPhenomena.ConstantAlphaA (constantAlphaA=25))
    "Heat transfer model between wall and ambient"
    annotation (Placement(transformation(
        extent={{-10,-4},{10,4}},
        rotation=270,
        origin={0,60})));
  SorpLib.Components.HeatTransfer.HeatTransfer heatTransfer1(
    n=10,
    redeclare model HeatTransfer =
      SorpLib.Components.HeatTransfer.HeatTransferPhenomena.ConstantAlphaA (
        constantAlphaA=25))
    "Heat transfer model between wall and ambient"
    annotation (Placement(transformation(
        extent={{-8,-4},{8,4}},
        rotation=270,
        origin={0,-40})));

  TIL.GasComponents.Boundaries.Boundary boundary_inlet1(
    use_massFlowRateInput=false,
    streamVariablesInputType="T",
    m_flowFixed=-2,
    TFixed=353.15,
    boundaryType="p",
    pFixed=150000)  "Boundary at inlet of open adsorber"
    annotation (Placement(transformation(extent={{-34,20},{-26,40}})));
  TIL.GasComponents.Boundaries.Boundary boundary_outlet1(
    streamVariablesInputType="T",
    boundaryType="p",
    use_massFlowRateInput=false,
    TFixed=373.15,
    pFixed=100000) "Boundary at outlet of open adsorber"
    annotation (Placement(transformation(extent={{34,20},{26,40}})));

  TIL.GasComponents.Boundaries.Boundary boundary_inlet2(
    use_massFlowRateInput=false,
    streamVariablesInputType="T",
    m_flowFixed=-2,
    TFixed=353.15,
    boundaryType="p",
    pFixed=150000)  "Boundary at inlet of open adsorber"
    annotation (Placement(transformation(extent={{-34,-80},{-26,-60}})));
  TIL.GasComponents.Boundaries.Boundary boundary_outlet2(
    streamVariablesInputType="T",
    boundaryType="p",
    use_massFlowRateInput=false,
    TFixed=373.15,
    pFixed=100000) "Boundary at outlet of open adsorber"
    annotation (Placement(transformation(extent={{34,-80},{26,-60}})));

  TIL.OtherComponents.Thermal.HeatBoundary heatBoundary1(
    Q_flowFixed=-1500,
    boundaryType="T",
    TFixed=318.15)
    "Heat boundary for working pair cell"
    annotation(Placement(transformation(extent={{-4,-6},{4,6}},rotation=90,origin={0,80})));
  TIL.OtherComponents.Thermal.HeatBoundary heatBoundary2(
    Q_flowFixed=-1500,
    boundaryType="T",
    TFixed=318.15)
    "Heat boundary for working pair cell"
    annotation(Placement(transformation(extent={{-4,-6},{4,6}},rotation=90,origin={0,-20})));

  //
  // Definition of variables
  //
public
  Modelica.SIunits.Mass diff_m_sorbent=
    openAdsorber.adsorberGeometry.mass_sorbent - openAdsorber_SorpLib.adsorberGeometry.massAdsorbent
    "Sorbent mass difference";
  Modelica.SIunits.Volume diff_V_Bed=
    openAdsorber.adsorberGeometry.bedVolume_adsorber - openAdsorber_SorpLib.adsorberGeometry.bedVolume
    "Bed volume difference";
  Modelica.SIunits.Volume diff_V_Wall=
    openAdsorber.adsorberGeometry.wallVolume_adsorber - openAdsorber_SorpLib.adsorberGeometry.wallVolume
    "Wall volume difference";

  Modelica.SIunits.MassFlowRate diff_mFlow_portA=
    openAdsorber.gasPortA.m_flow - openAdsorber_SorpLib.gasPortA.m_flow
    "Mass flow rate difference at port A";
  Modelica.SIunits.MassFlowRate diff_mFlow_portB=
    openAdsorber.gasPortB.m_flow - openAdsorber_SorpLib.gasPortB.m_flow
    "Mass flow rate difference at port B";

  Modelica.SIunits.TemperatureDifference diff_T_portB=
    openAdsorber.gasB.T - openAdsorber_SorpLib.gasB.T
    "Temperature difference at port B";
  Modelica.SIunits.SpecificEnthalpy diff_h_portB=
    openAdsorber.gasB.h - openAdsorber_SorpLib.gasB.h
    "Specific enthalpy difference at port B";
  Real diff_phi_portB(unit="1")=
    openAdsorber.gasB.phi - openAdsorber_SorpLib.gasB.phi
    "Relative humidity difference at port B";

  Modelica.SIunits.Pressure diff_p_wp1=
    openAdsorber.workingPairCell[1].p - openAdsorber_SorpLib.adsorbent[1].p
    "Pressure difference at working pair cell 1";
  Modelica.SIunits.Pressure diff_p_wp10=
    openAdsorber.workingPairCell[10].p - openAdsorber_SorpLib.adsorbent[10].p
    "Pressure difference at working pair cell 10";
  Modelica.SIunits.TemperatureDifference diff_T_wp1=
    openAdsorber.workingPairCell[1].T - openAdsorber_SorpLib.adsorbent[1].T
    "Temperature difference at working pair cell 1";
  Modelica.SIunits.TemperatureDifference diff_T_wp10=
    openAdsorber.workingPairCell[10].T - openAdsorber_SorpLib.adsorbent[10].T
    "Temperature difference at working pair cell 10";
  Modelica.SIunits.TemperatureDifference diff_x_wp1=
    openAdsorber.workingPairCell[1].x - openAdsorber_SorpLib.adsorbent[1].x
    "Loading difference at working pair cell 1";
  Modelica.SIunits.TemperatureDifference diff_x_wp10=
    openAdsorber.workingPairCell[10].x - openAdsorber_SorpLib.adsorbent[10].x
    "Loading difference at working pair cell 10";

  Modelica.SIunits.ThermalConductance diff_alphaA_wallGas_wp1=
    openAdsorber.gasCell[1].heatTransfer_B.alphaA - openAdsorber_SorpLib.heatTransfer_gasWall[1].heatTransfer.alphaA
    "Heat transfer difference between wall and gas at cell 1";
  Modelica.SIunits.ThermalConductance diff_alphaA_wallGas_wp10=
    openAdsorber.gasCell[10].heatTransfer_B.alphaA - openAdsorber_SorpLib.heatTransfer_gasWall[10].heatTransfer.alphaA
    "Heat transfer difference between wall and gas at cell 10";
  Modelica.SIunits.ThermalConductance diff_alphaA_bedGas_wp1=
    openAdsorber.gasCell[1].heatTransfer_A.alphaA - openAdsorber_SorpLib.heatTransfer_gasAdsorbent[1].heatTransfer.alphaA
    "Heat transfer difference between bed and gas at cell 1";
  Modelica.SIunits.ThermalConductance diff_alphaA_bedGas_wp10=
    openAdsorber.gasCell[10].heatTransfer_A.alphaA - openAdsorber_SorpLib.heatTransfer_gasAdsorbent[10].heatTransfer.alphaA
    "Heat transfer difference between bed and gas at cell 10";

  Modelica.SIunits.Pressure diff_deltaP_cell1=
    openAdsorber.gasCell[1].pressureDrop.pressureDrop - openAdsorber_SorpLib.gas[1].pressureDropModel.pressureDrop
    "Differential pressure difference at cell 1";
  Modelica.SIunits.Pressure diff_deltaP_cell10=
    openAdsorber.gasCell[10].pressureDrop.pressureDrop - openAdsorber_SorpLib.gas[10].pressureDropModel.pressureDrop
    "Differential pressure difference at cell 10";
  Real diff_beta_cell1=
    openAdsorber.massTransferDiffusion[1].massTransfer.beta - openAdsorber_SorpLib.massTransferDiffusion[1].massTransfer_diffusion_dp.beta
    "Mass transport coefficient difference at cell 1";
  Real diff_beta_cell10=
    openAdsorber.massTransferDiffusion[10].massTransfer.beta - openAdsorber_SorpLib.massTransferDiffusion[10].massTransfer_diffusion_dp.beta
    "Mass transport coefficient difference at cell 10";
  Modelica.SIunits.MassFlowRate diff_mFlow_cell1=
    openAdsorber.massTransferDiffusion[1].vlePortA.m_flow - openAdsorber_SorpLib.massTransferDiffusion[1].vlePortA.m_flow
    "Mass flow rate difference between gas and sorbent at cell 1";
  Modelica.SIunits.MassFlowRate diff_mFlow_cell10=
    openAdsorber.massTransferDiffusion[10].vlePortA.m_flow - openAdsorber_SorpLib.massTransferDiffusion[10].vlePortA.m_flow
    "Mass flow rate difference between gas and sorbent at cell 1";

equation
  //
  // Connections
  //
  connect(boundary_inlet1.port, openAdsorber.gasPortA) annotation (Line(
      points={{-30,30},{-8,30}},
      color={255,153,0},
      thickness=0.5));
  connect(openAdsorber.gasPortB, boundary_outlet1.port) annotation (Line(
      points={{8,30},{30,30}},
      color={255,153,0},
      thickness=0.5));
  connect(boundary_inlet2.port, openAdsorber_SorpLib.gasPortA) annotation (Line(
      points={{-30,-70},{-9.83333,-70}},
      color={255,153,0},
      thickness=0.5));
  connect(openAdsorber_SorpLib.gasPortB, boundary_outlet2.port) annotation (
      Line(
      points={{10.1667,-70},{30,-70}},
      color={255,153,0},
      thickness=0.5));
  connect(heatBoundary1.heatPort, heatTransfer.heatPortA[1]) annotation (Line(
      points={{0,80},{0,70}},
      color={204,0,0},
      thickness=0.5));
  connect(heatTransfer.heatPortB, openAdsorber.heatPort) annotation (Line(
      points={{0,50},{0,40}},
      color={204,0,0},
      thickness=0.5));
  connect(heatBoundary2.heatPort, heatTransfer1.heatPortA) annotation (Line(
      points={{0,-20},{0,-32}},
      color={204,0,0},
      thickness=0.5));
  connect(heatTransfer1.heatPortB, openAdsorber_SorpLib.heatPort) annotation (
      Line(
      points={{0,-48},{0,-60}},
      color={204,0,0},
      thickness=0.5));

  //
  // Annotations
  //
  annotation (experiment(StopTime=100));
end Test_OpenAdsorber2_SorpLib;
