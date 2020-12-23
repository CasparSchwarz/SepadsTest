within TransHeat.Components.Boundaries.Tester;
model Test_VLEBoundary_TIL
  "Model to test VLE Boundary"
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
  WillBeRemoved.VLEBoundary vLEBoundary_A(
    boundaryType=Internals.Types.Boundary.MassFlow,
    use_pInput=false,
    m_flow=-0.001,
    use_hInput=true) "VLE Boundary A->B"
    annotation (Placement(transformation(extent={{-50,50},{-30,70}})));
  WillBeRemoved.VLEBoundary vLEBoundary_B(use_pInput=true, final p=50000)
    "VLE Boundary A->B"
    annotation (Placement(transformation(extent={{50,50},{30,70}})));
  WillBeRemoved.VLEBoundary vLEBoundary_A1(use_xiInput=true)
    "VLE Boundary B->A"
    annotation (Placement(transformation(extent={{-50,30},{-30,10}})));
  WillBeRemoved.VLEBoundary vLEBoundary_B1(
    boundaryType=Internals.Types.Boundary.MassFlow,
    m_flow=-0.001,
    use_mFlowInput=true,
    use_h=false,
    final p=150000) "VLE Boundary B->A"
    annotation (Placement(transformation(extent={{50,10},{30,30}})));

  TIL.VLEFluidComponents.Boundaries.Boundary vLEBoundary_A_TIL(
    m_flowFixed=-0.001, use_specificEnthalpyInput=true)
    "VLE Boundary A->B"
    annotation (Placement(transformation(extent={{-44,-10},{-36,-30}})));
  TIL.VLEFluidComponents.Boundaries.Boundary vLEBoundary_B_TIL(
    boundaryType="p",
    use_pressureInput=true,
    pFixed=50000)
    "VLE Boundary A->B"
    annotation (Placement(transformation(extent={{44,-10},{36,-30}})));
  TIL.VLEFluidComponents.Boundaries.Boundary vLEBoundary_A_TIL1(
    m_flowFixed=-0.001,
    boundaryType="p",
    use_mixingRatioInput=true,
    pFixed=101325)
    "VLE Boundary A->B"
    annotation (Placement(transformation(extent={{-44,-70},{-36,-50}})));
  TIL.VLEFluidComponents.Boundaries.Boundary vLEBoundary_B_TIL1(
    boundaryType="m_flow",
    m_flowFixed=-0.001,
    use_massFlowRateInput=true,
    streamVariablesInputType="T",
    TFixed=303.15,
    pFixed=150000)
    "VLE Boundary A->B"
    annotation (Placement(transformation(extent={{44,-50},{36,-70}})));

    //
    // Definition of boundaries
    //
protected
  Modelica.Blocks.Sources.RealExpression xi_input[sim.vleFluidType1.nc](y=
    sim.vleFluidType1.defaultMixingRatio) "Input for mass fraction"
    annotation (Placement(transformation(extent={{-100,-30},{-80,-10}})));
  Modelica.Blocks.Sources.Sine h_input(
    amplitude=1e4,
    freqHz=1/100,
    offset=350e3)
    "Input for specific enthalpy"
    annotation (Placement(transformation(extent={{-100,10},{-80,30}})));
  Modelica.Blocks.Sources.Sine p_input(
    freqHz=1/100,
    amplitude=250e3,
    offset=1e5)
    "Input for pressure"
    annotation (Placement(transformation(extent={{100,10},{80,30}})));
  Modelica.Blocks.Sources.Sine m_flow_input(
    freqHz=1/100,
    amplitude=0.0005,
    offset=0)
    "Input for mass flow"
    annotation (Placement(transformation(extent={{100,-30},{80,-10}})));

    //
    // Definition of variables
    //
