within TransHeat.Components.MassTransfers.ModelicaMediaLibrary.Tester;
model test_VLEMassTransferDiffusion_ExternallyClosed
  "Tester for mass transfer model with internal calculated equilibrium properties"
  extends Modelica.Icons.Example;

  //
  // Definition of models
  //
  ModelicaMediaLibrary.VLEMassTransferDiffusion massTransferDiffusion(
    is_activelyCloseable=true,
    is_flapValve=true,
    is_flowAB=false,
    redeclare model MassTransfer_dx =
        TransportPhenomena.LoadingDriven.dx_Glueckauf (
        m_sorbent=2,
        r_sorbent=0.0007,
        D=1.8e-8),
    redeclare model WorkingPair =
        Media.WorkingPair.SingleComponent.Modelica_VLE.H2O_AQSOAZ02_Goldsworthy,
    calculate_equilibriumPropertiesInternally=true) "Mass transfer model"
    annotation (Placement(transformation(extent={{-10,-10},{10,10}})));

  //
  // Definition of boundaries
  //
protected
  Modelica.Blocks.Sources.RealExpression specificEnthalpy(y=2.8e6 + 50*time)
    "Inpput for specific enthalpy"
    annotation (Placement(transformation(extent={{80,-10},{60,10}})));
  Modelica.Blocks.Sources.Sine sine(
    offset=1800,
    amplitude=300,
    freqHz=1/100)
    "Inputsignal for pressure at port A"
    annotation (Placement(transformation(extent={{-80,-10},{-60,10}})));

  Modelica.Blocks.Sources.Step step(startTime=250)
    "Indicator for status of mass transport"
    annotation (Placement(transformation(extent={{-36,-60},{-16,-40}})));

  Boundaries.ModelicaMediaLibrary.VLEBoundary vleBoundaryInlet1(
    boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.Pressure,
    boundaryType_S=TransHeat.Internals.Types.BoundaryStream.SpecificEnthalpy,
    use_pInput=true,
    h=2.8e6)
    "Inlet conditions"
    annotation (Placement(transformation(extent={{-44,-10},{-36,10}})));

  Boundaries.ModelicaMediaLibrary.VLEBoundary vleBoundaryOutlet1(
    boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.Pressure,
    boundaryType_S=TransHeat.Internals.Types.BoundaryStream.SpecificEnthalpy,
    p(displayUnit="kPa") = 1900,
    use_hInput=true)
                  "Outlet conditions"
    annotation (Placement(transformation(extent={{44,-10},{36,10}})));

equation
  //
  // Connections
  //
  connect(step.y, massTransferDiffusion.open_input)
    annotation (Line(points={{-15,-50},{0,-50},{0,-10}}, color={0,0,127}));
  connect(sine.y, vleBoundaryInlet1.p_input) annotation (Line(points={{-59,0},{-50,
          0},{-50,7},{-40.48,7}}, color={0,0,127}));
  connect(vleBoundaryInlet1.port, massTransferDiffusion.port_a) annotation (
      Line(
      points={{-40,0},{-10,0}},
      color={0,140,72},
      thickness=1));
  connect(massTransferDiffusion.port_b, vleBoundaryOutlet1.port) annotation (
      Line(
      points={{10,0},{40,0}},
      color={0,140,72},
      thickness=1));
  connect(vleBoundaryOutlet1.h_input, specificEnthalpy.y) annotation (Line(
        points={{40.48,-4},{50,-4},{50,0},{59,0}}, color={0,0,127}));

  //
  // Annotations
  //
  annotation (experiment(StopTime=500));
end test_VLEMassTransferDiffusion_ExternallyClosed;
