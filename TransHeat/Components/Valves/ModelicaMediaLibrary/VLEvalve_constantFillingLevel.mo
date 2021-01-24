within TransHeat.Components.Valves.ModelicaMediaLibrary;
model VLEvalve_constantFillingLevel
  "Valve model ensuring a constant filling level at port B"
  extends BaseClasses.partialValve_constantFillingLevel(
    final type_Media= Internals.Types.MediaModel.Modelica_VLE,
    redeclare final Connectors.ModelicaMediaLibrary.VLEPort_b port_b(
      redeclare final package Medium=Medium),
    redeclare final Connectors.ModelicaMediaLibrary.VLEPort_a port_a(
      redeclare final package Medium=Medium));

  //
  // Definition of parameters defining the boundary type
  //
  replaceable package Medium = Modelica.Media.Water.StandardWater
    constrainedby Modelica.Media.Interfaces.PartialMedium
    "Medium model"
    annotation (Dialog(tab="General", group="Boundary Type"),
                evaluate=true,
                HideResult=true,
                choicesAllMatching=true);

  //
  // Annotations
  //
  annotation (Icon(graphics={Polygon(
          points={{-100,80},{-100,-80},{100,80},{100,-80},{-100,80}},
          lineColor={0,140,72},
          lineThickness=0.5,
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid)}));
end VLEvalve_constantFillingLevel;
