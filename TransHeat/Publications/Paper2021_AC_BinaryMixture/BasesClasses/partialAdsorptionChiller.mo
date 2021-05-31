within TransHeat.Publications.Paper2021_AC_BinaryMixture.BasesClasses;
partial model PartialAdsorptionChiller
  "Base model for all adsorption chiller models used for this paper"

  //
  // Definition of inputs
  //
  input Modelica.SIunits.Temperature T_input_ads1(start=293.15)
    "Input temperature of adsorber 1"
    annotation(Dialog(tab="General",group="Inputs"));
  input Modelica.SIunits.Temperature T_input_ads2(start=358.15)
    "Input temperature of adsorber 2"
    annotation(Dialog(tab="General",group="Inputs"));

  //
  // Definition of parameters
  //
  parameter Real COP_min(unit="J/J") = 0.1
    "Minimum coefficient of performance"
    annotation (Dialog(tab="General", group="Evaluation"));

  parameter Modelica.SIunits.Temperature T_low=278.15
    "Start value for low-temperature level";
  parameter Modelica.SIunits.Temperature T_med=273.15+20
    "Start value for medium-temperature level";
  parameter Modelica.SIunits.Temperature T_hot=273.15+85
    "Start value for hot-temperature level";

  parameter Modelica.SIunits.VolumeFlowRate V_flow_evp = 7.6/60/1000
    "Volume flow rate of evaporator";
  parameter Modelica.SIunits.VolumeFlowRate V_flow_ads = 9/60/1000
    "Volume flow rate of adsorbers";
  parameter Modelica.SIunits.VolumeFlowRate V_flow_cond = 12/60/1000
    "Volume flow rate of condenser";

  parameter Modelica.SIunits.Mass m_sorbent=2.236
    "Mass of dry sorbent per adsorber";

  parameter Modelica.SIunits.ThermalConductance alphaA_evp=2156 *
    scale_alphaA_evp
    "Constant value for alphaA at VLE-side in evaporator";
  parameter Modelica.SIunits.ThermalConductance alphaA_adsorber=184
    "Constant value for alphaA at sorbent-side in adsorbers";
  parameter Modelica.SIunits.ThermalConductance alphaA_cond=2179 *
    scale_alphaA_cond
    "Constant value for alphaA at VLE-side in condenser";

  parameter Real D_des_comp1=8.0055e-11 * scale_D_des_comp1
    "Diffusion coefficient during desorption";
  parameter Real D_ads_comp1=3.105e-10 * scale_D_ads_comp1
    "Diffusion coefficient during adsorption";
  parameter Real D_des_comp2=8.0055e-11 * scale_D_des_comp2
    "Diffusion coefficient during desorption";
  parameter Real D_ads_comp2=3.105e-10 * scale_D_ads_comp2
    "Diffusion coefficient during adsorption";

  parameter Real scale_alphaA_evp = 1
    "Scaling factor for alphaA at VLE-side in evaporator";
  parameter Real scale_alphaA_cond = 1
    "Scaling factor for alphaA at VLE-side in condenser";

  parameter Real scale_D_des_comp1 = 1
    "Scaling factor for diffusion coefficient of component 1 during desorption";
  parameter Real scale_D_ads_comp1 = 1
    "Scaling factor for diffusion coefficient of component 1 during adsorption";
  parameter Real scale_D_des_comp2 = 1
    "Scaling factor for diffusion coefficient of component 2 during desorption";
  parameter Real scale_D_ads_comp2 = 1
    "Scaling factor for diffusion coefficient of component 2 during adsorption";

  parameter Modelica.SIunits.Temperature T_low_start=T_low
    "Start value for low-temperature level";
  parameter Modelica.SIunits.Temperature T_med_start=T_med
    "Start value for low-temperature level";

  //
  // Definition of models
  //
  replaceable Applications.BasesClasses.PartialTwoBedSystem adsorptionChiller(
    final no_evap_cells_liquid=10,
    final no_evap_cells_wall=10,
    final no_cond_cells_liquid=10,
    final no_cond_cells_wall=10,
    final no_ads_cells_liquid=20,
    final no_ads_cells_wall=20,
    final no_ads_cells_sorbent=1,
    redeclare final Geometry.PhDThesis_Bau_evp evaporatorGeometry,
    redeclare final Geometry.PhDThesis_Bau_cond condenserGeometry,
    redeclare final Geometry.PhDThesis_Bau_ads adsorberGeometry,
    final is_activelyCloseable=false,
    final is_flapValve=true,
    final allow_massRecovery=false,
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
    final m_sorbent=m_sorbent,
    pInitial_evap_liquidCell_1=100000,
    TInitial_evap_liquidCell_1=T_low_start,
    TInitial_evap_liquidCell_N=T_low_start,
    TInitial_evap_wallCell_1=T_low_start,
    TInitial_evap_wallCell_N=T_low_start,
    pInitial_cond_liquidCell_1=100000,
    TInitial_cond_liquidCell_1=T_med_start,
    TInitial_cond_liquidCell_N=T_med_start,
    TInitial_cond_wallCell_1=T_med_start,
    TInitial_cond_wallCell_N=T_med_start,
    pInitial_ads_liquidCell_1=100000,
    TInitial_ads_liquidCell_1=(T_med + T_hot)/2,
    TInitial_ads_liquidCell_N=(T_med + T_hot)/2,
    TInitial_ads_wallCell_1=(T_med + T_hot)/2,
    TInitial_ads_wallCell_N=(T_med + T_hot)/2,
    TInitial_ads_WPair=(T_med + T_hot)/2,
    final avoid_events=true) "Model of the two-bed adsorption chiller"
    annotation (Placement(transformation(extent={{-30,-30},{30,30}})));

  //
  // Definition of boundaries
  //
