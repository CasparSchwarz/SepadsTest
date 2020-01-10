within TransHeat.Components.OpenAdsorbers.Tester;
model Test_MultiOpenAdsorber_Gas1
  "Model to test multi open adsorber using gas media models"
  extends Modelica.Icons.Example;

  //
  // Check mass balances of gas volume
  //
  Modelica.SIunits.Mass m_gas_ges=sum(openAdsorber.gasCell.mass);
  Modelica.SIunits.Mass m_gas_ges2=m_K1_ges+m_K2_ges;
  Modelica.SIunits.Mass m_gas_ges_num(start=sum(openAdsorber.gasCell.mass), fixed=true);
  Modelica.SIunits.Mass m_gas_ges_num2=m_K1_ges_num+m_K2_ges_num;
  Modelica.SIunits.MassFlowRate dm_ges_dtau = m_flow_A_ges+m_flow_B_ges+m_flow_K1_ges+m_flow_K2_ges;
  Modelica.SIunits.MassFlowRate m_flow_A_ges = openAdsorber.gasPortA.m_flow;
  Modelica.SIunits.MassFlowRate m_flow_B_ges = openAdsorber.gasPortB.m_flow;
  Modelica.SIunits.MassFlowRate m_flow_K1_ges=sum(openAdsorber.gasCell.gasPort1.m_flow);
  Modelica.SIunits.MassFlowRate m_flow_K2_ges = sum(openAdsorber.gasCell.gasPort2.m_flow);

  Modelica.SIunits.Mass m_K1_ges=sum(openAdsorber.gasCell.gas.xi[1] .* openAdsorber.gasCell.mass);
  Modelica.SIunits.Mass m_K1_ges_num(start=sum(openAdsorber.gasCell.gas.xi[1] .* openAdsorber.gasCell.mass), fixed=true);
  Modelica.SIunits.MassFlowRate dm_K1_dtau = m_flow_A_K1+m_flow_B_K1+m_flow_K1_K1+m_flow_K2_K1;
  Modelica.SIunits.MassFlowRate m_flow_A_K1 = openAdsorber.gasPortA.m_flow * actualStream(openAdsorber.gasPortA.xi_outflow[1]);
  Modelica.SIunits.MassFlowRate m_flow_B_K1 = openAdsorber.gasPortB.m_flow * actualStream(openAdsorber.gasPortB.xi_outflow[1]);
  Modelica.SIunits.MassFlowRate m_flow_K1_K1=sum(openAdsorber.gasCell.gasPort1.m_flow);
  Modelica.SIunits.MassFlowRate m_flow_K2_K1 = 0*sum(openAdsorber.gasCell.gasPort2.m_flow);

  Modelica.SIunits.Mass m_K2_ges=sum((fill(1,openAdsorber.nCells)-openAdsorber.gasCell.gas.xi[1]) .* openAdsorber.gasCell.mass);
  Modelica.SIunits.Mass m_K2_ges_num(start=sum((fill(1,openAdsorber.nCells)-openAdsorber.gasCell.gas.xi[1]) .* openAdsorber.gasCell.mass), fixed=true);
  Modelica.SIunits.MassFlowRate dm_K2_dtau = m_flow_A_K2+m_flow_B_K2+m_flow_K1_K2+m_flow_K2_K2;
  Modelica.SIunits.MassFlowRate m_flow_A_K2 = openAdsorber.gasPortA.m_flow * (1-actualStream((openAdsorber.gasPortA.xi_outflow[1])));
  Modelica.SIunits.MassFlowRate m_flow_B_K2 = openAdsorber.gasPortB.m_flow * (1-actualStream((openAdsorber.gasPortB.xi_outflow[1])));
  Modelica.SIunits.MassFlowRate m_flow_K1_K2=0*sum(openAdsorber.gasCell.gasPort1.m_flow);
  Modelica.SIunits.MassFlowRate m_flow_K2_K2 = sum(openAdsorber.gasCell.gasPort2.m_flow);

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
  MultiOpenAdsorber_Gas openAdsorber(
    final enableHeatPort=true,
    redeclare final model HeatTransferModel_GasWall =
        TransportPhenomena.HeatTransfer.PackedGasWall_Kast1988,
    final balancingWallElement=
      Internals.Types.BalancingWallElement.NoResistances,
    redeclare final model HeatTransferModel_BedGas =
        TransportPhenomena.HeatTransfer.PackedBedGas_Kast1988,
    final m_sorbent=openAdsorber.adsorberGeometry.mass_sorbent,
    use_state_pT=true,
    redeclare model MassTransfer_dp1 =
        TransportPhenomena.MassTransfer.PackedBedGas_Kast1988,
    redeclare model MassTransfer_dp2 =
        TransportPhenomena.MassTransfer.PackedBedGas_Kast1988,
    redeclare model WorkingPair1 =
        Media.WorkingPair.SingleComponent.CO2_ActivatedCarbon_Dantas_Gas (
          type_isotherm=TransHeat.Internals.Types.Isotherm.Inverse),
    redeclare model WorkingPair2 =
        Media.WorkingPair.SingleComponent.N2_ActivatedCarbon_Dantas_Gas (
          type_isotherm=TransHeat.Internals.Types.Isotherm.Inverse),
    gasType=sim.gasType1,
    gasType1=sim.gasType2,
    gasType2=sim.gasType3,
    redeclare final model PressureDropModel_Gas =
        TransportPhenomena.PressureDrop.ZeroPressureDrop,
    final m_flow_hydraulic_position="Gas port A",
    fixed_initialPressure_firstCell_gas=true,
    final xInitial_adsorbate={0.1,0.001},
    final nCells=25,
    final pInitial_gas=100000,
    final TInitial_gas=293.15,
    final TInitial_wall=293.15,
    final TInitial_adsorbate=293.15) "Model of open adsorber"
    annotation (Placement(transformation(extent={{-10,-10},{10,10}})));

  //
  // Definition of boundaries
  //
protected
  HeatTransfers.HeatTransfer heatTransfer(
    redeclare model HeatTransfer =
        HeatTransfers.HeatTransferPhenomena.ConstantAlphaA (constantAlphaA=25), n_B=25)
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
    boundaryType="m_flow",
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
  // Integrate masses
  //
  der(m_gas_ges_num) = dm_ges_dtau;
  der(m_K1_ges_num) = dm_K1_dtau;
  der(m_K2_ges_num) = dm_K2_dtau;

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
end Test_MultiOpenAdsorber_Gas1;
