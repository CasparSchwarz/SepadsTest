within TransHeat.WillBeRemoved.C_old.MassTransfers.Tester;
model Test_MassTransferFlow_LaminarFlow_SorpLib
  "Tester for flow mass transfer model using laminar mass transfer coefficient"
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
  MassTransfers.MassTransferFlow massTransferFlow(is_activelyCloseable=true,
      redeclare model MassTransfer_dp = MassTransferPhenomena.dp_LaminarFlow (
        zeta_lam=20,
        length=0.4,
        inner_diameter=0.03)) "Mass transfer model"
    annotation (Placement(transformation(extent={{-10,40},{10,60}})));

  SorpLib.Components.MassTransfer.MassTransferFlow
    SorpLibMassTransportDiffusion(
    isClosable=true,
    isFlap=false,
    pStart=100000,
    m_flowStart=1e-4,
    redeclare model MassTransfer_flow =
        SorpLib.Components.MassTransfer.MassTransferPhenomena.Laminar_dp (
        zeta_lam=20,
        L=0.4,
        d=0.03))
    "Model for mass transport"
    annotation (Placement(transformation(extent={{-10,-44},{10,-56}})));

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
    annotation (Placement(transformation(extent={{-30,-10},{-10,10}})));
  Modelica.Blocks.Math.BooleanToReal booleanToReal "Convert input signal"
    annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=90,
        origin={0,24})));

  TIL.VLEFluidComponents.Boundaries.Boundary vleBoundaryInlet1(
    boundaryType="p",
    pFixed(displayUnit="kPa") = 1750.51,
    hFixed=2.8e6,
    use_pressureInput=true)
    "Inlet conditions"
    annotation (Placement(transformation(extent={{-44,40},{-36,60}})));
  TIL.VLEFluidComponents.Boundaries.Boundary vleBoundaryOutlet1(
    boundaryType="p",
    pFixed(displayUnit="kPa") = 1900,
    use_specificEnthalpyInput=true,
    hFixed=2.8e6)
    "Outlet conditions"
    annotation (Placement(transformation(extent={{44,40},{36,60}})));

  TIL.VLEFluidComponents.Boundaries.Boundary vleBoundaryInlet2(
    boundaryType="p",
    pFixed(displayUnit="kPa") = 1750.51,
    hFixed=2.8e6,
    use_pressureInput=true)
    "Inlet conditions"
    annotation (Placement(transformation(extent={{-44,-60},{-36,-40}})));
  TIL.VLEFluidComponents.Boundaries.Boundary vleBoundaryOutlet2(
    boundaryType="p",
    pFixed(displayUnit="kPa") = 1900,
    use_specificEnthalpyInput=true,
    hFixed=2.8e6)
    "Outlet conditions"
    annotation (Placement(transformation(extent={{44,-60},{36,-40}})));

  //
  // Definition of variables
  //
public
  Modelica.SIunits.Pressure diff_dp=massTransferFlow.dp -
      SorpLibMassTransportDiffusion.dp "Difference of pressure drop";
  Modelica.SIunits.MassFlowRate diff_m_flow_A=massTransferFlow.vlePortA.m_flow -
      SorpLibMassTransportDiffusion.vlePortA.m_flow
    "Difference of mass flow rate at port A";

equation
  //
  // Connections
  //
  connect(vleBoundaryInlet1.port, massTransferFlow.vlePortA) annotation (Line(
      points={{-40,50},{-10,50}},
      color={153,204,0},
      thickness=0.5));
  connect(massTransferFlow.vlePortB, vleBoundaryOutlet1.port) annotation (Line(
      points={{10,50},{40,50}},
      color={153,204,0},
      thickness=0.5));
  connect(vleBoundaryInlet2.port, SorpLibMassTransportDiffusion.vlePortA)
    annotation (Line(
      points={{-40,-50},{-9.1,-50}},
      color={153,204,0},
      thickness=0.5));
  connect(SorpLibMassTransportDiffusion.vlePortB, vleBoundaryOutlet2.port)
    annotation (Line(
      points={{9.2,-50},{40,-50}},
      color={153,204,0},
      thickness=0.5));
  connect(sine.y, vleBoundaryInlet1.p_in) annotation (Line(points={{-59,0},{-50,
          0},{-50,56},{-44,56}}, color={0,0,127}));
  connect(sine.y, vleBoundaryInlet2.p_in) annotation (Line(points={{-59,0},{-50,
          0},{-50,-44},{-44,-44}}, color={0,0,127}));
  connect(booleanStep.y, SorpLibMassTransportDiffusion.open) annotation (Line(
        points={{-9,0},{0,0},{0,-43.9}},       color={255,0,255}));
  connect(specificEnthalpy.y, vleBoundaryOutlet1.h_in)
    annotation (Line(points={{59,0},{50,0},{50,48},{44,48}}, color={0,0,127}));
  connect(specificEnthalpy.y, vleBoundaryOutlet2.h_in) annotation (Line(points={
          {59,0},{50,0},{50,-52},{44,-52}}, color={0,0,127}));
  connect(booleanStep.y, booleanToReal.u) annotation (Line(points={{-9,0},{-6.66134e-016,
          0},{-6.66134e-016,12}}, color={255,0,255}));
  connect(booleanToReal.y, massTransferFlow.open_input) annotation (Line(points=
         {{7.21645e-016,35},{7.21645e-016,36.5},{0,36.5},{0,40}}, color={0,0,127}));

  //
  // Annotations
  //
  annotation (experiment(StopTime=500));
end Test_MassTransferFlow_LaminarFlow_SorpLib;
