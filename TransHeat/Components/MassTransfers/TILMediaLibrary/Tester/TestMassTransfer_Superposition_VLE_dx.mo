within TransHeat.Components.MassTransfers.TILMediaLibrary.Tester;
model TestMassTransfer_Superposition_VLE_dx
  "Tester for loading-driven mass transfer model with equilibrium properties for binary mixture calculated internally"
  extends Modelica.Icons.Example;

  //
  // Definition of models
  //
  TILMedia.VLEFluid_dT phaseSeperator_comp1(
    redeclare TILMedia.VLEFluidTypes.TILMedia_Water vleFluidType,
    d=phaseSeperator_comp1.VLE.d_v,
    T=283.15) "Fluid properties of component 1 at phase seperator"
    annotation (Placement(transformation(extent={{60,40},{80,60}})));
  TILMedia.VLEFluid_dT phaseSeperator_comp2(
    redeclare TILMedia.VLEFluidTypes.TILMedia_Ethanol vleFluidType,
    d=phaseSeperator_comp2.VLE.d_v,
    T=283.15) "Fluid properties of component 2 at phase seperator"
    annotation (Placement(transformation(extent={{60,-60},{80,-40}})));

  //
  // Definition of boundaries
  //
  MassTransfer_Superposition_VLE_dx massTransfer(
    is_activelyCloseable=true,
    is_flapValve=true,
    is_flowAB=true,
    calculate_FluidProperties=false,
    propertiesPosition=TransHeat.Internals.Types.PositionProperties.ActualInlet,
    is_individualFlapValve=false,
    calculate_equilibriumPropertiesInternally=true,
    redeclare model MassTransfer_comp1_dx =
        TransportPhenomena.LoadingDriven.Glueckauf (   r_sorbent=0.00045),
    redeclare model MassTransfer_comp2_dx =
        TransportPhenomena.LoadingDriven.Glueckauf (   r_sorbent=0.00045))
    "Mass transfer model"
    annotation (Placement(transformation(extent={{20,20},{-20,-20}})));

protected
  Modelica.Blocks.Sources.RealExpression specificEnthalpyPhaseSeperator_comp1(y=
        phaseSeperator_comp1.h)
    "Specific enthalpy of component 1 at phase seperator"
    annotation (Placement(transformation(extent={{80,10},{60,30}})));
  Modelica.Blocks.Sources.RealExpression specificEnthalpyPhaseSeperator_comp2(y=
        phaseSeperator_comp2.h)
    "Specific enthalpy of component 2 at phase seperator"
    annotation (Placement(transformation(extent={{80,-10},{60,-30}})));

  Modelica.Blocks.Sources.RealExpression PressurePhaseSeperator_comp1(y=
        phaseSeperator_comp1.p)
    "Pressure of component 1 at phase seperator"
    annotation (Placement(transformation(extent={{80,20},{60,0}})));
  Modelica.Blocks.Sources.RealExpression PressurePhaseSeperator_comp2(y=
        phaseSeperator_comp2.p)
    "Pressure of component 2 at phase seperator"
    annotation (Placement(transformation(extent={{80,-20},{60,0}})));

  Boundaries.TILMediaLibrary.VLEBoundary     vleBoundaryPhaseSeperator_comp1(
    boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.Pressure,
    boundaryType_S=TransHeat.Internals.Types.BoundaryStream.SpecificEnthalpy,
    use_pInput=true,
    use_hInput=true)
                  "Conditions at phase seperator of component 1"
    annotation (Placement(transformation(extent={{44,20},{36,0}})));
  Boundaries.TILMediaLibrary.VLEBoundary     vleBoundaryPhaseSeperator_comp2(
    boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.Pressure,
    boundaryType_S=TransHeat.Internals.Types.BoundaryStream.SpecificEnthalpy,
    use_pInput=true,
    use_hInput=true,
    redeclare TILMedia.VLEFluidTypes.TILMedia_Ethanol Medium)
                  "Conditions at phase seperator of component 2"
    annotation (Placement(transformation(extent={{44,-20},{36,0}})));

  Modelica.Blocks.Sources.Sine sine_comp1(
    offset=1300,
    amplitude=300,
    freqHz=1/100) "Inputsignal for pressure of component 1"
    annotation (Placement(transformation(extent={{-90,10},{-70,30}})));
  Modelica.Blocks.Sources.Sine sine_comp2(
    offset=3000,
    amplitude=500,
    freqHz=1/100) "Inputsignal for pressure of component 2"
    annotation (Placement(transformation(extent={{-90,0},{-70,-20}})));

  Boundaries.TILMediaLibrary.VLEBoundary     vleBoundaryAdsorber_comp1(
    boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.Pressure,
    boundaryType_S=TransHeat.Internals.Types.BoundaryStream.Temperature,
    use_pInput=true,
    T=303.15)               "Conditions at adsorber of component 1"
    annotation (Placement(transformation(extent={{-44,20},{-36,0}})));
  Boundaries.TILMediaLibrary.VLEBoundary     vleBoundaryAdsorber_comp2(
    boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.Pressure,
    boundaryType_S=TransHeat.Internals.Types.BoundaryStream.Temperature,
    use_pInput=true,
    T=303.15,
    redeclare TILMedia.VLEFluidTypes.TILMedia_Ethanol Medium)
                            "Conditions at adsorber of component 2"
    annotation (Placement(transformation(extent={{-44,-20},{-36,0}})));

  Modelica.Blocks.Sources.Step step(startTime=250)
    "Indicator for status of mass transport"
    annotation (Placement(transformation(extent={{-40,40},{-20,60}})));
