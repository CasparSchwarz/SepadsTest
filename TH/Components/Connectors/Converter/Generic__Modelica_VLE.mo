within TransHeat.Components.Connectors.Converter;
model Generic__Modelica_VLE
  "Converter between fluid ports: Generic medium to Modelica VLE medium"
  extends BaseClasses.partialGenericConverter(
    redeclare final GenericMediaLibrary.Port_a port_mediaLibraryA(
      final no_components=no_components),
    redeclare final ModelicaMediaLibrary.VLEPort_a port_mediaLibraryB(
      final no_components=no_components,
      redeclare final package Medium = Medium_Library));

  //
  // Definition of parameters
  //
  replaceable package Medium_Library =
    Modelica.Media.Water.StandardWater
    constrainedby Modelica.Media.Interfaces.PartialMedium
    "Medium model (i.e., Modelica VLE medium)"
    annotation (Dialog(tab="General", group="Medium"),
                evaluate=true,
                HideResult=true,
                choicesAllMatching=true);

  //
  // Annotation
  //
  annotation (Diagram(graphics={Rectangle(
          extent={{-60,20},{60,-20}},
          lineColor={0,0,0},
          lineThickness=0.5,
          fillPattern=FillPattern.Solid,
          fillColor={255,255,255}), Text(
          extent={{-50,20},{50,-20}},
          lineColor={0,0,0},
          lineThickness=0.5,
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid,
          textString="Conversion not necessary!")}));
end Generic__Modelica_VLE;
