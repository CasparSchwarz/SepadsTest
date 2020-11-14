within TransHeat.Components.ClosedAdsorbers.BaseClasses;
partial model partialAdsorber
  "Base model for all adsorber models"

  //
  // Definition of parameters
  //
  parameter Geometry.AdsorberGeometry adsorberGeometry
    "Adsorber geometry"
    annotation(Dialog(tab = "General", group = "General"),
               choicesAllMatching=true);

  parameter Integer nCells_sorbent(min=1)=nCells_wall
    "Discretization number of working pair cells (must be a facotr of nCells_wall)"
    annotation(Dialog(tab = "General", group = "Discretisation"));
  parameter Integer nCells_wall(min=1)=nCells_liquid
    "Discretization number of wall cells (must be a facotr of nCells_liquid)"
    annotation(Dialog(tab = "General", group = "Discretisation"));
  parameter Integer nCells_liquid(min=2)=2
    "Discretization number of liquid cells"
    annotation(Dialog(tab = "General", group = "Discretisation"));

  parameter Modelica.SIunits.Mass m_sorbent = 2.5
    "Mass of dry sorbent"
    annotation(Dialog(tab="General",group="Working Pair"));
  parameter Modelica.SIunits.SpecificHeatCapacity c_sorbent = 1000
    "Constant heat capacity of sorbent"
    annotation(Dialog(tab="General",group="Working Pair"));

 parameter Boolean enableHeatPort = false
   "= true, if heat port to environment is enabled"
    annotation(Dialog(tab = "General", group = "Heat transfer and pressure drop"));
 parameter Internals.Types.BalancingWallElement balancingWallElement=
   Internals.Types.BalancingWallElement.NS
   "Balancing method for wall cell"
    annotation(Dialog(tab = "General", group = "Heat transfer and pressure drop"));

  parameter Boolean type_initial = true
    "= true, if xInitial is used otherwise pInitial is used"
    annotation(Dialog(group = "Working Pair Cell", tab = "Initialisation"),
      choices(choice=true "Use loading (x) as initilization parameter",
      choice=false "Use pressure (p) as initilization parameter"));
  parameter Modelica.SIunits.Pressure pInitial = 100
    "Initial value for equilibrium pressure"
    annotation(Dialog(group = "Working Pair Cell", tab = "Initialisation",
      enable = not type_initial));
  parameter Modelica.SIunits.Temperature TInitial = 298.15
    "Initial value for equilibrium temperature"
    annotation(Dialog(group = "Working Pair Cell", tab = "Initialisation"));
  parameter Real xInitial(unit="kg/kg") = 0.2
    "Initial value for equilibrium loading"
    annotation(Dialog(group = "Working Pair Cell", tab = "Initialisation"),
      enable = type_initial);

  parameter Boolean fixed_startValues = true
    "= true, if fixed start values are assumed for state variables"
    annotation(Dialog(group = "Heat Exchanger", tab = "Initialisation"));
  parameter Modelica.SIunits.MassFlowRate m_flowInitial = 1e-4
    "Start value for mass flow rate"
    annotation(Dialog(group = "Heat Exchanger", tab = "Initialisation"));
  parameter Modelica.SIunits.Temperature TInitial_wallCell1 = 293.15
    "Initial value for wall temperature of cell 1"
    annotation(Dialog(group = "Heat Exchanger", tab = "Initialisation"));
  parameter Modelica.SIunits.Temperature TInitial_wallCellN = 313.15
    "Initial value for wall temperature of cell N"
    annotation(Dialog(group = "Heat Exchanger", tab = "Initialisation"));
  parameter Modelica.SIunits.Temperature TInitial_liquidCell1=283.15
    "Initial value for liquid temperature of cell 1"
    annotation(Dialog(group = "Heat Exchanger", tab = "Initialisation"));
  parameter Modelica.SIunits.Temperature TInitial_liquidCellN=303.15
    "Initial value for liquid temperature of cell n"
    annotation(Dialog(group = "Heat Exchanger", tab = "Initialisation"));
  parameter Modelica.SIunits.MassFraction[liquidType.nc-1] xiInitial=
    liquidType.xi_default
    "Initial value for mass fraction"
    annotation(Dialog(group = "Heat Exchanger", tab = "Initialisation"));

  parameter Boolean steadyStateContinuity_WP = false
    "Handling of the continuity equation for the working pair"
    annotation(Dialog(tab = "Advanced", group = "Numerics"));
  parameter Boolean steadyStateContinuity_HX = true
    "Handling of the continuity equation for the heat exchanger"
    annotation(Dialog(tab = "Advanced", group = "Numerics"));
  parameter Boolean steadyStateEnergy_HX = false
    "Handling of the energy equation for the heat exchanger"
    annotation(Dialog(tab = "Advanced", group = "Numerics"));

  parameter Boolean use_state_pT = false
    "= true, if sorptive is calculated by p and T (may be numerically difficult)"
    annotation(Dialog(tab="Advanced",group="Fluid properties"));

  parameter Boolean use_stateLimiter = true
    "= true, if limiter is used for pressure of media object *_pT"
    annotation(Dialog(group = "Numerics", tab = "Advanced",
      enable = use_state_pT));

  parameter Modelica.SIunits.Pressure p_min = 10
    "Minimal pressure used as state variable for *_pT media models"
    annotation(Dialog(tab = "Advanced", group = "Limits",
      enable = use_state_pT and use_stateLimiter));

  parameter TILMedia.LiquidTypes.BaseLiquid
    liquidType = sim.liquidType1
    "Liquid type"
    annotation(Dialog(tab = "SIM", group = "SIM"),choices(
               choice = sim.liquidType1 "Liquid 1 as defined in SIM",
               choice = sim.liquidType2 "Liquid 2 as defined in SIM",
               choice = sim.liquidType3 "Liquid 3 as defined in SIM"));
  parameter TILMedia.VLEFluidTypes.BaseVLEFluid
    vleType = sim.vleFluidType1
    "VLE type"
    annotation(Dialog(tab = "SIM", group = "SIM"),choices(
               choice = sim.liquidType1 "Liquid 1 as defined in SIM",
               choice = sim.liquidType2 "Liquid 2 as defined in SIM",
               choice = sim.liquidType3 "Liquid 3 as defined in SIM"));

  //
  // Definition of system information manager
  //
