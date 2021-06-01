within TransHeat.Publications.AdsorptionHeatTransformer.Paper2021_AdHT_ThermoEconomics.BaseClasses;
partial model PartialTwoBedAdHT
  "Base model for all one-bed adsorption heat transformer models"
  extends PartialAdHT;

  //
  // Definition of models
  //
  replaceable Applications.BasesClasses.PartialTwoBedSystem_N1 AdHT(
    final no_evap_cells_liquid=5,
    final no_evap_cells_wall,
    final no_cond_cells_liquid=5,
    final no_cond_cells_wall,
    final no_ads_cells_liquid=5,
    final no_ads_cells_wall,
    final no_ads_cells_sorbent=1,
    redeclare final TransHeat.Publications.Geometry.PhDThesis_Lanzerath_evp
      evaporatorGeometry(
      final length=2.31*scale_evap,
      refrigerantArea=0.051*scale_evap,
      refrigerantVolume=3/1000*scale_evap),
    redeclare final TransHeat.Publications.Geometry.PhDThesis_Lanzerath_cond
      condenserGeometry(
      final length=4.55*scale_cond,
      refrigerantArea=9.503317777e-3*scale_cond,
      refrigerantVolume=3.373677811/1000*scale_cond),
    final adsorberGeometry=if use_LanzerathAdsorber > 0.5 then
        adsorberGeometryLanzerath else adsorberGeometryFinnedTube,
    redeclare final model HeatTransfer_evap_VLESide =
        TransHeat.Components.HeatTransfers.TransportPhenomena.Internal.General.ConstantAlphaA
        (constantAlphaA=alphaA_evp*scale_evap),
    final balancingWallElement_evap=TransHeat.Internals.Types.BalancingWallElement.NS,

    redeclare final model HeatTransferModel_evap_NS =
        TransHeat.Components.HeatTransfers.TransportPhenomena.Internal.Wall.LambdaCircular_GeometryBased,

    redeclare final model HeatTransferModel_evap_WE =
        TransHeat.Components.HeatTransfers.TransportPhenomena.Internal.Wall.ConstantR
        (constantR=1e12),
    redeclare final model HeatTransferModel_evap_TubeSide =
        TransHeat.Components.HeatTransfers.TransportPhenomena.External.LiquidTube.SiederTate
        (SiederTateConstant=0.05),
    redeclare final model PressureDropModel_evap =
        TransHeat.Publications.TransportPhenomena.PressureDrop.KonakovScaling (
          SF=scale_evap),
    redeclare final model HeatTransfer_cond_VLESide =
        TransHeat.Components.HeatTransfers.TransportPhenomena.Internal.General.ConstantAlphaA
        (constantAlphaA=alphaA_cond*scale_cond),
    final balancingWallElement_cond=TransHeat.Internals.Types.BalancingWallElement.NS,

    redeclare final model HeatTransferModel_cond_NS =
        TransHeat.Components.HeatTransfers.TransportPhenomena.Internal.Wall.LambdaCircular_GeometryBased,

    redeclare final model HeatTransferModel_cond_WE =
        TransHeat.Components.HeatTransfers.TransportPhenomena.Internal.Wall.ConstantR
        (constantR=1e12),
    redeclare final model HeatTransferModel_cond_TubeSide =
        TransHeat.Components.HeatTransfers.TransportPhenomena.External.LiquidTube.Schmidt
        (coilDiameter=0.075),
    redeclare final model PressureDropModel_cond =
        TransHeat.Publications.TransportPhenomena.PressureDrop.KonakovScaling (
          SF=scale_cond),
    redeclare final model HeatTransfer_ads_WPair_to_TubeWall =
        TransHeat.Components.HeatTransfers.TransportPhenomena.Internal.General.ConstantAlphaA
        (constantAlphaA=alphaA_adsorber),
    final balancingWallElement_ads=TransHeat.Internals.Types.BalancingWallElement.NS,

    redeclare final model HeatTransferModel_ads_NS =
        TransHeat.Components.HeatTransfers.TransportPhenomena.Internal.Wall.LambdaCircular_GeometryBased,

    redeclare final model HeatTransferModel_ads_WE =
        TransHeat.Components.HeatTransfers.TransportPhenomena.Internal.Wall.ConstantR
        (constantR=1e12),
    redeclare final model HeatTransferModel_ads_TubeSide =
        TransHeat.Publications.TransportPhenomena.HeatTransfer.GnielinskiDittusBoelter,

    redeclare final model PressureDropModel_ads =
        TransHeat.Publications.TransportPhenomena.PressureDrop.KonakovScaling (
          SF=scale_ads),
    final no_components_VLE=1,
    final no_components_liquid_evap=1,
    final no_components_liquid_cond=1,
    final no_components_liquid_ads=1,
    redeclare model WorkingPair =
        Media.WorkingPair.SingleComponent.Modelica_VLE.H2O_Silicagel123_Schawe
        (type_isotherm=TransHeat.Internals.Types.Isotherm.Inverse),
    final m_sorbent=m_sorbent,
    pInitial_evap_liquidCell_1=125000,
    pInitial_evap_liquidCell_N=100000,
    TInitial_evap_liquidCell_1=363.15,
    TInitial_evap_liquidCell_N=363.15,
    TInitial_evap_wallCell_1=363.15,
    TInitial_evap_wallCell_N=363.15,
    pInitial_cond_liquidCell_1=125000,
    pInitial_cond_liquidCell_N=100000,
    pInitial_ads_liquidCell_1=1050000,
    pInitial_ads_liquidCell_N=1000000,
    TInitial_ads_liquidCell_1=368.15,
    TInitial_ads_liquidCell_N=368.15,
    TInitial_ads_wallCell_1=368.15,
    TInitial_ads_wallCell_N=368.15,
    TInitial_ads_WPair=368.15,
    final avoid_events=true,
    redeclare final model MassTransfer_evaporator =
        TransHeat.Components.MassTransfers.TransportPhenomena.LoadingDriven.Glueckauf
        (
        m_sorbent=m_sorbent,
        r_sorbent=geometryModel.r_sorbent,
        D=D_ads),
    redeclare final model MassTransfer_condenser =
        TransHeat.Components.MassTransfers.TransportPhenomena.LoadingDriven.Glueckauf
        (
        m_sorbent=m_sorbent,
        r_sorbent=geometryModel.r_sorbent,
        D=D_des),
    TInitial_evap_VLE=363.15,
    rhoInitial_evap_VLE=300,
    rhoInitial_cond_VLE=300,
    xInitial_Wpair_ads1=0.125,
    xInitial_Wpair_ads2=0.125,
    pStart_WPair=50000) "Model of the adsorption heat transformer"
    annotation (Placement(transformation(extent={{-30,-30},{30,30}})));

  replaceable Components.Machines.Pumps.BaseClasses.PartialSimplePump
    evaporatorPump(
    final eta_pump=eta_pump,
    final eta_drive=eta_pump_drive,
                   use_V_flow_input=true) "Model of the evaporator pump"
    annotation (Placement(transformation(extent={{-56,-46},{-44,-34}})));
  replaceable Components.Machines.Pumps.BaseClasses.PartialSimplePump
    condenserPump(
    final eta_pump=eta_pump,
    final eta_drive=eta_pump_drive,
                  use_V_flow_input=true) "Model of the condenser pump"
    annotation (Placement(transformation(extent={{-56,46},{-44,34}})));
  replaceable Components.Machines.Pumps.BaseClasses.PartialSimplePump
    adsorberPump1(
    final eta_pump=eta_pump,
    final eta_drive=eta_pump_drive,
                  use_V_flow_input=true) "Model of the first adsorber pump"
    annotation (Placement(transformation(extent={{-56,-8},{-44,-20}})));
  replaceable Components.Machines.Pumps.BaseClasses.PartialSimplePump
    adsorberPump2(
    final eta_pump=eta_pump,
    final eta_drive=eta_pump_drive,
                  use_V_flow_input=true) "Model of the second adsorber pump"
    annotation (Placement(transformation(extent={{56,-8},{44,-20}})));
  replaceable Components.Machines.Pumps.BaseClasses.PartialSimplePump recoolerPump(
    final eta_pump=eta_pump,
    final eta_drive=eta_pump_drive,
    final no_components=1,
    final assumeIsenthalpicPump=true,
    final avoid_events=true,
    final use_m_flow=false,
    final use_V_flow_input=true)
    "Model of the recooler pump (i.e., to break algebraic loop leading to nonlinea -system of equations)"
    annotation (Placement(transformation(extent={{56,64},{44,76}})));
  replaceable Components.HeatExchangers.Recooler.BaseClasses.PartialDryCooler
    condenserCooler(
    final no_components=1,
    final avoid_events=true,
    final T_air_in=T_amb,
    final scaleFactor=scale_condCooler,
    final flowDirection=1)
    "Dry cooler for condenser's secondary circuit"
    annotation (Placement(transformation(extent={{24,60},{-24,80}})));

  //
  // Definition of boundaries
  //
