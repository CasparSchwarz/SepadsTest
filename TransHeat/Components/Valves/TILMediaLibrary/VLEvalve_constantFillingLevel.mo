within TransHeat.Components.Valves.TILMediaLibrary;
model VLEvalve_constantFillingLevel
  "Valve model ensuring a constant filling level at port B"
  extends BaseClasses.partialValve_constantFillingLevel(
    final type_Media= Internals.Types.MediaModel.TIL_VLE,
    redeclare final Connectors.TILMediaLibrary.VLEPort_b port_b(
      final vleFluidType=Medium),
    redeclare final Connectors.TILMediaLibrary.VLEPort_a port_a(
      final vleFluidType=Medium));

  //
  // Definition of parameters defining the boundary type
  //
  replaceable parameter TILMedia.VLEFluidTypes.TILMedia_Water Medium
    constrainedby TILMedia.VLEFluidTypes.BaseVLEFluid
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
