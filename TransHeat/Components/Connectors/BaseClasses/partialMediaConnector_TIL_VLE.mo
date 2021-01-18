within TransHeat.Components.Connectors.BaseClasses;
partial connector partialMediaConnector_TIL_VLE
  "Base model for all VLE ports using the TILMedia library"
  extends partialMediaConnector(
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

end partialMediaConnector_TIL_VLE;
