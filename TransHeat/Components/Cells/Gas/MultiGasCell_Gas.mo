within TransHeat.Components.Cells.Gas;
model MultiGasCell_Gas
  "Model for multi gas cell using gas media models"

  //
  // Definition of parameters
  //
  final parameter Integer n_components = 2
    "Number of components of coadsorption"
    annotation(Dialog(tab="General",group="General"));

  parameter String m_flow_hydraulic_position = "Gas port A"
    "Position of hydraulic mass flow of gas cell"
    annotation(Dialog(tab = "General",
                      group = "Heat transfer and pressure drop"), choices(
               choice="Gas port A" "Hydraulic mass flow at gas port A",
               choice="Gas port B" "Hydraulic mass flow at gas port B"));

  parameter Boolean fixed_startValues = true
    "= true, if fixed start values are assumed for state variables"
    annotation(Dialog(group = "General", tab = "Initialisation"));

  parameter Modelica.SIunits.Pressure pInitial = 1.01325e5
    "Initial value for gas pressure"
    annotation(Dialog(group = "Initialisation", tab = "Initialisation"));
  parameter Modelica.SIunits.Temperature TInitial = 298.15
    "Initial value for gas temperature"
    annotation(Dialog(group = "Initialisation", tab = "Initialisation"));
  parameter Modelica.SIunits.MassFraction[gasType.nc - 1] xiInitial=
    gasType.defaultMixingRatio[1:end - 1]/sum(gasType.defaultMixingRatio)
    "Initial composition of gas"
    annotation(Dialog(group = "Initialisation", tab = "Initialisation"));

  parameter Modelica.SIunits.MassFlowRate m_flowInitial = 1e-4
    "Start value for mass flow rate"
    annotation(Dialog(group = "Initialisation", tab = "Initialisation"));

  parameter Boolean steadyStateContinuity = false
    "Handling of the continuity equation"
    annotation(Dialog(tab = "Advanced", group = "Numerics"));
  /* Not implemented yet */
  final parameter Boolean steadyStateEnergy = false
    "Handling of the energy equation"
    annotation(Dialog(tab = "Advanced", group = "Numerics"));

  parameter TILMedia.GasTypes.BaseGas
    gasType=sim.gasType1
    "Gas type of mixutre"
    annotation(Dialog(tab="SIM", group="SIM"),choices(
      choice=sim.gasType1 "Gas 1 as defined in SIM",
      choice=sim.gasType2 "Gas 2 as defined in SIM",
      choice=sim.gasType3 "Gas 3 as defined in SIM"));
  parameter TILMedia.GasTypes.BaseGas
    gasType1=sim.gasType2
    "Gas type of first components that is adsorped"
    annotation(Dialog(tab="SIM", group="SIM"),choices(
      choice=sim.gasType1 "Gas 1 as defined in SIM",
      choice=sim.gasType2 "Gas 2 as defined in SIM",
      choice=sim.gasType3 "Gas 3 as defined in SIM"));
  parameter TILMedia.GasTypes.BaseGas
    gasType2=sim.gasType3
    "Gas type of second components that is adsorped"
    annotation(Dialog(tab="SIM", group="SIM"),choices(
      choice=sim.gasType1 "Gas 1 as defined in SIM",
      choice=sim.gasType2 "Gas 2 as defined in SIM",
      choice=sim.gasType3 "Gas 3 as defined in SIM"));

  parameter Boolean computeGasTransportProperties = false
    "= true, if transport properties are required and must be calculated"
    annotation (Dialog(tab="SIM",group="SIM"));

  //
  // Definition of inner parameters
  //
  inner parameter Geometry.GasCellGeometry
    cellGeometry
    "Cell geometry"
    annotation (Dialog(tab="General", group="Geometry"));

  //
  // Definition of final parameters
  //
  final parameter Modelica.SIunits.SpecificEnthalpy hInitial=
    TILMedia.GasFunctions.specificEnthalpy_pTxi(
      gasType = gasType,
      p = pInitial,
      T = TInitial,
      xi = xiInitial)
    "Initial value for specific enthalpy of gas"
    annotation(Dialog(group = "Initialisation", tab = "Initialisation"));
  final parameter Real[size(xi,1), size(xi,1)] Id_xi = identity(size(xi,1))
    "Identity matrix required for component mass balances"
    annotation(Dialog(group = "Initialisation", tab = "Initialisation"));

  //
  //
  // Definition of system information manager
  //