protected
  Components.Boundaries.TILMediaLibrary.LiquidBoundary      condenserInlet(
    final boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.VolumeFlow,
    final boundaryType_S=TransHeat.Internals.Types.BoundaryStream.Temperature,
    m_flow=-0.1,
    final V_flow(displayUnit="l/min") = -V_flow_cond,
    final use_TInput=false,
    final T=T_med)
    "Inlet boundary for condenser"
    annotation (Placement(transformation(extent={{-70,30},{-50,50}})));

  Components.Boundaries.TILMediaLibrary.LiquidBoundary      adsorberOutlet_bed1(
    boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.Pressure,
    boundaryType_S=TransHeat.Internals.Types.BoundaryStream.SpecificEnthalpy,
    p=1000000,
    m_flow=-0.1,
    T=313.15)
    "Outlet boundary for adsorber"
    annotation (Placement(transformation(extent={{-70,0},{-50,20}})));

  Components.Boundaries.TILMediaLibrary.LiquidBoundary      adsorberInlet_bed1(
    final boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.VolumeFlow,
    final boundaryType_S=TransHeat.Internals.Types.BoundaryStream.Temperature,
    m_flow=-0.1,
    final use_VFlowInput=false,
    final V_flow(displayUnit="l/min") = -V_flow_ads,
    final use_TInput=true,
    T=313.15)
    "Inlet boundary for adsorber"
    annotation (Placement(transformation(extent={{-70,-20},{-50,0}})));

  Components.Boundaries.TILMediaLibrary.LiquidBoundary      evaporatorInlet(
    final boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.VolumeFlow,
    final boundaryType_S=TransHeat.Internals.Types.BoundaryStream.Temperature,
    m_flow=-0.1,
    final use_VFlowInput=false,
    final V_flow(displayUnit="l/min") = -V_flow_evp,
    final use_TInput=false,
    final T=T_low,
    redeclare final TILMedia.LiquidTypes.TILMedia_Propylenglykol_40 Medium)
    "Inlet boundary for evaporator"
    annotation (Placement(transformation(extent={{-70,-50},{-50,-30}})));

  Components.Boundaries.TILMediaLibrary.LiquidBoundary      evaporatorOutlet(
    boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.Pressure,
    boundaryType_S=TransHeat.Internals.Types.BoundaryStream.SpecificEnthalpy,
    p=100000,
    m_flow=-0.1,
    T=313.15,
    redeclare final TILMedia.LiquidTypes.TILMedia_Propylenglykol_40 Medium)
    "Outlet boundary for evaporator"
    annotation (Placement(transformation(extent={{50,-50},{70,-30}})));

  Components.Boundaries.TILMediaLibrary.LiquidBoundary      adsorberInlet_bed2(
    final boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.VolumeFlow,
    final boundaryType_S=TransHeat.Internals.Types.BoundaryStream.Temperature,
    m_flow=-0.1,
    final use_VFlowInput=false,
    final V_flow(displayUnit="l/min") = -V_flow_ads,
    final use_TInput=true,
    T=313.15)
    "Inlet boundary for adsorber"
    annotation (Placement(transformation(extent={{70,-20},{50,0}})));

  Components.Boundaries.TILMediaLibrary.LiquidBoundary      adsorberOutlet_bed2(
    final boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.Pressure,
    final boundaryType_S=TransHeat.Internals.Types.BoundaryStream.SpecificEnthalpy,
    final use_pInput=false,
    final p=1000000,
    m_flow=-0.1,
    T=313.15)
    "Outlet boundary for adsorber"
    annotation (Placement(transformation(extent={{70,0},{50,20}})));

  Components.Boundaries.TILMediaLibrary.LiquidBoundary      condenserOutlet(
    boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.Pressure,
    boundaryType_S=TransHeat.Internals.Types.BoundaryStream.SpecificEnthalpy,
    p=100000,
    m_flow=-0.1,
    T=313.15)
    "Outlet boundary for condenser"
    annotation (Placement(transformation(extent={{50,30},{70,50}})));

  Modelica.Blocks.Sources.RealExpression inletTemperature1(final y=T_input_ads1)
    "Status of inlet temperature of adsorber 1"
    annotation (Placement(transformation(extent={{-90,-26},{-70,-6}})));
  Modelica.Blocks.Sources.RealExpression inletTemperature2(final y=T_input_ads2)
    "Status of inlet temperature of adsorber 2"
    annotation (Placement(transformation(extent={{90,-26},{70,-6}})));

