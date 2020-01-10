within TransHeat.Applications.ModelDantas;
model Test_DAC444_2 "Model for run 1 according to table 5 and 7"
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
    {0.01,0.001}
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
    redeclare final model HeatTransferModel_BedGas =
        Components.OpenAdsorbers.TransportPhenomena.HeatTransfer.PackedGasWall_Kast1988,
    redeclare model MassTransfer_dp1 =
        Components.OpenAdsorbers.TransportPhenomena.MassTransfer.PackedBedGas_Kast1988
        (nCells=nCells),
    redeclare model MassTransfer_dp2 =
        Components.OpenAdsorbers.TransportPhenomena.MassTransfer.PackedBedGas_Kast1988
        (nCells=nCells),
    xiInitial_gas=mixingRatio_experiment,
    redeclare final model WallMaterial = TILMedia.SolidTypes.TILMedia_Steel,
    redeclare model HeatTransferModel_Bed =
        Components.OpenAdsorbers.TransportPhenomena.HeatTransfer.ConstantAlphaA
        (constantAlphaA=0),
    redeclare final model HeatTransferModel_GasWall =
        Components.OpenAdsorbers.TransportPhenomena.HeatTransfer.PackedGasWall_Kast1988,
    redeclare final model PressureDropModel_Gas =
        Components.OpenAdsorbers.TransportPhenomena.PressureDrop.ZeroPressureDrop,
    final m_flow_hydraulic_position="Gas port A",
    fixed_initialPressure_gas=false,
    fixed_initialPressure_firstCell_gas=false)
    "Model of open adsorber"
    annotation (Placement(transformation(extent={{-78,-6},{-66,6}})));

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
        origin={-58,22})));
protected
  Modelica.Blocks.Math.Gain gainAdsorber(k=-1/nCells)
    "Correct value of heat flow for boundary of the adsorber" annotation (
      Placement(transformation(
        extent={{-2,2},{2,-2}},
        rotation=180,
        origin={-68,22})));

  //
  // Definition of boundaries: Adsorber inlet
  //
  Modelica.Blocks.Sources.RealExpression Temperature_boundaryAdsorberInlet(
    y=T_experiment)
    "Temperature for boundary at adsorber inlet"
    annotation (Placement(transformation(extent={{-120,0},{-110,-8}})));
  Modelica.Blocks.Sources.RealExpression[sim.gasType1.nc] xi_boundaryAdsorberInlet(
    y=cat(1, mixingRatio_experiment, {1-sum(mixingRatio_experiment)}))
    "Mass fractions for boundary at adsorber inlet"
    annotation (Placement(transformation(extent={{-120,-4},{-110,4}})));

  //
  // Definition of boundaries: Adsorber outlet
  //

  //
  // Definition of boundaries: Adsorber controller
  //
  Modelica.Blocks.Sources.BooleanExpression flag_PIControllerAdsorber(
    y=if noEvent(phase==2 or phase==3) then true else false)
    "Flag indicating wheather controller of adsorber is activated or not"
    annotation (Placement(transformation(extent={{-40,24},{-50,16}})));
  Modelica.Blocks.Sources.RealExpression SetPointOutputPiControllerAdsorber(
    y=0)
    "Set point for output of PI controller of adsorber when controller is deactivated"
    annotation (Placement(transformation(extent={{5,-4},{-5,4}},
        rotation=90,origin={-59,34})));
  Modelica.Blocks.Sources.RealExpression SetPointTemperatureAdsorber(
    y=if noEvent(phase==2) then T_desorption else T_experiment)
    "Set point for desired adsorber wall temperature"
    annotation (Placement(transformation(extent={{-40,20},{-50,28}})));
  Modelica.Blocks.Sources.RealExpression MeasuredTemperatureAdsorber(
    y=sum(openAdsorber.wallCell.T)/nCells)
    "Averaget temperature of adsorber wall"
    annotation (Placement(transformation(extent={{5,-4},{-5,4}},
        rotation=270,origin={-59,8})));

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
    annotation (Placement(transformation(extent={{-106,-10},{-98,10}})));
  TIL.OtherComponents.Thermal.MultiPortHeatBoundary heatBoundaryAdsorber(
    TFixed=T_experiment,
    boundaryType="Q_flow",
    use_heatFlowRateInput=true,
    nPorts=nCells)
    "Heat boundary for simple heater"
    annotation (Placement(transformation(extent={{4,6},{-4,-6}},
        rotation=90,origin={-72,12})));

