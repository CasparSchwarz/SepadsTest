within TransHeat.Components.OpenAdsorbers.Tester;
model Test_MultiOpenAdsorber_Gas3
  "Model to test multi open adsorber using gas media models"
  extends Modelica.Icons.Example;

  //
  // Definition of system information manager
  //
  inner TIL.SystemInformationManager sim(
    redeclare Media.TILMediaDefinitions.Gases.TILMedia_CO2_N2 gasType1,
    redeclare Media.TILMediaDefinitions.Gases.TILMedia_CO2 gasType2,
    redeclare Media.TILMediaDefinitions.Gases.TILMedia_N2 gasType3)
    "System Information Manager"
    annotation (Placement(transformation(extent={{80,80},{100,100}})));

  //
  // Definition of models
  //
  MultiOpenAdsorber_Gas
               openAdsorber(
    final nCells=10,
    final enableHeatPort=true,
    redeclare final model HeatTransferModel_GasWall =
        TransportPhenomena.HeatTransfer.PackedGasWall_Kast1988,
    final balancingWallElement=
      Internals.Types.BalancingWallElement.NoResistances,
    redeclare final model HeatTransferModel_BedGas =
        TransportPhenomena.HeatTransfer.PackedBedGas_Kast1988,
    final m_sorbent=openAdsorber.adsorberGeometry.mass_sorbent,
    use_state_pT=true,
    fixed_initialPressure_firstCell_gas=false,
    redeclare final model PressureDropModel_Gas =
        TransportPhenomena.PressureDrop.PackedBed_Kast1988,
    final m_flow_hydraulic_position="Gas port B",
    redeclare model MassTransfer_dp1 =
        TransportPhenomena.MassTransfer.PackedBedGas_Kast1988,
    redeclare model MassTransfer_dp2 =
        TransportPhenomena.MassTransfer.PackedBedGas_Kast1988,
    redeclare model WorkingPair1 =
        Media.WorkingPair.SingleComponent.CO2_Zeolite13X_Dantas_Gas (
          type_isotherm=TransHeat.Internals.Types.Isotherm.Inverse),
    redeclare model WorkingPair2 =
        Media.WorkingPair.SingleComponent.N2_Zeolite13X_Dantas_Gas (
          type_isotherm=TransHeat.Internals.Types.Isotherm.Inverse),
    gasType=sim.gasType1,
    gasType1=sim.gasType2,
    gasType2=sim.gasType3,
    final pInitial_gas=100000,
    final TInitial_gas=293.15,
    final TInitial_wall=293.15,
    final TInitial_adsorbate=293.15,
    final xInitial_adsorbate={0.1,0.001})
    "Model of open adsorber"
    annotation (Placement(transformation(extent={{-10,-10},{10,10}})));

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
        origin={0,30})));

  TIL.GasComponents.Boundaries.Boundary boundary_inlet1(
    use_massFlowRateInput=false,
    streamVariablesInputType="T",
    m_flowFixed=-2,
    TFixed=353.15,
    boundaryType="p",
    pFixed=150000)  "Boundary at inlet of open adsorber"
    annotation (Placement(transformation(extent={{-34,-10},{-26,10}})));
  TIL.GasComponents.Boundaries.Boundary boundary_outlet1(
    streamVariablesInputType="T",
    boundaryType="p",
    use_massFlowRateInput=false,
    TFixed=373.15,
    pFixed=100000) "Boundary at outlet of open adsorber"
    annotation (Placement(transformation(extent={{34,-10},{26,10}})));

  TIL.OtherComponents.Thermal.HeatBoundary heatBoundary1(
    Q_flowFixed=-1500,
    boundaryType="T",
    TFixed=318.15)
    "Heat boundary for working pair cell"
    annotation(Placement(transformation(extent={{-4,-6},{4,6}},rotation=90,origin={0,50})));

equation
  //
  // Connections
  //
  connect(boundary_inlet1.port, openAdsorber.gasPortA) annotation (Line(
      points={{-30,0},{-8,0}},
      color={255,153,0},
      thickness=0.5));
  connect(openAdsorber.gasPortB, boundary_outlet1.port) annotation (Line(
      points={{8,0},{30,0}},
      color={255,153,0},
      thickness=0.5));
  connect(heatBoundary1.heatPort, heatTransfer.heatPortA[1]) annotation (Line(
      points={{0,50},{0,40}},
      color={204,0,0},
      thickness=0.5));
  connect(heatTransfer.heatPortB, openAdsorber.heatPort) annotation (Line(
      points={{0,20},{0,10}},
      color={204,0,0},
      thickness=0.5));

  //
  // Annotations
  //
  annotation (experiment(StopTime=100));
end Test_MultiOpenAdsorber_Gas3;