equation
  //
  // Connections
  //
  connect(inletTemperature1.y, adsorberInlet_bed1.T_input) annotation (Line(
        points={{-69,-16},{-66,-16},{-66,-17},{-61.2,-17}}, color={0,0,127}));
  connect(inletTemperature2.y, adsorberInlet_bed2.T_input) annotation (Line(
        points={{69,-16},{66,-16},{66,-17},{61.2,-17}}, color={0,0,127}));

  //
  // Annotations
  //
  annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
        Rectangle(
          extent={{-60,60},{60,-60}},
          lineColor={0,0,0},
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid),
        Text(
          extent={{-50,50},{50,-50}},
          lineColor={0,0,0},
          fillColor={255,255,255},
          fillPattern=FillPattern.None,
          textString="Adsorption
Chiller"),
        Line(
          points={{68,0},{108,0}},
          color={244,125,35},
          arrow={Arrow.None,Arrow.Filled},
          thickness=1),
        Line(
          points={{0,110},{0,70}},
          color={238,46,47},
          arrow={Arrow.None,Arrow.Filled},
          thickness=1),
        Line(
          points={{0,-110},{0,-70}},
          color={28,108,200},
          arrow={Arrow.None,Arrow.Filled},
          thickness=1),
        Text(
          extent={{58,30},{118,10}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid,
          textString="T_m"),
        Text(
          extent={{0,-80},{60,-100}},
          lineColor={28,108,200},
          lineThickness=1,
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid,
          textString="T_l"),
        Text(
          extent={{0,100},{60,80}},
          lineColor={238,46,47},
          lineThickness=1,
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid,
          textString="T_h")}), Diagram(coordinateSystem(preserveAspectRatio=false)),
    Documentation(revisions="<html>
<ul>
  <li>
  January 29, 2021, by Mirko Engelpracht:<br/>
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
end PartialAdsorptionChiller;
