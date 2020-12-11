within TransHeat.Components.MassTransfers.Tester;
model Test_MassTransferDiffusion_Intern2_SorpLib
  "Tester for mass transfer model with intern calculated equilibrium properties"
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
    calculate_equilibriumPropertiesInternally=true,
    redeclare model MassTransfer_dx =
        MassTransferPhenomena.dx_GlueckaufArrhenius (
        m_sorbent=2,
        r_sorbent=0.0008,
        D=1e-8),
    redeclare model WorkingPair =
        Media.WorkingPair.WillBeRemovedSoon.H2O_AQSOAZ02_Goldsworthy)
    "Mass transfer model"
    annotation (Placement(transformation(extent={{-10,40},{10,60}})));

  SorpLib.Components.MassTransfer.MassTransferDiffusion
    SorpLibMassTransportDiffusion(
    pStart(displayUnit="kPa") = 1200000,
    redeclare model AdsorbentAdsorbate =
        SorpLib.Media.AdsorbentAdsorbate.AQSOAZ02WaterGoldsworthy,
    redeclare model MassTransfer_diffusion_dx =
        SorpLib.Components.MassTransfer.MassTransferPhenomena.GlueckaufArrhenius_dx
        (
        m_ads=2,
        Dso=1e-8,
        r=0.0008,
        Ea=2.33e6,
        M=0.018),
    final inputChoice="dx",
  openingDirection=false,
  isFlap=false,
    final isClosable=false)
    "Model for mass transport"
    annotation (Placement(transformation(extent={{-12,-56},{8,-44}})));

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
      points={{-40,-50},{-11.1,-50}},
      color={153,204,0},
      thickness=0.5));
  connect(SorpLibMassTransportDiffusion.vlePortB, vleBoundaryOutlet2.port)
    annotation (Line(
      points={{7.2,-50},{40,-50}},
      color={153,204,0},
      thickness=0.5));
  connect(sine.y, vleBoundaryInlet1.p_in) annotation (Line(points={{-59,0},{-50,
          0},{-50,56},{-44,56}}, color={0,0,127}));
  connect(sine.y, vleBoundaryInlet2.p_in) annotation (Line(points={{-59,0},{-50,
          0},{-50,-44},{-44,-44}}, color={0,0,127}));
  connect(specificEnthalpy.y, vleBoundaryOutlet1.h_in)
    annotation (Line(points={{59,0},{50,0},{50,48},{44,48}}, color={0,0,127}));
  connect(specificEnthalpy.y, vleBoundaryOutlet2.h_in) annotation (Line(points={
          {59,0},{50,0},{50,-52},{44,-52}}, color={0,0,127}));

  //
  // Annotations
  //
  annotation (experiment(StopTime=500));
end Test_MassTransferDiffusion_Intern2_SorpLib;
