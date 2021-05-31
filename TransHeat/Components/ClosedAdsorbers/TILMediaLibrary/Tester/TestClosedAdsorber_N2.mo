within TransHeat.Components.ClosedAdsorbers.TILMediaLibrary.Tester;
model TestClosedAdsorber_N2
  "Test for closed adsorber with internal diffusion model of binary mixture"
  extends Modelica.Icons.Example;

  //
  // Definition of models
  //
  ClosedAdsorber_N2 closedAdsorber(
    no_cells_liquid=20,
    adsorberGeometry(length_hx=7),
    use_casing=true,
    redeclare model HeatTransferModel_WE =
        HeatTransfers.TransportPhenomena.Internal.Wall.ConstantR (constantR=
            1e12),
    redeclare model HeatTransferModel_TubeSide =
        HeatTransfers.TransportPhenomena.External.LiquidTube.SiederTate,
    redeclare model HeatTransfer_Casing =
        HeatTransfers.TransportPhenomena.Internal.General.ConstantAlpha (
          constantAlpha=1),
    redeclare model PressureDropModel =
        Fittings.HydraulicResistors.TransportPhenomena.LiquidTube.Konakov,
    pInitial_liquidCell_1=1000000,
    pInitial_liquidCell_N=1020000,
    TInitial_liquidCell_1=303.15,
    TInitial_liquidCell_N=303.15,
    TInitial_wallCell_1=303.15,
    TInitial_wallCell_N=303.15,
    TInitial_WPair=303.15,
    is_flapValve=true,
    is_individualFlapValve=true,
    xInitial_Wpair={0.05,0.05}) "Closed adsorber model"
    annotation (Placement(transformation(extent={{-20,-20},{20,20}})));

  //
  // Definition of boundaries
  //
