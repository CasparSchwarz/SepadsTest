within TransHeat.Components.Connectors.BaseClasses;
partial connector partialConnector_TIL_Gas
  "Base model for all connectors using the TILMedia library"
  extends partialConnector(
    final type_Media=Internals.Types.MediaModel.TIL_IG);

  //
  // Definition of parameters
  //
  parameter TILMedia.GasTypes.BaseGas gasType
    "Medium model"
    annotation (Dialog(tab="General", group="Medium"),
                evaluate=true,
                HideResult=true,
                choicesAllMatching=true);

end partialConnector_TIL_Gas;
