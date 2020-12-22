within TransHeat.WillBeRemoved.C_old.HeatExchangers.Liquid.PlugFlowElements;
model PlugFlowWallVolume
  "Equivalent fluid volume approximation for wall volume"

  //
  // Definition of inputs
  //
  input Modelica.SIunits.Volume fluidVolume
    "Equivalent fluid volume approximation of wall volume"
    annotation(Dialog(tab="General", group="Inputs"));

  //
  // Definition of parameters
  //
  parameter TILMedia.LiquidTypes.BaseLiquid liquidType = sim.liquidType1
    "Liquid type"
    annotation (Dialog(tab = "SIM",group = "SIM"),choices(
                choice=sim.liquidType1 "Liquid 1 as defined in SIM",
                choice=sim.liquidType2 "Liquid 2 as defined in SIM",
                choice=sim.liquidType3 "Liquid 3 as defined in SIM"));

  parameter Modelica.SIunits.MassFlowRate m_flowInitial = 1e-4
    "Start value for mass flow rate"
    annotation(Dialog(group = "Initialisation", tab = "Initialisation"));
  parameter Modelica.SIunits.Temperature TInitial=283.15
    "Initial value for liquid temperature"
    annotation(Dialog(group = "Initialisation", tab = "Initialisation"));

  //
  // Definition of outer variables
  //
  outer TILMedia.Internals.PropertyRecord fluidPropertiesReference
    "Fluid property record for calculation of fluid velocity";

  //
  // Definition of system information manager
  //
protected
  outer TIL.SystemInformationManager sim
    "System information manager"
     annotation(Placement(transformation(extent={{20,20},{40,40}},rotation=0)));

  //
  // Definition of media models
  //
  TILMedia.Liquid_pT liquid(
    final p=portA.p,
    final T=T_liquid,
    final xi=liquidType.xi_default,
    final liquidType=liquidType,
    final computeTransportProperties=false)
    "Fluid properties"
    annotation (Placement(transformation(extent={{-10,-10},{10,10}},
                                                                   rotation=0)));

  //
  // Definition of connectors
  //
public
  TIL.Connectors.LiquidPort portA(
    final liquidType = liquidType,
    m_flow(final start = m_flowInitial))
    "Fluid portA"
    annotation(Placement(transformation(extent={{-50,-10},{-30,10}},
               rotation=0),iconTransformation(extent={{-50,-10},{-30,10}})));

  TIL.Connectors.LiquidPort portB(
    final liquidType = liquidType,
    m_flow(final start = -m_flowInitial))
    "Fluid portB"
    annotation(Placement(transformation(extent={{30,-10},{50,10}},rotation=0),
               iconTransformation(extent={{30,-10},{50,10}})));

   //
   // Definition of variables
   //
  Modelica.SIunits.Temperature T_liquid(start=TInitial, fixed=true)
    "Fluid temperature";

equation
  //
  // Momentum balance
  //
  portA.p = portB.p
      "No pressure loss";

  //
  // Mass balance
  //
  0 = portA.m_flow + portB.m_flow
    "No storage of mass";

  //
  // Energy balance:
  //
  portA.h_outflow = liquid.h
    "Trivial equation: Assuming finete-volume approach";
  portB.h_outflow = liquid.h
    "Trivial equation: Assuming finete-volume approach";

  der(T_liquid) = 1/(fluidPropertiesReference.cp *
    fluidVolume*fluidPropertiesReference.d) *
    portA.m_flow * (noEvent(actualStream(portA.h_outflow)) -
    noEvent(actualStream(portB.h_outflow)))
    "Energy balance";

  //
  // Annotations
  //
  annotation (Icon(coordinateSystem(preserveAspectRatio=false, extent={{-40,-40},
            {40,40}}), graphics={Ellipse(
          extent={{40,40},{-40,-40}},
          lineColor={0,0,0},
          lineThickness=1,
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid)}),                      Diagram(
        coordinateSystem(preserveAspectRatio=false, extent={{-40,-40},{40,40}})));
end PlugFlowWallVolume;
