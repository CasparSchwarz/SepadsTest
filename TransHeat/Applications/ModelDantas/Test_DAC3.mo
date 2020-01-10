within TransHeat.Applications.ModelDantas;
model Test_DAC3 "Model for run 1 according to table 5 and 7"
  extends Modelica.Icons.Example;

  //
  // Definition of inputs
  //
  parameter Modelica.SIunits.Time t_ads = 1000;
  parameter Modelica.SIunits.Time t_vacuum = 250;
  parameter Modelica.SIunits.Time t_des = 1000;
  parameter Modelica.SIunits.Time t_cooling = 250;
  final parameter Modelica.SIunits.Time t_cycle = t_ads + t_vacuum + t_des + t_cooling;

  Integer phase(start = 0, fixed=true)
    "= 0 for adsorption, = 1 for vacuum, = 2 for desorption and = 3 for cooling";
  Integer cou(start = 0, fixed=true)
    "Integer indicating cycle number";

  //
  // Definition of parameters describing experimental conditions
  //
  parameter Modelica.SIunits.Pressure p_experiment=102000
    "Fixed value for total gas pressure (i.e ambient pressure)";

  parameter Modelica.SIunits.Temperature T_experiment(displayUnit="K") = 273.15 + 25
    "Fixed value for gas temperature (i.e. ambient pressure)";
  parameter Real mixingRatio_experiment[sim.gasType1.nc-1]={0.0126985,61e-6}
    "Fixed array for molar fraction of gas components (i.e. ambient conditions)";

  parameter Real xInitial_adsorbate_experiment[openAdsorber.n_components]=
    {1e-6,1e-6}
    "Initial value for equilibrium loading of open adsorber";
  parameter Modelica.SIunits.MassFlowRate m_flow_experiment = 2
    "Fixed value for volume mass flow rate";
  parameter Modelica.SIunits.Pressure p_compression=250e5
    "Fixed value for compression pressure";
  parameter Modelica.SIunits.Pressure p_desorption=5000
    "Fixed value for edsorption pressure";
  parameter Modelica.SIunits.Temperature T_desorption = 273.15 + 150
    "Fixed value for desorption temperature";

  //
  // Definition of parameters describing geometry
  //
  parameter Integer nCells=1
    "Discretization number of  cells";

  parameter Modelica.SIunits.SpecificHeatCapacity c_sorbent=880
    "Constant heat capacity of sorbent";
  parameter Modelica.SIunits.Diameter particleDiameter_sorbent=0.0038
    "Diameter of sorbent particle";
  parameter Modelica.SIunits.Density bulkDensity_sorbent=1138
    "Bulk density of packed bed (i.e. particle density)";
  parameter Real psi_bed=0.52
    "Void percentage of packed bed (1 = free channel)";
  parameter Modelica.SIunits.Diameter d_inner_adsorber=0.6
    "Inner diameter of adsorber (e.g. cylindric adsorber)";
  parameter Modelica.SIunits.Length length_adsorber=1 "Length of adsorber";
  parameter Modelica.SIunits.Diameter d_outer_adsorber=0.606
    "Outer diameter of adsorber (e.g. cylindric adsorber)";

  //
  // Definition of parameters describing the adsorber heater/cooler
  //
  parameter Real Q_adsorber_max=25000
    "Upper limit for heat flow of heater/cooler";

  //
  // Definition of parameters describing the compressor
  //
  parameter Real eta_isentropicCompressor=0.7
    "Isentropic efficiency of the compressor"
    annotation (Dialog(tab="General", group="Compressor"));
  parameter Real eta_mechanicCompressor=0.9
    "Mechanic efficiency of the compressor"
    annotation (Dialog(tab="General", group="Compressor"));
  parameter Modelica.SIunits.MassFlowRate m_flow_compressor=2
    "Mass flow rate of the compressor"
    annotation (Dialog(tab="General", group="Compressor"));

  //
  // Definition of parameters describing the chiller
  //
  final parameter Modelica.SIunits.Volume VChiller=
    Modelica.Constants.pi*(0.25)^2/4.0*1
    "Gas volume";
  final parameter Modelica.SIunits.TemperatureDifference dTChiller=3
    "Pinch temperature of the heat exchangers of the vapor compression chiller";
  parameter Real eta_exergyChiller=0.25
    "Exergetic efficiency of the vapor compression chiller";
  parameter Modelica.Blocks.Interfaces.RealOutput setPointChiller=1e-6
    "Value of desired desorption temperature";
  parameter Real Q_chiller_max=25000
    "Upper limit for heat flow of heater";

  //
  // Definition of system information manager
  //
  inner TIL.SystemInformationManager sim(
    redeclare Media.TILMediaDefinitions.Gases.TILMedia_H2O_CO2_N2 gasType1,
    redeclare Media.TILMediaDefinitions.Gases.TILMedia_H2O gasType2,
    redeclare Media.TILMediaDefinitions.Gases.TILMedia_CO2 gasType3)
    "System Information Manager"
    annotation (Placement(transformation(extent={{120,60},{140,80}})));

  //
  // Definition of models
  //
  OpenAdsorber.MultiOpenAdsorber_Gas openAdsorber(
    final m_sorbent=openAdsorber.adsorberGeometry.mass_sorbent,
    final TInitial_wall = T_experiment,
    final TInitial_adsorbate = T_experiment,
    adsorberGeometry(
      final bulkDensity_sorbent=bulkDensity_sorbent,
      final particleDiameter_sorbent=particleDiameter_sorbent,
      final psi_bed=psi_bed,
      final d_inner_adsorber=d_inner_adsorber,
      final d_outer_adsorber=d_outer_adsorber,
      final length_adsorber=length_adsorber),
    final c_sorbent=c_sorbent,
    final xInitial_adsorbate=xInitial_adsorbate_experiment,
    final use_state_pT=true,
    final gasType=sim.gasType1,
    final gasType1=sim.gasType2,
    final gasType2=sim.gasType3,
    final enableHeatPort=true,
    final balancingWallElement=TransHeat.Internals.Types.BalancingWallElement.NoResistances,
    final nCells=nCells,
    final pInitial_gas=p_experiment,
    final TInitial_gas = T_experiment,
    redeclare final model WorkingPair1 =
        Media.WorkingPair.SingleComponent.H2O_Zeolite5A_Wang_Gas (type_isotherm=TransHeat.Internals.Types.Isotherm.Inverse),
    redeclare final model WorkingPair2 =
        Media.WorkingPair.SingleComponent.CO2_Zeolite5A_Wang_Gas (type_isotherm=TransHeat.Internals.Types.Isotherm.Inverse),
    redeclare model HeatTransferModel_Bed =
        Components.OpenAdsorbers.TransportPhenomena.HeatTransfer.PackedBedGas_Kast1988
        (nCells=nCells),
    redeclare final model HeatTransferModel_BedGas =
        Components.OpenAdsorbers.TransportPhenomena.HeatTransfer.PackedGasWall_Kast1988,
    redeclare final model HeatTransferModel_GasWall =
        Components.OpenAdsorbers.TransportPhenomena.HeatTransfer.ConstantAlphaA
        (constantAlphaA=0),
    redeclare model MassTransfer_dp1 =
        Components.OpenAdsorbers.TransportPhenomena.MassTransfer.PackedBedGas_Kast1988
        (nCells=nCells),
    redeclare model MassTransfer_dp2 =
        Components.OpenAdsorbers.TransportPhenomena.MassTransfer.PackedBedGas_Kast1988
        (nCells=nCells),
    xiInitial_gas=mixingRatio_experiment,
    redeclare final model WallMaterial = TILMedia.SolidTypes.TILMedia_Steel,
    final m_flow_hydraulic_position="Gas port A",
    redeclare final model PressureDropModel_Gas =
        Components.OpenAdsorbers.TransportPhenomena.PressureDrop.ZeroPressureDrop)
    "Model of open adsorber"
    annotation (Placement(transformation(extent={{-98,-6},{-86,6}})));

  TIL.OtherComponents.Controllers.PIController pIControllerAdsorber(
    controllerType="PI",
    k=2500,
    Ti=6.725,
    yMax=Q_adsorber_max,
    yMin=-Q_adsorber_max,
    use_activeInput=true,
    use_y_notActive=true)
    "Controler for output temperature of the adsorber"
    annotation (Placement(transformation(
        extent={{4,-4},{-4,4}},
        rotation=0,
        origin={-78,22})));