protected
  outer TIL.SystemInformationManager sim
    "System information manager"
     annotation(Placement(transformation(extent={{80,80},{100,100}},
                rotation=0)));

  //
  // Definition of models
  //
public
  replaceable model HeatTransferModel_Bed =
    TransportPhenomena.HeatTransfer.Gas.ConstantAlphaA
    constrainedby
    TransportPhenomena.HeatTransfer.BaseClasses.PartiaGasHeatTransfer
    "Gas heat transfer model for calculating heat transfer between bed cells"
    annotation(choicesAllMatching,
               Dialog(tab = "Heat and mass transfer and pressure drop",
                      group = "Heat transfer"));
  replaceable model HeatTransferModel_HeatPortA =
    TransportPhenomena.HeatTransfer.Gas.ConstantAlphaA
    constrainedby
    TransportPhenomena.HeatTransfer.BaseClasses.PartiaGasHeatTransfer
    "Gas heat transfer model for calculating heat transfer between gas and heat port A"
    annotation(choicesAllMatching,
               Dialog(tab = "General",
                      group = "Heat transfer and pressure drop"));
  replaceable model HeatTransferModel_HeatPortB =
    TransportPhenomena.HeatTransfer.Gas.ConstantAlphaA
    constrainedby
    TransportPhenomena.HeatTransfer.BaseClasses.PartiaGasHeatTransfer
    "Gas heat transfer model for calculating heat transfer between gas and heat port B"
    annotation(choicesAllMatching,
               Dialog(tab = "General",
                      group = "Heat transfer and pressure drop"));
  replaceable model PressureDropModel =
    TransportPhenomena.PressureDrop.Gas.ZeroPressureDrop
    constrainedby
    TransportPhenomena.PressureDrop.BaseClasses.PartialGasPressureDrop
    "Pressure drop model for gas stream"
    annotation(choicesAllMatching,
               Dialog(tab = "General",
                      group = "Heat transfer and pressure drop"));

  //
  // Instantiation of models
  //
   HeatTransferModel_Bed heatTransferModel_Bed
    "Gas heat transfer model for calculating heat transfer between bed cells"
     annotation(Placement(transformation(extent={{20,-40},{40,-20}},rotation=0)));
   HeatTransferModel_HeatPortA heatTransfer_A
     "Heat transfer model for heat transfer between wall A and gas"
     annotation(Placement(transformation(extent={{-10,-40},{10,-20}},
                                                                    rotation=0)));
   HeatTransferModel_HeatPortB heatTransfer_B
     "Heat transfer model for heat transfer between wall B and gas"
     annotation(Placement(transformation(extent={{-10,20},{10,40}}, rotation=0)));

  PressureDropModel pressureDrop
    "Pressure drop"
    annotation (Placement(transformation(extent={{-40,-10},{-20,10}})));

  //
  // Definition of media models
  //
public
  TILMedia.Gas_ph gas(
     final gasType=gasType,
     final p=p,
     final h=h,
     final xi=xi,
     final computeTransportProperties = pressureDrop.computeTransportProperties
       or heatTransfer_A.computeTransportProperties
       or heatTransfer_B.computeTransportProperties
       or computeGasTransportProperties)
    "Liquid fluid properties in center of cell"
    annotation (Placement(transformation(extent={{-10,-12},{10,8}})));

  //
  // Definition of connectors
  //
