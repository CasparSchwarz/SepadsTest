within TransHeat.Components.HeatExchangers.Liquid.TILMediaLibrary;
model HydraulicResistor
  "Hydraulic resistor based on the Modelica.Media library"
  extends BaseClasses.partialHydraulicResistor(
    final type_Media=Internals.Types.MediaModel.TIL_IL,
    redeclare final Connectors.TILMediaLibrary.LiquidPort_a port_a(
      final liquidType=liquidType),
    redeclare final Connectors.TILMediaLibrary.LiquidPort_b port_b(
      final liquidType=liquidType));

  //
  // Definition of parameters
  //
  replaceable parameter TILMedia.LiquidTypes.TILMedia_Water liquidType
    constrainedby TILMedia.LiquidTypes.BaseLiquid
    "Medium modelLiquid media"
    annotation (Dialog(tab = "Media", group = "Media Model"),
                choicesAllMatching=true,
                Evaluate=true,
                Hide=true);

end HydraulicResistor;
