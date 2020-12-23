within TransHeat.Components.Boundaries.Tester;
model Test_GasBoundary_TIL "Model to test gas boundary"
  extends Modelica.Icons.Example;

  //
  // Definition of system information manager
  //
  inner TIL.SystemInformationManager sim(redeclare
      TILMedia.GasTypes.TILMedia_MoistAir gasType1)
    "System Information Manager"
    annotation (Placement(transformation(extent={{80,80},{100,100}})));

  //
  // Definition of models
  //
  WillBeRemoved.GasBoundary_DO_NOT_USE gasBoundary_A(
    boundaryType=Internals.Types.Boundary.MassFlow,
    use_pInput=false,
    m_flow=-0.001,
    use_hInput=true) "Gas Boundary A->B"
    annotation (Placement(transformation(extent={{-50,50},{-30,70}})));
  WillBeRemoved.GasBoundary_DO_NOT_USE gasBoundary_B(
    use_pInput=true,
    use_h=true,
    h=150e3,
    final p=50000,
    use_phi=true,
    phi=55) "Gas Boundary A->B"
    annotation (Placement(transformation(extent={{50,50},{30,70}})));
  WillBeRemoved.GasBoundary_DO_NOT_USE gasBoundary_A1(
    use_h=false,
    use_TInput=true,
    use_phiInput=true,
    p=101325,
    use_phi=true) "Gas Boundary B->A"
    annotation (Placement(transformation(extent={{-50,30},{-30,10}})));
  WillBeRemoved.GasBoundary_DO_NOT_USE gasBoundary_B1(
    boundaryType=Internals.Types.Boundary.MassFlow,
    m_flow=-0.001,
    use_mFlowInput=true,
    h=175e3,
    use_phi=false,
    use_h=false,
    final p=150000,
    T=298.15) "Gas Boundary B->A"
    annotation (Placement(transformation(extent={{50,10},{30,30}})));

  TIL.GasComponents.Boundaries.Boundary gasBoundary_A_TIL(
    m_flowFixed=-0.001,
    use_specificEnthalpyInput=true,
    streamVariablesInputType="h",
    phiFixed=55,
    streamVariablesInputTypeConcentration="xi",
    gasType=sim.gasType1)
                 "Gas Boundary A->B"
    annotation (Placement(transformation(extent={{-44,-10},{-36,-30}})));
  TIL.GasComponents.Boundaries.Boundary gasBoundary_B_TIL(
    boundaryType="p",
    use_pressureInput=true,
    streamVariablesInputType="h",
    phiFixed=55,
    hFixed=150e3,
    streamVariablesInputTypeConcentration="phi",
    gasType=sim.gasType1,
    pFixed=50000) "Gas Boundary A->B"
    annotation (Placement(transformation(extent={{44,-10},{36,-30}})));
  TIL.GasComponents.Boundaries.Boundary gasBoundary_A_TIL1(
    m_flowFixed=-0.001,
    boundaryType="p",
    use_temperatureInput=true,
    use_relativeHumidityInput=true,
    streamVariablesInputTypeConcentration="phi",
    gasType=sim.gasType1,
    pFixed=101325) "Liquid Boundary A->B"
    annotation (Placement(transformation(extent={{-44,-70},{-36,-50}})));
  TIL.GasComponents.Boundaries.Boundary gasBoundary_B_TIL1(
    boundaryType="m_flow",
    m_flowFixed=-0.001,
    use_massFlowRateInput=true,
    hFixed=175e3,
    streamVariablesInputType="T",
    streamVariablesInputTypeConcentration="xi",
    phiFixed=55,
    gasType=sim.gasType1,
    pFixed=150000) "Gas Boundary A->B"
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
    offset=150e3) "Input for specific enthalpy"
    annotation (Placement(transformation(extent={{-100,10},{-80,30}})));
  Modelica.Blocks.Sources.Sine p_input(
    freqHz=1/100,
    amplitude=250e3,
    offset=3e5)
    "Input for pressure"
    annotation (Placement(transformation(extent={{100,10},{80,30}})));
  Modelica.Blocks.Sources.Sine m_flow_input(
    freqHz=1/100,
    amplitude=0.0005,
    offset=0)
    "Input for mass flow"
    annotation (Placement(transformation(extent={{100,-30},{80,-10}})));

  Modelica.Blocks.Sources.Sine phi_input(
    freqHz=1/100,
    amplitude=25,
    offset=25) "Input for relative humidity"
    annotation (Placement(transformation(extent={{-100,-60},{-80,-40}})));

    //
    // Definition of variables
    //
