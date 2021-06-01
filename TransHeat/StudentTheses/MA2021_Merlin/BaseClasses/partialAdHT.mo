within TransHeat.StudentTheses.MA2021_Merlin.BaseClasses;
partial model PartialAdHT
  "Base model for all adsorption heat transformer models"

  /* Optimal design regarding SHP_max:
  
     Initial parametrization of adsorber heat exchanger corresponds to
     real heat exchanger that could be bought by a manufacturer like Wätas.
      
     Only optimize heat exchanger parameters if adsorber heat exchanger is not
     scaled: i.e., scale_ads = 1. If heat exchanger design is fixed, number of
     fins, thickness of fines and height of fins is chosen optimal according
     to former studies. Then, number of fins will be scaled in such a way that
     fin number stays optimal!
  
     n_fin_opt = l_w_fins / (d_sorbent + t_fin_opt)
  */

  //
  // Definition of parameters
  //
  parameter Real COP_min(unit="J/J") = 0.1
    "Minimum coefficient of performance: Required for MoBa MUSCOD";

  parameter Modelica.SIunits.Temperature T_amb = T_low
    "Ambient temperature required for exergy calculations";

  parameter Modelica.SIunits.Temperature T_low = 298.15
    "Low-temperature level";
  parameter Modelica.SIunits.Temperature T_med = 363.15
    "Medium-temperature level";
  parameter Modelica.SIunits.Temperature T_hot = 383.15
    "Hot-temperature level";

  parameter Modelica.SIunits.VolumeFlowRate V_flow_evap = 11.5/60/1000
    "Volume flow rate of evaporator";
  parameter Modelica.SIunits.VolumeFlowRate V_flow_cond = 6.7/60/1000
    "Volume flow rate of condenser";
  parameter Modelica.SIunits.VolumeFlowRate V_flow_ads = 10/60/1000
    "Volume flow rate of adsorbers during adsorption";
  parameter Modelica.SIunits.VolumeFlowRate V_flow_des = 10/60/1000
    "Volume flow rate of adsorbers during desorption";
  parameter Real V_flow_rel_condRecooler = 0.5
    "Relative volume flow of condenser's recooler (i.e., values between 0 and 1)";

  parameter Real scale_evap = 1
    "Factor to scale evaporator"
    annotation(Evaluate=false);
  parameter Real scale_cond = 1
    "Factor to scale condenser"
    annotation(Evaluate=false);
  parameter Real scale_ads = 1
    "Factor to scale adsorber";
  parameter Real scale_condCooler = 0.025
    "Factor to scale recooler of condenser";

  parameter Real use_LanzerathAdsorber = 0
    "= 1, if adsorber is used from Lanzerath; = 0, use finned-tube adsorber heat exchanger";
  parameter Real n_fin_outer = 350
    "Number of fins";
  parameter Modelica.SIunits.Length t_fin_outer = 0.12/1000
    "Thickness of fins: Production possible down to 0.12 mm";
  parameter Modelica.SIunits.Length h_fin_outer=5/1000
    "Length of fins: Pitch between two core tubes is d_outer + 2 * h_fin_outer";

  parameter Modelica.SIunits.ThermalConductance alphaA_evp = 176
    "Constant value for alphaA at VLE-side in evaporator";
  final parameter Modelica.SIunits.ThermalConductance alphaA_adsorber=
    if use_LanzerathAdsorber > 0.5 then 331*scale_ads else
    geometryModel.alphaA
    "Constant value for alphaA at sorbent-side in adsorbers";
  parameter Modelica.SIunits.ThermalConductance alphaA_cond = 3174
    "Constant value for alphaA at VLE-side in condenser";

  parameter Real D_des = 1.8e-10
    "Diffusion coefficient during desorption";
  parameter Real D_ads = 1.8e-10
    "Diffusion coefficient during adsorption";

  parameter Modelica.SIunits.Efficiency eta_pump = 0.6
    "Efficiency of pumps";
  parameter Modelica.SIunits.Efficiency eta_pump_drive = 0.9
    "Efficiency of pumps";

  parameter Modelica.SIunits.HeatFlowRate Q_flow_min = 500
    "Minimum average useful heat flow rate";

  //
  // Definition of final parameters
  //
  final parameter
    Publications.HPC2021_AdHT_RecoverySchemes.Geometry.PhDThesis_Lanzerath_ads
    adsorberGeometryLanzerath(final length_hx=7.355*scale_ads)
    "Adsorber geometry according to lanzerath";
  final parameter Components.ClosedAdsorbers.Geometry.ClosedAdsorber
    adsorberGeometryFinnedTube(
       final d_inner_hx=geometryModel.d_inner,
       final d_outer_hx=geometryModel.d_inner + 2*geometryModel.t_wall,
       final length_hx=geometryModel.l_hx,
       final length_heatTransfer_hx=geometryModel.n_tube*geometryModel.l_tube_wFins,
       final wallVolume_hx=geometryModel.m_hx/geometryModel.rho_hx)
    "Adsorber geometry according to model for finned-tube heat exchanger";

  final parameter Modelica.SIunits.Mass m_sorbent=
    if use_LanzerathAdsorber > 0.5 then 2.236*scale_ads else geometryModel.m_sor
    "Mass of dry sorbent per adsorber";

  //
  // Definition of models
  //
  Publications.HPC2021_AdHT_RecoverySchemes.Geometry.CalcGeometry_FinnedTubedHeatExchanger
    geometryModel(
    d_inner(displayUnit="mm") = 0.00888,
    t_wall(displayUnit="mm") = 0.00032,
    final l_tube=0.5*scale_ads,
    final l_tube_wFins=0.475*scale_ads,
    final n_fin_outer=n_fin_outer*scale_ads,
    final t_fin_outer=t_fin_outer,
    final h_fin_outer=h_fin_outer,
    rho_bulk=761,
    d_sorbent(displayUnit="mm") = 0.0009,
    alpha=0.482*331)
    "Model to calculate geometric and kinetic properties of the adsorber heat 
     exchanger: Made from aluminium, data according to Wätas GmbH (W 3522)"
    annotation (Placement(transformation(extent={{62,-98},{98,-62}})));

  //
  // Definition of boundaries
  //
