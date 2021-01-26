within TransHeat.Components.Machines.Pumps.TILMediaLibrary;
model SimplePump
  "Model of a simple steady-state pump with constant efficiencies based on the Modelica.Media library"
  extends BaseClasses.partialSimplePump(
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
    "Liquid media"
    annotation (Dialog(tab = "Media", group = "Media Model"),
                choicesAllMatching=true,
                Evaluate=true,
                Hide=true);

  //
  // Definition of media models
  //
  TILMedia.Liquid_ph stateProperties_portA_instream(
    final liquidType=liquidType,
    final computeTransportProperties=false,
    final p = port_a.p,
    final h = inStream(port_a.h_outflow),
    final xi = inStream(port_a.xi_outflow))
    "Record describing instreaming state properties at port A"
    annotation (HideResult = true);

equation
  //
  // Calculation of density
  //
  rho_in = stateProperties_portA_instream.d
    "Density of fluid at inlet";

end SimplePump;
