within TransHeat.Components.Connectors.BaseClasses;
partial connector partialConnector_TIL_Liquid
  "Base model for all connectors using the TILMedia library"
  extends partialConnector(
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

end partialConnector_TIL_Liquid;
