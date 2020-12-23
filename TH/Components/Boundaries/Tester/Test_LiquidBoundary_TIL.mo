within TransHeat.Components.Boundaries.Tester;
model Test_LiquidBoundary_TIL "Model to test liquid boundary"
  extends Modelica.Icons.Example;

  //
  // Definition of system information manager
  //
  inner TIL.SystemInformationManager sim(redeclare
      TILMedia.LiquidTypes.TILMedia_Water liquidType1)
    "System Information Manager"
    annotation (Placement(transformation(extent={{80,80},{100,100}})));

  //
  // Definition of models
  //
  WillBeRemoved.LiquidBoundary liquidBoundary_A(
    boundaryType=Internals.Types.Boundary.MassFlow,
    use_pInput=false,
    m_flow=-0.001,
    use_hInput=true) "Liquid Boundary A->B"
    annotation (Placement(transformation(extent={{-50,50},{-30,70}})));
  WillBeRemoved.LiquidBoundary liquidBoundary_B(
    use_pInput=true,
    use_h=true,
    final p=50000) "Liquid Boundary A->B"
    annotation (Placement(transformation(extent={{50,50},{30,70}})));
  WillBeRemoved.LiquidBoundary liquidBoundary_A1(use_h=false, use_TInput=true)
    "Liquid Boundary B->A"
    annotation (Placement(transformation(extent={{-50,30},{-30,10}})));
  WillBeRemoved.LiquidBoundary liquidBoundary_B1(
    boundaryType=Internals.Types.Boundary.MassFlow,
    m_flow=-0.001,
    use_mFlowInput=true,
    final p=150000) "Liquid Boundary B->A"
    annotation (Placement(transformation(extent={{50,10},{30,30}})));

  TIL.LiquidComponents.Boundaries.Boundary liquidBoundary_A_TIL(
    m_flowFixed=-0.001,
    use_specificEnthalpyInput=true,
    streamVariablesInputType="h") "Liquid Boundary A->B"
    annotation (Placement(transformation(extent={{-44,-10},{-36,-30}})));
  TIL.LiquidComponents.Boundaries.Boundary liquidBoundary_B_TIL(
    boundaryType="p",
    use_pressureInput=true,
    streamVariablesInputType="h",
    pFixed=50000) "Liquid Boundary A->B"
    annotation (Placement(transformation(extent={{44,-10},{36,-30}})));
  TIL.LiquidComponents.Boundaries.Boundary liquidBoundary_A_TIL1(
    m_flowFixed=-0.001,
    boundaryType="p",
    use_temperatureInput=true,
    pFixed=101325) "Liquid Boundary A->B"
    annotation (Placement(transformation(extent={{-44,-70},{-36,-50}})));
  TIL.LiquidComponents.Boundaries.Boundary liquidBoundary_B_TIL1(
    boundaryType="m_flow",
    m_flowFixed=-0.001,
    use_massFlowRateInput=true,
    streamVariablesInputType="h",
    pFixed=150000) "Liquid Boundary A->B"
    annotation (Placement(transformation(extent={{44,-50},{36,-70}})));

    //
    // Definition of boundaries
    //
