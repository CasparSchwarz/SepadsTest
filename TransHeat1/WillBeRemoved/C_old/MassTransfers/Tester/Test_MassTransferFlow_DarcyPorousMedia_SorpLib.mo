within TransHeat.WillBeRemoved.C_old.MassTransfers.Tester;
model Test_MassTransferFlow_DarcyPorousMedia_SorpLib
  "Tester for flow mass transfer model using Darcy's porous media approach for the  mass transfer coefficient"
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
    is_flapValve=true,
    is_flowAB=false,
      redeclare model MassTransfer_dp =
        MassTransferPhenomena.dp_DarcyPorousMedia (k=0.5, thickness=0.32))
    "Mass transfer model"
    annotation (Placement(transformation(extent={{-10,40},{10,60}})));

  SorpLib.Components.MassTransfer.MassTransferFlow
    SorpLibMassTransportDiffusion(
    isClosable=true,
    isFlap=true,
    m_flowStart=1e-4,
    pStart=100000,
    openingDirection=false,
    redeclare model MassTransfer_flow =
        SorpLib.Components.MassTransfer.MassTransferPhenomena.DarcyPorousMedia_dp
        (area=1,
         dx=0.32,
         k=0.5))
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
    freqHz=1/100,
    amplitude=300)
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
    pFixed(displayUnit="kPa") = 1750.51,
    hFixed=2.8e6,
    boundaryType="p",
    use_pressureInput=true,
    use_massFlowRateInput=false)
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
    pFixed(displayUnit="kPa") = 1750.51,
    hFixed=2.8e6,
    boundaryType="p",
    use_pressureInput=true,
    use_massFlowRateInput=false)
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
  connect(booleanStep.y, SorpLibMassTransportDiffusion.open) annotation (Line(
        points={{-9,0},{0,0},{0,-43.9}},       color={255,0,255}));
  connect(specificEnthalpy.y, vleBoundaryOutlet1.h_in)
    annotation (Line(points={{59,0},{50,0},{50,48},{44,48}}, color={0,0,127}));
  connect(specificEnthalpy.y, vleBoundaryOutlet2.h_in) annotation (Line(points={
          {59,0},{50,0},{50,-52},{44,-52}}, color={0,0,127}));
  connect(sine.y, vleBoundaryInlet1.p_in) annotation (Line(points={{-59,0},{-50,
          0},{-50,56},{-44,56}}, color={0,0,127}));
  connect(sine.y, vleBoundaryInlet2.p_in) annotation (Line(points={{-59,0},{-50,
          0},{-50,-44},{-44,-44}}, color={0,0,127}));
  connect(massTransferFlow.open_input, booleanToReal.y) annotation (Line(points=
         {{0,40},{0,37.5},{7.21645e-016,37.5},{7.21645e-016,35}}, color={0,0,127}));
  connect(booleanToReal.u, booleanStep.y) annotation (Line(points={{-6.66134e-016,
          12},{0,0},{-9,0}}, color={255,0,255}));

  //
  // Annotations
  //
  annotation (experiment(StopTime=500));
end Test_MassTransferFlow_DarcyPorousMedia_SorpLib;