public
    Modelica.SIunits.Pressure diff_pA=
      vLEBoundary_A.port.p - vLEBoundary_A_TIL.port.p
      "Difference of pressure at port A for A->B";
    Modelica.SIunits.Pressure diff_pB=
      vLEBoundary_B.port.p - vLEBoundary_B_TIL.port.p
      "Difference of pressure at port A for A->B";
    Modelica.SIunits.Pressure diff_pA1=
      vLEBoundary_A1.port.p - vLEBoundary_A_TIL1.port.p
      "Difference of pressure at port A for B->A";
    Modelica.SIunits.Pressure diff_pB1=
      vLEBoundary_B1.port.p - vLEBoundary_B_TIL1.port.p
      "Difference of pressure at port A for B->A";

    Modelica.SIunits.MassFlowRate diff_mFlowA=
      vLEBoundary_A.port.m_flow - vLEBoundary_A_TIL.port.m_flow
      "Difference of mass flow at port A for A->B";
    Modelica.SIunits.MassFlowRate diff_mFlowB=
      vLEBoundary_B.port.m_flow - vLEBoundary_B_TIL.port.m_flow
      "Difference of mass flow at port A for A->B";
    Modelica.SIunits.MassFlowRate diff_mFlowA1=
      vLEBoundary_A1.port.m_flow - vLEBoundary_A_TIL1.port.m_flow
      "Difference of mass flow at port A for B->A";
    Modelica.SIunits.MassFlowRate diff_mFlowB1=
      vLEBoundary_B1.port.m_flow - vLEBoundary_B_TIL1.port.m_flow
      "Difference of mass flow at port A for B->A";

    Modelica.SIunits.SpecificEnthalpy diff_hFlowA=
      vLEBoundary_A.port.h_outflow - vLEBoundary_A_TIL.port.h_outflow
      "Difference of specific enthalpy at port A for A->B";
    Modelica.SIunits.SpecificEnthalpy diff_hFlowB=
      vLEBoundary_B.port.h_outflow - vLEBoundary_B_TIL.port.h_outflow
      "Difference of specific enthalpy at port A for A->B";
    Modelica.SIunits.SpecificEnthalpy diff_hFlowA1=
      vLEBoundary_A1.port.h_outflow - vLEBoundary_A_TIL1.port.h_outflow
      "Difference of specific enthalpy at port A for B->A";
    Modelica.SIunits.SpecificEnthalpy diff_hFlowB1=
      vLEBoundary_B1.port.h_outflow - vLEBoundary_B_TIL1.port.h_outflow
      "Difference of specific enthalpy at port A for B->A";

    Modelica.SIunits.MassFraction[sim.vleFluidType1.nc-1] diff_xiFlowA=
      vLEBoundary_A.port.xi_outflow - vLEBoundary_A_TIL.port.xi_outflow
      "Difference of mass fractions at port A for A->B";
    Modelica.SIunits.MassFraction[sim.vleFluidType1.nc-1] diff_xiFlowB=
      vLEBoundary_B.port.xi_outflow - vLEBoundary_B_TIL.port.xi_outflow
      "Difference of mass fractions at port A for A->B";
    Modelica.SIunits.MassFraction[sim.vleFluidType1.nc-1] diff_xiFlowA1=
      vLEBoundary_A1.port.xi_outflow - vLEBoundary_A_TIL1.port.xi_outflow
      "Difference of mass fractions at port A for B->A";
    Modelica.SIunits.MassFraction[sim.vleFluidType1.nc-1] diff_xiFlowB1=
      vLEBoundary_B1.port.xi_outflow - vLEBoundary_B_TIL1.port.xi_outflow
      "Difference of mass fractions at port A for B->A";

    Modelica.SIunits.SpecificEnthalpy diff_hInFlowA=
      inStream(vLEBoundary_A.port.h_outflow) -
      inStream(vLEBoundary_A_TIL.port.h_outflow)
      "Difference of specific enthalpy at port A for A->B";
    Modelica.SIunits.SpecificEnthalpy diff_hInFlowB=
      inStream(vLEBoundary_B.port.h_outflow) -
      inStream(vLEBoundary_B_TIL.port.h_outflow)
      "Difference of specific enthalpy at port A for A->B";
    Modelica.SIunits.SpecificEnthalpy diff_hInFlowA1=
      inStream(vLEBoundary_A1.port.h_outflow) -
      inStream(vLEBoundary_A_TIL1.port.h_outflow)
      "Difference of specific enthalpy at port A for B->A";
    Modelica.SIunits.SpecificEnthalpy diff_hInFlowB1=
      inStream(vLEBoundary_B1.port.h_outflow) -
      inStream(vLEBoundary_B_TIL1.port.h_outflow)
      "Difference of specific enthalpy at port A for B->A";

    Modelica.SIunits.SpecificEnthalpy diff_hLimitA=
      vLEBoundary_A.port.h_limit - vLEBoundary_A_TIL.port.h_limit
      "Difference of specific enthalpy at port A for A->B";
    Modelica.SIunits.SpecificEnthalpy diff_hLimitB=
      vLEBoundary_B.port.h_limit - vLEBoundary_B_TIL.port.h_limit
      "Difference of specific enthalpy at port A for A->B";
    Modelica.SIunits.SpecificEnthalpy diff_hLimitA1=
      vLEBoundary_A1.port.h_limit - vLEBoundary_A_TIL1.port.h_limit
      "Difference of specific enthalpy at port A for B->A";
    Modelica.SIunits.SpecificEnthalpy diff_hLimitB1=
      vLEBoundary_B1.port.h_limit - vLEBoundary_B_TIL1.port.h_limit
      "Difference of specific enthalpy at port A for B->A";

