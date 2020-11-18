within TransHeat.Components.HeatExchangers.EvaporatorCondenser;
model VariableDisrectisation
  "Tube model with variable discretisation for liquid and wall cell"

  //
  // Definition of parameters
  //
  parameter Integer nPorts_Vapour=0
    "Number of VLE ports for vapour"
    annotation (Dialog(connectorSizing=true));
  parameter Integer nPorts_Liquid=0
    "Number of VLE ports for liquid"
    annotation (Dialog(connectorSizing=true));

  parameter Integer nCells_wall(min=1)=nCells_liquid
    "Discretization number of wall cells (must be a facotr of nCells_liquid"
    annotation(Dialog(tab = "General", group = "Discretisation"));
  parameter Integer nCells_liquid(min=2)=2
    "Discretization number of liquid cells"
    annotation(Dialog(tab = "General", group = "Discretisation"));

  parameter Modelica.SIunits.Volume volumeVLE = 0.005
    "Fluid volume of VLE (i.e. volume of component)"
    annotation(Dialog(group = "Geometry", tab = "General"));
  parameter Modelica.SIunits.Area areaVLE = 0.03
    "Base area of VLE component"
    annotation(Dialog(group = "Geometry", tab = "General"));

 parameter Internals.Types.BalancingWallElement balancingWallElement=
   Internals.Types.BalancingWallElement.NS
   "Balancing method for wall cell"
    annotation(Dialog(tab = "General", group = "Heat transfer and pressure drop"));

  parameter TILMedia.LiquidTypes.BaseLiquid liquidType = sim.liquidType1
    "Liquid type"
    annotation (Dialog(tab = "SIM",group = "SIM"),choices(
                choice=sim.liquidType1 "Liquid 1 as defined in SIM",
                choice=sim.liquidType2 "Liquid 2 as defined in SIM",
                choice=sim.liquidType3 "Liquid 3 as defined in SIM"));

  parameter TILMedia.VLEFluidTypes.BaseVLEFluid
    vleType = sim.vleFluidType1
    "VLE type"
    annotation(Dialog(tab = "SIM", group = "SIM"),choices(
               choice = sim.vleFluidType1 "VLE 1 as defined in SIM",
               choice = sim.vleFluidType2 "VLE 2 as defined in SIM",
               choice = sim.vleFluidType3 "VLE 3 as defined in SIM"));

  parameter Boolean fixed_startValues = true
    "= true, if fixed start values are assumed for state variables"
    annotation(Dialog(group = "General", tab = "Initialisation"));

  parameter Modelica.SIunits.MassFlowRate m_flowInitial = 1e-4
    "Start value for mass flow rate"
    annotation(Dialog(group = "Initialisation", tab = "Initialisation"));
  parameter Modelica.SIunits.Temperature TInitial_VLE = 298.15
    "Initial value for equilibrium temperature of VLE"
    annotation(Dialog(group = "Initialisation", tab = "Initialisation"));
  parameter Modelica.SIunits.Temperature TInitial_wallCell1 = 293.15
    "Initial value for wall temperature of cell 1"
    annotation(Dialog(group = "Initialisation", tab = "Initialisation"));
  parameter Modelica.SIunits.Temperature TInitial_wallCellN = 313.15
    "Initial value for wall temperature of cell N"
    annotation(Dialog(group = "Initialisation", tab = "Initialisation"));
  parameter Modelica.SIunits.Temperature TInitial_liquidCell1=283.15
    "Initial value for liquid temperature of cell 1"
    annotation(Dialog(group = "Initialisation", tab = "Initialisation"));
  parameter Modelica.SIunits.Temperature TInitial_liquidCellN=303.15
    "Initial value for liquid temperature of cell n"
    annotation(Dialog(group = "Initialisation", tab = "Initialisation"));
  parameter Modelica.SIunits.Density dInitial_VLE = 600
    "Initial value for equilibrium density of VLE"
    annotation(Dialog(group = "Initialisation", tab = "Initialisation"));
  parameter Modelica.SIunits.MassFraction[liquidType.nc-1] xiInitial=
    liquidType.xi_default
    "Initial value for mass fraction"
    annotation(Dialog(group = "Initialisation", tab = "Initialisation"));

  parameter Boolean use_stateLimiter = true
    "= true, if specific enthalpy of vapour and liquid port is limited (i.e.
    vapour port is slightly overheated and liquid port is slightly supercooled)"
    annotation(Dialog(group = "Numerics", tab = "Advanced"));
  parameter Boolean steadyStateContinuity = true
    "Handling of the continuity equation"
    annotation(Dialog(tab = "Advanced", group = "Numerics"));
  parameter Boolean steadyStateEnergy = false
    "Handling of the energy equation"
    annotation(Dialog(tab = "Advanced", group = "Numerics"));

  parameter Modelica.SIunits.SpecificEnthalpy dh_VLE = 10
    "Specific enthalpy used for superheating and supercooling for VLE-ports"
    annotation(Dialog(tab = "Advanced", group = "Limits",
      enable = use_stateLimiter));

  //
  // Definition of inner parameters
  //
  inner replaceable parameter
    Geometry.EvpConGeometry evpConGeometry
    constrainedby Geometry.EvpConGeometry
    "Evaporator/Condenser geometry"
    annotation(Dialog(tab = "General", group = "Geometry"),
               choicesAllMatching=true);

  //
  // Definition of system information manager
  //
