within TransHeat.Components.Connectors.BaseClasses;
partial connector partialMediaConnector_TIL_Liquid
  "Base model for all liquid ports using the TILMedia library"
  extends partialMediaConnector(
    final type_Media=Internals.Types.MediaModel.TIL_IL);

  //
  // Definition of parameters
  //
  replaceable parameter TILMedia.LiquidTypes.BaseLiquid liquidType
    constrainedby TILMedia.LiquidTypes.BaseLiquid
    "Medium model"
    annotation (Dialog(tab="General", group="Medium"),
                evaluate=true,
                HideResult=true,
                choicesAllMatching=true);

end partialMediaConnector_TIL_Liquid;
