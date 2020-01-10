within TransHeat.Applications.ModelDantas;
model Test_DAC444_4_Compressor
  "Model for run 1 according to table 5 and 7"
  extends Modelica.Icons.Example;

  //
  // Definition of inputs
  //
  parameter Modelica.SIunits.Time t_ads = 25000;
  parameter Modelica.SIunits.Time t_vacuum = 20;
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

  parameter Modelica.SIunits.Temperature T_experiment = 273.15 + 25
    "Fixed value for gas temperature (i.e. ambient pressure)";
  parameter Real mixingRatio_experiment[sim.gasType1.nc-1]={0.0126985,61e-6}
    "Fixed array for molar fraction of gas components (i.e. ambient conditions)";

  parameter Real xInitial_adsorbate_experiment[2]=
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
  parameter Modelica.SIunits.MassFlowRate m_flow_compressor = 0.01
    "Fixed value for mass flow rate for compressor"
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

  //
  // Definition of boundaries: Adsorber inlet
  //
protected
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

public
  DACComponents.IdealCompressor idealCompressor(
    eta_isentropic=eta_isentropicCompressor,
    eta_mechanic=eta_mechanicCompressor,
    gasType=sim.gasType1,
    m_flow_compressor=if noEvent(phase == 0 or phase == 3) then Modelica.Constants.small
         else m_flow_compressor)
    "Ideal compressor"
    annotation (Placement(transformation(extent={{-94,-6},{-82,6}})));
protected
  TIL.GasComponents.Boundaries.Boundary boundary_CompressorOutlet1(
    streamVariablesInputType="T",
    use_massFlowRateInput=false,
    boundaryType="p",
    use_pressureInput=true,
    gasType=sim.gasType1) "Boundary for outlet of compressor"
    annotation (Placement(transformation(extent={{-72,-10},{-80,10}})));
  Modelica.Blocks.Sources.RealExpression Pressure_boundaryCompressorOutlet2(y=if
        noEvent(phase == 2) then p_compression else p_experiment)
    "Pressure for boundary at compressor outlet"
    annotation (Placement(transformation(extent={{-58,2},{-68,10}})));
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

  //
  // Connections of the compresspr
  //

  //
  // Connections of the chiller
  //

  //
  // Annotations
  //

  connect(idealCompressor.gasPort_b, boundary_CompressorOutlet1.port)
    annotation (Line(
      points={{-82,0},{-76,0}},
      color={255,153,0},
      thickness=0.5));
  connect(boundary_CompressorOutlet1.p_in, Pressure_boundaryCompressorOutlet2.y)
    annotation (Line(points={{-72,6},{-68.5,6}},   color={0,0,127}));
  connect(boundary_AdsorberInlet.port, idealCompressor.gasPort_a) annotation (
      Line(
      points={{-102,0},{-94,0}},
      color={255,153,0},
      thickness=0.5));
  annotation (experiment(StopTime=100000, __Dymola_NumberOfIntervals=500),
      __Dymola_experimentFlags(
      Advanced(GenerateVariableDependencies=false, OutputModelicaCode=false),
      Evaluate=false,
      OutputCPUtime=false,
      OutputFlatModelica=false),
    Diagram(coordinateSystem(extent={{-140,-60},{140,80}})),
    Icon(coordinateSystem(extent={{-140,-60},{140,80}})));
end Test_DAC444_4_Compressor;