protected
  outer TIL.SystemInformationManager sim
    "System information manager"
     annotation(Placement(transformation(extent={{80,80},{100,100}},
                                                                  rotation=0)));

  //
  // Definition of models
  //
public
  replaceable model WorkingPair =
    Media.WorkingPair.SingleComponent.H2O_AQSOAZ02_Goldsworthy
    constrainedby Media.WorkingPair.BaseClasses.partialWorkingPair
    "Working pair model"
    annotation(Dialog(tab="General",group="Working Pair"),
      choicesAllMatching = true);

  replaceable model WallMaterial =
    TILMedia.SolidTypes.TILMedia_Steel
    constrainedby TILMedia.SolidTypes.BaseSolid
    "Wall solid type"
    annotation(Dialog(tab = "SIM", group = "SIM"),
               choicesAllMatching=true);

  replaceable model WorkingPairHeatTransfer =
    TransHeat.Components.HeatTransfers.HeatTransferPhenomena.ConstantAlpha
    constrainedby
    TransHeat.Components.HeatTransfers.HeatTransferPhenomena.PartialHeatTransfer
    "Heat transfer model between working pair and heat exchanger"
    annotation(Dialog(tab = "General", group = "Heat transfer and pressure drop"),
               choices(choice(redeclare model WorkingPairHeatTransfer =
            TransHeat.Components.HeatTransfers.HeatTransferPhenomena.ConstantAlpha
                         "WP heat transfer | Heat transfer model with constant heat transfer coefficient alpha"),
                       choice(redeclare model WorkingPairHeatTransfer =
            TransHeat.Components.HeatTransfers.HeatTransferPhenomena.ConstantAlphaA
                         "WP heat transfer | Heat transfer model with constant heat transfer coefficient alphaA")));

  replaceable model WallHeatTransferModel_NS =
    TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Wall.ConstantR
    constrainedby
    TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.BaseClasses.PartialWallHeatTransfer
    "Heat transfer model for north-south direction of wall"
    annotation(Dialog(tab = "General", group = "Heat transfer and pressure drop"),
               choices(choice(redeclare model WallHeatTransferModel_NS =
            TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Wall.ConstantR
                         "Heat exchanger wall | Constant heat transfer resistance of entire wall"),
                       choice(redeclare model WallHeatTransferModel_NS =
            TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Wall.LambdaPlain_GeometryBased
                         "Heat exchanger wall | Geometry-based heat transfer coefficient for plain heat flow"),
                       choice(redeclare model WallHeatTransferModel_NS =
            TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Wall.LambdaCircular_GeometryBased
                         "Heat exchanger wall | Geometry-based heat transfer coefficient for circular heat flow")));

  replaceable model WallHeatTransferModel_WE =
    TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Wall.ConstantR
    constrainedby
    TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.BaseClasses.PartialWallHeatTransfer
     "Heat transder model for west-east direction of wall"
    annotation(Dialog(tab = "General", group = "Heat transfer and pressure drop"),
               choices(choice(redeclare model WallHeatTransferModel_WE =
            TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Wall.ConstantR
                         "Heat exchanger wall | Constant heat transfer resistance of entire wall"),
                       choice(redeclare model WallHeatTransferModel_WE =
            TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Wall.LambdaPlain_GeometryBased
                         "Heat exchanger wall | Geometry-based heat transfer coefficient for plain heat flow"),
                       choice(redeclare model WallHeatTransferModel_WE =
            TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Wall.LambdaCircular_GeometryBased
                         "Heat exchanger wall | Geometry-based heat transfer coefficient for circular heat flow")));

  replaceable model TubeSideHeatTransferModel =
    TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Liquid.ConstantAlphaA
    constrainedby
    TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.BaseClasses.PartialLiquidHeatTransfer
    "Tube side heat transfer model"
    annotation(Dialog(tab = "General",
                      group = "Heat transfer and pressure drop"),
               choices(choice(redeclare model TubeSideHeatTransferModel =
            TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Liquid.ConstantAlpha
                         "Liquid heat transfer | Constant alpha for each cell"),
                       choice(redeclare model TubeSideHeatTransferModel =
            TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Liquid.ConstantAlphaA
                         "Liquid heat transfer | Constant alphaA for entire tube"),
                       choice(redeclare model TubeSideHeatTransferModel =
            TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Liquid.SiederTate
                         "Liquid heat transfer | Sieder-Tate correlation"),
                       choice(redeclare model TubeSideHeatTransferModel =
            TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Liquid.Schmidt
                         "Liquid heat transfer | Schmidt-Korrelation")));

  replaceable model PressureDropModel =
    TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.PressureDrop.ZeroPressureDrop
    constrainedby
    TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.BaseClasses.PartialPressureDrop
    "Pressure drop model"
    annotation(Dialog(tab = "General",
                      group = "Heat transfer and pressure drop"),
               choices(choice(redeclare model PressureDropModel =
            TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.PressureDrop.ZeroPressureDrop
                         "Liquid pressure drop | Zero pressure drop (e.g. 0 Pa)"),
                       choice(redeclare model PressureDropModel =
            TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.PressureDrop.ConstantPressureDrop
                         "Liquid pressure drop | Constant pressure drop for entire tube")));

  HeatExchangers.Liquid.VariableDisrectisation heatExchanger(
    final nCells_wall=nCells_wall,
    final nCells_liquid=nCells_liquid,
    final balancingWallElement=balancingWallElement,
    final calc_fluidProperties=true,
    redeclare final model TubeSideHeatTransferModel =
        TubeSideHeatTransferModel,
    redeclare final model HeatTransferModel_NS = WallHeatTransferModel_NS,
    final liquidType=liquidType,
    final fixed_startValues=fixed_startValues,
    final m_flowInitial=m_flowInitial,
    final TInitial_wallCell1=TInitial_wallCell1,
    final TInitial_wallCellN=TInitial_wallCellN,
    final TInitial_liquidCell1=TInitial_liquidCell1,
    final TInitial_liquidCellN=TInitial_liquidCellN,
    final steadyStateContinuity=steadyStateContinuity_HX,
    final steadyStateEnergy=steadyStateEnergy_HX,
    redeclare final model WallMaterial = WallMaterial,
    redeclare final model HeatTransferModel_WE = WallHeatTransferModel_WE,
    redeclare final model PressureDropModel = PressureDropModel,
    final tubeGeometry(
      d_inner=adsorberGeometry.d_inner_hx,
      d_outer=adsorberGeometry.d_outer_hx,
      length=adsorberGeometry.length_hx,
      length_heatTransfer = adsorberGeometry.length_heatTransfer_hx,
      nParallelTubes=adsorberGeometry.nParallelTubes_hx,
      wallThickness = adsorberGeometry.wallThickness_hx,
      innerCrossSectionalArea = adsorberGeometry.innerCrossSectionalArea_hx,
      outerCrossSectionalArea = adsorberGeometry.outerCrossSectionalArea_hx,
      wallCrossSectionalArea = adsorberGeometry.wallCrossSectionalArea_hx,
      innerVolume = adsorberGeometry.innerVolume_hx,
      outerVolume = adsorberGeometry.outerVolume_hx,
      wallVolume = adsorberGeometry.wallVolume_hx,
      innerHeatTransferArea = adsorberGeometry.innerHeatTransferArea_hx,
      outerHeatTransferArea = adsorberGeometry.outerHeatTransferArea_hx))
    "Heat exchanger model" annotation (Placement(transformation(
        extent={{-20,-10},{20,10}},
        rotation=90,
        origin={70,0})));

  Cells.WorkingPair.WorkingPairCell[nCells_sorbent] workingPairCell(
    each final m_sorbent=m_sorbent/nCells_sorbent,
    each final type_initial=type_initial,
    each final pInitial=pInitial,
    each final TInitial=TInitial,
    each final xInitial=xInitial,
    each final vleType=vleType,
    redeclare each final model WorkingPair = WorkingPair,
    each final use_state_pT=use_state_pT,
    each final use_stateLimiter=use_stateLimiter,
    each final steadyStateContinuity=steadyStateContinuity_WP,
    each final p_min=p_min,
    each final c_sorbent=c_sorbent) "Working pair cell" annotation (Placement(
        transformation(
        extent={{20,20},{-20,-20}},
        rotation=90,
        origin={0,0})));

  HeatTransfers.HeatTransfer heatTransfer(
    final n_A=nCells_sorbent,
    final n_B=nCells_wall,
    redeclare final model HeatTransfer = WorkingPairHeatTransfer)
    "Heat transfer between working pair cell and heat exchanger"
    annotation (Placement(transformation(extent={{30,-6},{50,6}})));

  SplitterJunctions.VLESplitterJunction vLeSplitterJunction_A(
    final n=nCells_sorbent,
    final vleType=vleType)
    "VLE splitter and junction model: Used for numerical reasons"
    annotation (Placement(transformation(extent={{-10,-20},{10,20}},
      rotation=90, origin={0,80})));
  SplitterJunctions.VLESplitterJunction vLeSplitterJunction_B(
    final n=nCells_sorbent,
    final vleType=vleType)
    "VLE splitter and junction model: Used for numerical reasons"
    annotation (Placement(transformation(extent={{-10,-20},{10,20}},
      rotation=270,origin={0,-80})));

  //
  // Definition of connectors
  //
  TIL.Connectors.HeatPort heatPort if enableHeatPort
  "Heat port to environment"
    annotation (Placement(transformation(extent={{-110,-10},{-90,10}})));
  TIL.Connectors.VLEFluidPort vlePortB(
    final vleFluidType=vleType)
    "VLE port B"
    annotation (Placement(transformation(extent={{-10,-90},{10,-110}})));
  TIL.Connectors.VLEFluidPort vlePortA(
    final vleFluidType=vleType)
    "VLE port A"
    annotation (Placement(transformation(extent={{-10,90},{10,110}})));
  TIL.Connectors.LiquidPort liquidPortA(
    final liquidType=liquidType) "Liquid port A"
    annotation (Placement(transformation(extent={{90,-50},{110,-30}})));
  TIL.Connectors.LiquidPort liquidPortB(
    final liquidType=liquidType)
    "Liquid port B"
    annotation (Placement(transformation(extent={{90,30},{110,50}})));

