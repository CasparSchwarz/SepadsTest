within TransHeat.WillBeRemoved.C_old.HeatExchangers.EvaporatorCondenser;
model VariableDisrectisation
  "Heat exchanger models with variable discretisation for liquid and wall cell for pure fluid"
  extends BaseClasses.partialVariableDisrectisation;

  //
  // Definition of parameters
  //
  parameter Integer nPorts_Vapour=0
    "Number of VLE ports for vapour"
    annotation (Dialog(connectorSizing=true));
  parameter Integer nPorts_Liquid=0
    "Number of VLE ports for liquid"
    annotation (Dialog(connectorSizing=true));

  parameter Modelica.SIunits.Volume volumeVLE = 0.005
    "Fluid volume of VLE (i.e. volume of component)"
    annotation(Dialog(group = "Geometry", tab = "General"));
  parameter Modelica.SIunits.Area areaVLE = 0.03
    "Base area of VLE component"
    annotation(Dialog(group = "Geometry", tab = "General"));

  parameter TILMedia.VLEFluidTypes.BaseVLEFluid
    vleType = sim.vleFluidType1
    "VLE type"
    annotation(Dialog(tab = "SIM", group = "SIM"),choices(
               choice = sim.vleFluidType1 "VLE 1 as defined in SIM",
               choice = sim.vleFluidType2 "VLE 2 as defined in SIM",
               choice = sim.vleFluidType3 "VLE 3 as defined in SIM"));

  parameter Modelica.SIunits.Temperature TInitial_VLE = 298.15
    "Initial value for equilibrium temperature of VLE"
    annotation(Dialog(group = "Initialisation", tab = "Initialisation"));
  parameter Modelica.SIunits.Density dInitial_VLE = 600
    "Initial value for equilibrium density of VLE"
    annotation(Dialog(group = "Initialisation", tab = "Initialisation"));

  parameter Boolean use_stateLimiter = true
    "= true, if specific enthalpy of vapour and liquid port is limited (i.e.
    vapour port is slightly overheated and liquid port is slightly supercooled)"
    annotation(Dialog(group = "Numerics", tab = "Advanced"));

  parameter Modelica.SIunits.SpecificEnthalpy dh_VLE = 10
    "Specific enthalpy used for superheating and supercooling for VLE-ports"
    annotation(Dialog(tab = "Advanced", group = "Limits",
      enable = use_stateLimiter));

  //
  // Definition of models
  //
  PhaseSeperators.Seperators.PureFluid phaseSeparator(
    final volume=volumeVLE,
    final area=areaVLE,
    final fixed_startValues=fixed_startValues,
    final TInitial=TInitial_VLE,
    final dInitial=dInitial_VLE,
    final use_stateLimiter=use_stateLimiter,
    final dh=dh_VLE,
    nPorts_Vapour=nPorts_Vapour,
    nPorts_Liquid=nPorts_Liquid,
    final vleType=vleType) "Phase seperator model"
    annotation (Placement(transformation(extent={{-10,10},{10,30}})));

  //
  // Definition of connectors
  //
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
  // Connection of fluid ports
  //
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

end VariableDisrectisation;
