within TransHeat.Components.Connectors.BaseClasses;
partial connector partialConnector_TIL_VLE
  "Base model for all connectors using the TILMedia library"
  extends partialConnector(
    final type_Media=Internals.Types.MediaModel.TIL_VLE);

  //
  // Definition of parameters
  //
  replaceable parameter TILMedia.VLEFluidTypes.BaseVLEFluid vleFluidType
    constrainedby TILMedia.VLEFluidTypes.BaseVLEFluid
    "Medium model"
    annotation (Dialog(tab="General", group="Medium"),
                evaluate=true,
                HideResult=true,
                choicesAllMatching=true);

end partialConnector_TIL_VLE;
