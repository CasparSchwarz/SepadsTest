within TransHeat.WillBeRemoved.C_old.HeatExchangers.Liquid.PressureDropModels;
partial model HydraulicResistor
  "Hydraulic resistor allowing to apply different pressure drop correlations"

  //
  // Definition of parameters
  //
  parameter TILMedia.LiquidTypes.BaseLiquid liquidType = sim.liquidType1
    "Liquid type"
    annotation (Dialog(tab = "SIM",group = "SIM"),choices(
                choice=sim.liquidType1 "Liquid 1 as defined in SIM",
                choice=sim.liquidType2 "Liquid 2 as defined in SIM",
                choice=sim.liquidType3 "Liquid 3 as defined in SIM"));

  //
  // Definition of system information manager
  //
protected
  outer TIL.SystemInformationManager sim
    "System information manager"
     annotation(Placement(transformation(extent={{60,20},{80,40}},rotation=0)));

  //
  // Definition of connectors
  //
public
  TIL.Connectors.LiquidPort portA(
    final liquidType = liquidType,
    m_flow(final start = m_flowInitial))
    "Fluid portA"
    annotation(Placement(transformation(extent={{-90,-10},{-70,10}},
               rotation=0),iconTransformation(extent={{-90,-10},{-70,10}})));

  TIL.Connectors.LiquidPort portB(
    final liquidType = liquidType,
    m_flow(final start = -m_flowInitial))
    "Fluid portB"
    annotation(Placement(transformation(extent={{70,-10},{90,10}},rotation=0),
               iconTransformation(extent={{70,-10},{90,10}})));

equation
  //
  // Momentum balance
  //

  //
  // Mass balance
  //

  //
  // Energy balance
  //

  //
  // Annotations
  //
  annotation (Icon(coordinateSystem(preserveAspectRatio=false, extent={{-80,-40},{80,40}}), graphics={
        Rectangle(
          extent={{-80,20},{80,-20}},
          lineColor={0,0,0},
          lineThickness=1,
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid), Line(
          points={{-50,-20},{-50,20},{50,-20},{50,20}},
          color={0,0,0},
          thickness=1)}),                                        Diagram(coordinateSystem(preserveAspectRatio=false, extent={
            {-80,-40},{80,40}})));
end HydraulicResistor;
