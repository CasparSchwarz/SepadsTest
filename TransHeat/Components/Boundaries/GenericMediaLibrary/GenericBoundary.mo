within TransHeat.Components.Boundaries.GenericMediaLibrary;
model GenericBoundary
  "Boundary model for an abitrary medium"
  extends BaseClasses.partialBoundary(
    redeclare final Connectors.GenericMediaLibrary.Port_a port(
      final no_components=no_components));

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

  //
  // Annotations
  //
  annotation (Icon(graphics={Rectangle(
          extent={{-2,80},{2,-80}},
          lineColor={0,0,0},
          lineThickness=0.5,
          fillColor={0,0,0},
          fillPattern=FillPattern.Solid)}), Documentation(revisions="<html>
<ul>
  <li>
  January 11, 2021, by Mirko Engelpracht:<br/>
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
end GenericBoundary;