protected
  replaceable Components.Boundaries.BaseClasses.PartialMediaLibraryBoundary adsorberBedTwoInlet(
    final no_components=1,
    boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.Pressure,
    boundaryType_S=TransHeat.Internals.Types.BoundaryStream.Temperature,
    final use_pInput=false,
    final p=1000000,
    use_TInput=true) "Boundary for inlet of adsorber bed"
    annotation (Placement(transformation(extent={{90,-24},{70,-4}})));

  replaceable Components.Boundaries.BaseClasses.PartialMediaLibraryBoundary adsorberBedTwoOutlet(
    final no_components=1,
    final boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.Pressure,
    final boundaryType_S=TransHeat.Internals.Types.BoundaryStream.SpecificEnthalpy,
    final use_pInput=false,
    final p=1000000) "Boundary for inlet of adsorber bed"
    annotation (Placement(transformation(extent={{90,4},{70,24}})));

  replaceable Components.Sensors.Fluid.BaseClasses.PartialFlowSensor specificEnthalpySensor_condOut(final
      no_components=1, final avoid_events=true)
    "Specific enthalpy of heat transfer fluid at condenser outlet"
    annotation (Placement(transformation(extent={{52,36},{60,44}})));

  Modelica.Blocks.Sources.RealExpression CondenserInput_ads1
    "Status of condenser valve" annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=90,
        origin={-24,-60})));
  Modelica.Blocks.Sources.RealExpression EvaporatorInput_ads1
    "Status of evaporator valve" annotation (Placement(transformation(
        extent={{-10,10},{10,-10}},
        rotation=90,
        origin={-16,-60})));
  Modelica.Blocks.Sources.RealExpression CondenserInput_ads2
    "Status of condenser valve" annotation (Placement(transformation(
        extent={{-10,10},{10,-10}},
        rotation=90,
        origin={24,-60})));
  Modelica.Blocks.Sources.RealExpression EvaporatorInput_ads2
    "Status of evaporator valve" annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=90,
        origin={16,-60})));
  Modelica.Blocks.Sources.RealExpression VFlowInput_evap(y=
    V_flow_evap*scale_evap)
    "Volume flow input for evaporator" annotation (Placement(transformation(
        extent={{5,-5},{-5,5}},
        rotation=180,
        origin={-59,-55})));
  Modelica.Blocks.Sources.RealExpression VFlowInput_cond(y=
    V_flow_cond*scale_cond)
    "Volume flow input for condenser" annotation (Placement(transformation(
        extent={{5,5},{-5,-5}},
        rotation=180,
        origin={-59,55})));
  Modelica.Blocks.Sources.RealExpression VFlowInput_ads1(y=
    V_flow_ads*scale_ads)
    "Volume flow input for adsorber 1" annotation (Placement(transformation(
        extent={{5,5},{-5,-5}},
        rotation=180,
        origin={-59,3})));
  Modelica.Blocks.Sources.RealExpression VFlowInput_ads2(y=
    V_flow_ads*scale_ads)
    "Volume flow input for adsorber 2" annotation (Placement(transformation(
        extent={{-5,5},{5,-5}},
        rotation=180,
        origin={59,3})));
  Modelica.Blocks.Sources.RealExpression VFlowInput_condRecooler(y=
        V_flow_rel_condRecooler)
    "Volume flow input for recooler of condenser" annotation (Placement(
        transformation(
        extent={{6,6},{-6,-6}},
        rotation=270,
        origin={0,44})));

  replaceable Components.Sensors.Fluid.BaseClasses.PartialFlowSensor specificEnthalpySensor_recOut(final
      no_components=1, final avoid_events=true)
    "Specific enthalpy of heat transfer fluid at recooler outlet"
    annotation (Placement(transformation(extent={{-46,66},{-54,74}})));