equation
  //
  // Connections
  //
  connect(step.y, massTransfer.open_input)
    annotation (Line(points={{-19,50},{0,50},{0,20}}, color={0,0,127}));
  connect(sine_comp1.y, vleBoundaryAdsorber_comp1.p_input) annotation (Line(
        points={{-69,20},{-60,20},{-60,3},{-40.48,3}}, color={0,0,127}));
  connect(sine_comp2.y, vleBoundaryAdsorber_comp2.p_input) annotation (Line(
        points={{-69,-10},{-60,-10},{-60,-3},{-40.48,-3}}, color={0,0,127}));
  connect(specificEnthalpyPhaseSeperator_comp1.y, vleBoundaryPhaseSeperator_comp1.h_input)
    annotation (Line(points={{59,20},{50,20},{50,14},{40.48,14}}, color={0,0,127}));
  connect(PressurePhaseSeperator_comp1.y, vleBoundaryPhaseSeperator_comp1.p_input)
    annotation (Line(points={{59,10},{50,10},{50,3},{40.48,3}}, color={0,0,127}));
  connect(PressurePhaseSeperator_comp2.y, vleBoundaryPhaseSeperator_comp2.p_input)
    annotation (Line(points={{59,-10},{50,-10},{50,-3},{40.48,-3}}, color={0,0,127}));
  connect(specificEnthalpyPhaseSeperator_comp2.y, vleBoundaryPhaseSeperator_comp2.h_input)
    annotation (Line(points={{59,-20},{50,-20},{50,-14},{40.48,-14}}, color={0,0,127}));
  connect(vleBoundaryPhaseSeperator_comp1.port, massTransfer.port_a[1])
    annotation (Line(
      points={{40,10},{20,10},{20,0}},
      color={0,140,72},
      thickness=1));
  connect(vleBoundaryPhaseSeperator_comp2.port, massTransfer.port_a[2])
    annotation (Line(
      points={{40,-10},{20,-10},{20,0}},
      color={0,140,72},
      thickness=1));
  connect(vleBoundaryAdsorber_comp1.port, massTransfer.port_b[1]) annotation (
      Line(
      points={{-40,10},{-20,10},{-20,0}},
      color={0,140,72},
      thickness=1));
  connect(vleBoundaryAdsorber_comp2.port, massTransfer.port_b[2]) annotation (
      Line(
      points={{-40,-10},{-20,-10},{-20,0}},
      color={0,140,72},
      thickness=1));

  //
  // Annotations
  //
  annotation (experiment(StopTime=500), Documentation(revisions="<html>
<ul>
  <li>
  January 18, 2021, by Mirko Engelpracht:<br/>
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
end TestMassTransfer_Superposition_VLE_dx;
