within TransHeat.Components.Connectors.Converter;
model Generic__TIL_VLE
  "Converter between fluid ports: Generic medium to TIL VLE medium"
  extends BaseClasses.partialGenericConverter(
    redeclare final GenericMediaLibrary.Port_a port_mediaLibraryA(
      final no_components=no_components),
    redeclare final TILMediaLibrary.VLEPort_a port_mediaLibraryB(
      final no_components=no_components,
      final vleFluidType=Medium_Library));

  //
  // Definition of parameters
  //
  replaceable parameter TILMedia.VLEFluidTypes.TILMedia_Water Medium_Library
    constrainedby TILMedia.VLEFluidTypes.BaseVLEFluid
    "Medium model (i.e., TIL VLE medium)"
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
end Generic__TIL_VLE;
