within TransHeat.Applications.ModelDantas;
model Test_DAC5 "Model for run 1 according to table 5 and 7"
  extends Modelica.Icons.Example;

  //
  // Definition of inputs
  //
  parameter Modelica.SIunits.Time t_ads = 25000;
  parameter Modelica.SIunits.Time t_vacuum = 25000;
  parameter Modelica.SIunits.Time t_des = 25000;
  parameter Modelica.SIunits.Time t_cooling = 25000;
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
  parameter Modelica.SIunits.MassFlowRate m_flow_experiment = 0.1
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
  parameter Integer nCells=10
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
    fixed_initialPressure_firstCell_gas=false,
    redeclare final model PressureDropModel_Gas =
        Components.OpenAdsorbers.TransportPhenomena.PressureDrop.ZeroPressureDrop,
    fixed_initialPressure_gas=false)
    "Model of open adsorber"
    annotation (Placement(transformation(extent={{-56,-6},{-44,6}})));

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
        origin={-36,22})));
protected
  Modelica.Blocks.Math.Gain gainAdsorber(k=-1/nCells)
    "Correct value of heat flow for boundary of the adsorber" annotation (
      Placement(transformation(
        extent={{-2,2},{2,-2}},
        rotation=180,
        origin={-46,22})));

  //
  // Definition of boundaries: Adsorber inlet
  //
  Modelica.Blocks.Sources.RealExpression Temperature_boundaryAdsorberInlet(
    y=T_experiment)
    "Temperature for boundary at adsorber inlet"
    annotation (Placement(transformation(extent={{-118,12},{-108,4}})));
  Modelica.Blocks.Sources.RealExpression[sim.gasType1.nc] xi_boundaryAdsorberInlet(
    y=cat(1, mixingRatio_experiment, {1-sum(mixingRatio_experiment)}))
    "Mass fractions for boundary at adsorber inlet"
    annotation (Placement(transformation(extent={{-118,8},{-108,16}})));

  //
  // Definition of boundaries: Adsorber outlet
  //

  //
  // Definition of boundaries: Adsorber controller
  //
  Modelica.Blocks.Sources.BooleanExpression flag_PIControllerAdsorber(
    y=if noEvent(phase==2 or phase==3) then true else false)
    "Flag indicating wheather controller of adsorber is activated or not"
    annotation (Placement(transformation(extent={{-18,24},{-28,16}})));
  Modelica.Blocks.Sources.RealExpression SetPointOutputPiControllerAdsorber(
    y=0)
    "Set point for output of PI controller of adsorber when controller is deactivated"
    annotation (Placement(transformation(extent={{5,-4},{-5,4}},
        rotation=90,origin={-37,34})));
  Modelica.Blocks.Sources.RealExpression SetPointTemperatureAdsorber(
    y=if noEvent(phase==2) then T_desorption else T_experiment)
    "Set point for desired adsorber wall temperature"
    annotation (Placement(transformation(extent={{-18,20},{-28,28}})));
  Modelica.Blocks.Sources.RealExpression MeasuredTemperatureAdsorber(
    y=sum(openAdsorber.wallCell.T)/nCells)
    "Averaget temperature of adsorber wall"
    annotation (Placement(transformation(extent={{5,-4},{-5,4}},
        rotation=270,origin={-37,8})));

  //
  // Definition of boundaries: Valve Adsorber
  //

  //
  // Definition of boundaries: Compressor outlet
  //

  //
  // Definition of boundaries: Chiller inlet
  //

  //
  // Definition of boundaries: Chiller outlet
  //

  //
  // Definition of boundaries: Chiller controller
  //

  //
  // Definition of TILmedia boundaries
  TIL.GasComponents.Boundaries.Boundary boundary_AdsorberInlet(
    streamVariablesInputTypeConcentration="xi",
    use_mixingRatioInput=true,
    gasType=sim.gasType1,
    streamVariablesInputType="T",
    use_temperatureInput=true,
    use_specificEnthalpyInput=false,
    pFixed=p_experiment,
    boundaryType="p",
    use_massFlowRateInput=false)
    "Boundary for inlet of adsorber"
    annotation (Placement(transformation(extent={{-104,2},{-96,22}})));
  TIL.OtherComponents.Thermal.MultiPortHeatBoundary heatBoundaryAdsorber(
    TFixed=T_experiment,
    boundaryType="Q_flow",
    use_heatFlowRateInput=true,
    nPorts=nCells)
    "Heat boundary for simple heater"
    annotation (Placement(transformation(extent={{4,6},{-4,-6}},
        rotation=90,origin={-50,12})));