public
  TIL.GasComponents.Fans.SimpleFan simpleFan(presetVariableType="m_flow",
      use_massFlowRateInput=true) annotation (Placement(transformation(
        extent={{-8,-8},{8,8}},
        rotation=270,
        origin={-92,0})));

protected
  TIL.GasComponents.Boundaries.Boundary boundaryAdsorberOutlet(
    streamVariablesInputType="T",
    use_massFlowRateInput=false,
    boundaryType="p",
    gasType=sim.gasType1,
    pFixed=p_experiment,
    use_pressureInput=true)  "Boundary for outlet of adsorber"
    annotation (Placement(transformation(extent={{-48,-10},{-56,10}})));
public
  TIL.OtherComponents.SignalProcessing.SmoothSwitch smoothSwitch(
    n=2,
    duration=5,
    orderOfContinuity=2,
    transitionForm="Smooth decay")
    annotation (Placement(transformation(extent={{-120,8},{-108,20}})));
protected
  Modelica.Blocks.Sources.RealExpression MassFlow_boundaryAdsorberInlet1[2](y={
        m_flow_experiment,Modelica.Constants.small})
    "Mass flow for boundary at adsorber inlet"
    annotation (Placement(transformation(extent={{-134,10},{-124,18}})));
public
  Modelica.Blocks.Sources.IntegerExpression integerExpression(y=if noEvent(
        phase == 0 or phase == 3) then 1 else 2)
    annotation (Placement(transformation(extent={{-5,-4},{5,4}},
        rotation=270,
        origin={-117,30})));
protected
  Modelica.Blocks.Sources.RealExpression Pressure_boundaryCompressorOutlet[2](y=
       {p_experiment,boundary_CompressorInlet.port.p})
    "Pressure for boundary at compressor outlet"
    annotation (Placement(transformation(extent={{-14,2},{-24,10}})));
public
  TIL.OtherComponents.SignalProcessing.SmoothSwitch smoothSwitch1(
    duration=5,
    orderOfContinuity=2,
    transitionForm="Smooth decay",
    n=2)
    annotation (Placement(transformation(extent={{-28,0},{-40,12}})));
public
  Modelica.Blocks.Sources.IntegerExpression integerExpression1(
                                                              y=if noEvent(
        phase == 0 or phase == 3) then 1 else 2)
    annotation (Placement(transformation(extent={{-5,-4},{5,4}},
        rotation=270,
        origin={-35,26})));
  DACComponents.IdealCompressor idealCompressor(
    eta_isentropic=eta_isentropicCompressor,
    eta_mechanic=eta_mechanicCompressor,
    gasType=sim.gasType1,
    m_flow_compressor=m_flow_experiment)
    "Ideal compressor"
    annotation (Placement(transformation(extent={{26,-6},{38,6}})));