protected
  TILMedia.VLEFluid_dT evap_comp1(
    redeclare TILMedia.VLEFluidTypes.TILMedia_Water vleFluidType,
    d=evap_comp1.VLE.d_v,
    T=283.15) "Fluid properties of component 1 at evaporator"
    annotation (Placement(transformation(extent={{-80,-80},{-60,-60}})));
  TILMedia.VLEFluid_dT evap_comp2(
    redeclare TILMedia.VLEFluidTypes.TILMedia_Ethanol vleFluidType,
    d=evap_comp2.VLE.d_v,
    T=283.15) "Fluid properties of component 2 at evaporator"
    annotation (Placement(transformation(extent={{60,-80},{80,-60}})));

  TILMedia.VLEFluid_dT cond_comp1(
    redeclare TILMedia.VLEFluidTypes.TILMedia_Water vleFluidType,
    d=cond_comp1.VLE.d_l,
    T=303.15) "Fluid properties of component 1 at condenser"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  TILMedia.VLEFluid_dT cond_comp2(
    redeclare TILMedia.VLEFluidTypes.TILMedia_Ethanol vleFluidType,
    d=cond_comp2.VLE.d_l,
    T=303.15) "Fluid properties of component 2 at condenser"
    annotation (Placement(transformation(extent={{60,60},{80,80}})));

  Modelica.Blocks.Sources.RealExpression specificEnthalpyEvaporator_comp1(y=
        evap_comp1.h) "Specific enthalpy of component 1 at evaporator"
    annotation (Placement(transformation(
        extent={{10,10},{-10,-10}},
        rotation=270,
        origin={-30,-70})));
  Modelica.Blocks.Sources.RealExpression specificEnthalpyEvaporator_comp2(y=
        evap_comp2.h) "Specific enthalpy of component 2 at evaporator"
    annotation (Placement(transformation(
        extent={{10,-10},{-10,10}},
        rotation=270,
        origin={30,-70})));

  Modelica.Blocks.Sources.RealExpression PressureEvaporator_comp1(y=evap_comp1.p)
    "Pressure of component 1 at evaporator" annotation (Placement(
        transformation(
        extent={{10,-10},{-10,10}},
        rotation=270,
        origin={-16,-70})));
  Modelica.Blocks.Sources.RealExpression PressureEvaporator_comp2(y=evap_comp2.p)
    "Pressure of component 2 at evaporator" annotation (Placement(
        transformation(
        extent={{10,10},{-10,-10}},
        rotation=270,
        origin={16,-70})));

  Boundaries.TILMediaLibrary.VLEBoundary     vleBoundaryEvaporator_comp1(
    use_pInput=true,
    use_hInput=true,
    redeclare TILMedia.VLEFluidTypes.TILMedia_Water Medium)
                  "Conditions at evaporator of component 1" annotation (
      Placement(transformation(
        extent={{-4,10},{4,-10}},
        rotation=90,
        origin={-20,-40})));
  Boundaries.TILMediaLibrary.VLEBoundary     vleBoundaryEvaporator_comp2(
    use_pInput=true,
    use_hInput=true,
    redeclare TILMedia.VLEFluidTypes.TILMedia_Ethanol Medium)
                  "Conditions at evaporator of component 2" annotation (
      Placement(transformation(
        extent={{-4,-10},{4,10}},
        rotation=90,
        origin={20,-40})));

  Modelica.Blocks.Sources.RealExpression specificEnthalpyCondenser_comp1(y=
        cond_comp1.h) "Specific enthalpy of component 1 at condenser"
    annotation (Placement(transformation(
        extent={{-10,10},{10,-10}},
        rotation=270,
        origin={-30,70})));
  Modelica.Blocks.Sources.RealExpression specificEnthalpyCondenser_comp2(y=
        cond_comp2.h) "Specific enthalpy of component 2 at condenser"
    annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=270,
        origin={30,70})));

  Modelica.Blocks.Sources.RealExpression PressureCondenser_comp1(y=cond_comp1.p)
    "Pressure of component 1 at condenser" annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        rotation=270,
        origin={-16,70})));
  Modelica.Blocks.Sources.RealExpression PressureCondenser_comp2(y=cond_comp2.p)
    "Pressure of component 2 at condenser" annotation (Placement(
        transformation(
        extent={{-10,10},{10,-10}},
        rotation=270,
        origin={16,70})));

  Boundaries.TILMediaLibrary.VLEBoundary     vleBoundaryCondenser_comp1(
    use_pInput=true,
    use_hInput=true,
    redeclare TILMedia.VLEFluidTypes.TILMedia_Water Medium)
            "Conditions at condenser of component 1" annotation (
      Placement(transformation(
        extent={{4,10},{-4,-10}},
        rotation=90,
        origin={-20,40})));
  Boundaries.TILMediaLibrary.VLEBoundary     vleBoundaryCondenser_comp2(
    use_pInput=true,
    use_hInput=true,
    redeclare TILMedia.VLEFluidTypes.TILMedia_Ethanol Medium)
            "Conditions at condenser of component 2" annotation (
      Placement(transformation(
        extent={{4,-10},{-4,10}},
        rotation=90,
        origin={20,40})));

  Modelica.Blocks.Sources.Step step(
    height=60,
    offset=273.15 + 30,
    startTime=10000) "Inlet temperature of adsorber"
    annotation (Placement(transformation(extent={{80,-30},{60,-10}})));

  Boundaries.TILMediaLibrary.LiquidBoundary liquidBoundaryA1(
    boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.VolumeFlow,
    boundaryType_S=TransHeat.Internals.Types.BoundaryStream.Temperature,
    V_flow(displayUnit="l/min") = -0.00016666666666667,
    use_TInput=true)
    "Fluid properties at liquid port A"
    annotation (Placement(transformation(extent={{44,-30},{36,-10}})));

  Boundaries.TILMediaLibrary.LiquidBoundary liquidBoundaryB1(p=1000000)
    "Fluid properties at liquid port B"
    annotation (Placement(transformation(extent={{44,30},{36,10}})));