public
  TIL.GasComponents.Fans.SimpleFan simpleFan(presetVariableType="m_flow",
    use_massFlowRateInput=false,
    m_flowFixed=m_flow_experiment)
                                  annotation (Placement(transformation(
        extent={{-8,-8},{8,8}},
        rotation=270,
        origin={-70,0})));
protected
  TIL.GasComponents.Boundaries.Boundary boundary_AdsorberOutlet2(
    streamVariablesInputType="T",
    use_massFlowRateInput=false,
    boundaryType="p",
    gasType=sim.gasType1,
    use_pressureInput=false,
    pFixed=p_experiment)  "
    Boundary for outlet of adsrober"
    annotation (Placement(transformation(extent={{8,0},{0,20}})));
public
  DACComponents.BaseThreeWayValve threeWayValve_AdsorberOutlet(gasType=sim.gasType1)
    "Three way valve at adsorber outlet"
    annotation (Placement(transformation(extent={{-4,-4},{-16,6}})));
protected
  Modelica.Blocks.Sources.BooleanExpression flag_AdsorberOutput(y=if noEvent(
        phase == 1 or phase == 2) then false else true)
    "Flag indicating flow at adsorber outlet"
    annotation (Placement(transformation(extent={{5,4},{-5,-4}},
        rotation=90,origin={-11,14})));

public
  DACComponents.BaseThreeWayValve threeWayValve_AdsorberOutlet1(
                                                               gasType=sim.gasType1)
    "Three way valve at adsorber outlet"
    annotation (Placement(transformation(extent={{-96,-4},{-84,6}})));
protected
  Modelica.Blocks.Sources.BooleanExpression flag_AdsorberOutput1(
                                                                y=if noEvent(
        phase == 1 or phase == 2) then false else true)
    "Flag indicating flow at adsorber outlet"
    annotation (Placement(transformation(extent={{-5,4},{5,-4}},
        rotation=270,
                    origin={-89,14})));
public
  TIL.GasComponents.Volumes.Volume volume(
    gasType=sim.gasType1,
    pInitial=p_experiment,
    TInitial=T_experiment,
    mixingRatioInitial=cat(
        1,
        mixingRatio_experiment,
        {1 - sum(mixingRatio_experiment)}),
    volume(displayUnit="l") = Modelica.Constants.pi/4*0.01^2*1,
    fixedInitialPressure=true)
    annotation (Placement(transformation(extent={{6,-2},{10,-10}})));
    DACComponents.IdealChiller idealChiller(
    p_init=p_experiment,
    T_init=T_experiment,
    m_flow_start=m_flow_experiment,
    gasType=sim.gasType1,
    V_gas=VChiller,
    dT=dTChiller,
    eta_exergy=eta_exergyChiller)
    "Model of an chiller to seperate moisture from ideal gas mixture"
    annotation (Placement(transformation(extent={{14,-10},{26,2}})));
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
        rotation=0,origin={38,24})));