public
  TIL.Connectors.GasPort gasPortA(
    final gasType=gasType,
    m_flow(final start = m_flowInitial))
    "Gas port A"
    annotation (Placement(transformation(extent={{-80,-10},{-60,10}}),
        iconTransformation(extent={{-80,-10},{-60,10}})));
  TIL.Connectors.GasPort gasPortB(
    final gasType=gasType,
    m_flow(final start = -m_flowInitial))
    "Gas port B"
    annotation (Placement(transformation(extent={{40,-10},{60,10}}),
        iconTransformation(extent={{40,-10},{60,10}})));

  TIL.Connectors.GasPort gasPort1(final gasType=gasType1)
    "Gas port of first component that is adsorped" annotation (Placement(
        transformation(extent={{-40,-50},{-20,-70}}), iconTransformation(extent=
           {{-40,-70},{-20,-50}})));
  TIL.Connectors.GasPort gasPort2(
    final gasType=gasType2)
    "Gas port of second component that is adsorped"
    annotation (Placement(transformation(extent={{-20,-50},{0,-70}}),
        iconTransformation(extent={{-20,-70},{0,-50}})));

  TIL.Connectors.HeatPort heatPortA
    "Heat port A"
    annotation (Placement(transformation(extent={{10,-50},{30,-70}}),
        iconTransformation(extent={{10,-70},{30,-50}})));
  TIL.Connectors.HeatPort heatPortB
    "Heat port B"
    annotation (Placement(transformation(extent={{-10,50},{10,70}})));
  TIL.Connectors.HeatPort heatPortC
    "Heat port C"
    annotation (Placement(transformation(extent={{-70,0},{-50,-20}}),
        iconTransformation(extent={{-50,-40},{-30,-20}})));
  TIL.Connectors.HeatPort heatPortD
    "Heat port D"
    annotation (Placement(transformation(extent={{50,0},{70,-20}}),
        iconTransformation(extent={{70,-40},{90,-20}})));

  //
  // Definition of variables
  //
  Modelica.SIunits.Pressure p(
    final start = pInitial,
    final fixed = fixed_startValues)
    "Total gas cell pressure";
  Modelica.SIunits.SpecificEnthalpy h(
    final start=hInitial,
    fixed = true)
    "Specific enthalpy of gas";
  Modelica.SIunits.MassFraction xi[gasType.nc - 1](
    final start=xiInitial,
    fixed = true)
    "Composition of gas";

  Real drhodt(unit="kg/(m3.s)")
    "Derivative of density by time";
  Modelica.SIunits.Mass mass
    "Total mass of gas in cell";
  Modelica.SIunits.Mass mass_i[gasType.nc]=
    cat(1, {mass*xi[i] for i in 1:gasType.nc-1}, {mass*(1-sum(xi))})
    "Component masses of gas in cell";

  //
  // Definition of inner variables
  //
  inner Modelica.SIunits.MassFlowRate m_flow_hydraulic
    "Hydraulic mass flow rate used for pressure drop calculations";

  inner TILMedia.Internals.PropertyRecord properties(
    final d=gas.d,
    final h=gas.h,
    final p=gas.p,
    final s=gas.s,
    final T=gas.T,
    final cp=gas.cp,
    final transp=gas.transp)
    "Gas property record for calculation of transport phenomena";