protected
  Modelica.Blocks.Math.Gain gainAdsorber(k=-1/nCells)
    "Correct value of heat flow for boundary of the adsorber" annotation (
      Placement(transformation(
        extent={{-2,2},{2,-2}},
        rotation=180,
        origin={-88,22})));

public
  DACComponents.BaseThreeWayValve threeWayValve_AdsorberOutlet(gasType=sim.gasType1)
    "Three way valve at adsorber outlet"
    annotation (Placement(transformation(extent={{-44,-4},{-56,6}})));

  DACComponents.IdealCompressor idealCompressor(
    eta_isentropic=eta_isentropicCompressor,
    eta_mechanic=eta_mechanicCompressor,
    m_flow_compressor=m_flow_compressor,
    gasType=sim.gasType1)
    "Ideal compressor"
    annotation (Placement(transformation(extent={{-36,-26},{-24,-14}})));

    DACComponents.IdealChiller idealChiller(
    p_init=p_experiment,
    T_init=T_experiment,
    m_flow_start=m_flow_experiment,
    gasType=sim.gasType1,
    V_gas=VChiller,
    dT=dTChiller,
    eta_exergy=eta_exergyChiller)
    "Model of an chiller to seperate moisture from ideal gas mixture"
    annotation (Placement(transformation(extent={{68,-6},{80,6}})));

  TIL.OtherComponents.Controllers.PIController pIControllerChiller(
    controllerType="PI",
    k=2500,
    Ti=6.725,
    yMin=0,
    use_activeInput=true,
    use_y_notActive=true,
    yMax=Q_chiller_max)
    "Controler for output mass fraction of water of the chiller"
    annotation (Placement(transformation(extent={{4,-4},{-4,4}},
        rotation=0,origin={92,28})));

