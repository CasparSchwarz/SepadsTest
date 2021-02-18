within TransHeat.Publications.Paper2019_AdHT_AdsorberDesign.BasesClasses;
partial model partialIdealHeatTransformer
  "Base model for all ideal heat transformers"

  //
  // Definition of inputs
  //
  input Real openEvaporator(start=1)
    "Status of valve between evaporator and adsorber"
    annotation (Dialog(tab="General",group="Inputs"));
  input Real openCondenser(start=0)
    "Status of valve between adsorber and condenser"
    annotation (Dialog(tab="General",group="Inputs"));
  input Modelica.SIunits.VolumeFlowRate V_flow_ads(start=-0)
    "Volume flow rate of secondary fluid of adsorber heat exchanger"
    annotation (Dialog(tab="General",group="Inputs"));
  input Modelica.SIunits.Temperature T_ads(start=273.15+90)
    "Inlet temperature of secondary fluid of adsorber heat exchanger"
    annotation (Dialog(tab="General",group="Inputs"));

  //
  // Definition of parameters describing the setting
  //
protected
  final parameter Integer nCells_sorbent(min=1)=5
    "Discretization number of working pair cells"
    annotation (Dialog(tab = "General", group = "Discretisation"));
  final parameter Integer nCells_wall(min=1)=10
    "Discretization number of wall cells"
    annotation (Dialog(tab = "General", group = "Discretisation"));
  final parameter Integer nCells_liquid(min=2)=30
    "Discretization number of liquid cells"
    annotation (Dialog(tab = "General", group = "Discretisation"));

public
  parameter Modelica.SIunits.Temperature T_low = 273.15 + 35
    "Fixed value for low temperature (i.e., condenser)"
    annotation (Dialog(tab="General", group="Settings"));
  parameter Modelica.SIunits.Temperature T_medium = 273.15 + 90
    "Fixed value for medium temperature (i.e., evaporator and desorption)"
    annotation (Dialog(tab="General", group="Settings"));
  parameter Modelica.SIunits.Temperature T_hot = 273.15 + 110
    "Fixed value for hot temperature (i.e., adsorption)"
    annotation (Dialog(tab="General", group="Settings"));

protected
  parameter Modelica.SIunits.SpecificEnthalpy h_evp_l
    "Bubble specific enthalpy at medium temperature";
  parameter Modelica.SIunits.SpecificEnthalpy h_evp_v
    "Dew specific enthalpy at medium temperature";
  parameter Modelica.SIunits.SpecificEnthalpy h_cond_l
    "Bubble specific enthalpy at low temperature";
  parameter Modelica.SIunits.SpecificEnthalpy h_cond_v
    "Dew specific enthalpy at low temperature";
  parameter Modelica.SIunits.Pressure p_evp
    "Vapor pressure at medium temperature";
  parameter Modelica.SIunits.Pressure p_cond
    "Vapor pressure at low temperature";

  //
  // Definition of parameters describing the adsorber and adsorber geometry
  //