equation
  //
  // Connections
  //
  connect(vleBoundaryEvaporator_comp1.p_input, PressureEvaporator_comp1.y)
    annotation (Line(points={{-13,-40.48},{-13,-50.24},{-16,-50.24},{-16,-59}},
        color={0,0,127}));
  connect(specificEnthalpyEvaporator_comp1.y, vleBoundaryEvaporator_comp1.h_input)
    annotation (Line(points={{-30,-59},{-26,-59},{-26,-40.48},{-24,-40.48}},
        color={0,0,127}));
  connect(vleBoundaryEvaporator_comp2.p_input, PressureEvaporator_comp2.y)
    annotation (Line(points={{13,-40.48},{13,-50.24},{16,-50.24},{16,-59}},
        color={0,0,127}));
  connect(vleBoundaryEvaporator_comp2.h_input, specificEnthalpyEvaporator_comp2.y)
    annotation (Line(points={{24,-40.48},{28,-40.48},{28,-59},{30,-59}}, color=
          {0,0,127}));
  connect(PressureCondenser_comp1.y, vleBoundaryCondenser_comp1.p_input)
    annotation (Line(points={{-16,59},{-14,59},{-14,40.48},{-13,40.48}}, color=
          {0,0,127}));
  connect(specificEnthalpyCondenser_comp1.y, vleBoundaryCondenser_comp1.h_input)
    annotation (Line(points={{-30,59},{-28,59},{-28,40.48},{-24,40.48}}, color=
          {0,0,127}));
  connect(PressureCondenser_comp2.y, vleBoundaryCondenser_comp2.p_input)
    annotation (Line(points={{16,59},{16,40.48},{13,40.48}}, color={0,0,127}));
  connect(specificEnthalpyCondenser_comp2.y, vleBoundaryCondenser_comp2.h_input)
    annotation (Line(points={{30,59},{28,59},{28,40.48},{24,40.48}}, color={0,0,
          127}));
  connect(liquidBoundaryA1.T_input, step.y) annotation (Line(points={{40.48,-27},
          {50.24,-27},{50.24,-20},{59,-20}}, color={0,0,127}));

  connect(vleBoundaryEvaporator_comp1.port, closedAdsorber.VLE_evaporator[1])
    annotation (Line(
      points={{-20,-40},{-20,-20},{0,-20}},
      color={0,140,72},
      thickness=1));
  connect(vleBoundaryEvaporator_comp2.port, closedAdsorber.VLE_evaporator[2])
    annotation (Line(
      points={{20,-40},{20,-20},{0,-20}},
      color={0,140,72},
      thickness=1));
  connect(vleBoundaryCondenser_comp1.port, closedAdsorber.VLE_condenser[1])
    annotation (Line(
      points={{-20,40},{-20,20},{0,20}},
      color={0,140,72},
      thickness=1));
  connect(vleBoundaryCondenser_comp2.port, closedAdsorber.VLE_condenser[2])
    annotation (Line(
      points={{20,40},{20,20},{0,20}},
      color={0,140,72},
      thickness=1));
  connect(liquidBoundaryA1.port, closedAdsorber.liquid_a) annotation (Line(
      points={{40,-20},{32,-20},{32,-8},{20,-8}},
      color={28,108,200},
      thickness=1));
  connect(liquidBoundaryB1.port, closedAdsorber.liquid_b) annotation (Line(
      points={{40,20},{32,20},{32,8.4},{20,8.4}},
      color={28,108,200},
      thickness=1));

  //
  // Annotations
  //
  annotation (experiment(StopTime=20000), Documentation(revisions="<html>
<ul>
  <li>
  January 19, 2021, by Mirko Engelpracht:<br/>
  First implementation after restructuring of the library.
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
end TestClosedAdsorber_N2;
