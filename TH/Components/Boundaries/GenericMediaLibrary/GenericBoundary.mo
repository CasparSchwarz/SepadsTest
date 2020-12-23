within TransHeat.Components.Boundaries.GenericMediaLibrary;
model GenericBoundary
  "Boundary model for an abitrary medium"
  extends BaseClasses.partialBoundary;

  //
  // Definition of connectors
  //
  Connectors.GenericMediaLibrary.Port_a port(
    final no_components=no_components)
    "Port of boundary"
    annotation (Placement(transformation(extent={{-6,6},{6,-6}})));

equation
  //
  // Assertion to check for invalid parameter selections
  //
  assert(boundaryType_PF<>
    Internals.Types.BoundaryPotentialFlow.VolumeFlow,
    "Error in boundary model: Volume flow rate is not allowed as input for
     generic medium because density cannot be calculated and, thus, mass flow
     cannot be calculated!");
  assert(boundaryType_S<>
    Internals.Types.BoundaryStream.Temperature,
    "Error in boundary model: Temperatre is not allowed as input for generic
     medium because specific enthalpy cannot be calculated!");

  //
  // Fluid properties at port
  //
  if boundaryType_PF == Internals.Types.BoundaryPotentialFlow.Pressure then
    port.p = p_
      "Potential variable: Pressure";

  elseif boundaryType_PF == Internals.Types.BoundaryPotentialFlow.MassFlow then
    port.m_flow = m_flow_
      "Flow variable: Mass flow";

  end if;

  port.h_outflow = h_
    "Stream variable: Specific enthalpy";

  port.xi_outflow = xi_
    "Stream variable: Mass fractions";

  //
  // Annotations
  //
  annotation (Icon(graphics={Rectangle(
          extent={{-2,80},{2,-80}},
          lineColor={0,0,0},
          lineThickness=0.5,
          fillColor={0,0,0},
          fillPattern=FillPattern.Solid)}));
end GenericBoundary;
