within TransHeat.Components.Fittings.SplitterJunctions.TILMediaLibrary;
model VLESplitterJunction
  "Splitter and junction model for VLE fluids"
  extends BaseClasses.partialSplitterJunction(
    final type_Media=Internals.Types.MediaModel.TIL_VLE,
    redeclare final Connectors.TILMediaLibrary.VLEPort_a port_a(final
        vleFluidType=vleFluidType),
    redeclare final Connectors.TILMediaLibrary.VLEPort_b port_b(each final
        vleFluidType=vleFluidType));

  //
  // Definition of parameters describing the medium
  //
  replaceable parameter TILMedia.VLEFluidTypes.TILMedia_Water vleFluidType
    constrainedby TILMedia.VLEFluidTypes.BaseVLEFluid
    "Medium model"
    annotation (Dialog(tab="General", group="Medium Model"),
                evaluate=true,
                HideResult=true,
                choicesAllMatching=true);

end VLESplitterJunction;
