within TransHeat.WillBeRemoved.C_old.OpenAdsorbers;
model OpenAdsorber
  "Model of an open adsorber that is 1D-discretised in flow direction"

  //
  // Definition of parameters
  //
  parameter Integer nCells(min=1)=10
    "Discretization number of  cells"
    annotation(Dialog(tab = "General", group = "General"));
  inner parameter Geometry.GenericOpenAdsorber adsorberGeometry
    "Adsorber geometry"
    annotation(Dialog(tab = "General", group = "General"),
               choicesAllMatching=true);

  parameter Modelica.SIunits.Mass m_sorbent = 2.5
    "Mass of dry sorbent"
    annotation(Dialog(tab="General",group="Working Pair"));
  parameter Modelica.SIunits.SpecificHeatCapacity c_sorbent = 1000
    "Constant heat capacity of sorbent"
    annotation(Dialog(tab="General",group="Working Pair"));

  parameter String m_flow_hydraulic_position = "Gas port A"
    "Position of hydraulic mass flow of gas cell"
    annotation(Dialog(tab = "Heat and mass transfer and pressure drop",
                      group = "General"), choices(
               choice="Gas port A" "Hydraulic mass flow at gas port A",
               choice="Gas port B" "Hydraulic mass flow at gas port B"));

 parameter Boolean enableHeatPort = false
   "= true, if heat port to environment is enabled"
    annotation(Dialog(tab = "Heat and mass transfer and pressure drop",
               group = "Heat transfer"));
 parameter Internals.Types.BalancingWallElement balancingWallElement=
   Internals.Types.BalancingWallElement.NoResistances
   "Balancing method for wall cell"
    annotation(Dialog(tab = "Heat and mass transfer and pressure drop",
               group = "Heat transfer"));

  parameter Boolean fixed_initialPressure_gas = true
    "= true, if fixed start values are fixed for gas pressure"
    annotation(Dialog(group = "Gas", tab = "Initialisation"));
  parameter Boolean fixed_initialPressure_firstCell_gas = true
    "Use false if two pressure boundaries are connected to open adsorber"
    annotation(Dialog(group = "Gas", tab = "Initialisation"));
  parameter Modelica.SIunits.Pressure pInitial_gas = 1.01325e5
    "Initial value for gas pressure"
    annotation(Dialog(group = "Gas", tab = "Initialisation"));
  parameter Modelica.SIunits.Temperature TInitial_gas = 298.15
    "Initial value for gas temperature"
    annotation(Dialog(group = "Gas", tab = "Initialisation"));
  parameter Modelica.SIunits.MassFraction[gasType.nc - 1] xiInitial_gas=
    gasType.defaultMixingRatio[1:end - 1]/sum(gasType.defaultMixingRatio)
    "Initial composition of gas"
    annotation(Dialog(group = "Gas", tab = "Initialisation"));

  parameter Modelica.SIunits.Temperature TInitial_wall = 298.15
    "Initial value for wall temperature"
    annotation(Dialog(group = "Wall", tab = "Initialisation"));

  parameter Modelica.SIunits.Temperature TInitial_adsorbate = 298.15
    "Initial value for equilibrium temperature"
    annotation(Dialog(group = "Adsorbate", tab = "Initialisation"));
  parameter Real xInitial_adsorbate(unit="kg/kg") = 0.2
    "Initial value for equilibrium loading"
    annotation(Dialog(group = "Adsorbate", tab = "Initialisation"));

  parameter Modelica.SIunits.MassFlowRate m_flowInitial = 1e-4
    "Start value for mass flow rate"
    annotation(Dialog(group = "Start values", tab = "Initialisation"));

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

  parameter TILMedia.GasTypes.BaseGas
    gasType=sim.gasType1
    "Gas type"
    annotation(Dialog(tab="SIM", group="SIM"),choices(
      choice=sim.gasType1 "Gas 1 as defined in SIM",
      choice=sim.gasType2 "Gas 2 as defined in SIM",
      choice=sim.gasType3 "Gas 3 as defined in SIM"));
  parameter TILMedia.VLEFluidTypes.BaseVLEFluid
    vleType = sim.vleFluidType1
    "VLE type"
    annotation(Dialog(tab = "SIM", group = "SIM"),choices(
               choice = sim.liquidType1 "Liquid 1 as defined in SIM",
               choice = sim.liquidType2 "Liquid 2 as defined in SIM",
               choice = sim.liquidType3 "Liquid 3 as defined in SIM"));

  //
  // Definition of final parameters
  //
  final parameter Modelica.SIunits.MolarMass M_sorptive=
    TILMedia.GasFunctions.molarMass_n(gasType,0)
    "Molar mass of sorptive"
    annotation(Dialog(tab="General",group="Working Pair"));
  final parameter Modelica.SIunits.MolarMass M_carrier=
    TILMedia.GasFunctions.molarMass_n(gasType,1)
    "Molar mass of carrier gas"
    annotation(Dialog(tab="General",group="Working Pair"));

  //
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
    WillBeRemoved.Media_RS.H2O_AQSOAZ02_Goldsworthy constrainedby
    WillBeRemoved.Media_RS.partialWorkingPair
    "Working pair model"
    annotation(Dialog(tab="General",group="Working Pair"),
      choicesAllMatching = true);

  replaceable model HeatTransferModel_BedGas =
    TransHeat.WillBeRemoved.C_old.OpenAdsorbers.TransportPhenomena.HeatTransfer.PackedBedGas_Kast1988
    constrainedby
    TransHeat.WillBeRemoved.C_old.OpenAdsorbers.TransportPhenomena.HeatTransfer.BaseClasses.PartiaOpenAdsorberHeatTransfer
    "Gas heat transfer model for calculating heat transfer between bed and gas"
    annotation(Dialog(tab = "Heat and mass transfer and pressure drop",
                      group = "Heat transfer"),
               choices(choice(redeclare model HeatTransferModel_BedGas =
            TransHeat.Components.OpenAdsorbers.TransportPhenomena.HeatTransfer.ConstantAlpha
                         "Open adsorber | Constant alpha for one gas cell"),
                       choice(redeclare model HeatTransferModel_BedGas =
            TransHeat.Components.OpenAdsorbers.TransportPhenomena.HeatTransfer.ConstantAlphaA
                         "Open adsorber | Constant alphaA for one gas cell"),
                       choice(redeclare model HeatTransferModel_BedGas =
            TransHeat.Components.OpenAdsorbers.TransportPhenomena.HeatTransfer.PackedBedGas_Kast1988
                         "Open adsorber | Heat transfer between packed bed and gas according to Kast (1988)"),
                       choice(redeclare model HeatTransferModel_BedGas =
            TransHeat.Components.OpenAdsorbers.TransportPhenomena.HeatTransfer.PackedBedGas_HougenMarshall1947
                         "Open adsorber | Heat transfer between packed bed and gas according to Hougen and Marshall (1947)")));
  replaceable model HeatTransferModel_GasWall =
    TransHeat.WillBeRemoved.C_old.OpenAdsorbers.TransportPhenomena.HeatTransfer.PackedGasWall_Kast1988
    constrainedby
    TransHeat.WillBeRemoved.C_old.OpenAdsorbers.TransportPhenomena.HeatTransfer.BaseClasses.PartiaOpenAdsorberHeatTransfer
    "Gas heat transfer model for calculating heat transfer between gas and wall"
    annotation(Dialog(tab = "Heat and mass transfer and pressure drop",
                      group = "Heat transfer"),
               choices(choice(redeclare model HeatTransferModel_GasWall =
            TransHeat.Components.OpenAdsorbers.TransportPhenomena.HeatTransfer.ConstantAlpha
                         "Open adsorber | Constant alpha for one gas cell"),
                       choice(redeclare model HeatTransferModel_GasWall =
            TransHeat.Components.OpenAdsorbers.TransportPhenomena.HeatTransfer.ConstantAlphaA
                         "Open adsorber | Constant alphaA for one gas cell"),
                       choice(redeclare model HeatTransferModel_GasWall =
            TransHeat.Components.OpenAdsorbers.TransportPhenomena.HeatTransfer.PackedGasWall_Kast1988
                         "Open adsorber | Heat transfer between gas and wall according to Kast (1988)")));

  replaceable model HeatTransferModel_NS_wall =
    TransHeat.WillBeRemoved.C_old.Cells.TransportPhenomena.HeatTransfer.Wall.LambdaCircular_GeometryBased
      (d_inner=adsorberGeometry.d_inner_adsorber, d_outer=adsorberGeometry.d_outer_adsorber)
    constrainedby
    TransHeat.WillBeRemoved.C_old.Cells.TransportPhenomena.HeatTransfer.BaseClasses.PartialWallHeatTransfer
    "Heat transfer model for north-south direction"
    annotation(Dialog(tab = "Heat and mass transfer and pressure drop",
                      group = "Heat transfer"),
               choices(choice(redeclare model HeatTransferModel_NS_wall =
            TransHeat.Components.Cells.TransportPhenomena.HeatTransfer.Wall.ConstantR
                         "Adsorber wall | Constant heat transfer resistance of entire wall"),
                       choice(redeclare model HeatTransferModel_NS_wall =
            TransHeat.Components.Cells.TransportPhenomena.HeatTransfer.Wall.LambdaPlain_GeometryBased
                         "Adsorber wall | Geometry-based heat transfer coefficient for plain heat flow"),
                       choice(redeclare model HeatTransferModel_NS_wall =
            TransHeat.Components.Cells.TransportPhenomena.HeatTransfer.Wall.LambdaCircular_GeometryBased
                         "Adsorber wall | Geometry-based heat transfer coefficient for circular heat flow")));
  replaceable model HeatTransferModel_WE_wall =
    TransHeat.WillBeRemoved.C_old.Cells.TransportPhenomena.HeatTransfer.Wall.LambdaPlain_GeometryBased
    constrainedby
    TransHeat.WillBeRemoved.C_old.Cells.TransportPhenomena.HeatTransfer.BaseClasses.PartialWallHeatTransfer
     "Heat transder model for west-east direction"
    annotation(Dialog(tab = "Heat and mass transfer and pressure drop",
                      group = "Heat transfer"),
               choices(choice(redeclare model HeatTransferModel_WE_wall =
            TransHeat.Components.Cells.TransportPhenomena.HeatTransfer.Wall.ConstantR
                         "Adsorber wall | Constant heat transfer resistance of entire wall"),
                       choice(redeclare model HeatTransferModel_WE_wall =
            TransHeat.Components.Cells.TransportPhenomena.HeatTransfer.Wall.LambdaPlain_GeometryBased
                         "Adsorber wall | Geometry-based heat transfer coefficient for plain heat flow"),
                       choice(redeclare model HeatTransferModel_WE_wall =
            TransHeat.Components.Cells.TransportPhenomena.HeatTransfer.Wall.LambdaCircular_GeometryBased
                         "Adsorber wall | Geometry-based heat transfer coefficient for circular heat flow")));

  replaceable model MassTransfer_dp =
    TransHeat.WillBeRemoved.C_old.OpenAdsorbers.TransportPhenomena.MassTransfer.PackedBedGas_HougenMarshall1947
    constrainedby
    TransHeat.WillBeRemoved.C_old.OpenAdsorbers.TransportPhenomena.MassTransfer.BaseClasses.partialMassTransferOpenAdsorber_dp(
      final M_sorptive=M_sorptive, final M_carrier=M_carrier)
    "Mass transfer model"
    annotation(Dialog(tab = "Heat and mass transfer and pressure drop",
                      group = "Mass transfer"),
               choices(choice(redeclare model MassTransfer_dp =
            TransHeat.Components.OpenAdsorbers.TransportPhenomena.MassTransfer.PackedBedGas_Kast1988
                         "Open adsorber | Mass transfer between packed bed and gas according to Kast (1988)"),
                       choice(redeclare model MassTransfer_dp =
            TransHeat.Components.OpenAdsorbers.TransportPhenomena.MassTransfer.PackedBedGas_HougenMarshall1947
                         "Open adsorber | Mass transfer between packed bed and gas according to Hougen and Marshall (1947)")));

  replaceable model PressureDropModel_Gas =
    TransHeat.WillBeRemoved.C_old.OpenAdsorbers.TransportPhenomena.PressureDrop.PackedBed_Kast1988
    constrainedby
    TransHeat.WillBeRemoved.C_old.OpenAdsorbers.TransportPhenomena.PressureDrop.BaseClasses.PartialOpenAdsorberPressureDrop
    "Pressure drop model for gas stream"
    annotation(Dialog(tab = "Heat and mass transfer and pressure drop",
                      group = "Pressure drop"),
               choices(choice(redeclare model PressureDropModel_Gas =
            TransHeat.Components.OpenAdsorbers.TransportPhenomena.PressureDrop.ZeroPressureDrop
                         "Open adsorber | Zero pressure drop (e.g. 0 Pa)"),
                       choice(redeclare model PressureDropModel_Gas =
            TransHeat.Components.OpenAdsorbers.TransportPhenomena.PressureDrop.ConstantResistance
                         "Open adsorber | Pressure drop calculated by constant resistance factor"),
                       choice(redeclare model PressureDropModel_Gas =
            TransHeat.Components.OpenAdsorbers.TransportPhenomena.PressureDrop.PackedBed_Kast1988
                         "Open adsorber | Pressure drop correlation for packed beds according to Kast (1988)")));

  replaceable model WallMaterial =
    TILMedia.SolidTypes.TILMedia_Aluminum
    constrainedby TILMedia.SolidTypes.BaseSolid
    "Wall material model"
    annotation(choicesAllMatching=true,
               Dialog(tab = "SIM", group = "SIM"));

  //
  // Instansiation of models
  //
  Cells.Gas.GasCell[nCells] gasCell(
    each final gasType=gasType,
    each final vleType=vleType,
    cellGeometry(
      each final psi=adsorberGeometry.psi_bed,
      each final length=adsorberGeometry.length_adsorber/nCells,
      each final heatTransferArea=adsorberGeometry.innerHeatTransferArea_adsorber
          /nCells,
      each final volume=adsorberGeometry.gasVolume_adsorber/nCells,
      each final hydraulicCrossSectionalArea=adsorberGeometry.innerCrossSectionalArea_adsorber,
      each final hydraulicDiameter=adsorberGeometry.d_hydraulic_adsorber),
    redeclare each final model HeatTransferModel_HeatPortA =
        HeatTransferModel_BedGas,
    redeclare each final model HeatTransferModel_HeatPortB =
        HeatTransferModel_GasWall,
    each final m_flow_hydraulic_position=m_flow_hydraulic_position,
    final fixed_startValues=cat(
        1,
        {fixed_initialPressure_firstCell_gas},
        {fixed_initialPressure_gas for i in 2:nCells}),
    each final pInitial=pInitial_gas,
    each final TInitial=TInitial_gas,
    each final xiInitial=xiInitial_gas,
    each final m_flowInitial=m_flowInitial,
    redeclare each final model PressureDropModel = PressureDropModel_Gas,
    each final computeGasTransportProperties=true) "Gas cell models"
    annotation (Placement(transformation(extent={{-10,-10},{10,10}})));

  Cells.Wall.WallCell[nCells] wallCell(
    each final fixed_startValues=true,
    each final steadyState=false,
    cellGeometry(
      each final length_WE=adsorberGeometry.length_adsorber/nCells,
      each final length_NS=adsorberGeometry.wallThickness_adsorber,
      each final crossSectionalArea=adsorberGeometry.wallCrossSectionalArea_adsorber,
      each final volume=adsorberGeometry.wallVolume_adsorber/nCells),
    each final balancingWallElement=balancingWallElement,
    each final TInitial=TInitial_wall,
    redeclare each final model WallMaterial = WallMaterial,
    redeclare each final model HeatTransferModel_NS = HeatTransferModel_NS_wall,
    redeclare each final model HeatTransferModel_WE = HeatTransferModel_WE_wall)
    "Wall cell models"
    annotation (Placement(transformation(extent={{-10,40},{10,60}})));

  Cells.WorkingPair.WorkingPairCell[nCells] workingPairCell(
    each final vleType=vleType,
    each final type_initial=true,
    each final TInitial=TInitial_adsorbate,
    each final xInitial=xInitial_adsorbate,
    each final m_sorbent=m_sorbent/nCells,
    each final c_sorbent=c_sorbent,
    redeclare each final model WorkingPair = WorkingPair,
    each final use_state_pT=use_state_pT,
    each final use_stateLimiter=use_stateLimiter,
    each final p_min=p_min,
    each final steadyStateContinuity=false) "Working pair cell models"
    annotation (Placement(transformation(extent={{-10,-80},{10,-60}})));

  TransportPhenomena.MassTransfer.BaseClasses.MassTransferFlowOpenAdsorber[nCells]
    massTransferDiffusion(
      each final is_activelyCloseable=false,
      each final is_flapValve=false,
      each final vleType=vleType,
      redeclare each final model MassTransfer_dp =
          MassTransfer_dp,
      final properties_gasCell=gasCell.properties,
      final m_flow_hydraulic=gasCell.m_flow_hydraulic)
    "Mass transfer models"
    annotation (Placement(transformation(extent={{-10,10},{10,-10}},
        rotation=270,origin={-20,-36})));

  //
  // Definition of media models
  //
  TILMedia.Gas_ph gasA(
    final gasType=gasType,
    final p=gasPortA.p,
    final h=noEvent(actualStream(gasPortA.h_outflow)),
    each final xi=noEvent(actualStream(gasPortA.xi_outflow)))
    "Gas properties at port A"
    annotation (Placement(transformation(extent={{-90,20},{-70,40}})));

  TILMedia.Gas_ph gasB(
    final gasType=gasType,
    final p=gasPortB.p,
    final h=noEvent(actualStream(gasPortB.h_outflow)),
    each final xi=noEvent(actualStream(gasPortB.xi_outflow)))
    "Gas properties at port B"
    annotation (Placement(transformation(extent={{70,20},{90,40}})));

  //
  // Definition of connectors
  //