equation
  //
  // Connection of fluid ports
  //
  connect(evaporatorOutlet.port, AdHT.evaporator_out) annotation (Line(points={{80,-40},
          {40,-40},{40,-21},{30,-21}},         color={28,108,200},
      thickness=1));
  connect(adsorberBedOneOutlet.port, AdHT.adsorberBedOne_out) annotation (
      Line(points={{-80,14},{-40,14},{-40,4.2},{-30,4.2}}, color={28,108,200},
      thickness=1));
  connect(adsorberBedTwoOutlet.port, AdHT.adsorberBedTwo_out) annotation (
      Line(points={{80,14},{40,14},{40,4.8},{30,4.8}}, color={28,108,200},
      thickness=1));
  connect(evaporatorInlet.port, evaporatorPump.port_a) annotation (Line(
      points={{-80,-40},{-56,-40}},
      color={28,108,200},
      thickness=1));
  connect(evaporatorPump.port_b, AdHT.evaporator_in) annotation (Line(
      points={{-44.12,-40},{-40,-40},{-40,-21},{-30,-21}},
      color={28,108,200},
      thickness=1));
  connect(condenserInlet.port, condenserPump.port_a) annotation (Line(
      points={{-80,40},{-56,40}},
      color={28,108,200},
      thickness=1));
  connect(condenserPump.port_b, AdHT.condenser_in) annotation (Line(
      points={{-44.12,40},{-40,40},{-40,21},{-30,21}},
      color={28,108,200},
      thickness=1));
  connect(adsorberBedOneInlet.port, adsorberPump1.port_a) annotation (Line(
      points={{-80,-14},{-56,-14}},
      color={28,108,200},
      thickness=1));
  connect(adsorberPump1.port_b, AdHT.adsorberBedOne_in) annotation (Line(
      points={{-44.12,-14},{-40,-14},{-40,-3.6},{-30,-3.6}},
      color={28,108,200},
      thickness=1));
  connect(adsorberBedTwoInlet.port, adsorberPump2.port_a) annotation (Line(
      points={{80,-14},{56,-14}},
      color={28,108,200},
      thickness=1));
  connect(adsorberPump2.port_b, AdHT.adsorberBedTwo_in) annotation (Line(
      points={{44.12,-14},{40,-14},{40,-3},{30,-3}},
      color={28,108,200},
      thickness=1));
  connect(condenserOutlet.port, specificEnthalpySensor_condOut.port_b)
    annotation (Line(
      points={{80,40},{60,40}},
      color={28,108,200},
      thickness=1));
  connect(recoolerInlet.port, recoolerPump.port_a)
    annotation (Line(points={{80,70},{56,70}}));
  connect(recoolerPump.port_b, condenserCooler.port_a)
    annotation (Line(points={{44.12,70},{24,70}}));
  connect(AdHT.condenser_out, specificEnthalpySensor_condOut.port_a)
    annotation (Line(
      points={{30,21},{32,21},{32,22},{40,22},{40,40},{52,40}},
      color={28,108,200},
      thickness=1));
  connect(recoolerOutlet.port, specificEnthalpySensor_recOut.port_b)
    annotation (Line(
      points={{-80,70},{-54,70}},
      color={28,108,200},
      thickness=1));
  connect(specificEnthalpySensor_recOut.port_a, condenserCooler.port_b)
    annotation (Line(
      points={{-46,70},{-23.52,70}},
      color={28,108,200},
      thickness=1));

  //
  // Connection of signals
  //
  connect(VFlowInput_evap.y, evaporatorPump.V_flow_input) annotation (Line(
        points={{-53.5,-55},{-50,-55},{-50,-46}}, color={0,0,127}));
  connect(VFlowInput_ads1.y, adsorberPump1.V_flow_input)
    annotation (Line(points={{-53.5,3},{-50,3},{-50,-8}}, color={0,0,127}));
  connect(VFlowInput_cond.y, condenserPump.V_flow_input)
    annotation (Line(points={{-53.5,55},{-50,55},{-50,46}}, color={0,0,127}));
  connect(VFlowInput_ads2.y, adsorberPump2.V_flow_input)
    annotation (Line(points={{53.5,3},{50,3},{50,-8}}, color={0,0,127}));
  connect(VFlowInput_condRecooler.y, condenserCooler.relativeFanSpeed)
    annotation (Line(points={{1.11022e-15,50.6},{0,50.6},{0,55}},
                                                       color={0,0,127}));
  connect(recoolerPump.V_flow_input, VFlowInput_cond.y) annotation (Line(points=
         {{50,64},{50,54},{20,54},{20,34},{-20,34},{-20,55},{-53.5,55}}, color={
          0,0,127}));
  connect(specificEnthalpySensor_condOut.value, recoolerInlet.h_input)
    annotation (Line(points={{56,44},{56,54},{96,54},{96,66},{81.2,66}}, color={
          0,0,127}));
  connect(specificEnthalpySensor_recOut.value, condenserInlet.h_input)
    annotation (Line(points={{-50,74},{-50,84},{-96,84},{-96,36},{-81.2,36}},
        color={0,0,127}));

  //
  // Annotations
  //
  annotation (Documentation(revisions="<html>
<ul>
  <li>
  Feburary 1, 2021, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>", info="<html>
<p>
A short introduction.
</p>
<h4>Main equations</h4>
<p>
xxx
</p>
<h4>Assumptions and limitations</h4>
<p>
xxx
</p>
<h4>Typical use and important parameters</h4>
<p>
xxx
</p>
<h4>Options</h4>
<p>
xxx
</p>
<h4>Dynamics</h4>
<p>
Describe which states and dynamics are present in the model
and which parameters may be used to influence them.
This need not be added in partial classes.
</p>
<h4>Validation</h4>
<p>
Describe whether the validation was done using
analytical validation, comparative model validation
or empirical validation.
</p>
<h4>Implementation</h4>
<p>
xxx
</p>
<h4>References</h4>
<p>
xxx
</p>
</html>"));
end PartialTwoBedAdHT;