equation
  //
  // Momentum balance
  //
  p = (gasPortA.p+gasPortB.p)/2
    "Gas total pressure: Average value";

  gasPortB.p - gasPortA.p = pressureDrop.pressureDrop
    "Momentum balance";
  gasPort1.p = gas.p_i[1]
    "Partial pressure of vapour of component 1 entering/leaving the gas cell";
  gasPort2.p = gas.p_i[2]
    "Partial pressure of vapour of component 2 entering/leaving the gas cell";

  //
  // Energy balance
  //
  der(h) =1/mass*(
    gasPortA.m_flow*(noEvent(actualStream(gasPortA.h_outflow)) -h) +
    gasPortB.m_flow*(noEvent(actualStream(gasPortB.h_outflow)) - h) +
    gasPort1.m_flow*(noEvent(actualStream(gasPort1.h_outflow)) - h) +
    gasPort2.m_flow*(noEvent(actualStream(gasPort2.h_outflow)) - h) +
    heatPortA.Q_flow + heatPortB.Q_flow + heatPortC.Q_flow + heatPortD.Q_flow +
    cellGeometry.volume*der(p))
    "Energy balance";

  gasPortA.h_outflow = h
    "Specific enthalpy at port A";
  gasPortB.h_outflow = h
    "Specific enthalpy at port B";

  gasPort1.h_outflow = gas.h_i[1]
    "Specific enthalpy at vapour gas port of component 1";
  gasPort2.h_outflow=gas.h_i[2]
    "Specific enthalpy at vapour gas port of component 2";

  //
  // Mass balance
  //
  if steadyStateContinuity then
    0 = gasPortA.m_flow + gasPortB.m_flow + gasPort1.m_flow + gasPort2.m_flow
      "Overall (moist) gas balance";

  else
    cellGeometry.volume*drhodt =
      gasPortA.m_flow + gasPortB.m_flow + gasPort1.m_flow + gasPort2.m_flow
      "Overall (moist) gas balance";

  end if;

  drhodt = gas.drhodh_pxi*der(h) + gas.drhodp_hxi*der(p) +
    gas.drhodxi_ph*der(xi)
    "Total derivative of gas density";
  mass = cellGeometry.volume*gas.d
    "Gas mass";

  if gasType.nc==2 then
    //
    // Only 2 components and thus only 1 component mass balance required
    //
    der(xi) =1/mass*(
      gasPortA.m_flow*(noEvent(actualStream(gasPortA.xi_outflow))- xi) +
      gasPortB.m_flow*(noEvent(actualStream(gasPortB.xi_outflow)) - xi) +
      gasPort1.m_flow*({1}-xi) +
      gasPort2.m_flow*({0}-xi))
      "Component mass balance";

  else
    //
    // More than 2 compents and thus n-1 component mass balances required
    //
    der(xi) =1/mass*(
      gasPortA.m_flow*(noEvent(actualStream(gasPortA.xi_outflow))- xi) +
      gasPortB.m_flow*(noEvent(actualStream(gasPortB.xi_outflow)) - xi) +
      gasPort1.m_flow*(Id_xi[1,:]-xi) +
      gasPort2.m_flow*(Id_xi[2,:]-xi))
      "Component mass balance";

  end if;

  gasPortA.xi_outflow = xi
    "Mass fraction at port A";
  gasPortB.xi_outflow = xi
    "Mass fraction at port B";
  gasPort1.xi_outflow = fill(1, gasType1.nc - 1)
    "Mass fraction at gas port of component 1: Pure component!";
  gasPort2.xi_outflow = fill(1,gasType2.nc-1)
    "Mass fraction at gas port of component 2: Pure component!";

  if m_flow_hydraulic_position=="Gas port A" then
    m_flow_hydraulic = gasPortA.m_flow
    "Calculate pressure drop with mass flow at gas port A";
  else
    m_flow_hydraulic = gasPortB.m_flow
    "Calculate pressure drop with mass flow at gas port B";
  end if;

  //
  // Calculation of heat flow
  //
  heatPortA.Q_flow = heatTransfer_A.alphaA*(heatPortA.T - gas.T)
    "Heat flow rate between gas and heat port B";
  heatPortB.Q_flow = heatTransfer_B.alphaA*(heatPortB.T - gas.T)
    "Heat flow rate between gas and heat port B";

  heatPortC.T = gas.T
    "Assuming homogeneous temperature for axial heat transfer";
  heatPortD.T = gas.T
    "Assuming homogeneous temperature for axial heat transfer";

  //
  // Annotations
  //
  annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
        Ellipse(
          extent={{-100,100},{-80,80}},
          lineColor={0,0,0},
          lineThickness=0.5,
          fillColor={0,0,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-100,-20},{-80,-40}},
          lineColor={0,0,0},
          lineThickness=0.5,
          fillColor={0,0,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-40,-80},{-20,-100}},
          lineColor={0,0,0},
          lineThickness=0.5,
          fillColor={0,0,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{80,-80},{100,-100}},
          lineColor={0,0,0},
          lineThickness=0.5,
          fillColor={0,0,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{20,100},{40,80}},
          lineColor={0,0,0},
          lineThickness=0.5,
          fillColor={0,0,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-40,40},{-20,20}},
          lineColor={0,0,0},
          lineThickness=0.5,
          fillColor={0,0,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{20,-20},{40,-40}},
          lineColor={0,0,0},
          lineThickness=0.5,
          fillColor={0,0,0},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{80,40},{100,20}},
          lineColor={0,0,0},
          lineThickness=0.5,
          fillColor={0,0,0},
          fillPattern=FillPattern.Solid),
        Line(
          points={{-90,90},{30,90},{90,30},{90,-90},{30,-30},{-90,-30},{-90,90},
              {-30,30},{-30,-90},{90,-90}},
          color={0,0,0},
          thickness=0.5),
        Line(
          points={{-30,30},{92,30}},
          color={0,0,0},
          thickness=0.5),
        Line(
          points={{-90,-30},{-30,-90}},
          color={0,0,0},
          thickness=0.5),
        Line(
          points={{30,90},{30,-30}},
          color={0,0,0},
          thickness=0.5)}),                                      Diagram(
        coordinateSystem(preserveAspectRatio=false), graphics={
                      Line(
          points={{-70,-90},{70,-90}},
          color={0,0,0},
          arrow={Arrow.None,Arrow.Filled},
          thickness=1), Text(
          extent={{-60,-70},{60,-90}},
          lineColor={0,0,0},
          lineThickness=1,
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid,
          textString="Design direction")}));
end MultiGasCell_Gas;
