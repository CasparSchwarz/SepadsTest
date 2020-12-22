within TransHeat.WillBeRemoved.C_old.Cells.Gas;
model GasCell "Model for gas cell"

  //
  // Definition of parameters
  //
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

  /* Not implemented yet */
  final parameter Boolean steadyStateContinuity = false
    "Handling of the continuity equation"
    annotation(Dialog(tab = "Advanced", group = "Numerics"));
  final parameter Boolean steadyStateEnergy = false
    "Handling of the energy equation"
    annotation(Dialog(tab = "Advanced", group = "Numerics"));

  parameter TILMedia.GasTypes.BaseGas
    gasType=sim.gasType1
    "Gas type"
    annotation(Dialog(tab="SIM", group="SIM"),choices(
      choice=sim.gasType1 "Gas 1 as defined in SIM",
      choice=sim.gasType2 "Gas 2 as defined in SIM",
      choice=sim.gasType3 "Gas 3 as defined in SIM"));
  parameter TILMedia.VLEFluidTypes.BaseVLEFluid
    vleType = sim.vleFluidType1
    "VLE type"
    annotation(Dialog(tab = "SIM", group = "SIM"),choices(
               choice = sim.liquidType1 "Liquid 1 as defined in SIM",
               choice = sim.liquidType2 "Liquid 2 as defined in SIM",
               choice = sim.liquidType3 "Liquid 3 as defined in SIM"));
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
  replaceable model HeatTransferModel_HeatPortA =
    TransHeat.WillBeRemoved.C_old.Cells.TransportPhenomena.HeatTransfer.Gas.ConstantAlphaA
    constrainedby
    TransHeat.WillBeRemoved.C_old.Cells.TransportPhenomena.HeatTransfer.BaseClasses.PartiaGasHeatTransfer
    "Gas heat transfer model for calculating heat transfer between gas and heat port A"
    annotation(Dialog(tab = "General",
                      group = "Heat transfer and pressure drop"),
               choices(choice(redeclare model HeatTransferModel_HeatPortA =
            TransHeat.Components.Cells.TransportPhenomena.HeatTransfer.Gas.ConstantAlpha
                         "Gas Cell | Constant alpha for one fluid cell"),
                       choice(redeclare model HeatTransferModel_HeatPortA =
            TransHeat.Components.Cells.TransportPhenomena.HeatTransfer.Gas.ConstantAlphaA
                         "Gas Cell | Constant alphaA for one fluid cell")));
  replaceable model HeatTransferModel_HeatPortB =
    TransHeat.WillBeRemoved.C_old.Cells.TransportPhenomena.HeatTransfer.Gas.ConstantAlphaA
    constrainedby
    TransHeat.WillBeRemoved.C_old.Cells.TransportPhenomena.HeatTransfer.BaseClasses.PartiaGasHeatTransfer
    "Gas heat transfer model for calculating heat transfer between gas and heat port B"
    annotation(Dialog(tab = "General",
                      group = "Heat transfer and pressure drop"),
               choices(choice(redeclare model HeatTransferModel_HeatPortB =
            TransHeat.Components.Cells.TransportPhenomena.HeatTransfer.Gas.ConstantAlpha
                         "Gas Cell | Constant alpha for one fluid cell"),
                       choice(redeclare model HeatTransferModel_HeatPortB =
            TransHeat.Components.Cells.TransportPhenomena.HeatTransfer.Gas.ConstantAlphaA
                         "Gas Cell | Constant alphaA for one fluid cell")));
  replaceable model PressureDropModel =
    TransHeat.WillBeRemoved.C_old.Cells.TransportPhenomena.PressureDrop.Gas.ZeroPressureDrop
    constrainedby
    TransHeat.WillBeRemoved.C_old.Cells.TransportPhenomena.PressureDrop.BaseClasses.PartialGasPressureDrop
    "Pressure drop model for gas stream"
    annotation(Dialog(tab = "General",
                      group = "Heat transfer and pressure drop"),
               choices(choice(redeclare model PressureDropModel =
            TransHeat.Components.Cells.TransportPhenomena.PressureDrop.Gas.ZeroPressureDrop
                         "Gas cell | Zero pressure drop (e.g. 0 Pa"),
                       choice(redeclare model PressureDropModel =
            TransHeat.Components.Cells.TransportPhenomena.PressureDrop.Gas.ConstantResistanceCoefficient
                         "Gas cell | Constant resistance coefficient for pressure drop calculation"),
                       choice(redeclare model PressureDropModel =
            TransHeat.Components.Cells.TransportPhenomena.PressureDrop.Gas.ConstantResistanceCoefficient_VDI
                         "Gas cell | Constant resistance coefficient for pressure drop calculation according to VDI heat atlas")));

  //
  // Instantiation of models
  //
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