protected
  TIL.GasComponents.Sensors.Sensor_T TSensorChiller
    "Temperature sensor at outlet of the chiller"
    annotation (Placement(transformation(extent={{84,6},{92,14}})));

  TIL.GasComponents.Sensors.Sensor_xi XiSensorChiller
    "Water mass fraction sensor at outlet of the chiller"
    annotation (Placement(transformation(extent={{92,6},{100,14}})));

  //
  // Definition of boundaries: Adsorber inlet
  //
protected
  Modelica.Blocks.Sources.RealExpression MassFlow_boundaryAdsorberInlet(
    y=if noEvent(phase==0 or phase==3) then -m_flow_experiment else 0)
    "Mass flow for boundary at adsorber inlet"
    annotation (Placement(transformation(extent={{-122,2},{-112,10}})));
  Modelica.Blocks.Sources.RealExpression Temperature_boundaryAdsorberInlet(
    y=T_experiment)
    "Temperature for boundary at adsorber inlet"
    annotation (Placement(transformation(extent={{-122,-2},{-112,-10}})));
  Modelica.Blocks.Sources.RealExpression[sim.gasType1.nc] xi_boundaryAdsorberInlet(
    y=cat(1, mixingRatio_experiment, {1-sum(mixingRatio_experiment)}))
    "Mass fractions for boundary at adsorber inlet"
    annotation (Placement(transformation(extent={{-122,-6},{-112,2}})));

  //
  // Definition of boundaries: Adsorber outlet
  //
  Modelica.Blocks.Sources.RealExpression Pressure_boundaryAdsorberOutlet(y=
        p_experiment) "Pressure for boundary at adsorber outlet"
    annotation (Placement(transformation(extent={{0,22},{-10,30}})));

  //
  // Definition of boundaries: Adsorber controller
  //
  Modelica.Blocks.Sources.BooleanExpression flag_PIControllerAdsorber(
    y=if noEvent(phase==2 or phase==3) then true else false)
    "Flag indicating wheather controller of adsorber is activated or not"
    annotation (Placement(transformation(extent={{-60,24},{-70,16}})));
  Modelica.Blocks.Sources.RealExpression SetPointOutputPiControllerAdsorber(
    y=0)
    "Set point for output of PI controller of adsorber when controller is deactivated"
    annotation (Placement(transformation(extent={{5,-4},{-5,4}},
        rotation=90,origin={-79,34})));
  Modelica.Blocks.Sources.RealExpression SetPointTemperatureAdsorber(
    y=if noEvent(phase==2) then T_desorption else T_experiment)
    "Set point for desired adsorber wall temperature"
    annotation (Placement(transformation(extent={{-60,20},{-70,28}})));
  Modelica.Blocks.Sources.RealExpression MeasuredTemperatureAdsorber(
    y=sum(openAdsorber.wallCell.T)/nCells)
    "Averaget temperature of adsorber wall"
    annotation (Placement(transformation(extent={{5,-4},{-5,4}},
        rotation=270,origin={-79,8})));

  //
  // Definition of boundaries: Valve Adsorber
  //
  Modelica.Blocks.Sources.BooleanExpression flag_AdsorberOutput(y=if noEvent(
        phase == 1 or phase == 2) then false else true)
    "Flag indicating flow at adsorber outlet"
    annotation (Placement(transformation(extent={{5,4},{-5,-4}},
        rotation=90,origin={-51,16})));

  //
  // Definition of boundaries: Compressor outlet
  //
  Modelica.Blocks.Sources.RealExpression Pressure_boundaryCompressorOutlet(y=if
        noEvent(phase == 1) then p_experiment else boundary_ChillerInlet.port.p)
    "Pressure for boundary at compressor outlet"
    annotation (Placement(transformation(extent={{0,-18},{-10,-10}})));

  //
  // Definition of boundaries: Chiller inlet
  //
  Modelica.Blocks.Sources.RealExpression MassFlow_boundaryChillerInlet(
    y=if noEvent(phase==3) then -boundary_CompressorOutlet.port.m_flow else 0)
    "Mass flow for boundary at chiller inlet"
    annotation (Placement(transformation(extent={{44,2},{54,10}})));
  Modelica.Blocks.Sources.RealExpression[sim.gasType1.nc] xi_boundaryChillerInlet(
    y=if noEvent(phase==3) then
      cat(1, noEvent(actualStream(boundary_CompressorOutlet.port.xi_outflow)),
      {1-sum(noEvent(actualStream(boundary_CompressorOutlet.port.xi_outflow)))})
      else sim.gasType1.defaultMixingRatio)
    "Mass fractions for boundary at chiller inlet"
    annotation (Placement(transformation(extent={{44,-6},{54,2}})));
  Modelica.Blocks.Sources.RealExpression SpecificEnthalpy_boundaryChillerInlet(
    y=if noEvent(phase==3) then
      noEvent(actualStream(boundary_CompressorOutlet.port.h_outflow)) else 0)
    "SpecificEnthalpy for boundary at chiller inlet"
    annotation (Placement(transformation(extent={{44,-2},{54,-10}})));
  Modelica.Blocks.Sources.RealExpression AmbientTemperature(y=T_experiment)
    "Set point for ambient temperature required for COP-calculation"
    annotation (Placement(transformation(extent={{5,-4},{-5,4}},
        rotation=90,origin={69,30})));

  //
  // Definition of boundaries: Chiller outlet
  //
  Modelica.Blocks.Sources.RealExpression Pressure_boundaryChillerOutlet(y=if
        noEvent(phase==3) then p_compression else p_experiment)
    "Pressure for boundary at chiller outlet"
    annotation (Placement(transformation(extent={{124,2},{114,10}})));

  //
  // Definition of boundaries: Chiller controller
  //
  Modelica.Blocks.Sources.BooleanExpression flag_PIControllerChiller(
    y=if noEvent(phase==3) then true else false)
    "Flag indicating wheather controller of chiller is activated or not"
    annotation (Placement(transformation(extent={{110,30},{100,22}})));
  Modelica.Blocks.Sources.RealExpression SetPointMassFractionWaterChiller(
    y=setPointChiller)
    "Set point for desired mass fraction of water after seperation of water"
    annotation (Placement(transformation(extent={{110,26},{100,34}})));
  Modelica.Blocks.Sources.RealExpression SetPointOutputPiControllerChiller(
    y=0)
    "Set point for output of PI controller of chiller when controller is deactivated"
    annotation (Placement(transformation(extent={{5,-4},{-5,4}},
        rotation=90,origin={91,40})));

  //
  // Definition of TILmedia boundaries
  TIL.GasComponents.Boundaries.Boundary boundary_AdsorberInlet(
    boundaryType="m_flow",
    use_massFlowRateInput=true,
    streamVariablesInputTypeConcentration="xi",
    use_mixingRatioInput=true,
    gasType=sim.gasType1,
    streamVariablesInputType="T",
    use_temperatureInput=true,
    use_specificEnthalpyInput=false)
    "Boundary for inlet of adsorber"
    annotation (Placement(transformation(extent={{-106,-10},{-98,10}})));
  TIL.GasComponents.Boundaries.Boundary boundary_AdsorberOutlet(
    streamVariablesInputType="T",
    use_massFlowRateInput=false,
    boundaryType="p",
    use_pressureInput=true,
    gasType=sim.gasType1) "
    Boundary for outlet of adsrober"
    annotation (Placement(transformation(extent={{-16,10},{-24,30}})));
  TIL.OtherComponents.Thermal.MultiPortHeatBoundary heatBoundaryAdsorber(
    TFixed=T_experiment,
    boundaryType="Q_flow",
    use_heatFlowRateInput=true,
    nPorts=nCells)
    "Heat boundary for simple heater"
    annotation (Placement(transformation(extent={{4,6},{-4,-6}},
        rotation=90,origin={-92,12})));

  TIL.GasComponents.Boundaries.Boundary boundary_CompressorOutlet(
    streamVariablesInputType="T",
    use_massFlowRateInput=false,
    boundaryType="p",
    use_pressureInput=true,
    gasType=sim.gasType1) "Boundary for outlet of compressor"
    annotation (Placement(transformation(extent={{-16,-30},{-24,-10}})));

  TIL.GasComponents.Boundaries.Boundary boundary_ChillerInlet(
    boundaryType="m_flow",
    use_massFlowRateInput=true,
    streamVariablesInputType="h",
    use_specificEnthalpyInput=true,
    streamVariablesInputTypeConcentration="xi",
    use_mixingRatioInput=true,
    gasType=sim.gasType1) "Boundary for inlet of chiller"
    annotation (Placement(transformation(extent={{60,-10},{68,10}})));
  TIL.GasComponents.Boundaries.Boundary boundary_ChillerOutlet(
    streamVariablesInputType="T",
    use_massFlowRateInput=false,
    boundaryType="p",
    use_pressureInput=true,
    gasType=sim.gasType1)
    "Boundary for outlet of chiller"
    annotation (Placement(transformation(extent={{108,-10},{100,10}})));
  TIL.OtherComponents.Thermal.HeatBoundary heatBoundaryChiller(
    TFixed=T_experiment,
    boundaryType="Q_flow",
    use_heatFlowRateInput=true)
    "Heat boundary for simple chiller"
    annotation (Placement(transformation(extent={{4,-6},{-4,6}},
        rotation=90,origin={76,20})));