public
  parameter Real n_fin_outer=250
    "Number of fins"
    annotation (Dialog(tab="General", group="Geometry"));
  parameter Modelica.SIunits.Length t_fin_outer=0.0001
    "Thickness of fins"
    annotation (Dialog(tab="General", group="Geometry"));
  parameter Modelica.SIunits.Length h_fin_outer=0.0075
    "Length of fins"
    annotation (Dialog(tab="General", group="Geometry"));

  parameter Real D(unit="m2/s")=2.73288e-10
    "Diffusion coefficient"
    annotation (Dialog(tab="General", group="Working Pair"));
  parameter Modelica.SIunits.CoefficientOfHeatTransfer alpha=130
    "Constant coefficient of heat transfer between wall and adsorbent"
    annotation (Dialog(tab="General", group="Working Pair"));

  //
  // Definition of additional parameters required for MUSCOD constraints
  //
  parameter Real COP_min(unit="J/J") = 0.1
    "Minimum coefficient of performance"
    annotation (Dialog(tab="General", group="Evaluation"));
  parameter Real fin_pich(unit="m") = 0.0007
    "Minimum fin pitch"
    annotation (Dialog(tab="General", group="Evaluation"));

  //
  // Definition of models
  //
  replaceable Components.ClosedAdsorbers.BaseClasses.partialAdsorber_N1
    adsorberBed(
    final no_cells_liquid=nCells_liquid,
    final no_cells_wall=nCells_wall,
    final no_cells_sorbent=nCells_sorbent,
    final adsorberGeometry(
      final d_inner_hx=geometryModel.d_inner,
      final d_outer_hx=geometryModel.d_inner + 2*geometryModel.t_wall,
      final length_hx=geometryModel.l_hx,
      final length_heatTransfer_hx=geometryModel.n_tube*geometryModel.l_tube_wFins,
      final wallVolume_hx=geometryModel.m_hx/geometryModel.rho_hx),
    redeclare final model HeatTransfer_WPair_to_TubeWall =
        Components.HeatTransfers.HeatTransferPhenomena.ConstantAlphaA (
          constantAlphaA=geometryModel.alphaA),
    redeclare final model HeatTransferModel_NS =
        Components.Cells.TransportPhenomena.HeatTransfer.Wall.LambdaCircular_GeometryBased
        (d_inner=geometryModel.d_inner, d_outer=geometryModel.d_outer),
    redeclare final model HeatTransferModel_WE =
        Components.Cells.TransportPhenomena.HeatTransfer.Wall.ConstantR (
          constantR=1e12*nCells_wall),
    redeclare final model HeatTransferModel_TubeSide =
        Components.HeatExchangers.TransportPhenomena.HeatTransfer.Liquid.SiederTate,
    redeclare final model PressureDropModel =
        Components.HeatExchangers.TransportPhenomena.PressureDrop.Liquid.ZeroPressureDrop,
    final no_components_VLE=1,
    final no_components_liquid=1,
    final m_sorbent=geometryModel.m_sor,
    pInitial_liquidCell_1=100000,
    TInitial_liquidCell_1=T_medium,
    TInitial_liquidCell_N=T_medium,
    TInitial_wallCell_1=T_medium,
    TInitial_wallCell_N=T_medium,
    TInitial_WPair=T_medium,
    final avoid_events=true,
    final is_activelyCloseable=true,
    final is_flapValve=false,
    redeclare model MassTransfer_evaporator =
        Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_Glueckauf
        (
        m_sorbent=geometryModel.m_sor/nCells_sorbent,
        r_sorbent=geometryModel.r_sorbent,
        D=D),
    redeclare model MassTransfer_condenser =
        Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_Glueckauf
        (
        m_sorbent=geometryModel.m_sor/nCells_sorbent,
        r_sorbent=geometryModel.r_sorbent,
        D=D),
    xInitial_Wpair=0.1)
      "Model of the adsorber bed"
    annotation (Placement(transformation(extent={{-20,-20},{20,20}})));

protected
  Geometry.CalcGeometry_FinnedTubedHeatExchanger geometryModel(
    final n_fin_outer=n_fin_outer,
    final t_fin_outer=t_fin_outer,
    final h_fin_outer=h_fin_outer,
    final rho_bulk(displayUnit="kg/m3") = 849.777,
    final d_sorbent=0.0007,
    final alpha=alpha)
    "Model to calculate geometric parameters and parameters of transport phenomena of adsorber heat exchanger"
    annotation (Placement(transformation(extent={{-98,62},{-62,98}})));

  replaceable Components.Boundaries.BaseClasses.partialMediaLibraryBoundary evaporator(
    final avoid_events=true,
    final boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.Pressure,
    final boundaryType_S=TransHeat.Internals.Types.BoundaryStream.SpecificEnthalpy,
    final use_pInput=false,
    final p=p_evp,
    final use_hInput=false,
    final h=h_evp_v)        "Model of ideal evaporator" annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        rotation=90,
        origin={0,-80})));

  replaceable Components.Boundaries.BaseClasses.partialMediaLibraryBoundary condenser(
    final avoid_events=true,
    final boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.Pressure,
    final boundaryType_S=TransHeat.Internals.Types.BoundaryStream.SpecificEnthalpy,
    final use_pInput=false,
    final p=p_cond,
    final use_hInput=false,
    final h=h_cond_v)       "Model of ideal condenser" annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        rotation=90,
        origin={0,80})));

  replaceable Components.Boundaries.BaseClasses.partialMediaLibraryBoundary
    adsorberInlet(
    final avoid_events=true,
    final boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.VolumeFlow,
    final boundaryType_S=TransHeat.Internals.Types.BoundaryStream.Temperature,
    final use_VFlowInput=true,
    final use_TInput=true)
    "Boundary model for adsorber inlet"
    annotation (Placement(transformation(extent={{70,-30},{50,-10}})));
  replaceable Components.Boundaries.BaseClasses.partialMediaLibraryBoundary
    adsorberOutlet(
    final avoid_events=true,
                   final boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.Pressure,
    final boundaryType_S=TransHeat.Internals.Types.BoundaryStream.Temperature,
    final p=1000000,
    final T=T_medium)  "Boundary model for adsorber outlet"
    annotation (Placement(transformation(extent={{70,10},{50,30}})));

  replaceable Components.Sensors.Fluid.BaseClasses.partialFlowSensor
    sensor_m_flow_evap(final avoid_events=true)
    "Mass flow sensor to measure evaporated mass flow rate"
    annotation (Placement(transformation(
        extent={{-6,-6},{6,6}},
        rotation=90,
        origin={0,-36})));
  replaceable Components.Sensors.Fluid.BaseClasses.partialFlowSensor
    sensor_m_flow_cond(final avoid_events=true)
    "Mass flow sensor to measure condensed mass flow rate"
    annotation (Placement(transformation(
        extent={{-6,-6},{6,6}},
        rotation=90,
        origin={0,36})));
  replaceable Components.Sensors.Fluid.BaseClasses.partialFlowSensor
    sensor_specificEnthalpy_cond(final avoid_events=true)
    "Specific enthalpy sensor to measure specific enthalpy entering condenser"
    annotation (Placement(transformation(
        extent={{-6,-6},{6,6}},
        rotation=90,
        origin={0,56})));

  Modelica.Blocks.Sources.RealExpression condenserValve(final y=openCondenser)
    "Status of condenser valve"
    annotation (Placement(transformation(extent={{-60,-12},{-40,8}})));
  Modelica.Blocks.Sources.RealExpression evaporatorValve(final y=openEvaporator)
    "Status of evaporator valve"
    annotation (Placement(transformation(extent={{-60,-2},{-40,-22}})));
  Modelica.Blocks.Sources.RealExpression volumeFlow(final y=V_flow_ads)
    "Status of volume flow of adsorber"
    annotation (Placement(transformation(extent={{100,-28},{80,-8}})));
  Modelica.Blocks.Sources.RealExpression inletTemperature(final y=T_ads)
    "Status of inlet temperature of adsorber"
    annotation (Placement(transformation(extent={{100,-18},{80,-38}})));