public
  TIL.Connectors.GasPort gasPortA(
    final gasType=gasType,
    m_flow(final start = m_flowInitial))
    "Gas port A"
    annotation (Placement(transformation(extent={{-90,-10},{-70,10}}),
      iconTransformation(extent={{-90,-10},{-70,10}})));
  TIL.Connectors.GasPort gasPortB(
    final gasType=gasType,
    m_flow(final start = -m_flowInitial))
    "Gas port B"
    annotation (Placement(transformation(extent={{70,-10},{90,10}}),
      iconTransformation(extent={{70,-10},{90,10}})));

  TIL.Connectors.HeatPort[nCells] heatPort if enableHeatPort
    "Heat port"
    annotation (Placement(transformation(extent={{-10,90},{10,110}}),
      iconTransformation(extent={{-10,90},{10,110}})));

equation
  //
  // Connectors
  //
  connect(gasPortA, gasCell[1].gasPortA) annotation (Line(
      points={{-80,0},{-7,0}},
      color={255,153,0},
      thickness=0.5));
  connect(gasPortB, gasCell[nCells].gasPortB) annotation (Line(
      points={{80,0},{5,0}},
      color={255,153,0},
      thickness=0.5));
  for i in 1:(nCells-1) loop
    connect(gasCell[i].gasPortB, gasCell[i+1].gasPortA);
  end for;

  connect(heatPort, wallCell.heatPort_N) annotation (Line(
      points={{0,100},{0,60}},
      color={204,0,0},
      thickness=0.5));
  connect(wallCell.heatPort_S, gasCell.heatPortB) annotation (Line(
      points={{0,40},{0,6}},
      color={204,0,0},
      thickness=0.5));

  connect(gasCell.vlePort, massTransferDiffusion.vlePortA) annotation (Line(
      points={{-2,-6},{-2,-14},{-20,-14},{-20,-26}},
      color={153,204,0},
      thickness=0.5));
  connect(massTransferDiffusion.vlePortB, workingPairCell.vlePortA) annotation (
     Line(
      points={{-20,-46},{-20,-70},{-7,-70}},
      color={153,204,0},
      thickness=0.5));
  connect(gasCell.heatPortA, workingPairCell.heatPortB) annotation (Line(
      points={{2,-6},{2,-14},{20,-14},{20,-58},{0,-58},{0,-64}},
      color={204,0,0},
      thickness=0.5));

  //
  // Annotations
  //
  annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
        Ellipse(extent={{-100,100},{-60,-100}}, lineColor={0,0,0},
          lineThickness=0.5),
        Ellipse(extent={{60,100},{100,-100}}, lineColor={0,0,0},
          lineThickness=0.5),
        Line(points={{-80,-100},{80,-100}}, color={0,0,0},
          thickness=0.5),
        Line(points={{-80,100},{80,100}}, color={0,0,0},
          thickness=0.5),
        Ellipse(
          extent={{-68,98},{-56,86}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-56,76},{-44,64}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-50,98},{-38,86}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-40,82},{-28,70}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-56,56},{-44,44}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-56,36},{-44,24}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-38,52},{-26,64}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-34,96},{-22,84}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-22,74},{-10,62}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-18,90},{-6,78}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-6,80},{6,68}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-22,54},{-10,42}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-22,34},{-10,22}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-4,62},{8,50}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-38,36},{-26,48}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-6,30},{6,42}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{6,80},{18,92}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{20,86},{32,98}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{10,64},{22,76}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{26,70},{38,82}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{38,84},{50,96}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{54,84},{66,96}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{48,66},{60,78}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{34,56},{46,68}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{16,50},{28,62}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{48,48},{60,60}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{44,32},{56,44}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{8,36},{20,48}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{30,40},{42,52}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{14,24},{26,36}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{30,24},{42,36}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-38,20},{-26,32}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-24,18},{-12,6}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-24,-2},{-12,-14}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-6,14},{6,26}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{10,16},{22,4}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{10,-4},{22,-16}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{24,22},{36,10}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-6,-2},{6,10}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{26,-8},{38,4}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-6,-18},{6,-6}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-38,-24},{-26,-36}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-38,-44},{-26,-56}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-20,-28},{-8,-16}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-4,-26},{8,-38}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-4,-46},{8,-58}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{12,-18},{24,-30}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-20,-44},{-8,-32}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{12,-50},{24,-38}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-20,-60},{-8,-48}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-6,-60},{6,-72}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-6,-80},{6,-92}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{12,-64},{24,-52}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{28,-62},{40,-74}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{28,-82},{40,-94}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{46,-54},{58,-66}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{12,-80},{24,-68}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{44,-86},{56,-74}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{12,-96},{24,-84}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-64,-70},{-52,-82}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-68,-86},{-56,-98}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-50,-66},{-38,-54}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-50,-82},{-38,-70}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-50,-98},{-38,-86}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-50,-36},{-38,-48}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-62,-60},{-50,-48}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-38,16},{-26,4}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-38,-4},{-26,-16}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-52,16},{-40,4}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-52,-4},{-40,-16}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-54,-22},{-42,-34}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-32,-60},{-20,-72}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-20,-68},{-8,-80}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-34,-78},{-22,-90}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-20,-86},{-8,-98}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{54,-86},{66,-98}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{28,-44},{40,-56}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{26,-26},{38,-38}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{42,-36},{54,-48}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{42,-18},{54,-30}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{26,-12},{38,-24}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{40,0},{52,-12}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{42,20},{54,8}},
          lineColor={255,153,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid)}),                      Diagram(
        coordinateSystem(preserveAspectRatio=false)));
end OpenAdsorber;
