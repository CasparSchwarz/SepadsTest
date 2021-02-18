within TransHeat.StudentTheses.MA2021_Merlin.BaseClasses;
partial model partialTwoBedAdHT
  "Base model for all one-bed adsorption heat transformer models"
  extends partialAdHT;

  //
  // Definition of models
  //
  replaceable Applications.BasesClasses.partialTwoBedSystem_N1 AdHT(
    no_ads_cells_liquid=10,
    redeclare final Publications.HPC2021_AdHT_RecoverySchemes.Geometry.PhDThesis_Lanzerath_evp
                                                     evaporatorGeometry(
      final length=2.31*scale_evap),
    redeclare final Publications.HPC2021_AdHT_RecoverySchemes.Geometry.PhDThesis_Lanzerath_cond
                                                      condenserGeometry(
      final length=4.55*scale_cond),
    final adsorberGeometry=if use_LanzerathAdsorber > 0.5 then
        adsorberGeometryLanzerath else adsorberGeometryFinnedTube,
    redeclare final model HeatTransfer_evap_VLESide =
        Components.HeatTransfers.HeatTransferPhenomena.ConstantAlphaA (
          constantAlphaA=alphaA_evp),
    final balancingWallElement_evap=TransHeat.Internals.Types.BalancingWallElement.NS,
    redeclare final model HeatTransferModel_evap_NS =
        Components.Cells.TransportPhenomena.HeatTransfer.Wall.LambdaCircular_GeometryBased,
    redeclare final model HeatTransferModel_evap_WE =
        Components.Cells.TransportPhenomena.HeatTransfer.Wall.ConstantR (
          constantR=1e12),
    redeclare final model HeatTransferModel_evap_TubeSide =
        Components.HeatExchangers.TransportPhenomena.HeatTransfer.Liquid.SiederTate
        (SiederTateConstant=0.05),
    redeclare final model PressureDropModel_evap =
        Components.HeatExchangers.TransportPhenomena.PressureDrop.Liquid.Konakov,
    redeclare final model HeatTransfer_cond_VLESide =
        Components.HeatTransfers.HeatTransferPhenomena.ConstantAlphaA (
          constantAlphaA=alphaA_cond),
    final balancingWallElement_cond=TransHeat.Internals.Types.BalancingWallElement.NS,
    redeclare final model HeatTransferModel_cond_NS =
        Components.Cells.TransportPhenomena.HeatTransfer.Wall.LambdaCircular_GeometryBased,
    redeclare final model HeatTransferModel_cond_WE =
        Components.Cells.TransportPhenomena.HeatTransfer.Wall.ConstantR (
          constantR=1e12),
    redeclare final model HeatTransferModel_cond_TubeSide =
        Components.HeatExchangers.TransportPhenomena.HeatTransfer.Liquid.Schmidt
        (coilDiameter=0.075),
    redeclare final model PressureDropModel_cond =
        Components.HeatExchangers.TransportPhenomena.PressureDrop.Liquid.Konakov,
    redeclare final model HeatTransfer_ads_WPair_to_TubeWall =
        Components.HeatTransfers.HeatTransferPhenomena.ConstantAlphaA (
          constantAlphaA=alphaA_adsorber),
    final balancingWallElement_ads=TransHeat.Internals.Types.BalancingWallElement.NS,
    redeclare final model HeatTransferModel_ads_NS =
        Components.Cells.TransportPhenomena.HeatTransfer.Wall.LambdaCircular_GeometryBased,
    redeclare final model HeatTransferModel_ads_WE =
        Components.Cells.TransportPhenomena.HeatTransfer.Wall.ConstantR (
          constantR=1e12),
    redeclare final model HeatTransferModel_ads_TubeSide =
        Components.HeatExchangers.TransportPhenomena.HeatTransfer.Liquid.SiederTate
        (SiederTateConstant=0.033885),
    redeclare final model PressureDropModel_ads =
        Components.HeatExchangers.TransportPhenomena.PressureDrop.Liquid.Konakov,
    final no_components_VLE=1,
    final no_components_liquid_evap=1,
    final no_components_liquid_cond=1,
    final no_components_liquid_ads=1,
    redeclare model WorkingPair =
        Media.WorkingPair.SingleComponent.Modelica_VLE.H2O_Silicagel123_Schawe
        (type_isotherm=TransHeat.Internals.Types.Isotherm.Inverse),
    final m_sorbent=m_sorbent,
    final pInitial_evap_liquidCell_1=100000,
    final pInitial_evap_liquidCell_N=100000,
    TInitial_evap_liquidCell_1=T_med,
    TInitial_evap_liquidCell_N=T_med,
    TInitial_evap_wallCell_1=T_med,
    TInitial_evap_wallCell_N=T_med,
    final pInitial_cond_liquidCell_1=100000,
    final pInitial_cond_liquidCell_N=100000,
    TInitial_cond_liquidCell_1=T_low,
    TInitial_cond_liquidCell_N=T_low,
    TInitial_cond_wallCell_1=T_low,
    TInitial_cond_wallCell_N=T_low,
    final pInitial_ads_liquidCell_1=1000000,
    final pInitial_ads_liquidCell_N=1000000,
    TInitial_ads_liquidCell_1=(T_med + T_hot)/2,
    TInitial_ads_liquidCell_N=(T_med + T_hot)/2,
    TInitial_ads_wallCell_1=(T_med + T_hot)/2,
    TInitial_ads_wallCell_N=(T_med + T_hot)/2,
    TInitial_ads_WPair=(T_med + T_hot)/2,
    final avoid_events=true,
    redeclare final model MassTransfer_evaporator =
        Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_Glueckauf
        (
        m_sorbent=m_sorbent,
        r_sorbent=geometryModel.r_sorbent,
        D=D_ads),
    redeclare final model MassTransfer_condenser =
        Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_Glueckauf
        (
        m_sorbent=m_sorbent,
        r_sorbent=geometryModel.r_sorbent,
        D=D_des),
    TInitial_evap_VLE=T_med,
    rhoInitial_evap_VLE=300,
    TInitial_cond_VLE=T_low,
    rhoInitial_cond_VLE=300,
    xInitial_Wpair_ads1=0.125,
    xInitial_Wpair_ads2=0.125,
    pStart_WPair=50000) "Model of the adsorption heat transformer"
    annotation (Placement(transformation(extent={{-30,-30},{30,30}})));

  replaceable Components.Machines.Pumps.BaseClasses.partialSimplePump
    evaporatorPump(use_V_flow_input=true) "Model of the evaporator pump"
    annotation (Placement(transformation(extent={{-56,-46},{-44,-34}})));
  replaceable Components.Machines.Pumps.BaseClasses.partialSimplePump
    condenserPump(use_V_flow_input=true) "Model of the condenser pump"
    annotation (Placement(transformation(extent={{-56,46},{-44,34}})));
  replaceable Components.Machines.Pumps.BaseClasses.partialSimplePump
    adsorberPump1(use_V_flow_input=true) "Model of the first adsorber pump"
    annotation (Placement(transformation(extent={{-56,-8},{-44,-20}})));
  replaceable Components.Machines.Pumps.BaseClasses.partialSimplePump
    adsorberPump2(use_V_flow_input=true) "Model of the second adsorber pump"
    annotation (Placement(transformation(extent={{56,-8},{44,-20}})));
  replaceable Components.HeatExchangers.Recooler.BaseClasses.partialDryCooler
    condenserCooler(
    final no_components=1,
    final avoid_events=true,
    final T_air_in=T_amb,
    final scaleFactor=scale_condCooler,
    flowDirection=1) "Dry cooler for condenser's secondary circuit"
    annotation (Placement(transformation(extent={{24,60},{-24,80}})));

  //
  // Definition of boundaries
  //