protected
  Modelica.Blocks.Sources.RealExpression T_input(y=303.15 + 1/3*time)
    "Input for temperature"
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
  Modelica.SIunits.Pressure diff_pA=liquidBoundary_A.port.p -
      liquidBoundary_A_TIL.port.p "Difference of pressure at port A for A->B";
  Modelica.SIunits.Pressure diff_pB=liquidBoundary_B.port.p -
      liquidBoundary_B_TIL.port.p "Difference of pressure at port A for A->B";
  Modelica.SIunits.Pressure diff_pA1=liquidBoundary_A1.port.p -
      liquidBoundary_A_TIL1.port.p "Difference of pressure at port A for B->A";
  Modelica.SIunits.Pressure diff_pB1=liquidBoundary_B1.port.p -
      liquidBoundary_B_TIL1.port.p "Difference of pressure at port A for B->A";

  Modelica.SIunits.MassFlowRate diff_mFlowA=liquidBoundary_A.port.m_flow -
      liquidBoundary_A_TIL.port.m_flow
    "Difference of mass flow at port A for A->B";
  Modelica.SIunits.MassFlowRate diff_mFlowB=liquidBoundary_B.port.m_flow -
      liquidBoundary_B_TIL.port.m_flow
    "Difference of mass flow at port A for A->B";
  Modelica.SIunits.MassFlowRate diff_mFlowA1=liquidBoundary_A1.port.m_flow -
      liquidBoundary_A_TIL1.port.m_flow
    "Difference of mass flow at port A for B->A";
  Modelica.SIunits.MassFlowRate diff_mFlowB1=liquidBoundary_B1.port.m_flow -
      liquidBoundary_B_TIL1.port.m_flow
    "Difference of mass flow at port A for B->A";

  Modelica.SIunits.SpecificEnthalpy diff_hFlowA=liquidBoundary_A.port.h_outflow -
      liquidBoundary_A_TIL.port.h_outflow
    "Difference of specific enthalpy at port A for A->B";
  Modelica.SIunits.SpecificEnthalpy diff_hFlowB=liquidBoundary_B.port.h_outflow -
      liquidBoundary_B_TIL.port.h_outflow
    "Difference of specific enthalpy at port A for A->B";
  Modelica.SIunits.SpecificEnthalpy diff_hFlowA1=liquidBoundary_A1.port.h_outflow
       - liquidBoundary_A_TIL1.port.h_outflow
    "Difference of specific enthalpy at port A for B->A";
  Modelica.SIunits.SpecificEnthalpy diff_hFlowB1=liquidBoundary_B1.port.h_outflow
       - liquidBoundary_B_TIL1.port.h_outflow
    "Difference of specific enthalpy at port A for B->A";

  Modelica.SIunits.SpecificEnthalpy diff_hInFlowA=inStream(liquidBoundary_A.port.h_outflow)
       - inStream(liquidBoundary_A_TIL.port.h_outflow)
    "Difference of specific enthalpy at port A for A->B";
  Modelica.SIunits.SpecificEnthalpy diff_hInFlowB=inStream(liquidBoundary_B.port.h_outflow)
       - inStream(liquidBoundary_B_TIL.port.h_outflow)
    "Difference of specific enthalpy at port A for A->B";
  Modelica.SIunits.SpecificEnthalpy diff_hInFlowA1=inStream(liquidBoundary_A1.port.h_outflow)
       - inStream(liquidBoundary_A_TIL1.port.h_outflow)
    "Difference of specific enthalpy at port A for B->A";
  Modelica.SIunits.SpecificEnthalpy diff_hInFlowB1=inStream(liquidBoundary_B1.port.h_outflow)
       - inStream(liquidBoundary_B_TIL1.port.h_outflow)
    "Difference of specific enthalpy at port A for B->A";

equation
  //
  // Connections
  //
  connect(liquidBoundary_A_TIL1.port, liquidBoundary_B_TIL1.port) annotation (
      Line(
      points={{-40,-60},{40,-60}},
      color={0,170,238},
      thickness=0.5));
  connect(liquidBoundary_B_TIL.port, liquidBoundary_A_TIL.port) annotation (
      Line(
      points={{40,-20},{-40,-20}},
      color={0,170,238},
      thickness=0.5));
  connect(liquidBoundary_A1.port, liquidBoundary_B1.port) annotation (Line(
      points={{-40,20},{40,20}},
      color={0,170,238},
      thickness=0.5));
  connect(liquidBoundary_B.port, liquidBoundary_A.port) annotation (Line(
      points={{40,60},{-40,60}},
      color={0,170,238},
      thickness=0.5));
  connect(T_input.y, liquidBoundary_A1.T_input) annotation (Line(points={{-79,-20},
          {-60,-20},{-60,20},{-41.2,20}}, color={0,0,127}));
  connect(T_input.y, liquidBoundary_A_TIL1.T_in) annotation (Line(points={{-79,-20},
          {-60,-20},{-60,-62},{-44,-62}}, color={0,0,127}));

  connect(h_input.y, liquidBoundary_A.h_input) annotation (Line(points={{-79,20},
          {-70,20},{-70,57},{-41.2,57}}, color={0,0,127}));
  connect(h_input.y, liquidBoundary_A_TIL.h_in) annotation (Line(points={{-79,20},
          {-70,20},{-70,-18},{-44,-18}}, color={0,0,127}));
  connect(p_input.y, liquidBoundary_B.p_input) annotation (Line(points={{79,20},
          {70,20},{70,66},{41.2,66}}, color={0,0,127}));
  connect(p_input.y, liquidBoundary_B_TIL.p_in) annotation (Line(points={{79,20},
          {70,20},{70,-26},{44,-26}}, color={0,0,127}));
  connect(m_flow_input.y, liquidBoundary_B1.m_flow_input) annotation (Line(
        points={{79,-20},{60,-20},{60,23},{41.2,23}}, color={0,0,127}));
  connect(m_flow_input.y, liquidBoundary_B_TIL1.m_flow_in) annotation (Line(
        points={{79,-20},{60,-20},{60,-62},{44,-62}}, color={0,0,127}));

  //
  // Annotations
  //
  annotation (experiment(StopTime=500));
end Test_LiquidBoundary_TIL;
