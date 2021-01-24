within TransHeat.Components.MassTransfers.TILMediaLibrary.Tester;
model test_VLEBinaryMassTransfer_Superposition
  "Tester for mass transfer model with internal calculated equilibrium properties for binary mixture"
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
  TILMediaLibrary.VLEBinaryMassTransfer_Superposition massTransfer(
    is_activelyCloseable=true,
    is_flapValve=true,
    is_flowAB=true,
    calculate_FluidProperties=false,
    is_individualFlapValve=false,
    calculate_equilibriumPropertiesInternally=true,
    redeclare model MassTransfer_comp1_dx =
        TransportPhenomena.LoadingDriven.dx_Glueckauf (r_sorbent=0.00045),
    redeclare model MassTransfer_comp2_dx =
        TransportPhenomena.LoadingDriven.dx_Glueckauf (r_sorbent=0.00045))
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
  annotation (experiment(StopTime=500));
end test_VLEBinaryMassTransfer_Superposition;