public
  Modelica.SIunits.Pressure diff_pA=gasBoundary_A.port.p - gasBoundary_A_TIL.port.p
    "Difference of pressure at port A for A->B";
  Modelica.SIunits.Pressure diff_pB=gasBoundary_B.port.p -gasBoundary_B_TIL.port.p
    "Difference of pressure at port A for A->B";
  Modelica.SIunits.Pressure diff_pA1=gasBoundary_A1.port.p - gasBoundary_A_TIL1.port.p
    "Difference of pressure at port A for B->A";
  Modelica.SIunits.Pressure diff_pB1=gasBoundary_B1.port.p - gasBoundary_B_TIL1.port.p
    "Difference of pressure at port A for B->A";

  Modelica.SIunits.MassFlowRate diff_mFlowA=gasBoundary_A.port.m_flow -
      gasBoundary_A_TIL.port.m_flow
    "Difference of mass flow at port A for A->B";
  Modelica.SIunits.MassFlowRate diff_mFlowB=gasBoundary_B.port.m_flow -
      gasBoundary_B_TIL.port.m_flow
    "Difference of mass flow at port A for A->B";
  Modelica.SIunits.MassFlowRate diff_mFlowA1=gasBoundary_A1.port.m_flow -
      gasBoundary_A_TIL1.port.m_flow
    "Difference of mass flow at port A for B->A";
  Modelica.SIunits.MassFlowRate diff_mFlowB1=gasBoundary_B1.port.m_flow -
      gasBoundary_B_TIL1.port.m_flow
    "Difference of mass flow at port A for B->A";

  Modelica.SIunits.SpecificEnthalpy diff_hFlowA=gasBoundary_A.port.h_outflow -
      gasBoundary_A_TIL.port.h_outflow
    "Difference of specific enthalpy at port A for A->B";
  Modelica.SIunits.SpecificEnthalpy diff_hFlowB=gasBoundary_B.port.h_outflow -
      gasBoundary_B_TIL.port.h_outflow
    "Difference of specific enthalpy at port A for A->B";
  Modelica.SIunits.SpecificEnthalpy diff_hFlowA1=gasBoundary_A1.port.h_outflow -
      gasBoundary_A_TIL1.port.h_outflow
    "Difference of specific enthalpy at port A for B->A";
  Modelica.SIunits.SpecificEnthalpy diff_hFlowB1=gasBoundary_B1.port.h_outflow -
      gasBoundary_B_TIL1.port.h_outflow
    "Difference of specific enthalpy at port A for B->A";

  Modelica.SIunits.MassFraction[sim.gasType1.nc-1] diff_xiFlowA=
    gasBoundary_A.port.xi_outflow - gasBoundary_A_TIL.port.xi_outflow
    "Difference of mass fractions at port A for A->B";
  Modelica.SIunits.MassFraction[sim.gasType1.nc-1] diff_xiFlowB=
    gasBoundary_B.port.xi_outflow - gasBoundary_B_TIL.port.xi_outflow
    "Difference of mass fractions at port A for A->B";
  Modelica.SIunits.MassFraction[sim.gasType1.nc-1] diff_xiFlowA1=
    gasBoundary_A1.port.xi_outflow - gasBoundary_A_TIL1.port.xi_outflow
    "Difference of mass fractions at port A for B->A";
  Modelica.SIunits.MassFraction[sim.gasType1.nc-1] diff_xiFlowB1=
    gasBoundary_B1.port.xi_outflow - gasBoundary_B_TIL1.port.xi_outflow
    "Difference of mass fractions at port A for B->A";

  Modelica.SIunits.SpecificEnthalpy diff_hInFlowA=inStream(gasBoundary_A.port.h_outflow)
       - inStream(gasBoundary_A_TIL.port.h_outflow)
    "Difference of specific enthalpy at port A for A->B";
  Modelica.SIunits.SpecificEnthalpy diff_hInFlowB=inStream(gasBoundary_B.port.h_outflow)
       - inStream(gasBoundary_B_TIL.port.h_outflow)
    "Difference of specific enthalpy at port A for A->B";
  Modelica.SIunits.SpecificEnthalpy diff_hInFlowA1=inStream(gasBoundary_A1.port.h_outflow)
       - inStream(gasBoundary_A_TIL1.port.h_outflow)
    "Difference of specific enthalpy at port A for B->A";
  Modelica.SIunits.SpecificEnthalpy diff_hInFlowB1=inStream(gasBoundary_B1.port.h_outflow)
       - inStream(gasBoundary_B_TIL1.port.h_outflow)
    "Difference of specific enthalpy at port A for B->A";