equation
  //
  // Connections
  //
  connect(vlePortA, vLeSplitterJunction_A.vLeFluidPortA) annotation (Line(
      points={{0,100},{0,90}},
      color={153,204,0},
      thickness=0.5));
  connect(vLeSplitterJunction_B.vLeFluidPortA, vlePortB) annotation (Line(
      points={{0,-90},{0,-100}},
      color={153,204,0},
      thickness=0.5));
  connect(liquidPortA, heatExchanger.portA) annotation (Line(
      points={{100,-40},{70,-40},{70,-20}},
      color={0,170,238},
      thickness=0.5));
  connect(heatExchanger.portB, liquidPortB) annotation (Line(
      points={{70,20},{70,40},{100,40}},
      color={0,170,238},
      thickness=0.5));
  connect(heatExchanger.heatPort, heatTransfer.heatPortB) annotation (Line(
      points={{65,0},{50,0}},
      color={204,0,0},
      thickness=0.5));
  connect(heatTransfer.heatPortA, workingPairCell.heatPortB) annotation (Line(
      points={{30,0},{22,0},{22,-7.77156e-016},{12,-7.77156e-016}},
      color={204,0,0},
      thickness=0.5));

  //
  // Annotations
  //
  annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
        Rectangle(
          extent={{-100,60},{100,-60}},
          lineColor={0,0,0},
          lineThickness=1),
        Line(
          points={{100,40},{-80,40},{80,0},{-80,-40},{100,-40}},
          color={0,0,0},
          thickness=1),
        Ellipse(
          extent={{-74,42},{-80,48}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-14,42},{-20,48}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-26,42},{-32,48}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-38,42},{-44,48}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-50,42},{-56,48}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-62,42},{-68,48}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{58,42},{52,48}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{46,42},{40,48}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{34,42},{28,48}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{22,42},{16,48}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{10,42},{4,48}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-2,42},{-8,48}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{70,42},{64,48}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{82,42},{76,48}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{82,-48},{76,-42}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{70,-48},{64,-42}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{58,-48},{52,-42}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{46,-48},{40,-42}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{34,-48},{28,-42}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{22,-48},{16,-42}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{10,-48},{4,-42}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-2,-48},{-8,-42}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-14,-48},{-20,-42}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-26,-48},{-32,-42}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-38,-48},{-44,-42}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-50,-48},{-56,-42}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-62,-48},{-68,-42}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-74,-48},{-80,-42}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{88,-38},{82,-32}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{76,-38},{70,-32}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{64,-38},{58,-32}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{52,-38},{46,-32}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{40,-38},{34,-32}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{28,-38},{22,-32}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{16,-38},{10,-32}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{4,-38},{-2,-32}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-8,-38},{-14,-32}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-20,-38},{-26,-32}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-32,-38},{-38,-32}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-44,-40},{-50,-34}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-44,34},{-50,40}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-32,32},{-38,38}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-20,32},{-26,38}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-8,32},{-14,38}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{4,32},{-2,38}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{16,32},{10,38}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{28,32},{22,38}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{40,32},{34,38}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{52,32},{46,38}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{64,32},{58,38}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{76,32},{70,38}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{88,32},{82,38}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-66,30},{-72,36}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-52,26},{-58,32}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-36,22},{-42,28}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-18,18},{-24,24}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-4,14},{-10,20}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{12,10},{6,16}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{30,6},{24,12}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{44,2},{38,8}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{60,-2},{54,4}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-8,24},{-14,30}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{6,20},{0,26}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{22,16},{16,22}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{38,12},{32,18}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{52,8},{46,14}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{68,4},{62,10}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-66,-36},{-72,-30}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-52,-32},{-58,-26}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-36,-28},{-42,-22}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-18,-24},{-24,-18}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-4,-20},{-10,-14}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{12,-16},{6,-10}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{30,-12},{24,-6}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{44,-8},{38,-2}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{68,-10},{62,-4}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{52,-14},{46,-8}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{38,-18},{32,-12}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{24,-22},{18,-16}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{6,-26},{0,-20}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-8,-30},{-14,-24}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid)}),                      Diagram(
        coordinateSystem(preserveAspectRatio=false)));
end partialAdsorber;
