within TransHeat.Components.Connectors.BaseClasses;
partial connector partialMediaConnector_TIL_Gas
  "Base model for all gas ports using the TILMedia library"
  extends partialMediaConnector(
    final type_Media=Internals.Types.MediaModel.TIL_IG);

  //
  // Definition of parameters
  //
  replaceable parameter TILMedia.GasTypes.BaseGas gasType
    constrainedby TILMedia.GasTypes.BaseGas
    "Medium model"
    annotation (Dialog(tab="General", group="Medium"),
                evaluate=true,
                HideResult=true,
                choicesAllMatching=true);

end partialMediaConnector_TIL_Gas;