equation
  //
  // Connections
  //
  connect(vLEBoundary_A.port, vLEBoundary_B.port) annotation (Line(
      points={{-40,60},{40,60}},
      color={153,204,0},
      thickness=0.5));
  connect(vLEBoundary_B1.port, vLEBoundary_A1.port) annotation (Line(
      points={{40,20},{-40,20}},
      color={153,204,0},
      thickness=0.5));
  connect(vLEBoundary_A_TIL.port, vLEBoundary_B_TIL.port) annotation (Line(
      points={{-40,-20},{40,-20}},
      color={153,204,0},
      thickness=0.5));
  connect(vLEBoundary_B_TIL1.port, vLEBoundary_A_TIL1.port) annotation (Line(
      points={{40,-60},{-40,-60}},
      color={153,204,0},
      thickness=0.5));

  connect(h_input.y, vLEBoundary_A.h_input) annotation (Line(points={{-79,20},{-70,
          20},{-70,57},{-41.2,57}}, color={0,0,127}));
  connect(h_input.y, vLEBoundary_A_TIL.h_in) annotation (Line(points={{-79,20},{
          -70,20},{-70,-18},{-44,-18}}, color={0,0,127}));
  connect(xi_input.y, vLEBoundary_A1.xi_input) annotation (Line(points={{-79,-20},
          {-60,-20},{-60,26},{-41.2,26}}, color={0,0,127}));
  connect(xi_input.y, vLEBoundary_A_TIL1.mixingRatio_in) annotation (Line(
        points={{-79,-20},{-60,-20},{-60,-66},{-44,-66}}, color={0,0,127}));
  connect(p_input.y, vLEBoundary_B.p_input) annotation (Line(points={{79,20},{70,
          20},{70,66},{41.2,66}}, color={0,0,127}));
  connect(p_input.y, vLEBoundary_B_TIL.p_in) annotation (Line(points={{79,20},{70,
          20},{70,-26},{44,-26}}, color={0,0,127}));
  connect(m_flow_input.y, vLEBoundary_B1.m_flow_input) annotation (Line(points={
          {79,-20},{60,-20},{60,23},{41.2,23}}, color={0,0,127}));
  connect(m_flow_input.y, vLEBoundary_B_TIL1.m_flow_in) annotation (Line(points=
         {{79,-20},{60,-20},{60,-62},{44,-62}}, color={0,0,127}));

  //
  // Annotations
  //
  annotation (experiment(StopTime=500));
end Test_VLEBoundary_TIL;