equation
  //
  // Connections
  //
  connect(phi_input.y, gasBoundary_A_TIL1.phi_in) annotation (Line(points={{-79,
          -50},{-66,-50},{-66,-62},{-44,-62}}, color={0,0,127}));
  connect(gasBoundary_A.port, gasBoundary_B.port) annotation (Line(
      points={{-40,60},{40,60}},
      color={255,153,0},
      thickness=0.5));
  connect(gasBoundary_A1.port, gasBoundary_B1.port) annotation (Line(
      points={{-40,20},{40,20}},
      color={255,153,0},
      thickness=0.5));
  connect(gasBoundary_A_TIL.port, gasBoundary_B_TIL.port) annotation (Line(
      points={{-40,-20},{40,-20}},
      color={255,153,0},
      thickness=0.5));
  connect(gasBoundary_A_TIL1.port, gasBoundary_B_TIL1.port) annotation (Line(
      points={{-40,-60},{40,-60}},
      color={255,153,0},
      thickness=0.5));
  connect(T_input.y, gasBoundary_A1.T_input) annotation (Line(points={{-79,-20},
          {-60,-20},{-60,20},{-41.2,20}}, color={0,0,127}));
  connect(T_input.y, gasBoundary_A_TIL1.T_in) annotation (Line(points={{-79,-20},
          {-60,-20},{-60,-66},{-44,-66}}, color={0,0,127}));
  connect(h_input.y, gasBoundary_A.h_input) annotation (Line(points={{-79,20},{
          -72,20},{-72,56},{-41.2,56}},
                                    color={0,0,127}));
  connect(h_input.y, gasBoundary_A_TIL.h_in) annotation (Line(points={{-79,20},{
          -72,20},{-72,-14},{-44,-14}}, color={0,0,127}));
  connect(p_input.y, gasBoundary_B.p_input) annotation (Line(points={{79,20},{
          70,20},{70,67},{41.2,67}},
                                  color={0,0,127}));
  connect(p_input.y,gasBoundary_B_TIL. p_in) annotation (Line(points={{79,20},{70,
          20},{70,-26},{44,-26}}, color={0,0,127}));
  connect(m_flow_input.y, gasBoundary_B1.m_flow_input) annotation (Line(points={{79,-20},
          {60,-20},{60,24},{41.2,24}},          color={0,0,127}));
  connect(m_flow_input.y, gasBoundary_B_TIL1.m_flow_in) annotation (Line(points=
         {{79,-20},{60,-20},{60,-62},{44,-62}}, color={0,0,127}));
  connect(phi_input.y, gasBoundary_A1.phi_input) annotation (Line(points={{-79,-50},
          {-66,-50},{-66,26},{-41.2,26}}, color={0,0,127}));
  //
  // Annotations
  //
  annotation (experiment(StopTime=500));
end Test_GasBoundary_TIL;