equation
  //
  // Connections of fluid ports
  //
  connect(evaporator.port, sensor_m_flow_evap.port_a) annotation (Line(
      points={{0,-80},{0,-42}},
      color={0,140,72},
      thickness=1));
  connect(sensor_m_flow_evap.port_b,adsorberBed. VLE_evaporator) annotation (
      Line(
      points={{0,-30},{0,-20}},
      color={0,140,72},
      thickness=1));
  connect(adsorberBed.VLE_condenser, sensor_m_flow_cond.port_a) annotation (
      Line(
      points={{0,20},{0,30}},
      color={0,140,72},
      thickness=1));
  connect(sensor_m_flow_cond.port_b, sensor_specificEnthalpy_cond.port_a)
    annotation (Line(
      points={{0,42},{0,50}},
      color={0,140,72},
      thickness=1));
  connect(sensor_specificEnthalpy_cond.port_b, condenser.port) annotation (Line(
      points={{0,62},{0,80}},
      color={0,140,72},
      thickness=1));
  connect(adsorberInlet.port,adsorberBed. liquid_a) annotation (Line(
      points={{60,-20},{40,-20},{40,-8},{20,-8}},
      color={28,108,200},
      thickness=1));
  connect(adsorberOutlet.port,adsorberBed. liquid_b) annotation (Line(
      points={{60,20},{40,20},{40,8.4},{20,8.4}},
      color={28,108,200},
      thickness=1));

  //
  // Connections of signals
  //
  connect(condenserValve.y,adsorberBed. statusValveCondenser) annotation (Line(
        points={{-39,-2},{-32,-2},{-32,-4},{-20,-4}}, color={0,0,127}));
  connect(evaporatorValve.y,adsorberBed. statusValveEvaporator) annotation (
      Line(points={{-39,-12},{-32,-12},{-32,-10},{-20,-10}}, color={0,0,127}));
  connect(volumeFlow.y, adsorberInlet.V_flow_input) annotation (Line(points={{79,-18},
          {74,-18},{74,-19},{61.2,-19}},      color={0,0,127}));
  connect(inletTemperature.y, adsorberInlet.T_input) annotation (Line(points={{79,
          -28},{74,-28},{74,-27},{61.2,-27}}, color={0,0,127}));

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
          textString="AdHT"),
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
          textString="T_h")}), Diagram(coordinateSystem(preserveAspectRatio=false)),
    Documentation(revisions="<html>
<ul>
  <li>
  January 28, 2021, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>", info="<html>
<p>
A short introduction.
</p>
<h4>Main equations</h4>
<p>
xxx
</p>
<h4>Assumptions and limitations</h4>
<p>
xxx
</p>
<h4>Typical use and important parameters</h4>
<p>
xxx
</p>
<h4>Options</h4>
<p>
xxx
</p>
<h4>Dynamics</h4>
<p>
Describe which states and dynamics are present in the model
and which parameters may be used to influence them.
This need not be added in partial classes.
</p>
<h4>Validation</h4>
<p>
Describe whether the validation was done using
analytical validation, comparative model validation
or empirical validation.
</p>
<h4>Implementation</h4>
<p>
xxx
</p>
<h4>References</h4>
<p>
xxx
</p>
</html>"));
end partialIdealHeatTransformer;