protected
  replaceable Components.Boundaries.BaseClasses.PartialMediaLibraryBoundary
    evaporatorInlet(
    final no_components=1,
    final boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.Pressure,
    final boundaryType_S=TransHeat.Internals.Types.BoundaryStream.Temperature,
    final use_pInput=false,
    final p=100000,
    final use_TInput=false,
    final T=T_med) "Boundary for evaporator inlet"
    annotation (Placement(transformation(extent={{-90,-50},{-70,-30}})));

  replaceable Components.Boundaries.BaseClasses.PartialMediaLibraryBoundary
    evaporatorOutlet(
    final no_components=1,
    final boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.Pressure,
    final boundaryType_S=TransHeat.Internals.Types.BoundaryStream.SpecificEnthalpy,
    final use_pInput=false,
    final p=100000) "Boundary for evaporaotr outlet"
    annotation (Placement(transformation(extent={{90,-50},{70,-30}})));

  replaceable Components.Boundaries.BaseClasses.PartialMediaLibraryBoundary
    condenserInlet(
    final no_components=1,
    final boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.Pressure,
    final boundaryType_S=TransHeat.Internals.Types.BoundaryStream.SpecificEnthalpy,
    final use_pInput=false,
    final p=100000,
    final use_hInput=true) "Boundary for condenser inlet"
    annotation (Placement(transformation(extent={{-90,30},{-70,50}})));

  replaceable Components.Boundaries.BaseClasses.PartialMediaLibraryBoundary condenserOutlet(
    final no_components=1,
    final boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.Pressure,
    final boundaryType_S=TransHeat.Internals.Types.BoundaryStream.SpecificEnthalpy,
    final use_pInput=false,
    final p=100000)
    "Boundary for condenser outlet"
    annotation (Placement(transformation(extent={{90,30},{70,50}})));

  replaceable Components.Boundaries.BaseClasses.PartialMediaLibraryBoundary recoolerInlet(
    final no_components=1,
    final boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.Pressure,
    final boundaryType_S=TransHeat.Internals.Types.BoundaryStream.SpecificEnthalpy,
    final use_pInput=false,
    final p=100000,
    final use_hInput=true)
    "Boundary for recooler inlet"
    annotation (Placement(transformation(extent={{90,60},{70,80}})));

  replaceable Components.Boundaries.BaseClasses.PartialMediaLibraryBoundary recoolerOutlet(
    final no_components=1,
    final boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.Pressure,
    final boundaryType_S=TransHeat.Internals.Types.BoundaryStream.SpecificEnthalpy,
    final use_pInput=false,
    final p=100000) "Boundary for recooler outlet"
    annotation (Placement(transformation(extent={{-70,60},{-90,80}})));

  replaceable Components.Boundaries.BaseClasses.PartialMediaLibraryBoundary adsorberBedOneInlet(
    final no_components=1,
    boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.Pressure,
    boundaryType_S=TransHeat.Internals.Types.BoundaryStream.Temperature,
    final use_pInput=false,
    final p=1000000,
    use_TInput=true) "Boundary for inlet of adsorber bed"
    annotation (Placement(transformation(extent={{-90,-24},{-70,-4}})));

  replaceable Components.Boundaries.BaseClasses.PartialMediaLibraryBoundary adsorberBedOneOutlet(
    final no_components=1,
    final boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.Pressure,
    final boundaryType_S=TransHeat.Internals.Types.BoundaryStream.SpecificEnthalpy,
    final use_pInput=false,
    final p=1000000) "Boundary for inlet of adsorber bed"
    annotation (Placement(transformation(extent={{-90,4},{-70,24}})));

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
Heat
Transformer"),
        Line(
          points={{-110,0},{-70,0}},
          color={244,125,35},
          arrow={Arrow.None,Arrow.Filled},
          thickness=1),
        Line(
          points={{0,70},{0,110}},
          color={238,46,47},
          arrow={Arrow.None,Arrow.Filled},
          thickness=1),
        Line(
          points={{0,-70},{0,-110}},
          color={28,108,200},
          arrow={Arrow.None,Arrow.Filled},
          thickness=1),
        Text(
          extent={{-120,30},{-60,10}},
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
end PartialAdHT;