protected
  TIL.GasComponents.Boundaries.Boundary boundary_CompressorOutlet1(
    streamVariablesInputType="T",
    use_massFlowRateInput=false,
    boundaryType="p",
    use_pressureInput=true,
    gasType=sim.gasType1) "Boundary for outlet of compressor"
    annotation (Placement(transformation(extent={{44,-10},{36,10}})));
  Modelica.Blocks.Sources.RealExpression[sim.gasType1.nc] xi_boundaryCompressorInlet(y=cat(
        1,
        noEvent(actualStream(boundaryAdsorberOutlet.port.xi_outflow)),
        {1 - sum(noEvent(actualStream(boundaryAdsorberOutlet.port.xi_outflow)))}))
    "Mass fractions for boundary at compressor inlet"
    annotation (Placement(transformation(extent={{6,-6},{16,2}})));
  Modelica.Blocks.Sources.RealExpression
    SpecificEnthalpy_boundaryCompressorInlet(y=noEvent(actualStream(
        boundaryAdsorberOutlet.port.h_outflow)))
    "SpecificEnthalpy for boundary at compressor inlet"
    annotation (Placement(transformation(extent={{6,-2},{16,-10}})));
  TIL.GasComponents.Boundaries.Boundary boundary_CompressorInlet(
    streamVariablesInputType="h",
    use_specificEnthalpyInput=true,
    streamVariablesInputTypeConcentration="xi",
    use_mixingRatioInput=true,
    gasType=sim.gasType1,
    boundaryType="p",
    use_pressureInput=true,
    use_massFlowRateInput=false) "Boundary for inlet of compressor"
    annotation (Placement(transformation(extent={{20,-10},{28,10}})));
  Modelica.Blocks.Sources.RealExpression Pressure_boundaryCompressorOutlet4(y=
        boundaryAdsorberOutlet.port.p)
    "Pressure for boundary at compressor outlet"
    annotation (Placement(transformation(extent={{6,2},{16,10}})));
  Modelica.Blocks.Sources.RealExpression Pressure_boundaryCompressorOutlet2[2](
      y={p_experiment,p_compression})
    "Pressure for boundary at compressor outlet"
    annotation (Placement(transformation(extent={{72,2},{62,10}})));
public
  TIL.OtherComponents.SignalProcessing.SmoothSwitch smoothSwitch2(
    orderOfContinuity=2,
    transitionForm="Smooth decay",
    n=2,
    duration=15)
    annotation (Placement(transformation(extent={{58,0},{46,12}})));
