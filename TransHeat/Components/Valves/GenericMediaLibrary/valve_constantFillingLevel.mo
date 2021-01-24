within TransHeat.Components.Valves.GenericMediaLibrary;
model valve_constantFillingLevel
  "Valve model ensuring a constant filling level at port B"
  extends BaseClasses.partialValve_constantFillingLevel(
    final type_Media= Internals.Types.MediaModel.Generic,
    redeclare final Connectors.GenericMediaLibrary.Port_b port_b,
    redeclare final Connectors.GenericMediaLibrary.Port_a port_a);

  //
  // Annotations
  //
  annotation (Icon(graphics={Polygon(
          points={{-100,80},{-100,-80},{100,80},{100,-80},{-100,80}},
          lineColor={0,0,0},
          lineThickness=0.5,
          fillColor={0,0,0},
          fillPattern=FillPattern.Solid)}));
end valve_constantFillingLevel;