protected
  outer TIL.SystemInformationManager sim
    "System information manager"
     annotation(Placement(transformation(extent={{60,20},{80,40}},rotation=0)));

  //
  // Definition of models
  //
public
  replaceable model WallMaterial =
    TILMedia.SolidTypes.TILMedia_Steel
    constrainedby TILMedia.SolidTypes.BaseSolid
    "Wall solid type"
    annotation(Dialog(tab = "SIM", group = "SIM"),
               choicesAllMatching=true);

  replaceable model VLESideHeatTransferModel =
    TransHeat.Components.HeatTransfers.HeatTransferPhenomena.ConstantAlpha
    constrainedby
    TransHeat.Components.HeatTransfers.HeatTransferPhenomena.PartialHeatTransfer
    "Heat transfer model"
    annotation(Dialog(tab = "General", group = "Heat transfer and pressure drop"),
               choices(choice(redeclare model VLESideHeatTransferModel =
            TransHeat.Components.HeatTransfers.HeatTransferPhenomena.ConstantAlpha
                         "VLE Heat transfer | Heat transfer model with constant heat transfer coefficient alpha"),
                       choice(redeclare model VLESideHeatTransferModel =
            TransHeat.Components.HeatTransfers.HeatTransferPhenomena.ConstantAlphaA
                         "VLE Heat transfer | Heat transfer model with constant heat transfer coefficient alphaA")));

  replaceable model TubeSideHeatTransferModel =
    TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Liquid.ConstantAlphaA
    constrainedby
    TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.BaseClasses.PartialLiquidHeatTransfer
    "Tube side heat transfer model"
    annotation(Dialog(tab = "General",
                      group = "Heat transfer and pressure drop"),
               choices(choice(redeclare model TubeSideHeatTransferModel =
            TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Liquid.ConstantAlpha
                         "Liquid heat exchanger | Constant alpha for each cell"),
                       choice(redeclare model TubeSideHeatTransferModel =
            TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Liquid.ConstantAlphaA
                         "Liquid heat exchanger | Constant alphaA for entire tube"),
                       choice(redeclare model TubeSideHeatTransferModel =
            TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Liquid.SiederTate
                         "Liquid heat exchanger | Sieder-Tate correlation"),
                       choice(redeclare model TubeSideHeatTransferModel =
            TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Liquid.Schmidt
                         "Liquid heat exchanger | Schmidt-Korrelation")));

  replaceable model HeatTransferModel_NS =
    TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Wall.ConstantR
    constrainedby
    TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.BaseClasses.PartialWallHeatTransfer
    "Heat transfer model for north-south direction of wall"
    annotation(Dialog(tab = "General", group = "Heat transfer and pressure drop"),
               choices(choice(redeclare model HeatTransferModel_NS =
            TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Wall.ConstantR
                         "Liquid heat exchanger wall | Constant heat transfer resistance of entire wall"),
                       choice(redeclare model HeatTransferModel_NS =
            TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Wall.LambdaPlain_GeometryBased
                         "Liquid heat exchanger wall | Geometry-based heat transfer coefficient for plain heat flow"),
                       choice(redeclare model HeatTransferModel_NS =
            TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Wall.LambdaCircular_GeometryBased
                         "Liquid heat exchanger wall | Geometry-based heat transfer coefficient for circular heat flow")));


  replaceable model HeatTransferModel_WE =
    TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Wall.ConstantR
    constrainedby
    TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.BaseClasses.PartialWallHeatTransfer
     "Heat transder model for west-east direction of wall"
    annotation(Dialog(tab = "General", group = "Heat transfer and pressure drop"),
               choices(choice(redeclare model HeatTransferModel_WE =
            TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Wall.ConstantR
                         "Liquid heat exchanger wall | Constant heat transfer resistance of entire wall"),
                       choice(redeclare model HeatTransferModel_WE =
            TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Wall.LambdaPlain_GeometryBased
                         "Liquid heat exchanger wall | Geometry-based heat transfer coefficient for plain heat flow"),
                       choice(redeclare model HeatTransferModel_WE =
            TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Wall.LambdaCircular_GeometryBased
                         "Liquid heat exchanger wall | Geometry-based heat transfer coefficient for circular heat flow")));

  replaceable model PressureDropModel =
    TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.PressureDrop.ZeroPressureDrop
    constrainedby
    TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.BaseClasses.PartialPressureDrop
    "Pressure drop model"
    annotation(Dialog(tab = "General",
                      group = "Heat transfer and pressure drop"),
               choices(choice(redeclare model PressureDropModel =
            TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.PressureDrop.ZeroPressureDrop
                         "Liquid heat exchanger | Zero pressure drop (e.g. 0 Pa)"),
                       choice(redeclare model PressureDropModel =
            TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.PressureDrop.ConstantPressureDrop
                         "Liquid heat exchanger | Constant pressure drop for entire tube")));

  Liquid.VariableDisrectisation tube(
    final nCells_wall=nCells_wall,
    final nCells_liquid=nCells_liquid,
    final balancingWallElement=balancingWallElement,
    final calc_fluidProperties=true,
    final tubeGeometry(
      d_inner=evpConGeometry.d_inner,
      d_outer=evpConGeometry.d_outer,
      length=evpConGeometry.length,
      length_heatTransfer=evpConGeometry.length_heatTransfer,
      nParallelTubes=evpConGeometry.nParallelTubes,
      wallThickness=evpConGeometry.wallThickness,
      innerCrossSectionalArea=evpConGeometry.innerCrossSectionalArea,
      outerCrossSectionalArea=evpConGeometry.outerCrossSectionalArea,
      wallCrossSectionalArea=evpConGeometry.wallCrossSectionalArea,
      innerVolume=evpConGeometry.innerVolume,
      outerVolume=evpConGeometry.outerVolume,
      wallVolume=evpConGeometry.wallVolume,
      innerHeatTransferArea=evpConGeometry.innerHeatTransferArea,
      outerHeatTransferArea=evpConGeometry.outerHeatTransferArea),
    final liquidType=liquidType,
    final fixed_startValues=fixed_startValues,
    final m_flowInitial=m_flowInitial,
    final TInitial_wallCell1=TInitial_wallCell1,
    final TInitial_wallCellN=TInitial_wallCellN,
    final TInitial_liquidCell1=TInitial_liquidCell1,
    final TInitial_liquidCellN=TInitial_liquidCellN,
    final xiInitial=xiInitial,
    final steadyStateContinuity=steadyStateContinuity,
    final steadyStateEnergy=steadyStateEnergy,
    redeclare final model WallMaterial = WallMaterial,
    redeclare final model TubeSideHeatTransferModel =
      TubeSideHeatTransferModel,
    redeclare final model HeatTransferModel_NS = HeatTransferModel_NS,
    redeclare final model HeatTransferModel_WE = HeatTransferModel_WE,
    redeclare final model PressureDropModel = PressureDropModel)
    "Heat exchanger tube including fluid and wall cells"
    annotation (Placement(transformation(extent={{30,-6},{50,6}})));

  PhaseSeperators.IdealVLEPhaseSeparator phaseSeparator(
    final volume=volumeVLE,
    final area=areaVLE,
    final fixed_startValues=fixed_startValues,
    final TInitial=TInitial_VLE,
    final dInitial=dInitial_VLE,
    final use_stateLimiter=use_stateLimiter,
    dh=dh_VLE,
    nPorts_Vapour=nPorts_Vapour,
    nPorts_Liquid=nPorts_Liquid,
    final vleType=vleType)       "Phase seperator model"
    annotation (Placement(transformation(extent={{-10,10},{10,30}})));

  HeatTransfers.HeatTransfer heatTransfer_TubeVLE(final n_A=1, final n_B=
        nCells_wall,
    final use_alphaA_input=false,
    redeclare final model HeatTransfer = VLESideHeatTransferModel)
                     "Heat transfer between tube and VLE volume"
    annotation (Placement(transformation(extent={{10,16},{30,24}})));

  //
  // Definition of connectors
  //
  TIL.Connectors.LiquidPort portA(
    final liquidType = liquidType,
    m_flow(final start = m_flowInitial))
    "Fluid portA"
    annotation(Placement(transformation(extent={{-90,-10},{-70,10}},
               rotation=0),iconTransformation(extent={{-90,-10},{-70,10}})));

  TIL.Connectors.LiquidPort portB(
    final liquidType = liquidType,
    m_flow(final start = -m_flowInitial))
    "Fluid portB"
    annotation(Placement(transformation(extent={{70,-10},{90,10}},rotation=0),
               iconTransformation(extent={{70,-10},{90,10}})));

  TIL.Connectors.VLEFluidPort[nPorts_Vapour] vlePortVapour(
    each final vleFluidType=vleType)
    "VLE port for vapour"
    annotation (Placement(transformation(extent={{-10,30},{10,50}}),
        iconTransformation(extent={{-10,30},{10,50}})));

  TIL.Connectors.VLEFluidPort[nPorts_Liquid] vlePortLiquid(
    each final vleFluidType=vleType)
    "VLE port for liquid"
    annotation (Placement(transformation(extent={{-10,-30},{10,-50}}),
        iconTransformation(extent={{-10,-30},{10,-50}})));