algorithm
  when time > cou*t_cycle then
    phase := 0;
  end when;

  when time > cou*t_cycle + t_ads then
    phase := 1;
  end when;

  when time > cou*t_cycle + t_ads + t_vacuum then
    phase := 2;
  end when;

  when time > cou*t_cycle + t_ads + t_vacuum + t_des then
    phase := 4;
    cou := cou+1;
  end when;

equation
  //
  // Connections of the adsorber
  //
  connect(Temperature_boundaryAdsorberInlet.y, boundary_AdsorberInlet.T_in)
    annotation (Line(points={{-111.5,-6},{-106,-6}}, color={0,0,127}));
  connect(xi_boundaryAdsorberInlet.y, boundary_AdsorberInlet.mixingRatio_in)
    annotation (Line(points={{-111.5,-2},{-106,-2}}, color={0,0,127}));
  connect(MassFlow_boundaryAdsorberInlet.y, boundary_AdsorberInlet.m_flow_in)
    annotation (Line(points={{-111.5,6},{-110,6},{-110,2},{-106,2}}, color={0,0,
          127}));
  connect(boundary_AdsorberInlet.port, openAdsorber.gasPortA) annotation (Line(
      points={{-102,0},{-96.8,0}},
      color={255,153,0},
      thickness=0.5));
  connect(MeasuredTemperatureAdsorber.y, pIControllerAdsorber.u_m) annotation (
      Line(points={{-79,13.5},{-79,15.75},{-78,15.75},{-78,18.1333}}, color={0,0,
          127}));
  connect(flag_PIControllerAdsorber.y, pIControllerAdsorber.activeInput)
    annotation (Line(points={{-70.5,20},{-72,20},{-72,19.4667},{-74.2667,
          19.4667}},
        color={255,0,255}));
  connect(SetPointTemperatureAdsorber.y, pIControllerAdsorber.u_s) annotation (
      Line(points={{-70.5,24},{-72,24},{-72,22},{-74.2667,22}}, color={0,0,127}));
  connect(SetPointOutputPiControllerAdsorber.y, pIControllerAdsorber.y_notActive)
    annotation (Line(points={{-79,28.5},{-79,26.25},{-78,26.25},{-78,25.8667}},
        color={0,0,127}));
  connect(pIControllerAdsorber.y, gainAdsorber.u)
    annotation (Line(points={{-82.2667,22},{-85.6,22}}, color={0,0,127}));
  connect(gainAdsorber.y, heatBoundaryAdsorber.Q_flow_in)
    annotation (Line(points={{-90.2,22},{-94,22},{-94,16}}, color={0,0,127}));
  connect(heatBoundaryAdsorber.heatPorts, openAdsorber.heatPort) annotation (
      Line(
      points={{-92,12},{-92,6}},
      color={204,0,0},
      thickness=0.5));

  //
  // Connections of the compresspr
  //
  connect(openAdsorber.gasPortB, threeWayValve_AdsorberOutlet.gasPort_b)
    annotation (Line(
      points={{-87.2,0},{-56,0}},
      color={255,153,0},
      thickness=0.5));
  connect(threeWayValve_AdsorberOutlet.gasPort_a2, idealCompressor.gasPort_a)
    annotation (Line(
      points={{-44,-4},{-40,-4},{-40,-20},{-36,-20}},
      color={255,153,0},
      thickness=0.5));
  connect(idealCompressor.gasPort_b, boundary_CompressorOutlet.port)
    annotation (Line(
      points={{-24,-20},{-20,-20}},
      color={255,153,0},
      thickness=0.5));
  connect(boundary_CompressorOutlet.p_in, Pressure_boundaryCompressorOutlet.y)
    annotation (Line(points={{-16,-14},{-10.5,-14}}, color={0,0,127}));
  connect(threeWayValve_AdsorberOutlet.gasPort_a1, boundary_AdsorberOutlet.port)
    annotation (Line(
      points={{-44,4},{-40,4},{-40,20},{-20,20}},
      color={255,153,0},
      thickness=0.5));
  connect(boundary_AdsorberOutlet.p_in, Pressure_boundaryAdsorberOutlet.y)
    annotation (Line(points={{-16,26},{-10.5,26}}, color={0,0,127}));
  connect(flag_AdsorberOutput.y, threeWayValve_AdsorberOutlet.openValve)
    annotation (Line(points={{-51,10.5},{-51,8.25},{-50,8.25},{-50,6}}, color={255,
          0,255}));

  //
  // Connections of the chiller
  //
  connect(SpecificEnthalpy_boundaryChillerInlet.y, boundary_ChillerInlet.h_in)
    annotation (Line(points={{54.5,-6},{60,-6}}, color={0,0,127}));
  connect(xi_boundaryChillerInlet.y, boundary_ChillerInlet.mixingRatio_in)
    annotation (Line(points={{54.5,-2},{60,-2}}, color={0,0,127}));
  connect(MassFlow_boundaryChillerInlet.y, boundary_ChillerInlet.m_flow_in)
    annotation (Line(points={{54.5,6},{58,6},{58,2},{60,2}}, color={0,0,127}));
  connect(boundary_ChillerInlet.port, idealChiller.gasPort_a) annotation (Line(
      points={{64,0},{68,0}},
      color={255,153,0},
      thickness=0.5));
  connect(idealChiller.gasPort_b, boundary_ChillerOutlet.port) annotation (Line(
      points={{80,0},{104,0}},
      color={255,153,0},
      thickness=0.5));
  connect(idealChiller.gasPort_b, TSensorChiller.port) annotation (Line(
      points={{80,0},{88,0},{88,6}},
      color={255,153,0},
      thickness=0.5));
  connect(idealChiller.gasPort_b, XiSensorChiller.port) annotation (Line(
      points={{80,0},{96,0},{96,6}},
      color={255,153,0},
      thickness=0.5));
  connect(XiSensorChiller.sensorValue, pIControllerChiller.u_m) annotation (
      Line(points={{96,12},{96,16},{92,16},{92,24.1333}}, color={0,0,127}));
  connect(flag_PIControllerChiller.y, pIControllerChiller.activeInput)
    annotation (Line(points={{99.5,26},{98,26},{98,25.4667},{95.7333,25.4667}},
        color={255,0,255}));
  connect(SetPointMassFractionWaterChiller.y, pIControllerChiller.u_s)
    annotation (Line(points={{99.5,30},{98,30},{98,28},{95.7333,28}}, color={0,0,
          127}));
  connect(SetPointOutputPiControllerChiller.y, pIControllerChiller.y_notActive)
    annotation (Line(points={{91,34.5},{91,33.25},{92,33.25},{92,31.8667}},
        color={0,0,127}));
  connect(pIControllerChiller.y, heatBoundaryChiller.Q_flow_in)
    annotation (Line(points={{87.7333,28},{78,28},{78,24}}, color={0,0,127}));
  connect(heatBoundaryChiller.heatPort, idealChiller.heatPort) annotation (Line(
      points={{76,20},{76,6},{74,6}},
      color={204,0,0},
      thickness=0.5));
  connect(boundary_ChillerOutlet.p_in, Pressure_boundaryChillerOutlet.y)
    annotation (Line(points={{108,6},{113.5,6}}, color={0,0,127}));
  connect(TSensorChiller.sensorValue, idealChiller.T_low)
    annotation (Line(points={{88,12},{70.64,12},{70.64,6}}, color={0,0,127}));
  connect(AmbientTemperature.y, idealChiller.T_high) annotation (Line(points={{69,
          24.5},{69,16},{71.36,16},{71.36,6}}, color={0,0,127}));

  //
  // Annotations
  //
  annotation (experiment(StopTime=6000, __Dymola_NumberOfIntervals=500),
      __Dymola_experimentFlags(
      Advanced(GenerateVariableDependencies=false, OutputModelicaCode=false),
      Evaluate=false,
      OutputCPUtime=false,
      OutputFlatModelica=false),
    Diagram(coordinateSystem(extent={{-140,-60},{140,80}})),
    Icon(coordinateSystem(extent={{-140,-60},{140,80}})));
end Test_DAC3;
