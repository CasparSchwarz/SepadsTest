within TransHeat.Components.MassTransfers.Tester;
model Test_MassTransferDiffusion_ClosableExtern_SorpLib
  "Tester for mass transfer model with external calculated equilibrium properties"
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
protected
  TILMedia.VLEFluid_ph vleFluidAds(
    p=massTransferDiffusion.vlePortB.p,
    final vleFluidType=sim.vleFluidType1,
    computeTransportProperties=false,
    computeSurfaceTension=false,
    h=inStream(massTransferDiffusion.vlePortB.h_outflow),
    xi=inStream(massTransferDiffusion.vlePortB.xi_outflow))
    "Fluid properties at port B" annotation (Placement(transformation(extent={{
            30,70},{50,90}}, rotation=0)));

  Media.WorkingPair.WillBeRemovedSoon.H2O_AQSOAZ02_Goldsworthy
    h2O_AQSOAZ02_Goldsworthy(
    final x_adsorpt=x_Bequ,
    final T_adsorpt=vleFluidAds.T,
    final p_adsorpt=massTransferDiffusion.vlePortB.p,
    use_pInitial=false) "Working pair at port B"
    annotation (Placement(transformation(extent={{10,72},{30,92}})));

public
  MassTransferDiffusion massTransferDiffusion(
    is_activelyCloseable=true,
    redeclare model MassTransfer_dx = MassTransferPhenomena.dx_Glueckauf (
        m_sorbent=2,
        r_sorbent=0.0007,
        D=1.8e-8),
    redeclare model WorkingPair =
        Media.WorkingPair.WillBeRemovedSoon.H2O_AQSOAZ02_Goldsworthy,
    T_Bequ=h2O_AQSOAZ02_Goldsworthy.T_adsorpt,
    x_Bequ=h2O_AQSOAZ02_Goldsworthy.x_adsorpt) "Mass transfer model"
    annotation (Placement(transformation(extent={{-10,40},{10,60}})));

  SorpLib.Components.MassTransfer.MassTransferDiffusion
    SorpLibMassTransportDiffusion(
    pStart(displayUnit="kPa") = 1200000,
    final isClosable=true,
    redeclare model AdsorbentAdsorbate =
        SorpLib.Media.AdsorbentAdsorbate.AQSOAZ02WaterGoldsworthy,
    redeclare model MassTransfer_diffusion_dx =
        SorpLib.Components.MassTransfer.MassTransferPhenomena.Glueckauf_dx (
        m_ads=2,
        D=1.8e-8,
        r=0.0007),
    final inputChoice="dx",
  openingDirection=false,
  isFlap=false)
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
    annotation (Placement(transformation(extent={{-36,-10},{-16,10}})));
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
  Real x_Bequ(unit="kg/kg")
    "Equilibrium loading of adsorbate";

public
  Modelica.SIunits.Pressure diff_dp=massTransferDiffusion.dp -
      SorpLibMassTransportDiffusion.dp "Difference of pressure drop";
  Modelica.SIunits.MassFlowRate diff_m_flow_A=massTransferDiffusion.vlePortA.m_flow
       - SorpLibMassTransportDiffusion.vlePortA.m_flow
    "Difference of mass flow rate at port A";

equation
  //
  // Connections
  //
  connect(vleBoundaryInlet1.port, massTransferDiffusion.vlePortA) annotation (
      Line(
      points={{-40,50},{-10,50}},
      color={153,204,0},
      thickness=0.5));
  connect(massTransferDiffusion.vlePortB, vleBoundaryOutlet1.port) annotation (
      Line(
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
        points={{-15,0},{0,0},{0,-43.9}},      color={255,0,255}));
  connect(specificEnthalpy.y, vleBoundaryOutlet1.h_in)
    annotation (Line(points={{59,0},{50,0},{50,48},{44,48}}, color={0,0,127}));
  connect(specificEnthalpy.y, vleBoundaryOutlet2.h_in) annotation (Line(points={
          {59,0},{50,0},{50,-52},{44,-52}}, color={0,0,127}));
  connect(massTransferDiffusion.open_input, booleanToReal.y) annotation (Line(
        points={{0,40},{0,37.5},{7.21645e-016,37.5},{7.21645e-016,35}}, color={0,
          0,127}));
  connect(booleanToReal.u, booleanStep.y) annotation (Line(points={{-6.66134e-016,
          12},{0,0},{-15,0}}, color={255,0,255}));

  //
  // Annotations
  //
  annotation (experiment(StopTime=500));
end Test_MassTransferDiffusion_ClosableExtern_SorpLib;