protected
  TIL.GasComponents.Sensors.Sensor_T TSensorChiller
    "Temperature sensor at outlet of the chiller"
    annotation (Placement(transformation(extent={{26,2},{34,10}})));
  TIL.GasComponents.Sensors.Sensor_xi XiSensorChiller
    "Water mass fraction sensor at outlet of the chiller"
    annotation (Placement(transformation(extent={{34,2},{42,10}})));
  Modelica.Blocks.Sources.RealExpression AmbientTemperature(y=T_experiment)
    "Set point for ambient temperature required for COP-calculation"
    annotation (Placement(transformation(extent={{5,-4},{-5,4}},
        rotation=90,origin={15,26})));
  Modelica.Blocks.Sources.BooleanExpression flag_PIControllerChiller(
    y=if noEvent(phase==3) then true else false)
    "Flag indicating wheather controller of chiller is activated or not"
    annotation (Placement(transformation(extent={{62,26},{52,18}})));
  Modelica.Blocks.Sources.RealExpression SetPointMassFractionWaterChiller(
    y=setPointChiller)
    "Set point for desired mass fraction of water after seperation of water"
    annotation (Placement(transformation(extent={{62,22},{52,30}})));
  Modelica.Blocks.Sources.RealExpression SetPointOutputPiControllerChiller(
    y=0)
    "Set point for output of PI controller of chiller when controller is deactivated"
    annotation (Placement(transformation(extent={{5,-4},{-5,4}},
        rotation=90,origin={37,36})));
  TIL.OtherComponents.Thermal.HeatBoundary heatBoundaryChiller(
    TFixed=T_experiment,
    boundaryType="Q_flow",
    use_heatFlowRateInput=true)
    "Heat boundary for simple chiller"
    annotation (Placement(transformation(extent={{4,-6},{-4,6}},
        rotation=90,origin={22,16})));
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
    phase := 3;
    cou := cou+1;
  end when;

