within TransHeat.Components.MassTransfers.TILMediaLibrary.VerificationWithSorpLib;
model verify_BLEMassTransferDiffusion_ExternalEquilibriumProperties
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
    p=massTransferDiffusion_Extern.port_b.p,
    final vleFluidType=sim.vleFluidType1,
    computeTransportProperties=false,
    computeSurfaceTension=false,
    h=inStream(massTransferDiffusion_Extern.port_b.h_outflow),
    xi=inStream(massTransferDiffusion_Extern.port_b.xi_outflow))
    "Fluid properties at port B" annotation (Placement(transformation(extent={{30,
            70},{50,90}}, rotation=0)));

  Media.WorkingPair.SingleComponent.TIL_VLE.H2O_AQSOAZ02_Goldsworthy
                                                  h2O_AQSOAZ02_Goldsworthy(
    final x_adsorpt=x_Bequ,
    final T_adsorpt=vleFluidAds.T,
    final p_adsorpt=vleBoundaryOutlet1.port.p,
    use_pInitial=false) "Working pair at port B"
    annotation (Placement(transformation(extent={{10,72},{30,92}})));

public
  VLEMassTransferDiffusion massTransferDiffusion_Extern(
    redeclare model MassTransfer_dx =
        TransportPhenomena.LoadingDriven.dx_Glueckauf (
        m_sorbent=2,
        r_sorbent=0.0007,
        D=1.8e-8),
    redeclare model WorkingPair =
        Media.WorkingPair.SingleComponent.TIL_VLE.H2O_AQSOAZ02_Goldsworthy,
    T_B_theoEqu=h2O_AQSOAZ02_Goldsworthy.T_adsorpt,
    x_B_act=x_Bequ) "Mass transfer model"
    annotation (Placement(transformation(extent={{-10,40},{10,60}})));

  SorpLib.Components.MassTransfer.MassTransferDiffusion
    SorpLibMassTransportDiffusion(
    pStart(displayUnit="kPa") = 1200000,
    redeclare model AdsorbentAdsorbate =
        SorpLib.Media.AdsorbentAdsorbate.AQSOAZ02WaterGoldsworthy,
    redeclare model MassTransfer_diffusion_dx =
        SorpLib.Components.MassTransfer.MassTransferPhenomena.Glueckauf_dx (
        m_ads=2,
        D=1.8e-8,
        r=0.0007),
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

  Boundaries.TILMediaLibrary.VLEBoundary     vleBoundaryInlet1(
    boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.Pressure,
    boundaryType_S=TransHeat.Internals.Types.BoundaryStream.SpecificEnthalpy,
    use_pInput=true,
    h=2.8e6)
    "Inlet conditions"
    annotation (Placement(transformation(extent={{-44,40},{-36,60}})));
  Boundaries.TILMediaLibrary.VLEBoundary     vleBoundaryOutlet1(
    boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.Pressure,
    boundaryType_S=TransHeat.Internals.Types.BoundaryStream.SpecificEnthalpy,
    p(displayUnit="kPa") = 1900,
    use_hInput=true)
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
  Modelica.SIunits.Pressure diff_dp= massTransferDiffusion_Extern.dp -
      SorpLibMassTransportDiffusion.dp "Difference of pressure drop";
  Modelica.SIunits.MassFlowRate diff_m_flow_A=
    massTransferDiffusion_Extern.port_a.m_flow -
    SorpLibMassTransportDiffusion.vlePortA.m_flow
    "Difference of mass flow rate at port A";

equation
  //
  // Connections
  //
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
  connect(sine.y, vleBoundaryInlet2.p_in) annotation (Line(points={{-59,0},{-50,
          0},{-50,-44},{-44,-44}}, color={0,0,127}));
  connect(specificEnthalpy.y, vleBoundaryOutlet2.h_in) annotation (Line(points={
          {59,0},{50,0},{50,-52},{44,-52}}, color={0,0,127}));
  connect(sine.y, vleBoundaryInlet1.p_input) annotation (Line(points={{-59,0},{-50,
          0},{-50,57},{-40.48,57}}, color={0,0,127}));
  connect(vleBoundaryInlet1.port, massTransferDiffusion_Extern.port_a)
    annotation (Line(
      points={{-40,50},{-10,50}},
      color={0,140,72},
      thickness=1));
  connect(massTransferDiffusion_Extern.port_b, vleBoundaryOutlet1.port)
    annotation (Line(
      points={{10,50},{40,50}},
      color={0,140,72},
      thickness=1));
  connect(vleBoundaryOutlet1.h_input, specificEnthalpy.y) annotation (Line(
        points={{40.48,46},{50,46},{50,0},{59,0}}, color={0,0,127}));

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
end verify_BLEMassTransferDiffusion_ExternalEquilibriumProperties;
