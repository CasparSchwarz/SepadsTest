within TransHeat.Publications.HPC2021_AdHT_RecoverySchemes.BaseClasses;
partial model PartialTwoBedAdHT
  "Base model for all one-bed adsorption heat transformer models"
  extends PartialAdHT;

  //
  // Definition of models
  //
  replaceable Applications.BasesClasses.PartialTwoBedSystem_N1 AdHT(
    redeclare final Geometry.PhDThesis_Lanzerath_evp evaporatorGeometry(final
        length=2.31*scale_evap),
    redeclare final Geometry.PhDThesis_Lanzerath_cond condenserGeometry(final
        length=4.55*scale_cond),
    final adsorberGeometry=if use_LanzerathAdsorber > 0.5 then
        adsorberGeometryLanzerath else adsorberGeometryFinnedTube,
    redeclare final model HeatTransfer_evap_VLESide =
        Components.HeatTransfers.TransportPhenomena.Internal.General.ConstantAlphaA
        (constantAlphaA=alphaA_evp),
    final balancingWallElement_evap=TransHeat.Internals.Types.BalancingWallElement.NS,
    redeclare final model HeatTransferModel_evap_NS =
        Components.HeatTransfers.TransportPhenomena.Internal.Wall.LambdaCircular_GeometryBased,
    redeclare final model HeatTransferModel_evap_WE =
        Components.HeatTransfers.TransportPhenomena.Internal.Wall.ConstantR (
          constantR=1e12),
    redeclare final model HeatTransferModel_evap_TubeSide =
        Components.HeatTransfers.TransportPhenomena.External.LiquidTube.SiederTate
        (SiederTateConstant=0.05),
    redeclare final model PressureDropModel_evap =
        Components.Fittings.HydraulicResistors.TransportPhenomena.LiquidTube.ZeroPressureDrop,
    redeclare final model HeatTransfer_cond_VLESide =
        Components.HeatTransfers.TransportPhenomena.Internal.General.ConstantAlphaA
        (constantAlphaA=alphaA_cond),
    final balancingWallElement_cond=TransHeat.Internals.Types.BalancingWallElement.NS,
    redeclare final model HeatTransferModel_cond_NS =
        Components.HeatTransfers.TransportPhenomena.Internal.Wall.LambdaCircular_GeometryBased,
    redeclare final model HeatTransferModel_cond_WE =
        Components.HeatTransfers.TransportPhenomena.Internal.Wall.ConstantR (
          constantR=1e12),
    redeclare final model HeatTransferModel_cond_TubeSide =
        Components.HeatTransfers.TransportPhenomena.External.LiquidTube.Schmidt
        (coilDiameter=0.075),
    redeclare final model PressureDropModel_cond =
        Components.Fittings.HydraulicResistors.TransportPhenomena.LiquidTube.ZeroPressureDrop,
    redeclare final model HeatTransfer_ads_WPair_to_TubeWall =
        Components.HeatTransfers.TransportPhenomena.Internal.General.ConstantAlphaA
        (constantAlphaA=alphaA_adsorber),
    final balancingWallElement_ads=TransHeat.Internals.Types.BalancingWallElement.NS,
    redeclare final model HeatTransferModel_ads_NS =
        Components.HeatTransfers.TransportPhenomena.Internal.Wall.LambdaCircular_GeometryBased,
    redeclare final model HeatTransferModel_ads_WE =
        Components.HeatTransfers.TransportPhenomena.Internal.Wall.ConstantR (
          constantR=1e12),
    redeclare final model HeatTransferModel_ads_TubeSide =
        Components.HeatTransfers.TransportPhenomena.External.LiquidTube.SiederTate
        (SiederTateConstant=0.033885),
    redeclare final model PressureDropModel_ads =
        Components.Fittings.HydraulicResistors.TransportPhenomena.LiquidTube.ZeroPressureDrop,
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
        Components.MassTransfers.TransportPhenomena.LoadingDriven.Glueckauf (
        m_sorbent=m_sorbent,
        r_sorbent=geometryModel.r_sorbent,
        D=D_ads),
    redeclare final model MassTransfer_condenser =
        Components.MassTransfers.TransportPhenomena.LoadingDriven.Glueckauf (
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

  //
  // Definition of boundaries
  //
protected
  replaceable Components.Boundaries.BaseClasses.PartialMediaLibraryBoundary adsorberBedTwoInlet(
    final no_components=1,
    boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.VolumeFlow,
    boundaryType_S=TransHeat.Internals.Types.BoundaryStream.Temperature,
    use_VFlowInput=true,
    use_TInput=true) "Boundary for inlet of adsorber bed"
    annotation (Placement(transformation(extent={{70,-24},{50,-4}})));

  replaceable Components.Boundaries.BaseClasses.PartialMediaLibraryBoundary adsorberBedTwoOutlet(
    final no_components=1,
    final boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.Pressure,
    final boundaryType_S=TransHeat.Internals.Types.BoundaryStream.SpecificEnthalpy,
    final use_pInput=false,
    final p=1000000) "Boundary for inlet of adsorber bed"
    annotation (Placement(transformation(extent={{70,4},{50,24}})));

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

equation
  //
  // Connection of fluid ports
  //
  connect(evaporatorInlet.port, AdHT.evaporator_in) annotation (Line(points={{-60,
          -40},{-40,-40},{-40,-21},{-30,-21}}, color={28,108,200},
      thickness=1));
  connect(evaporatorOutlet.port, AdHT.evaporator_out) annotation (Line(points={{
          60,-40},{40,-40},{40,-21},{30,-21}}, color={28,108,200},
      thickness=1));
  connect(condenserInlet.port, AdHT.condenser_in) annotation (Line(points={{-60,
          40},{-40,40},{-40,21},{-30,21}}, color={28,108,200},
      thickness=1));
  connect(condenserOutlet.port, AdHT.condenser_out)
    annotation (Line(points={{60,40},{40,40},{40,21},{30,21}}, color={28,108,
          200},
      thickness=1));
  connect(adsorberBedOneInlet.port, AdHT.adsorberBedOne_in) annotation (Line(
        points={{-60,-14},{-40,-14},{-40,-3.6},{-30,-3.6}}, color={28,108,200},
      thickness=1));

  connect(adsorberBedOneOutlet.port, AdHT.adsorberBedOne_out) annotation (
      Line(points={{-60,14},{-40,14},{-40,4.2},{-30,4.2}}, color={28,108,200},
      thickness=1));
  connect(adsorberBedTwoOutlet.port, AdHT.adsorberBedTwo_out) annotation (
      Line(points={{60,14},{40,14},{40,4.8},{30,4.8}}, color={28,108,200},
      thickness=1));
  connect(adsorberBedTwoInlet.port, AdHT.adsorberBedTwo_in) annotation (Line(
        points={{60,-14},{40,-14},{40,-3},{30,-3}}, color={28,108,200},
      thickness=1));

  //
  // Annotations
  //
  annotation (Documentation(revisions="<html>
<ul>
  <li>
  January 28, 2021, by Mirko Engelpracht:<br/>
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
