within TransHeat.WillBeRemoved.C_old.HeatExchangers.Liquid;
model VariableDisrectisation
  "Tube model with variable discretisation for liquid and wall cell"

  //
  // Definition of parameters
  //
  parameter Integer nCells_wall(min=1)=nCells_liquid
    "Discretization number of wall cells (must be a facotr of nCells_liquid"
    annotation(Dialog(tab = "General", group = "Discretisation"));
  parameter Integer nCells_liquid(min=2)=2
    "Discretization number of liquid cells"
    annotation(Dialog(tab = "General", group = "Discretisation"));

 parameter Internals.Types.BalancingWallElement balancingWallElement=
   Internals.Types.BalancingWallElement.NS
   "Balancing method for wall cell"
    annotation(Dialog(tab = "General", group = "Heat Transfer"));

  parameter TILMedia.LiquidTypes.BaseLiquid liquidType = sim.liquidType1
    "Liquid type"
    annotation (Dialog(tab = "SIM",group = "SIM"),choices(
                choice=sim.liquidType1 "Liquid 1 as defined in SIM",
                choice=sim.liquidType2 "Liquid 2 as defined in SIM",
                choice=sim.liquidType3 "Liquid 3 as defined in SIM"));

  parameter Boolean fixed_startValues = true
    "= true, if fixed start values are assumed for state variables"
    annotation(Dialog(group = "General", tab = "Initialisation"));

  parameter Modelica.SIunits.MassFlowRate m_flowInitial = 1e-4
    "Start value for mass flow rate"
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
  parameter Modelica.SIunits.MassFraction[liquidType.nc-1] xiInitial=
    liquidType.xi_default
    "Initial value for mass fraction"
    annotation(Dialog(group = "Initialisation", tab = "Initialisation"));

  parameter Boolean calc_fluidProperties = true
    "= true, if actual fluid properties are calculated at ports"
    annotation(Dialog(tab = "Advanced", group = "General"));

  parameter Boolean steadyStateContinuity = true
    "Handling of the continuity equation"
    annotation(Dialog(tab = "Advanced", group = "Numerics"));
  parameter Boolean steadyStateEnergy = false
    "Handling of the energy equation"
    annotation(Dialog(tab = "Advanced", group = "Numerics"));

  //
  // Definition of inner parameters
  //
  inner replaceable parameter
    Geometry.TubeGeometry tubeGeometry
    constrainedby Geometry.TubeGeometry
    "Tube geometry"
    annotation(Dialog(tab = "General", group = "Geometry"),
               choicesAllMatching=true);

  //
  // Definition of final parameters and constants
  //
  final parameter Real dl_wall[nCells_wall] = {1/nCells_wall for i in 1:nCells_wall}
    "Length portions of wall cells"
    annotation(Dialog(tab = "General", group = "Discretisation"));
  final parameter Real dl_liquid[nCells_liquid] = {1/nCells_liquid for i in 1:nCells_liquid}
    "Length portions of liquid cells"
    annotation(Dialog(tab = "General", group = "Discretisation"));

  final parameter Modelica.SIunits.Temperature[nCells_wall] TInitial_wallCell=
    linspace(TInitial_wallCell1,TInitial_wallCellN,nCells_wall)
    "Initial value for wall temperature of each fluid cell";
  final parameter Modelica.SIunits.Temperature[nCells_liquid] TInitial_liquidCell=
    linspace(TInitial_liquidCell1,TInitial_liquidCellN,nCells_liquid)
    "Initial value for liquid temperature of each fluid cell";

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

  replaceable model TubeSideHeatTransferModel =
    TransHeat.WillBeRemoved.C_old.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Liquid.ConstantAlphaA
    constrainedby
    TransHeat.WillBeRemoved.C_old.HeatExchangers.Liquid.TransportPhenomena.BaseClasses.PartialLiquidHeatTransfer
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
    TransHeat.WillBeRemoved.C_old.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Wall.ConstantR
    constrainedby
    TransHeat.WillBeRemoved.C_old.HeatExchangers.Liquid.TransportPhenomena.BaseClasses.PartialWallHeatTransfer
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
    TransHeat.WillBeRemoved.C_old.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Wall.ConstantR
    constrainedby
    TransHeat.WillBeRemoved.C_old.HeatExchangers.Liquid.TransportPhenomena.BaseClasses.PartialWallHeatTransfer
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
    TransHeat.WillBeRemoved.C_old.HeatExchangers.Liquid.TransportPhenomena.PressureDrop.ZeroPressureDrop
    constrainedby
    TransHeat.WillBeRemoved.C_old.HeatExchangers.Liquid.TransportPhenomena.BaseClasses.PartialPressureDrop
    "Pressure drop model"
    annotation(Dialog(tab = "General",
                      group = "Heat transfer and pressure drop"),
               choices(choice(redeclare model PressureDropModel =
            TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.PressureDrop.ZeroPressureDrop
                         "Liquid heat exchanger | Zero pressure drop (e.g. 0 Pa)"),
                       choice(redeclare model PressureDropModel =
            TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.PressureDrop.ConstantPressureDrop
                         "Liquid heat exchanger | Constant pressure drop for entire tube")));

  TransHeat.WillBeRemoved.C_old.Cells.Wall.WallCell[nCells_wall] wallCell(
    redeclare each final model WallMaterial = WallMaterial,
    final TInitial=TInitial_wallCell,
    each final balancingWallElement=balancingWallElement,
    each final fixed_startValues=fixed_startValues,
    each final steadyState=steadyStateEnergy,
    redeclare each final model HeatTransferModel_NS = HeatTransferModel_NS,
    redeclare each final model HeatTransferModel_WE = HeatTransferModel_WE,
    final cellGeometry(
      final length_WE=tubeGeometry.length*dl_wall,
      final length_NS=tubeGeometry.length_heatTransfer*dl_wall,
      each final crossSectionalArea=tubeGeometry.wallCrossSectionalArea,
      final volume=tubeGeometry.wallVolume*dl_wall)) "Tuber wall"
    annotation (Placement(transformation(extent={{-8,6},{8,14}})));

  TransHeat.WillBeRemoved.C_old.Cells.Liquid.LiquidCell[nCells_liquid] liquidCell(
    final cellGeometry(
      final length=tubeGeometry.length*dl_liquid,
      final volume=tubeGeometry.innerVolume*dl_liquid,
      final heatTransferArea=tubeGeometry.innerHeatTransferArea*dl_liquid,
      each final hydraulicCrossSectionalArea=tubeGeometry.innerCrossSectionalArea,
      each final nParallelHydraulicFlows=tubeGeometry.nParallelTubes),
    redeclare each final model HeatTransferModel = TubeSideHeatTransferModel,
    each final fixed_startValues=fixed_startValues,
    redeclare each final model PressureDropModel = PressureDropModel,
    each final m_flowInitial=m_flowInitial,
    final TInitial=TInitial_liquidCell,
    each final xiInitial=xiInitial,
    each final steadyStateContinuity=steadyStateContinuity,
    each final steadyStateEnergy=steadyStateEnergy,
    each final liquidType=liquidType) "Tube fluid" annotation (Placement(
        transformation(extent={{-10,-30},{10,-10}}, rotation=0)));

  //
  // Definition of media models
  //
  TILMedia.Liquid_ph liquidA(
    final p=portA.p,
    final h=noEvent(actualStream(portA.h_outflow)),
    final xi=noEvent(actualStream(portA.xi_outflow)),
    final liquidType=liquidType,
    T(final start=TInitial_liquidCell1),
    final computeTransportProperties=false) if
      calc_fluidProperties
    "Fluid properties at fluid port A"
  annotation (Placement(transformation(extent={{-50,-14},{-30,6}},rotation=0)));

  TILMedia.Liquid_ph liquidB(
    final p=portB.p,
    final h=noEvent(actualStream(portB.h_outflow)),
    final xi=noEvent(actualStream(portB.xi_outflow)),
    final liquidType=liquidType,
    T(final start=TInitial_liquidCellN),
    final computeTransportProperties=false) if
      calc_fluidProperties
    "Fluid properties at fluid port B"
    annotation (Placement(transformation(extent={{30,-12},{50,8}}, rotation=0)));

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

  TIL.Connectors.HeatPort[nCells_wall] heatPort
    "Heat port between heat heat exchanger wall and sorbent"
    annotation(Placement(transformation(extent={{-10,10},{10,30}},rotation=0),
               iconTransformation(extent={{-10,10},{10,30}})));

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
  connect(portA, liquidCell[1].portA)
    annotation(Line(points={{-80,0},{-60,0},{-60,-20},{-7,-20}},
               color={0,170,238},thickness=0.5));

  for i in 1:(nCells_liquid-1) loop
    connect(liquidCell[i].portB, liquidCell[i+1].portA);
  end for;

  connect(portB, liquidCell[nCells_liquid].portB)
    annotation(Line(points={{80,0},{60,0},{60,-20},{5,-20}},
               color={0,170,238},thickness=0.5));

  //
  // Connection of heat ports
  //
  connect(heatPort, wallCell.heatPort_N)
    annotation(Line(points={{0,20},{0,14}},color={204,0,0},thickness=0.5));

  if nCells_wall < nCells_liquid then
    //
    // Number of wall cells is less than number of fluid cells:
    // Connect multiple liquid cells with one wall cell!
    //
    for i in 1:nCells_wall loop
      for j in 1:integer(nCells_liquid/nCells_wall) loop
        connect(liquidCell[integer(nCells_liquid/nCells_wall)*(i-1)+j].heatPort,
          wallCell[i].heatPort_S);
      end for;
    end for;

  elseif nCells_wall > nCells_liquid then
    //
    // Number of wall cells is greater than number of fluid cells:
    // Connect multiple wall cells with one liquid cell!
    //
    for i in 1:nCells_liquid loop
      for j in 1:integer(nCells_wall/nCells_liquid) loop
        connect(liquidCell[i].heatPort,
          wallCell[integer(nCells_wall/nCells_liquid)*(i-1)+j].heatPort_S);
      end for;
    end for;

  else
    //
    // Number of wall cells equals number of fluid cells:
    // Connect one liquid cell with one wall cell!
    //
    for i in 1:nCells_liquid loop
      connect(liquidCell[i].heatPort, wallCell[i].heatPort_S);
    end for;

  end if;

  if ((balancingWallElement == Internals.Types.BalancingWallElement.WE) or
    (balancingWallElement == Internals.Types.BalancingWallElement.NSandWE)) then
    //
    // Connect wall cells in axial direction
    //
    for i in 1:(nCells_wall-1) loop
      connect(wallCell[i].heatPort_E, wallCell[i+1].heatPort_W);
    end for;

  end if;

  //
  // Annotations
  //
  annotation (Icon(coordinateSystem(preserveAspectRatio=false, extent={{-80,-40},
            {80,40}}),                                          graphics={
        Rectangle(
          extent={{-80,20},{80,-20}},
          lineColor={0,0,0},
          lineThickness=1,
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid),
        Text(
          extent={{-60,10},{-40,-10}},
          lineColor={0,0,0},
          lineThickness=1,
          fillColor={255,255,255},
          fillPattern=FillPattern.None,
          fontSize=20,
          textString="1"),
        Text(
          extent={{40,10},{60,-10}},
          lineColor={0,0,0},
          lineThickness=1,
          fillColor={255,255,255},
          fillPattern=FillPattern.None,
          fontSize=20,
          textString="n"),
        Line(
          points={{0,20},{-2,14},{-4,8},{2,2},{-4,-6},{2,-12},{0,-20}},
          color={0,0,0},
          smooth=Smooth.Bezier)}),                               Diagram(
        coordinateSystem(preserveAspectRatio=false, extent={{-80,-40},{80,40}})));
end VariableDisrectisation;