public
  Modelica.Blocks.Sources.IntegerExpression integerExpression2(y=if noEvent(
        phase == 2) then 2 else 1)
    annotation (Placement(transformation(extent={{-5,-4},{5,4}},
        rotation=270,
        origin={49,26})));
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
    annotation (Line(points={{-109.5,-4},{-108,-4},{-108,-6},{-106,-6}},
                                                     color={0,0,127}));
  connect(xi_boundaryAdsorberInlet.y, boundary_AdsorberInlet.mixingRatio_in)
    annotation (Line(points={{-109.5,0},{-108,0},{-108,-2},{-106,-2}},
                                                     color={0,0,127}));
  connect(MeasuredTemperatureAdsorber.y, pIControllerAdsorber.u_m) annotation (
      Line(points={{-59,13.5},{-59,15.75},{-58,15.75},{-58,18.1333}}, color={0,0,
          127}));
  connect(flag_PIControllerAdsorber.y, pIControllerAdsorber.activeInput)
    annotation (Line(points={{-50.5,20},{-52,20},{-52,19.4667},{-54.2667,
          19.4667}},
        color={255,0,255}));
  connect(SetPointTemperatureAdsorber.y, pIControllerAdsorber.u_s) annotation (
      Line(points={{-50.5,24},{-52,24},{-52,22},{-54.2667,22}}, color={0,0,127}));
  connect(SetPointOutputPiControllerAdsorber.y, pIControllerAdsorber.y_notActive)
    annotation (Line(points={{-59,28.5},{-59,26.25},{-58,26.25},{-58,25.8667}},
        color={0,0,127}));
  connect(pIControllerAdsorber.y, gainAdsorber.u)
    annotation (Line(points={{-62.2667,22},{-65.6,22}}, color={0,0,127}));
  connect(gainAdsorber.y, heatBoundaryAdsorber.Q_flow_in)
    annotation (Line(points={{-70.2,22},{-74,22},{-74,16}}, color={0,0,127}));
  connect(heatBoundaryAdsorber.heatPorts, openAdsorber.heatPort) annotation (
      Line(
      points={{-72,12},{-72,6}},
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

  connect(boundary_AdsorberInlet.port, simpleFan.portA) annotation (Line(
      points={{-102,0},{-100,0}},
      color={255,153,0},
      thickness=0.5));
  connect(simpleFan.portB, openAdsorber.gasPortA) annotation (Line(
      points={{-84,0},{-76.8,0}},
      color={255,153,0},
      thickness=0.5));
  connect(openAdsorber.gasPortB, boundaryAdsorberOutlet.port) annotation (Line(
      points={{-67.2,0},{-52,0}},
      color={255,153,0},
      thickness=0.5));
  connect(MassFlow_boundaryAdsorberInlet1.y, smoothSwitch.u[1:2]) annotation (
      Line(points={{-123.5,14},{-120,14},{-120,14.5},{-121,14.5}}, color={0,0,127}));
  connect(integerExpression.y, smoothSwitch.selectionSignal) annotation (Line(
        points={{-117,24.5},{-114,24.5},{-114,21}},         color={255,127,0}));
  connect(smoothSwitch.y, simpleFan.m_flow_in)
    annotation (Line(points={{-107.4,14},{-98,14},{-98,10}}, color={0,0,127}));
  connect(boundaryAdsorberOutlet.p_in, smoothSwitch1.y)
    annotation (Line(points={{-48,6},{-40.6,6}}, color={0,0,127}));
  connect(smoothSwitch1.selectionSignal, integerExpression1.y) annotation (Line(
        points={{-34,13},{-34,20.5},{-35,20.5}}, color={255,127,0}));
  connect(smoothSwitch1.u[1:2], Pressure_boundaryCompressorOutlet.y)
    annotation (Line(points={{-27,6.5},{-24.5,6.5},{-24.5,6}}, color={0,0,127}));
  connect(idealCompressor.gasPort_b, boundary_CompressorOutlet1.port)
    annotation (Line(
      points={{38,0},{40,0}},
      color={255,153,0},
      thickness=0.5));
  connect(SpecificEnthalpy_boundaryCompressorInlet.y, boundary_CompressorInlet.h_in)
    annotation (Line(points={{16.5,-6},{20,-6}}, color={0,0,127}));
  connect(xi_boundaryCompressorInlet.y, boundary_CompressorInlet.mixingRatio_in)
    annotation (Line(points={{16.5,-2},{20,-2}}, color={0,0,127}));
  connect(boundary_CompressorInlet.port, idealCompressor.gasPort_a) annotation (
     Line(
      points={{24,0},{26,0}},
      color={255,153,0},
      thickness=0.5));
  connect(Pressure_boundaryCompressorOutlet4.y, boundary_CompressorInlet.p_in)
    annotation (Line(points={{16.5,6},{20,6}}, color={0,0,127}));
  connect(smoothSwitch2.u[1:2], Pressure_boundaryCompressorOutlet2.y)
    annotation (Line(points={{59,6.5},{61.5,6.5},{61.5,6}}, color={0,0,127}));
  connect(boundary_CompressorOutlet1.p_in, smoothSwitch2.y)
    annotation (Line(points={{44,6},{45.4,6}}, color={0,0,127}));
  connect(integerExpression2.y, smoothSwitch2.selectionSignal) annotation (Line(
        points={{49,20.5},{49,17.25},{52,17.25},{52,13}}, color={255,127,0}));
  annotation (experiment(StopTime=100000, __Dymola_NumberOfIntervals=500),
      __Dymola_experimentFlags(
      Advanced(GenerateVariableDependencies=false, OutputModelicaCode=false),
      Evaluate=false,
      OutputCPUtime=false,
      OutputFlatModelica=false),
    Diagram(coordinateSystem(extent={{-140,-60},{140,80}})),
    Icon(coordinateSystem(extent={{-140,-60},{140,80}})));
end Test_DAC444_2;