protected
  replaceable Components.Boundaries.BaseClasses.partialMediaLibraryBoundary adsorberBedTwoInlet(
    final no_components=1,
    boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.Pressure,
    boundaryType_S=TransHeat.Internals.Types.BoundaryStream.Temperature,
    p=1000000,
    use_TInput=true) "Boundary for inlet of adsorber bed"
    annotation (Placement(transformation(extent={{90,-24},{70,-4}})));

  replaceable Components.Boundaries.BaseClasses.partialMediaLibraryBoundary adsorberBedTwoOutlet(
    final no_components=1,
    final boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.Pressure,
    final boundaryType_S=TransHeat.Internals.Types.BoundaryStream.SpecificEnthalpy,
    final use_pInput=false,
    final p=1000000) "Boundary for inlet of adsorber bed"
    annotation (Placement(transformation(extent={{90,4},{70,24}})));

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
  Modelica.Blocks.Sources.RealExpression VFlowInput_evap(y=V_flow_evap)
    "Volume flow input for evaporator" annotation (Placement(transformation(
        extent={{5,-5},{-5,5}},
        rotation=180,
        origin={-59,-55})));
  Modelica.Blocks.Sources.RealExpression VFlowInput_cond(y=V_flow_cond)
    "Volume flow input for condenser" annotation (Placement(transformation(
        extent={{5,5},{-5,-5}},
        rotation=180,
        origin={-59,55})));
  Modelica.Blocks.Sources.RealExpression VFlowInput_ads1(y=V_flow_ads)
    "Volume flow input for adsorber 1" annotation (Placement(transformation(
        extent={{5,5},{-5,-5}},
        rotation=180,
        origin={-59,3})));
  Modelica.Blocks.Sources.RealExpression VFlowInput_ads2(y=V_flow_ads)
    "Volume flow input for adsorber 2" annotation (Placement(transformation(
        extent={{-5,5},{5,-5}},
        rotation=180,
        origin={59,3})));
  Modelica.Blocks.Sources.RealExpression VFlowInput_condRecooler(y=
        V_flow_rel_condRecooler)
    "Volume flow input for recooler of condenser" annotation (Placement(
        transformation(
        extent={{5,5},{-5,-5}},
        rotation=180,
        origin={-11,45})));
  Modelica.Blocks.Sources.RealExpression hInput_cond(y=noEvent(actualStream(
        condenserOutlet.port.h_outflow)))
    "Specific enthalpy input for condenser inlet" annotation (Placement(
        transformation(
        extent={{5,5},{-5,-5}},
        rotation=180,
        origin={-101,35})));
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
  connect(condenserCooler.port_a, AdHT.condenser_out) annotation (Line(
      points={{24,70},{40,70},{40,21},{30,21}},
      color={28,108,200},
      thickness=1));
  connect(condenserOutlet.port, condenserCooler.port_b) annotation (Line(
      points={{-80,70},{-23.52,70}},
      color={28,108,200},
      thickness=1));

  //
  // Connection of signals
  //
  connect(hInput_cond.y, condenserInlet.h_input) annotation (Line(points={{
          -95.5,35},{-92.75,35},{-92.75,36},{-81.2,36}}, color={0,0,127}));
  connect(VFlowInput_evap.y, evaporatorPump.V_flow_input) annotation (Line(
        points={{-53.5,-55},{-50,-55},{-50,-46}}, color={0,0,127}));
  connect(VFlowInput_ads1.y, adsorberPump1.V_flow_input)
    annotation (Line(points={{-53.5,3},{-50,3},{-50,-8}}, color={0,0,127}));
  connect(VFlowInput_cond.y, condenserPump.V_flow_input)
    annotation (Line(points={{-53.5,55},{-50,55},{-50,46}}, color={0,0,127}));
  connect(VFlowInput_ads2.y, adsorberPump2.V_flow_input)
    annotation (Line(points={{53.5,3},{50,3},{50,-8}}, color={0,0,127}));
  connect(VFlowInput_condRecooler.y, condenserCooler.relativeFanSpeed)
    annotation (Line(points={{-5.5,45},{0,45},{0,55}}, color={0,0,127}));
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
end partialTwoBedAdHT;
