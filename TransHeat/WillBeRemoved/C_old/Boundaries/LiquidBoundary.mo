within TransHeat.WillBeRemoved.C_old.Boundaries;
model LiquidBoundary "Liquid boundary"
  extends BaseClasses.partialBoundary;

  //
  // Definition of parameters
  //
  parameter TILMedia.LiquidTypes.BaseLiquid
    liquidType = sim.liquidType1
    "Liquid type"
    annotation(Dialog(tab = "SIM", group = "SIM"),choices(
               choice = sim.liquidType1 "Liquid 1 as defined in SIM",
               choice = sim.liquidType2 "Liquid 2 as defined in SIM",
               choice = sim.liquidType3 "Liquid 3 as defined in SIM"));

  //
  // Definition of media models
  //
  TILMedia.Liquid_pT liquid_pT(
    final liquidType=liquidType,
    final p=port.p,
    final T=T_internal,
    final computeTransportProperties=false) if not use_h
    "For calculation of specific enthalpy if temperature is used as input"
    annotation (Placement(transformation(extent={{-40,-10},{-20,10}})));

  //
  // Definition of connectors
  //
  TIL.Connectors.LiquidPort port(
    final liquidType=liquidType)
    "VLE port"
    annotation (Placement(transformation(extent={{-10,-10},{10,10}})));

protected
  Modelica.Blocks.Interfaces.RealInput h_fixed_T(final unit="J/kg")=
    liquid_pT.h if not use_h and not use_hInput
    "Fixed specific enthalpy input";

equation
  //
  // Definition of fluid properties at port
  //
  if boundaryType == Internals.Types.BoundaryPotentialFlow.Pressure then
    port.p = p_internal
      "Potential variable: pressure";
  else
    port.m_flow = m_flow_internal
      "Flow variable: mass flow";
  end if;

  port.h_outflow = h_internal
    "Stream variable: specific enthalpy";

  //
  // Definition of connectors
  //
  connect(h_fixed_T,h_internal);

  //
  // Annotations
  //
  annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
          Rectangle(
          extent={{-2,80},{2,-80}},
          lineColor={0,170,238},
          fillColor={0,170,238},
          fillPattern=FillPattern.Solid)}),
            Diagram(coordinateSystem(preserveAspectRatio=false)));
end LiquidBoundary;
