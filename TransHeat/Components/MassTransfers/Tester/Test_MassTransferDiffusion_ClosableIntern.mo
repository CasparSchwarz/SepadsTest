within TransHeat.Components.MassTransfers.Tester;
model Test_MassTransferDiffusion_ClosableIntern
  "Tester for mass transfer model with internal calculated equilibrium properties"
  extends Modelica.Icons.Example;

  //
  // Definition of system information manager
  //
  inner TIL.SystemInformationManager sim(
    redeclare  TILMedia.VLEFluidTypes.TILMedia_Water vleFluidType1)
    "System Information Manager"
    annotation (Placement(transformation(extent={{80,80},{100,100}})));

  //
  // Definition of models
  //

public
  MassTransferDiffusion massTransferDiffusion(
    is_activelyCloseable=true,
    is_flapValve=true,
    is_flowAB=false,
    is_pressureFlapValve=false,
    is_temperature_AB=true,
    calc_temperaturesInternally=true,
    redeclare model MassTransfer_dx = MassTransferPhenomena.dx_Glueckauf (
        m_sorbent=2,
        r_sorbent=0.0007,
        D=1.8e-8),
    redeclare model WorkingPair =
        Media.WorkingPair.SingleComponent.H2O_AQSOAZ02_Goldsworthy,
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

  Modelica.Blocks.Sources.BooleanStep booleanStep(startTime=250, startValue=false)
    "Indicator for status of mass transport"
    annotation (Placement(transformation(extent={{-36,-60},{-16,-40}})));

  TIL.VLEFluidComponents.Boundaries.Boundary vleBoundaryInlet1(
    boundaryType="p",
    pFixed(displayUnit="kPa") = 1750.51,
    hFixed=2.8e6,
    use_pressureInput=true)
    "Inlet conditions"
    annotation (Placement(transformation(extent={{-44,-10},{-36,10}})));
  TIL.VLEFluidComponents.Boundaries.Boundary vleBoundaryOutlet1(
    boundaryType="p",
    pFixed(displayUnit="kPa") = 1900,
    use_specificEnthalpyInput=true,
    hFixed=2.8e6)
    "Outlet conditions"
    annotation (Placement(transformation(extent={{44,-10},{36,10}})));


equation
  //
  // Connections
  //
  connect(vleBoundaryInlet1.port, massTransferDiffusion.vlePortA) annotation (
      Line(
      points={{-40,0},{-10,0}},
      color={153,204,0},
      thickness=0.5));
  connect(massTransferDiffusion.vlePortB, vleBoundaryOutlet1.port) annotation (
      Line(
      points={{10,0},{40,0}},
      color={153,204,0},
      thickness=0.5));
  connect(sine.y, vleBoundaryInlet1.p_in) annotation (Line(points={{-59,0},{-50,0},
          {-50,6},{-44,6}},      color={0,0,127}));
  connect(specificEnthalpy.y, vleBoundaryOutlet1.h_in)
    annotation (Line(points={{59,0},{52,0},{52,-2},{44,-2}}, color={0,0,127}));
  connect(booleanStep.y, massTransferDiffusion.open_input)
    annotation (Line(points={{-15,-50},{0,-50},{0,-10}}, color={255,0,255}));

  //
  // Annotations
  //
  annotation (experiment(StopTime=500));
end Test_MassTransferDiffusion_ClosableIntern;