protected
  TILMedia.VLEFluid_pT vapourVLE_outflow(
    final vleFluidType=vleType,
    final p=gas.p_i[1],
    final T=gas.T)
    "Conversion of specific enthalpy from gas type to VLE fluid"
    annotation (Placement(transformation(extent={{-46,-56},{-26,-36}})));

 TILMedia.VLEFluid_ph vapourVLE_instream(
    final vleFluidType=vleType,
    final p=vlePort.p,
    final h=inStream(vlePort.h_outflow))
    "Calculation of temperature of instreaming vapour"
    annotation (Placement(transformation(extent={{-74,-56},{-54,-36}})));
  TILMedia.Gas_pT vaporGas_instream(
    final gasType=gasType,
    final p=vlePort.p,
    final T=vapourVLE_instream.T)
    "Conversion of enthalpy from VLE fluid to gas type"
    annotation (Placement(transformation(extent={{-60,-36},{-40,-16}})));

  //
  // Definition of connectors
  //
public
  TIL.Connectors.GasPort gasPortA(
    final gasType=gasType,
    m_flow(final start = m_flowInitial))
    "Gas port A"
    annotation (Placement(transformation(extent={{-80,-10},{-60,10}})));
  TIL.Connectors.GasPort gasPortB(
    final gasType=gasType,
    m_flow(final start = -m_flowInitial))
    "Gas port B"
    annotation (Placement(transformation(extent={{40,-10},{60,10}})));

  TIL.Connectors.VLEFluidPort vlePort(
    final vleFluidType=vleType,
    final h_limit=-1e6)
    "VLE port"
    annotation (Placement(transformation(extent={{-40,-50},{-20,-70}}),
        iconTransformation(extent={{-30,-70},{-10,-50}})));

  TIL.Connectors.HeatPort heatPortA
    "Heat port A"
    annotation (Placement(transformation(extent={{10,-70},{30,-50}}),
        iconTransformation(extent={{10,-70},{30,-50}})));
  TIL.Connectors.HeatPort heatPortB "Heat port B"
    annotation (Placement(transformation(extent={{-10,50},{10,70}})));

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
  Modelica.SIunits.SpecificEnthalpy h_vapour
    "Specific enthalpy of vapour";
  Modelica.SIunits.MassFraction xi[gasType.nc - 1](
    final start=xiInitial,
    fixed = true)
    "Composition of gas";

  Real drhodt(unit="kg/(m3.s)")
    "Derivative of density by time";
  Modelica.SIunits.Mass mass
    "Mass of gas in cell";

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
  vlePort.p = gas.p_i[1]
    "Partial pressure of vapour entering/leaving the gas cell";

  //
  // Energy balance
  //
  der(h) = 1/mass*(
    gasPortA.m_flow*(noEvent(actualStream(gasPortA.h_outflow)) - h) +
    gasPortB.m_flow*(noEvent(actualStream(gasPortB.h_outflow)) - h) +
    vlePort.m_flow*(h_vapour - h) +
    heatPortA.Q_flow + heatPortB.Q_flow +
    cellGeometry.volume*der(p))
    "Energy balance";

  h_vapour  =noEvent(Modelica.Fluid.Utilities.regStep(
    vlePort.m_flow, vaporGas_instream.h, gas.h_i[1], 1e-6))
    "Specific enthalpy of vapour depends on flow direction";

  gasPortA.h_outflow = h
    "Specific enthalpy at port A";
  gasPortB.h_outflow = h
    "Specific enthalpy at port B";

  vlePort.h_outflow=vapourVLE_outflow.h
    "Specific enthalpy at vapour VLE port";

  //
  // Mass balance
  //
  cellGeometry.volume*drhodt =
    gasPortA.m_flow + gasPortB.m_flow + vlePort.m_flow
    "Overall (moist) gas balance";
  drhodt = gas.drhodh_pxi*der(h) + gas.drhodp_hxi*der(p) +
    gas.drhodxi_ph*der(xi)
    "Total derivative of gas density";
  mass = cellGeometry.volume*gas.d
    "Gas mass";

  der(xi) = 1/mass*(
    gasPortA.m_flow*(noEvent(actualStream(gasPortA.xi_outflow)) - xi) +
    gasPortB.m_flow*(noEvent(actualStream(gasPortB.xi_outflow)) - xi) +
    vlePort.m_flow*(cat(1,{1},zeros(gasType.nc-2)) - cat(1,{xi[1]},zeros(gasType.nc-2))))
    "Component mass balance";

  gasPortA.xi_outflow = xi
    "Mass fraction at port A";
  gasPortB.xi_outflow = xi
    "Mass fraction at port B";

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
          textString="Design direction"),
                      Line(
          points={{-84,-60},{-84,-20}},
          color={0,0,0},
          arrow={Arrow.None,Arrow.Filled},
          thickness=1),
                      Line(
          points={{-80,-20},{-80,-60}},
          color={0,0,0},
          arrow={Arrow.None,Arrow.Filled},
          thickness=1), Text(
          extent={{-118,-20},{-86,-60}},
          lineColor={0,0,0},
          lineThickness=1,
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid,
          textString="Converte enthalpy
of VLE to enthalpy
of gas:
Reference points
are not equal!")}));
end GasCell;