equation
  //
  // Connections of the adsorber
  //
  connect(Temperature_boundaryAdsorberInlet.y, boundary_AdsorberInlet.T_in)
    annotation (Line(points={{-107.5,8},{-106,8},{-106,6},{-104,6}},
                                                     color={0,0,127}));
  connect(xi_boundaryAdsorberInlet.y, boundary_AdsorberInlet.mixingRatio_in)
    annotation (Line(points={{-107.5,12},{-106,12},{-106,10},{-104,10}},
                                                     color={0,0,127}));
  connect(MeasuredTemperatureAdsorber.y, pIControllerAdsorber.u_m) annotation (
      Line(points={{-37,13.5},{-37,15.75},{-36,15.75},{-36,18.1333}}, color={0,0,
          127}));
  connect(flag_PIControllerAdsorber.y, pIControllerAdsorber.activeInput)
    annotation (Line(points={{-28.5,20},{-30,20},{-30,19.4667},{-32.2667,
          19.4667}},
        color={255,0,255}));
  connect(SetPointTemperatureAdsorber.y, pIControllerAdsorber.u_s) annotation (
      Line(points={{-28.5,24},{-30,24},{-30,22},{-32.2667,22}}, color={0,0,127}));
  connect(SetPointOutputPiControllerAdsorber.y, pIControllerAdsorber.y_notActive)
    annotation (Line(points={{-37,28.5},{-37,26.25},{-36,26.25},{-36,25.8667}},
        color={0,0,127}));
  connect(pIControllerAdsorber.y, gainAdsorber.u)
    annotation (Line(points={{-40.2667,22},{-43.6,22}}, color={0,0,127}));
  connect(gainAdsorber.y, heatBoundaryAdsorber.Q_flow_in)
    annotation (Line(points={{-48.2,22},{-52,22},{-52,16}}, color={0,0,127}));
  connect(heatBoundaryAdsorber.heatPorts, openAdsorber.heatPort) annotation (
      Line(
      points={{-50,12},{-50,6}},
      color={204,0,0},
      thickness=0.5));

  //
  // Connections of the compresspr
  //

  //
  // Connections of the chiller
  //

  //
  // Annotations
  //

  connect(simpleFan.portB, openAdsorber.gasPortA) annotation (Line(
      points={{-62,-1.55431e-015},{-58,-1.55431e-015},{-58,0},{-54.8,0}},
      color={255,153,0},
      thickness=0.5));

  connect(flag_AdsorberOutput.y,threeWayValve_AdsorberOutlet. openValve)
    annotation (Line(points={{-11,8.5},{-11,8.25},{-10,8.25},{-10,6}},  color={255,
          0,255}));
  connect(openAdsorber.gasPortB, threeWayValve_AdsorberOutlet.gasPort_b)
    annotation (Line(
      points={{-45.2,0},{-16,0}},
      color={255,153,0},
      thickness=0.5));
  connect(threeWayValve_AdsorberOutlet.gasPort_a1, boundary_AdsorberOutlet2.port)
    annotation (Line(
      points={{-4,4},{0,4},{0,10},{4,10}},
      color={255,153,0},
      thickness=0.5));
  connect(threeWayValve_AdsorberOutlet1.gasPort_b, simpleFan.portA) annotation (
     Line(
      points={{-84,0},{-78,0}},
      color={255,153,0},
      thickness=0.5));
  connect(boundary_AdsorberInlet.port, threeWayValve_AdsorberOutlet1.gasPort_a1)
    annotation (Line(
      points={{-100,12},{-98,12},{-98,4},{-96,4}},
      color={255,153,0},
      thickness=0.5));
  connect(threeWayValve_AdsorberOutlet1.openValve, flag_AdsorberOutput1.y)
    annotation (Line(points={{-90,6},{-90,8.5},{-89,8.5}}, color={255,0,255}));
  connect(idealChiller.gasPort_b,TSensorChiller. port) annotation (Line(
      points={{26,-4},{30,-4},{30,2}},
      color={255,153,0},
      thickness=0.5));
  connect(idealChiller.gasPort_b,XiSensorChiller. port) annotation (Line(
      points={{26,-4},{38,-4},{38,2}},
      color={255,153,0},
      thickness=0.5));
  connect(flag_PIControllerChiller.y,pIControllerChiller. activeInput)
    annotation (Line(points={{51.5,22},{44,22},{44,21.4667},{41.7333,21.4667}},
        color={255,0,255}));
  connect(SetPointOutputPiControllerChiller.y,pIControllerChiller. y_notActive)
    annotation (Line(points={{37,30.5},{37,29.25},{38,29.25},{38,27.8667}},
        color={0,0,127}));
  connect(pIControllerChiller.y,heatBoundaryChiller. Q_flow_in)
    annotation (Line(points={{33.7333,24},{24,24},{24,20}}, color={0,0,127}));
  connect(heatBoundaryChiller.heatPort,idealChiller. heatPort) annotation (Line(
      points={{22,16},{22,2},{20,2}},
      color={204,0,0},
      thickness=0.5));
  connect(TSensorChiller.sensorValue,idealChiller. T_low)
    annotation (Line(points={{30,8},{16.64,8},{16.64,2}},   color={0,0,127}));
  connect(AmbientTemperature.y,idealChiller. T_high) annotation (Line(points={{15,20.5},
          {15,12},{17.36,12},{17.36,2}},       color={0,0,127}));
  connect(threeWayValve_AdsorberOutlet.gasPort_a2, volume.portA) annotation (
      Line(
      points={{-4,-4},{6,-4}},
      color={255,153,0},
      thickness=0.5));
  connect(volume.portB, idealChiller.gasPort_a) annotation (Line(
      points={{10,-4},{14,-4}},
      color={255,153,0},
      thickness=0.5));
  connect(idealChiller.gasPort_b, threeWayValve_AdsorberOutlet1.gasPort_a2)
    annotation (Line(
      points={{26,-4},{30,-4},{30,-20},{-100,-20},{-100,-4},{-96,-4}},
      color={255,153,0},
      thickness=0.5));
  connect(XiSensorChiller.sensorValue, pIControllerChiller.u_s) annotation (
      Line(points={{38,8},{41.7333,8},{41.7333,24}}, color={0,0,127}));
  connect(SetPointMassFractionWaterChiller.y, pIControllerChiller.u_m)
    annotation (Line(points={{51.5,26},{44,26},{44,20.1333},{38,20.1333}},
        color={0,0,127}));
  annotation (experiment(StopTime=100000, __Dymola_NumberOfIntervals=500),
      __Dymola_experimentFlags(
      Advanced(GenerateVariableDependencies=false, OutputModelicaCode=false),
      Evaluate=false,
      OutputCPUtime=false,
      OutputFlatModelica=false),
    Diagram(coordinateSystem(extent={{-140,-60},{140,80}})),
    Icon(coordinateSystem(extent={{-140,-60},{140,80}})));
end Test_DAC5;