equation
  //
  // Assertions
  //
  if nCells_wall < nCells_liquid then
    assert(rem(nCells_liquid, nCells_wall) == 0,
      "Number of wall cells must be factor of number of liquid cells!");

  elseif nCells_wall > nCells_liquid then
    assert(rem(nCells_wall, nCells_liquid) == 0,
      "Number of wall cells must be factor of number of liquid cells!");

  end if;

  //
  // Connection of fluid ports
  //
  connect(portA, tube.portA) annotation (Line(
      points={{-80,0},{30,0}},
      color={0,170,238},
      thickness=0.5));
  connect(tube.portB, portB) annotation (Line(
      points={{50,0},{80,0}},
      color={0,170,238},
      thickness=0.5));
  connect(vlePortLiquid, phaseSeparator.vlePortLiquid) annotation (Line(
      points={{0,-40},{0,11}},
      color={153,204,0},
      thickness=0.5));
  connect(phaseSeparator.vlePortVapour, vlePortVapour) annotation (Line(
      points={{0,29},{0,40}},
      color={153,204,0},
      thickness=0.5));

  //
  // Connection of heat ports
  //
  connect(phaseSeparator.heatPort, heatTransfer_TubeVLE.heatPortA[1])
    annotation (Line(
      points={{6,20},{10,20}},
      color={204,0,0},
      thickness=0.5));
  connect(heatTransfer_TubeVLE.heatPortB, tube.heatPort) annotation (Line(
      points={{30,20},{40,20},{40,3}},
      color={204,0,0},
      thickness=0.5));

  //
  // Annotations
  //
  annotation (Icon(coordinateSystem(preserveAspectRatio=false, extent={{-80,-40},
            {80,40}}),                                          graphics={
        Text(
          extent={{-60,30},{-40,10}},
          lineColor={0,0,0},
          lineThickness=1,
          fillColor={255,255,255},
          fillPattern=FillPattern.None,
          fontSize=20,
          textString="1"),
        Text(
          extent={{40,30},{60,10}},
          lineColor={0,0,0},
          lineThickness=1,
          fillColor={255,255,255},
          fillPattern=FillPattern.None,
          fontSize=20,
          textString="n"),
        Line(
          points={{0,40},{0,22},{-2,14},{2,0},{-2,-14},{2,-24},{0,-40}},
          color={0,0,0},
          smooth=Smooth.Bezier),
        Rectangle(
          extent={{-80,-2},{80,-40}},
          lineColor={28,108,200},
          lineThickness=0.5,
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Polygon(
          points={{-80,-12},{-80,8},{-54,-2},{-36,0},{-6,6},{14,-2},{42,4},{74,4},
              {80,-8},{-80,-12}},
          lineColor={28,108,200},
          lineThickness=0.5,
          smooth=Smooth.Bezier,
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Rectangle(
          extent={{-80,40},{80,-40}},
          lineColor={0,0,0},
          lineThickness=1),
        Polygon(
          points={{-20,4},{-20,4},{-32,18},{-8,18},{-20,4}},
          lineColor={0,0,0},
          lineThickness=0.5),
        Ellipse(
          extent={{-66,38},{-78,26}},
          lineColor={28,108,200},
          lineThickness=0.5,
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-28,38},{-40,26}},
          lineColor={28,108,200},
          lineThickness=0.5,
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-12,38},{-24,26}},
          lineColor={28,108,200},
          lineThickness=0.5,
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{16,22},{4,10}},
          lineColor={28,108,200},
          lineThickness=0.5,
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{28,38},{16,26}},
          lineColor={28,108,200},
          lineThickness=0.5,
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{36,22},{24,10}},
          lineColor={28,108,200},
          lineThickness=0.5,
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-58,24},{-70,12}},
          lineColor={28,108,200},
          lineThickness=0.5,
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{74,38},{62,26}},
          lineColor={28,108,200},
          lineThickness=0.5,
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{48,38},{36,26}},
          lineColor={28,108,200},
          lineThickness=0.5,
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid)}),                      Diagram(
        coordinateSystem(preserveAspectRatio=false, extent={{-80,-40},{80,40}})));
end VariableDisrectisation;
