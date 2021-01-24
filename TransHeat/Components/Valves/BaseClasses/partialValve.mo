within TransHeat.Components.Valves.BaseClasses;
partial model partialValve
  "Base model for all valves"

  //
  // Definition of parameters
  //
  parameter Integer no_components = 1
    "Number of components"
    annotation (Dialog(tab="General", group="Medium Model"),
                evaluate=true,
                HideResult=true);

  //
  // Definition of constants
  //
protected
  constant Internals.Types.MediaModel type_Media=
    Internals.Types.MediaModel.Modelica_VLE
    "Type required to check consistency of media models"
    annotation (HideResult=true);

  //
  // Connectors
  //
public
  replaceable Connectors.BaseClasses.partialMediaConnector port_a(
    final  no_components=no_components) "Design inlet"
    annotation (Placement(transformation(extent={{90,-10},{110,10}})));
  replaceable Connectors.BaseClasses.partialMediaConnector port_b(
    final no_components=no_components) "Design outlet"
    annotation (Placement(transformation(extent={{-110,-10},{-90,10}})));

equation
  //
  // Mass balance
  //
  0 = port_a.m_flow + port_b.m_flow
    "Steady state mass balance";

  port_a.xi_outflow = inStream(port_b.xi_outflow)
    "Stream variable: Trivial equation since no change of mass fractions";
  port_b.xi_outflow = inStream(port_a.xi_outflow)
    "Stream variable: Trivial equation since no change of mass fractions";

  //
  // Energy balance
  //
  port_a.h_outflow = inStream(port_b.h_outflow)
    "Stream variable: Trivial equation since no change of energy";
  port_b.h_outflow = inStream(port_a.h_outflow)
    "Stream variable: Trivial equation since no change of energy";

  //
  // Annotations
  //
  annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(
        coordinateSystem(preserveAspectRatio=false)));
end partialValve;
