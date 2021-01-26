within TransHeat.WillBeRemoved;
partial model partialAdsorber_SingleComponent1
  "Base model for all closed adsorber models based on pure component adsorption"
  extends Components.ClosedAdsorbers.BaseClasses.partialAdsorber;

  //
  // Definition of parameters
  //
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

  parameter TILMedia.VLEFluidTypes.BaseVLEFluid
    vleType = sim.vleFluidType1
    "VLE type"
    annotation(Dialog(tab = "SIM", group = "SIM"),choices(
               choice = sim.vleFluidType1 "VLE 1 as defined in SIM",
               choice = sim.vleFluidType2 "VLE 2 as defined in SIM",
               choice = sim.vleFluidType3 "VLE 3 as defined in SIM"));

  //
  // Definition of models
  //
  replaceable model WorkingPair =
    WillBeRemoved.Media_RS.H2O_AQSOAZ02_Goldsworthy
    constrainedby WillBeRemoved.Media_RS.partialWorkingPair
    "Working pair model"
    annotation(Dialog(tab="General",group="Working Pair"),
      choicesAllMatching = true);

  WillBeRemoved.WorkingPairCell[nCells_sorbent] workingPairCell(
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

protected
  Components.Fittings.SplitterJunctions.VLESplitterJunction vLeSplitterJunction_A(final n=
        nCells_sorbent, final vleType=vleType)
    "VLE splitter and junction model: Used for numerical reasons" annotation (
      Placement(transformation(
        extent={{-10,-20},{10,20}},
        rotation=90,
        origin={0,80})));
  Components.Fittings.SplitterJunctions.VLESplitterJunction vLeSplitterJunction_B(final n=
        nCells_sorbent, final vleType=vleType)
    "VLE splitter and junction model: Used for numerical reasons" annotation (
      Placement(transformation(
        extent={{-10,-20},{10,20}},
        rotation=270,
        origin={0,-80})));

  //
  // Definition of connectors
  //
public
  TIL.Connectors.VLEFluidPort vlePortB(
    final vleFluidType=vleType) "VLE port B"
    annotation (Placement(transformation(extent={{-10,-90},{10,-110}})));
  TIL.Connectors.VLEFluidPort vlePortA(
    final vleFluidType=vleType)
    "VLE port A"
    annotation (Placement(transformation(extent={{-10,90},{10,110}})));

equation
  //
  // Connections
  //
  connect(workingPairCell.heatPortB, heatTransfer_WPair_to_TubeWall.heatPortA)
    annotation (Line(
      points={{12,0},{30,0}},
      color={204,0,0},
      thickness=0.5));
  connect(vlePortA, vLeSplitterJunction_A.vLeFluidPortA) annotation (Line(
      points={{0,100},{0,90}},
      color={153,204,0},
      thickness=0.5));
  connect(vlePortB, vLeSplitterJunction_B.vLeFluidPortA) annotation (Line(
      points={{0,-100},{0,-90}},
      color={153,204,0},
      thickness=0.5));

end partialAdsorber_SingleComponent1;
