within TransHeat.Applications.BasesClasses;
partial model partialTwoBedAdsorptionChiller_N1_TILMediaLibrary "Base model for all two-bed adsorption systems based on single component
  adsorption and the TILMedia library"
  extends BasesClasses.partialTwoBedSystem_N1(
    redeclare replaceable model WorkingPair =
      Media.WorkingPair.SingleComponent.Modelica_VLE.H2O_AQSOAZ02_Goldsworthy (
        type_isotherm=Internals.Types.Isotherm.Inverse),
    redeclare
      Components.HeatExchangers.EvaporatorCondenser.TILMediaLibrary.EvaporatorCondenser
      condenser(
      final VLE_Medium=Medium_VLE,
      final Liquid_Medium=Medium_cond_Liquid,
      redeclare final model WallMaterial = Solid_cond,
        final TInitial_VLE=TInitial_cond_VLE,
        final rhoInitial_VLE=rhoInitial_cond_VLE,
      nPorts_Vapor=2),
    redeclare
      Components.HeatExchangers.EvaporatorCondenser.TILMediaLibrary.EvaporatorCondenser
      evaporator(
      final VLE_Medium=Medium_VLE,
      final Liquid_Medium=Medium_evap_Liquid,
      redeclare final model WallMaterial = Solid_evap,
        final TInitial_VLE=TInitial_evap_VLE,
        final rhoInitial_VLE=rhoInitial_evap_VLE,
      nPorts_Vapor=2),
    redeclare Components.ClosedAdsorbers.TILMediaLibrary.ClosedAdsorber
      adsorberBedOne(
        final is_activelyCloseable=is_activelyCloseable,
        final is_flapValve=is_flapValve,
        final allow_massRecovery=allow_massRecovery,
        redeclare final model MassTransfer_evaporator = MassTransfer_evaporator,
        redeclare final model MassTransfer_condenser = MassTransfer_condenser,
        redeclare final model MassTransfer_massRecovery =
          MassTransfer_massRecovery,
        final xInitial_Wpair=xInitial_Wpair_ads1,
        final m_flowInitial_VLE=m_flowInitial_VLE,
        final pStart_WPair=pStart_WPair,
      final Medium_VLE=Medium_VLE,
      final Medium_Liquid=Medium_ads_Liquid,
      redeclare final model Solid = Solid_ads),
    redeclare
      Components.Valves.TILMediaLibrary.VLEvalve_constantFillingLevel
      returnValve(final Medium=Medium_VLE),
    redeclare Components.Connectors.TILMediaLibrary.LiquidPort_a
      evaporator_in(final liquidType=Medium_evap_Liquid),
    redeclare Components.Connectors.TILMediaLibrary.LiquidPort_a
      condenser_in(final liquidType=Medium_cond_Liquid),
    redeclare Components.Connectors.TILMediaLibrary.LiquidPort_a
      adsorberBedOne_in(final liquidType=Medium_ads_Liquid),
    redeclare Components.Connectors.TILMediaLibrary.LiquidPort_b
      adsorberBedOne_out(final liquidType=Medium_ads_Liquid),
    redeclare Components.Connectors.TILMediaLibrary.LiquidPort_b
      evaporator_out(final liquidType=Medium_evap_Liquid),
    redeclare Components.Connectors.TILMediaLibrary.LiquidPort_b
      condenser_out(final liquidType=Medium_cond_Liquid),
    redeclare Components.Connectors.TILMediaLibrary.LiquidPort_a
      adsorberBedTwo_in(final liquidType=Medium_ads_Liquid),
    redeclare Components.Connectors.TILMediaLibrary.LiquidPort_b
      adsorberBedTwo_out(final liquidType=Medium_ads_Liquid),
    redeclare Components.ClosedAdsorbers.TILMediaLibrary.ClosedAdsorber
      adsorberBedTwo(
        final is_activelyCloseable=is_activelyCloseable,
        final is_flapValve=is_flapValve,
        final allow_massRecovery=allow_massRecovery,
        redeclare final model MassTransfer_evaporator = MassTransfer_evaporator,
        redeclare final model MassTransfer_condenser = MassTransfer_condenser,
        redeclare final model MassTransfer_massRecovery =
          MassTransfer_massRecovery,
        final xInitial_Wpair=xInitial_Wpair_ads2,
        final m_flowInitial_VLE=m_flowInitial_VLE,
        final pStart_WPair=pStart_WPair,
      final Medium_VLE=Medium_VLE,
      final Medium_Liquid=Medium_ads_Liquid,
      redeclare final model Solid = Solid_ads),
    redeclare Components.Cells.TILMediaLibrary.VLECell      volumeMassRecovery(
        final calc_propertyRecord=false,
      final vleFluidType=Medium_VLE,
      use_explicitlyWrittenDerivitives=true));

  //
  // Definition of parameters describing the medium
  //
  replaceable parameter TILMedia.VLEFluidTypes.TILMedia_Water Medium_VLE
    constrainedby TILMedia.VLEFluidTypes.BaseVLEFluid
    "VLE media"
    annotation (Dialog(tab = "Media", group = "Media Model"),
                choicesAllMatching=true,
                Evaluate=true,
                Hide=true);
  replaceable parameter TILMedia.LiquidTypes.TILMedia_Water Medium_evap_Liquid
    constrainedby TILMedia.LiquidTypes.BaseLiquid
    "Liquid media"
    annotation (Dialog(tab = "Media", group = "Media Model"),
                choicesAllMatching=true,
                Evaluate=true,
                Hide=true);
  replaceable parameter TILMedia.LiquidTypes.TILMedia_Water Medium_cond_Liquid
    constrainedby TILMedia.LiquidTypes.BaseLiquid
    "Liquid media"
    annotation (Dialog(tab = "Media", group = "Media Model"),
                choicesAllMatching=true,
                Evaluate=true,
                Hide=true);
  replaceable parameter TILMedia.LiquidTypes.TILMedia_Water Medium_ads_Liquid
    constrainedby TILMedia.LiquidTypes.BaseLiquid
    "Liquid media"
    annotation (Dialog(tab = "Media", group = "Media Model"),
                choicesAllMatching=true,
                Evaluate=true,
                Hide=true);
  replaceable model Solid_evap =
    TILMedia.SolidTypes.TILMedia_Copper
    constrainedby TILMedia.SolidTypes.BaseSolid
    "Solid media"
    annotation (Dialog(tab = "Media", group = "Media Model "),
                choicesAllMatching=true,
                Evaluate=true,
                Hide=true);
  replaceable model Solid_cond =
    TILMedia.SolidTypes.TILMedia_Copper
    constrainedby TILMedia.SolidTypes.BaseSolid
    "Solid media"
    annotation (Dialog(tab = "Media", group = "Media Model "),
                choicesAllMatching=true,
                Evaluate=true,
                Hide=true);
  replaceable model Solid_ads =
    TILMedia.SolidTypes.TILMedia_Aluminum
    constrainedby TILMedia.SolidTypes.BaseSolid
    "Solid media"
    annotation (Dialog(tab = "Media", group = "Media Model "),
                choicesAllMatching=true,
                Evaluate=true,
                Hide=true);

  //
  // Definition of variables
  //
  SummaryRecords.TwoBedSystem_N1 summary(
    final evaporator=evaporator.summary,
    final condenser=condenser.summary,
    final adsorberBedOne=adsorberBedOne.summary,
    final adsorberBedTwo=adsorberBedTwo.summary)
    "Record summarizing most important variables of the one-bed adsorption chiller"
    annotation (Placement(transformation(extent={{-20,100},{20,140}})));

equation
  //
  // Connection of fluid ports
  //
  connect(evaporator.vaporPort[1], adsorberBedOne.VLE_evaporator) annotation (
      Line(
      points={{0,-60},{-60,-60},{-60,-20}},
      color={0,140,72},
      thickness=1));
  connect(adsorberBedOne.VLE_condenser, condenser.vaporPort[1]) annotation (
      Line(
      points={{-60,20},{-60,60},{0,60}},
      color={0,140,72},
      thickness=1));
  connect(evaporator.vaporPort[2], adsorberBedTwo.VLE_evaporator) annotation (
      Line(
      points={{0,-60},{60,-60},{60,-20}},
      color={0,140,72},
      thickness=1));
  connect(adsorberBedTwo.VLE_condenser, condenser.vaporPort[2]) annotation (
      Line(
      points={{60,20},{60,60},{0,60}},
      color={0,140,72},
      thickness=1));

end partialTwoBedAdsorptionChiller_N1_TILMediaLibrary;
