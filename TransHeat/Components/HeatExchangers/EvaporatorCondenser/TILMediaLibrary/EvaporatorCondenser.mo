within TransHeat.Components.HeatExchangers.EvaporatorCondenser.TILMediaLibrary;
model EvaporatorCondenser "Evaporator or condenser model"
  extends BaseClasses.partialEvaporatorCondenser(
    final no_components = 1,
    type_overallMassBalance=
      TransHeat.Internals.Types.BalanceEquations.SteadyState_FreeInitial,
    final type_independentMassBalances=
      Internals.Types.BalanceEquations.SteadyState_FreeInitial,
    final type_Media=Internals.Types.MediaModel.TIL_VLE,
    redeclare Connectors.TILMediaLibrary.LiquidPort_a port_a(
      final liquidType=Liquid_Medium),
    redeclare Connectors.TILMediaLibrary.LiquidPort_b port_b(
      final liquidType=Liquid_Medium),
    redeclare Connectors.TILMediaLibrary.VLEPort_a liquidPort(
      each final vleFluidType= VLE_Medium,
      each final no_components=1),
    redeclare Connectors.TILMediaLibrary.VLEPort_a vaporPort(
      each final vleFluidType= VLE_Medium,
      each final no_components=1),
    redeclare PhaseSeperators.TILMediaLibrary.SinglePhaseSeperator
      phaseSeperator(
      final no_components=no_components,
      final TInitial=TInitial_VLE,
      final rhoInitial=rhoInitial_VLE,
      each final vleFluidType= VLE_Medium),
    redeclare Liquid.TILMediaLibrary.LiquidHeatExchanger
      heatExchangerTubes(
        redeclare final model WallMaterial = WallMaterial,
        final liquidType=Liquid_Medium));

  //
  // Definition of parameters
  //
  replaceable parameter TILMedia.VLEFluidTypes.TILMedia_Water VLE_Medium
    constrainedby TILMedia.VLEFluidTypes.BaseVLEFluid
    "VLE media (i.e., used within phase seperator)"
    annotation (Dialog(tab = "Media", group = "Media Model"),
                choicesAllMatching=true,
                Evaluate=true,
                Hide=true);
  replaceable parameter TILMedia.LiquidTypes.TILMedia_Water Liquid_Medium
    constrainedby TILMedia.LiquidTypes.BaseLiquid
    "Liquid media (i.e., used within heat exchanger tube)"
    annotation (Dialog(tab = "Media", group = "Media Model"),
                choicesAllMatching=true,
                Evaluate=true,
                Hide=true);
  replaceable model WallMaterial =
    TILMedia.SolidTypes.TILMedia_Aluminum
    constrainedby TILMedia.SolidTypes.BaseSolid
    "Solid media"
    annotation (Dialog(tab = "Media", group = "Media Model"),
                choicesAllMatching=true,
                Evaluate=true,
                Hide=true);

  parameter Modelica.SIunits.Temperature TInitial_VLE = 293.15
    "Initial value for temperature of fluid in phase seperator"
    annotation (Dialog(tab="Initialisation", group="Initial Values"),
                HideResult = true);
  parameter Modelica.SIunits.Density rhoInitial_VLE= 500
    "Initial value for density of fluid in phase seperator"
    annotation (Dialog(tab="Initialisation", group="Initial Values"),
                HideResult = true);

end EvaporatorCondenser;
