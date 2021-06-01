within TransHeat.Publications.BinaryAdsorptionChiller;
package Paper2021_AC_BinaryMixture
  "Package containing two-bed adsorption chiller models for binary mixtures"
extends Internals.ClassTypes.ApplicationPackage;

  package BasesClasses "Package containing base model for single- and binary-component adsorption chillers"
  extends Internals.ClassTypes.PartialPackage;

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

      parameter Modelica.SIunits.Temperature T_low_start=283.15
        "Start value for low-temperature level";
      parameter Modelica.SIunits.Temperature T_med_start=293.15
        "Start value for low-temperature level";

      //
      // Definition of models
      //
      replaceable Applications.BasesClasses.PartialTwoBedSystem
        adsorptionChiller(
        final no_evap_cells_liquid=10,
        final no_evap_cells_wall=10,
        final no_cond_cells_liquid=10,
        final no_cond_cells_wall=10,
        final no_ads_cells_liquid=20,
        final no_ads_cells_wall=20,
        final no_ads_cells_sorbent=1,
        redeclare final TransHeat.Publications.Geometry.PhDThesis_Bau_evp
          evaporatorGeometry,
        redeclare final TransHeat.Publications.Geometry.PhDThesis_Bau_cond
          condenserGeometry,
        redeclare final TransHeat.Publications.Geometry.PhDThesis_Bau_ads
          adsorberGeometry,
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
            Components.HeatTransfers.TransportPhenomena.Internal.Wall.ConstantR
            (constantR=1e12),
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
            Components.HeatTransfers.TransportPhenomena.Internal.Wall.ConstantR
            (constantR=1e12),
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
            Components.HeatTransfers.TransportPhenomena.Internal.Wall.ConstantR
            (constantR=1e12),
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
        pInitial_ads_liquidCell_N=100000,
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
Chiller"),  Line(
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
</html>",     info="<html>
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

    partial model PartialAdsorptionChiller_N1
      "Base model for all two-bed adsorption chillers based on pure component adsorption"
      extends PartialAdsorptionChiller(redeclare
          Applications.AdsorptionChiller.TILMediaLibrary.TwoBedAdsorptionChiller
          adsorptionChiller(
          final no_components_VLE=1,
          final no_components_liquid_evap=1,
          final no_components_liquid_cond=1,
          final no_components_liquid_ads=1,
          redeclare final model MassTransfer_evaporator =
              Components.MassTransfers.TransportPhenomena.LoadingDriven.Glueckauf
              (
              m_sorbent=m_sorbent,
              r_sorbent=0.00045,
              D=D_ads_comp1),
          redeclare final model MassTransfer_condenser =
              Components.MassTransfers.TransportPhenomena.LoadingDriven.Glueckauf
              (
              m_sorbent=m_sorbent,
              r_sorbent=0.00045,
              D=D_des_comp1),
          TInitial_evap_VLE=T_low_start,
          TInitial_cond_VLE=T_med_start,
          redeclare final TILMedia.LiquidTypes.TILMedia_Propylenglykol_40
            Medium_evap_Liquid,
          redeclare final TILMedia.LiquidTypes.TILMedia_Water Medium_cond_Liquid,
          redeclare final TILMedia.LiquidTypes.TILMedia_Water Medium_ads_Liquid,
          redeclare final model Solid_evap =
              TILMedia.SolidTypes.TILMedia_Copper,
          redeclare final model Solid_cond =
              TILMedia.SolidTypes.TILMedia_Copper,
          redeclare final model Solid_ads =
              TILMedia.SolidTypes.TILMedia_Aluminum));

      //
      // Definition of variables
      //
      Real aux = adsorptionChiller.summary.evaporator.DH_liquid * T_hot * COP_min
        "Auxillary variable to see COP_min in MoBA MUSCOD";

      Real Q_E_SCP_sor(unit="J/kg", start=0, fixed=true)
        "Integrated heat flow of evaporator for SCP_sor";
      Real Q_E_SCP_sor_ads(unit="J/kg", start=0, fixed=true)
        "Integrated heat flow of evaporator for SCP_sor_ads";
      Real Q_E_SCP_sor_ads_evp_cond(unit="J/kg", start=0, fixed=true)
        "Integrated heat flow of evaporator for SCP_sor_ads_evp_cond";

    equation
      //
      // Calculation of energies
      //
      der(Q_E_SCP_sor) = adsorptionChiller.summary.evaporator.DH_liquid/
        (2*m_sorbent);
      der(Q_E_SCP_sor_ads) = adsorptionChiller.summary.evaporator.DH_liquid/
        (2*m_sorbent +
        adsorptionChiller.summary.mass_hx_ads);
      der(Q_E_SCP_sor_ads_evp_cond) = adsorptionChiller.summary.evaporator.DH_liquid/
        (2*m_sorbent +
        adsorptionChiller.summary.mass_hx_ads +
        adsorptionChiller.summary.mass_hx_evap +
        adsorptionChiller.summary.mass_hx_cond);

      //
      // Connections
      //
      connect(evaporatorInlet.port, adsorptionChiller.evaporator_in) annotation (
          Line(
          points={{-60,-40},{-40,-40},{-40,-21},{-30,-21}},
          color={28,108,200},
          thickness=1));
      connect(adsorptionChiller.evaporator_out, evaporatorOutlet.port) annotation (
          Line(
          points={{30,-21},{40,-21},{40,-40},{60,-40}},
          color={28,108,200},
          thickness=1));
      connect(condenserInlet.port, adsorptionChiller.condenser_in) annotation (Line(
          points={{-60,40},{-40,40},{-40,21},{-30,21}},
          color={28,108,200},
          thickness=1));
      connect(adsorptionChiller.condenser_out, condenserOutlet.port) annotation (
          Line(
          points={{30,21},{34,21},{34,22},{40,22},{40,40},{60,40}},
          color={28,108,200},
          thickness=1));
      connect(adsorberInlet_bed1.port, adsorptionChiller.adsorberBedOne_in)
        annotation (Line(
          points={{-60,-10},{-40,-10},{-40,-3.6},{-30,-3.6}},
          color={28,108,200},
          thickness=1));
      connect(adsorptionChiller.adsorberBedOne_out, adsorberOutlet_bed1.port)
        annotation (Line(
          points={{-30,4.2},{-40,4.2},{-40,10},{-60,10}},
          color={28,108,200},
          thickness=1));
      connect(adsorberInlet_bed2.port, adsorptionChiller.adsorberBedTwo_in)
        annotation (Line(
          points={{60,-10},{40,-10},{40,-3},{30,-3}},
          color={28,108,200},
          thickness=1));
      connect(adsorptionChiller.adsorberBedTwo_out, adsorberOutlet_bed2.port)
        annotation (Line(
          points={{30,4.8},{34,4.8},{34,4},{40,4},{40,10},{60,10}},
          color={28,108,200},
          thickness=1));

      //
      // Annotations
      //
      annotation (Documentation(revisions="<html>
<ul>
  <li>
  January 29, 2021, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>",     info="<html>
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
    end PartialAdsorptionChiller_N1;

    partial model PartialAdsorptionChiller_N2
      "Base model for all two-bed adsorption chillers based on binary-component adsorption"
      extends PartialAdsorptionChiller(redeclare
          Applications.AdsorptionChiller.TILMediaLibrary.TwoBedAdsorptionChiller_N2
          adsorptionChiller(
          final no_components_VLE=2,
          final no_components_liquid_evap=1,
          final no_components_liquid_cond=1,
          final no_components_liquid_ads=1,
          redeclare final model WorkingPair =
              TransHeat.Media.WorkingPair.MultiComponent.TIL_VLE.H2O_EtOH_Silicagel_LambertEtAl_MultiSips
              (
              type_isotherm=TransHeat.Internals.Types.Isotherm.Inverse,
              calculate_caloric_properties=true,
              type_SpecEnthalpySorptive=TransHeat.Internals.Types.SpecificEnthalpySorptive.Media_VLE,
              type_SpecHeatCapacityAdsorpt=TransHeat.Internals.Types.SpecificHeatCapacityAdsorpt.SatLiq,
              use_SpecVolumeAdsorpt=true,
              use_singleAdsorptionEnthalpy=false,
              use_du_avgi_dxj=true,
              use_du_avgi_dxj_diag=false,
              no_integral=25,
              dx_adsorpt=1e-6),
          final is_individualFlapValve=false,
          redeclare final model MassTransfer_evaporator_comp1 =
              Components.MassTransfers.TransportPhenomena.LoadingDriven.Glueckauf
              (
              m_sorbent=m_sorbent,
              r_sorbent=0.00045,
              D=D_ads_comp1),
          redeclare final model MassTransfer_evaporator_comp2 =
              Components.MassTransfers.TransportPhenomena.LoadingDriven.Glueckauf
              (
              m_sorbent=m_sorbent,
              r_sorbent=0.00045,
              D=D_ads_comp2),
          redeclare final model MassTransfer_condenser_comp1 =
              Components.MassTransfers.TransportPhenomena.LoadingDriven.Glueckauf
              (
              m_sorbent=m_sorbent,
              r_sorbent=0.00045,
              D=D_des_comp1),
          redeclare final model MassTransfer_condenser_comp2 =
              Components.MassTransfers.TransportPhenomena.LoadingDriven.Glueckauf
              (
              m_sorbent=m_sorbent,
              r_sorbent=0.00045,
              D=D_des_comp2),
          final M_VLE={0.01801528,0.04607},
          redeclare final model ActivityModel =
              TransHeat.Media.VLE.GibbsExcess.ActivityCoefficient.Wilson.ParametrizedModels.AspenApproach_WaterEthanol,
          TInitial_evap_VLE=T_low_start,
          TInitial_cond_VLE=T_med_start,
          redeclare final TILMedia.VLEFluidTypes.TILMedia_Water Medium_VLE_comp1,
          redeclare final TILMedia.VLEFluidTypes.TILMedia_Ethanol Medium_VLE_comp2,
          redeclare final TILMedia.LiquidTypes.TILMedia_Propylenglykol_40
            Medium_evap_Liquid,
          redeclare final TILMedia.LiquidTypes.TILMedia_Water Medium_cond_Liquid,
          redeclare final TILMedia.LiquidTypes.TILMedia_Water Medium_ads_Liquid,
          redeclare final model Solid_evap =
              TILMedia.SolidTypes.TILMedia_Copper,
          redeclare final model Solid_cond =
              TILMedia.SolidTypes.TILMedia_Copper,
          redeclare final model Solid_ads =
              TILMedia.SolidTypes.TILMedia_Aluminum));

      //
      // Definition of variables
      //
      Real aux = adsorptionChiller.summary.evaporator.DH_liquid * T_hot * COP_min
        "Auxillary variable to see COP_min in MoBA MUSCOD";

      Real Q_E_SCP_sor(unit="J/kg", start=0, fixed=true)
        "Integrated heat flow of evaporator for SCP_sor";
      Real Q_E_SCP_sor_ads(unit="J/kg", start=0, fixed=true)
        "Integrated heat flow of evaporator for SCP_sor_ads";
      Real Q_E_SCP_sor_ads_evp_cond(unit="J/kg", start=0, fixed=true)
        "Integrated heat flow of evaporator for SCP_sor_ads_evp_cond";

    equation
      //
      // Calculation of energies
      //
      der(Q_E_SCP_sor) = adsorptionChiller.summary.evaporator.DH_liquid/
        (2*m_sorbent);
      der(Q_E_SCP_sor_ads) = adsorptionChiller.summary.evaporator.DH_liquid/
        (2*m_sorbent +
        adsorptionChiller.summary.mass_hx_ads);
      der(Q_E_SCP_sor_ads_evp_cond) = adsorptionChiller.summary.evaporator.DH_liquid/
        (2*m_sorbent +
        adsorptionChiller.summary.mass_hx_ads +
        adsorptionChiller.summary.mass_hx_evap +
        adsorptionChiller.summary.mass_hx_cond);

      //
      // Connections
      //
      connect(evaporatorInlet.port, adsorptionChiller.evaporator_in) annotation (
          Line(
          points={{-60,-40},{-40,-40},{-40,-21},{-30,-21}},
          color={28,108,200},
          thickness=1));
      connect(adsorptionChiller.evaporator_out, evaporatorOutlet.port) annotation (
          Line(
          points={{30,-21},{40,-21},{40,-40},{60,-40}},
          color={28,108,200},
          thickness=1));
      connect(condenserInlet.port, adsorptionChiller.condenser_in) annotation (Line(
          points={{-60,40},{-40,40},{-40,21},{-30,21}},
          color={28,108,200},
          thickness=1));
      connect(adsorptionChiller.condenser_out, condenserOutlet.port) annotation (
          Line(
          points={{30,21},{34,21},{34,22},{40,22},{40,40},{60,40}},
          color={28,108,200},
          thickness=1));
      connect(adsorberInlet_bed1.port, adsorptionChiller.adsorberBedOne_in)
        annotation (Line(
          points={{-60,-10},{-40,-10},{-40,-3.6},{-30,-3.6}},
          color={28,108,200},
          thickness=1));
      connect(adsorptionChiller.adsorberBedOne_out, adsorberOutlet_bed1.port)
        annotation (Line(
          points={{-30,4.2},{-40,4.2},{-40,10},{-60,10}},
          color={28,108,200},
          thickness=1));
      connect(adsorberInlet_bed2.port, adsorptionChiller.adsorberBedTwo_in)
        annotation (Line(
          points={{60,-10},{40,-10},{40,-3},{30,-3}},
          color={28,108,200},
          thickness=1));
      connect(adsorptionChiller.adsorberBedTwo_out, adsorberOutlet_bed2.port)
        annotation (Line(
          points={{30,4.8},{34,4.8},{34,4},{40,4},{40,10},{60,10}},
          color={28,108,200},
          thickness=1));

      //
      // Annotations
      //
      annotation (Documentation(revisions="<html>
<ul>
  <li>
  January 29, 2021, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>",     info="<html>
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
    end PartialAdsorptionChiller_N2;

    partial model PartialModelicaTester
      "Base model for all Modelica testers"
      extends Modelica.Icons.Example;

      //
      // Definition of parameters
      //
      parameter Integer cyclicSteadyState= 50
        "Cycle at which cyclic-steady-state condition is assmued";

      //
      // Definition of models
      //
      replaceable PartialAdsorptionChiller twoBedAdsorptionChiller(
        final T_input_ads1=cycleController.T_input_ads1,
        final T_input_ads2=cycleController.T_input_ads2,
        final T_low=cycleController.T_low,
        final T_med=cycleController.T_med,
        final T_hot=cycleController.T_hot)
        "Model of the two-bed Adsorption chiller"
        annotation (Placement(transformation(extent={{20,-30},{80,30}})));
      Components.Controller.PhaseTimeController.AdsorptionChiller.TwoBedAdsorptionChiller_CycleCount
        cycleController(
        T_low=283.15,
        T_med=293.15,
        T_hot=358.15,
        t_firstHalfe=250,
        final t_secondHalfe=cycleController.t_firstHalfe)
        "Model of the phase time controller"
        annotation (Placement(transformation(extent={{-80,-30},{-20,30}})));

      //
      // Annotations
      //
      annotation (Documentation(revisions="<html>
<ul>
  <li>
  January 29, 2021, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>",     info="<html>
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
    end PartialModelicaTester;
  annotation (Documentation(revisions="<html>
<ul>
  <li>
  January 29, 2021, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>",   info="<html>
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
  end BasesClasses;

  package MUSCOD "Package containing AdHT models required by MUSCOD"
  extends Internals.ClassTypes.ComponentPackage;

    model TwoBedAdsorptionChiller_SG_H2O
      "Two-bed adsorption chiller with silicagel / water workingpair"
      extends BasesClasses.PartialAdsorptionChiller_N1(adsorptionChiller(redeclare
            model WorkingPair =
              Media.WorkingPair.SingleComponent.TIL_VLE.H2O_Silicagel_LambertEtAl,
            redeclare TILMedia.VLEFluidTypes.TILMedia_Water Medium_VLE));

      //
      // Annotations
      //
      annotation (Documentation(revisions="<html>
<ul>
  <li>
  January 29, 2021, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>",     info="<html>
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
    end TwoBedAdsorptionChiller_SG_H2O;

    model TwoBedAdsorptionChiller_SG_EtOH
      "Two-bed adsorption chiller with silicagel / ethanol workingpair"
      extends BasesClasses.PartialAdsorptionChiller_N1(adsorptionChiller(redeclare
            model WorkingPair =
              Media.WorkingPair.SingleComponent.TIL_VLE.EtOH_Silicagel_LambertEtAl,
            redeclare TILMedia.VLEFluidTypes.TILMedia_Ethanol Medium_VLE));

      //
      // Annotations
      //
      annotation (Documentation(revisions="<html>
<ul>
  <li>
  January 29, 2021, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>",     info="<html>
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
    end TwoBedAdsorptionChiller_SG_EtOH;

    model TwoBedAdsorptionChiller_SG_H2O_5EtOH
      "Two-bed adsorption chiller with silicagel / water+ethanol workingpair / 5-mol% ethanol"
      extends BasesClasses.PartialAdsorptionChiller_N2(adsorptionChiller(
          u_mInitial_evap_VLE=1500,
          u_mInitial_cond_VLE=2750,
          pInitial_evap_VLE = 3000,
          TInitial_evap_VLE = 283.15,
          pInitial_cond_VLE = 10000,
          TInitial_cond_VLE = 303.15,
          final z_iInitial_evap_VLE={0.9331},
          final z_iInitial_cond_VLE={0.9331},
          final xInitial_Wpair_ads1={0.15,0.0055},
          final xInitial_Wpair_ads2={0.15,0.0055}));

      annotation (Documentation(revisions="<html>
<ul>
  <li>
  January 29, 2021, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>",     info="<html>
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
    end TwoBedAdsorptionChiller_SG_H2O_5EtOH;

    model TwoBedAdsorptionChiller_SG_H2O_10EtOH
      "Two-bed adsorption chiller with silicagel / water+ethanol workingpair / 10-mol% ethanol"
      extends BasesClasses.PartialAdsorptionChiller_N2(adsorptionChiller(
          u_mInitial_evap_VLE=2000,
          u_mInitial_cond_VLE=4000,
          pInitial_evap_VLE = 3000,
          TInitial_evap_VLE = 283.15,
          pInitial_cond_VLE = 10000,
          TInitial_cond_VLE = 303.15,
          final z_iInitial_evap_VLE={0.859473},
          final z_iInitial_cond_VLE={0.859473},
          final xInitial_Wpair_ads1={0.15,0.0055},
          final xInitial_Wpair_ads2={0.15,0.0055}));

      //
      // Annotations
      //
      annotation (Documentation(revisions="<html>
<ul>
  <li>
  January 29, 2021, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>",     info="<html>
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
    end TwoBedAdsorptionChiller_SG_H2O_10EtOH;

    model TwoBedAdsorptionChiller_SG_H2O_15EtOH
      "Two-bed adsorption chiller with silicagel / water+ethanol workingpair / 15-mol% ethanol"
      extends BasesClasses.PartialAdsorptionChiller_N2(adsorptionChiller(
          u_mInitial_evap_VLE=3000,
          u_mInitial_cond_VLE=4500,
          pInitial_evap_VLE = 3000,
          TInitial_evap_VLE = 283.15,
          pInitial_cond_VLE = 10000,
          TInitial_cond_VLE = 303.15,
          final z_iInitial_evap_VLE={0.78585},
          final z_iInitial_cond_VLE={0.78585},
          final K_evap_start={0.5,2},
          final q_evap_start=2.9e-5,
          final xInitial_Wpair_ads1={0.15,0.0055},
          final xInitial_Wpair_ads2={0.15,0.0055}));

      annotation (Documentation(revisions="<html>
<ul>
  <li>
  January 29, 2021, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>",     info="<html>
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
    end TwoBedAdsorptionChiller_SG_H2O_15EtOH;

    model TwoBedAdsorptionChiller_SG_H2O_20EtOH
      "Two-bed adsorption chiller with silicagel / water+ethanol workingpair / 20-mol% ethanol"
      extends BasesClasses.PartialAdsorptionChiller_N2(adsorptionChiller(
          u_mInitial_evap_VLE=3250,
          u_mInitial_cond_VLE=4750,
          pInitial_evap_VLE = 3000,
          TInitial_evap_VLE = 283.15,
          pInitial_cond_VLE = 10000,
          TInitial_cond_VLE = 303.15,
          final z_iInitial_evap_VLE={0.71225},
          final z_iInitial_cond_VLE={0.71225},
          final K_evap_start={0.5,2},
          final q_evap_start=2.9e-5,
          final xInitial_Wpair_ads1={0.15,0.0055},
          final xInitial_Wpair_ads2={0.15,0.0055}));

      annotation (Documentation(revisions="<html>
<ul>
  <li>
  January 29, 2021, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>",     info="<html>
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
    end TwoBedAdsorptionChiller_SG_H2O_20EtOH;

    model TwoBedAdsorptionChiller_SG_H2O_25EtOH
      "Two-bed adsorption chiller with silicagel / water+ethanol workingpair / 25-mol% ethanol"
      extends BasesClasses.PartialAdsorptionChiller_N2(adsorptionChiller(
          u_mInitial_evap_VLE=3500,
          u_mInitial_cond_VLE=5000,
          pInitial_evap_VLE = 3000,
          TInitial_evap_VLE = 283.15,
          pInitial_cond_VLE = 8000,
          TInitial_cond_VLE = 303.15,
          final z_iInitial_evap_VLE={0.717899},
          final z_iInitial_cond_VLE={0.71799},
          final K_evap_start={0.5,2},
          final q_evap_start=2.9e-5,
          final xInitial_Wpair_ads1={0.1,0.05},
          final xInitial_Wpair_ads2={0.1,0.05}));

      //
      // Annotations
      //
      annotation (Documentation(revisions="<html>
<ul>
  <li>
  January 29, 2021, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>",     info="<html>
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
    end TwoBedAdsorptionChiller_SG_H2O_25EtOH;

    model TwoBedAdsorptionChiller_SG_H2O_40EtOH
      "Two-bed adsorption chiller with silicagel / water+ethanol workingpair / 40-mol% ethanol"
      extends BasesClasses.PartialAdsorptionChiller_N2(adsorptionChiller(
          u_mInitial_evap_VLE=5000,
          u_mInitial_cond_VLE=6500,
          pInitial_evap_VLE = 3000,
          TInitial_evap_VLE = 283.15,
          pInitial_cond_VLE = 8000,
          TInitial_cond_VLE = 303.15,
          final z_iInitial_evap_VLE={0.57435},
          final z_iInitial_cond_VLE={0.57435},
          final K_evap_start={0.5,2},
          final q_evap_start=2.9e-5,
          final xInitial_Wpair_ads1={0.05,0.05},
          final xInitial_Wpair_ads2={0.05,0.05}));

      //
      // Annotations
      //
      annotation (Documentation(revisions="<html>
<ul>
  <li>
  January 29, 2021, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>",     info="<html>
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
    end TwoBedAdsorptionChiller_SG_H2O_40EtOH;

    model TwoBedAdsorptionChiller_SG_H2O_55EtOH
      "Two-bed adsorption chiller with silicagel / water+ethanol workingpair / 55-mol% ethanol"
      extends BasesClasses.PartialAdsorptionChiller_N2(adsorptionChiller(
          u_mInitial_evap_VLE=6500,
          u_mInitial_cond_VLE=7750,
          pInitial_evap_VLE = 3000,
          TInitial_evap_VLE = 283.15,
          pInitial_cond_VLE = 6000,
          TInitial_cond_VLE=283.15,
          final z_iInitial_evap_VLE={0.39197},
          final z_iInitial_cond_VLE={0.39197},
          final K_evap_start={0.5,2},
          final q_evap_start=2.9e-5,
          final K_cond_start={0.5,2},
          final q_cond_start=2.9e-5,
          final xInitial_Wpair_ads1={0.05,0.05},
          final xInitial_Wpair_ads2={0.05,0.05}));

      //
      // Annotations
      //
      annotation (Documentation(revisions="<html>
<ul>
  <li>
  January 29, 2021, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>",     info="<html>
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
    end TwoBedAdsorptionChiller_SG_H2O_55EtOH;

    model TwoBedAdsorptionChiller_SG_H2O_70EtOH
      "Two-bed adsorption chiller with silicagel / water+ethanol workingpair / 70-mol% ethanol"
      extends BasesClasses.PartialAdsorptionChiller_N2(adsorptionChiller(
          u_mInitial_evap_VLE=8000,
          u_mInitial_cond_VLE=9250,
          pInitial_evap_VLE = 3000,
          TInitial_evap_VLE = 283.15,
          pInitial_cond_VLE = 6000,
          TInitial_cond_VLE=283.15,
          final z_iInitial_evap_VLE={0.2278},
          final z_iInitial_cond_VLE={0.2279},
          final K_evap_start={0.5,2},
          final q_evap_start=2.9e-5,
          final K_cond_start={0.5,2},
          final q_cond_start=2.9e-5,
          final xInitial_Wpair_ads1={0.05,0.1},
          final xInitial_Wpair_ads2={0.05,0.1}));

      //
      // Annotations
      //
      annotation (Documentation(revisions="<html>
<ul>
  <li>
  January 29, 2021, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>",     info="<html>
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
    end TwoBedAdsorptionChiller_SG_H2O_70EtOH;

    model TwoBedAdsorptionChiller_SG_H2O_85EtOH
      "Two-bed adsorption chiller with silicagel / water+ethanol workingpair / 85-mol% ethanol"
      extends BasesClasses.PartialAdsorptionChiller_N2(adsorptionChiller(
          u_mInitial_evap_VLE=10000,
          u_mInitial_cond_VLE=11000,
          pInitial_evap_VLE = 3000,
          TInitial_evap_VLE = 283.15,
          pInitial_cond_VLE = 6000,
          TInitial_cond_VLE=283.15,
          final z_iInitial_evap_VLE={0.05},
          final z_iInitial_cond_VLE={0.05},
          final K_evap_start={0.5,2},
          final q_evap_start=2.9e-5,
          final K_cond_start={0.5,2},
          final q_cond_start=2.9e-4,
          final xInitial_Wpair_ads1={0.04655,0.125},
          final xInitial_Wpair_ads2={0.04655,0.125}));

      //
      // Annotations
      //
      annotation (Documentation(revisions="<html>
<ul>
  <li>
  January 29, 2021, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>",     info="<html>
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
    end TwoBedAdsorptionChiller_SG_H2O_85EtOH;
  annotation (Documentation(revisions="<html>
<ul>
  <li>
  January 29, 2021, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>",   info="<html>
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
  end MUSCOD;

  package Tester "Package containing test models"
    extends Internals.ClassTypes.ApplicationPackage;

    model TwoBedAdsorptionChiller_SG_H2O
      "Test model for two-bed adsorption chiller with silicagel / water as working pair"
      extends BasesClasses.PartialModelicaTester(redeclare
          MUSCOD.TwoBedAdsorptionChiller_SG_H2O twoBedAdsorptionChiller);

      //
      // For dymola optimization
      //
      Integer integrate(start=0)
        " = 1, if ready for integration";

      Modelica.SIunits.Energy Q_E(start=0, fixed=true)
        "Integrated heat flow of evaporator";
      Modelica.SIunits.Energy Q_A_input(start=0, fixed=true)
        "Provided energy to adsorber for isosteric heating and desorption";

      Real COP(unit="J/J") = Q_E /
        (Q_A_input+Modelica.Constants.small)
        "Coefficient of performance";

      Real SCP_sor(unit="W/kg") = Q_E /
        ((2*cycleController.t_firstHalfe) * (2 * twoBedAdsorptionChiller.m_sorbent))
        "Specific cooling power";
      Real SCP_sor_ads(unit="W/kg") = Q_E /
        ((2*cycleController.t_firstHalfe) * (2 * twoBedAdsorptionChiller.m_sorbent +
        twoBedAdsorptionChiller.adsorptionChiller.summary.mass_hx_ads))
        "Specific cooling power";
      Real SCP_sor_ads_evp_cond(unit="W/kg") = Q_E /
        ((2*cycleController.t_firstHalfe) * (2 * twoBedAdsorptionChiller.m_sorbent +
        twoBedAdsorptionChiller.adsorptionChiller.summary.mass_hx_ads +
        twoBedAdsorptionChiller.adsorptionChiller.summary.mass_hx_evap +
        twoBedAdsorptionChiller.adsorptionChiller.summary.mass_hx_cond))
        "Specific cooling power";

    algorithm
      when (cycleController.cycle==cyclicSteadyState) then
        integrate :=1;
      end when;
      when not (cycleController.cycle==cyclicSteadyState) then
        integrate :=0;
      end when;
    equation
      if (integrate==1) then
        der(Q_E) =
          twoBedAdsorptionChiller.adsorptionChiller.summary.evaporator.DH_liquid;
        der(Q_A_input) =
          twoBedAdsorptionChiller.adsorptionChiller.summary.Q_flow_ads1_input +
          twoBedAdsorptionChiller.adsorptionChiller.summary.Q_flow_ads2_input;
      else
        der(Q_E) = 0;
        der(Q_A_input) = 0;
      end if;

      //
      // Annotations
      //
      annotation (experiment(
          StopTime=25000,
          Interval=1,
          Tolerance=0.001,
          __Dymola_Algorithm="Dassl"), Documentation(revisions="<html>
<ul>
  <li>
  January 29, 2021, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>",     info="<html>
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
    end TwoBedAdsorptionChiller_SG_H2O;

    model TwoBedAdsorptionChiller_SG_EtOH
      "Test model for two-bed adsorption chiller with silicagel / ethanol as working pair"
      extends BasesClasses.PartialModelicaTester(redeclare
          MUSCOD.TwoBedAdsorptionChiller_SG_EtOH twoBedAdsorptionChiller);

      //
      // For dymola optimization
      //
      Integer integrate(start=0)
        " = 1, if ready for integration";

      Modelica.SIunits.Energy Q_E(start=0, fixed=true)
        "Integrated heat flow of evaporator";
      Modelica.SIunits.Energy Q_A_input(start=0, fixed=true)
        "Provided energy to adsorber for isosteric heating and desorption";

      Real COP(unit="J/J") = Q_E /
        (Q_A_input+Modelica.Constants.small)
        "Coefficient of performance";

      Real SCP_sor(unit="W/kg") = Q_E /
        ((2*cycleController.t_firstHalfe) * (2 * twoBedAdsorptionChiller.m_sorbent))
        "Specific cooling power";
      Real SCP_sor_ads(unit="W/kg") = Q_E /
        ((2*cycleController.t_firstHalfe) * (2 * twoBedAdsorptionChiller.m_sorbent +
        twoBedAdsorptionChiller.adsorptionChiller.summary.mass_hx_ads))
        "Specific cooling power";
      Real SCP_sor_ads_evp_cond(unit="W/kg") = Q_E /
        ((2*cycleController.t_firstHalfe) * (2 * twoBedAdsorptionChiller.m_sorbent +
        twoBedAdsorptionChiller.adsorptionChiller.summary.mass_hx_ads +
        twoBedAdsorptionChiller.adsorptionChiller.summary.mass_hx_evap +
        twoBedAdsorptionChiller.adsorptionChiller.summary.mass_hx_cond))
        "Specific cooling power";

    algorithm
      when (cycleController.cycle==cyclicSteadyState) then
        integrate :=1;
      end when;
      when not (cycleController.cycle==cyclicSteadyState) then
        integrate :=0;
      end when;
    equation
      if (integrate==1) then
        der(Q_E) =
          twoBedAdsorptionChiller.adsorptionChiller.summary.evaporator.DH_liquid;
        der(Q_A_input) =
          twoBedAdsorptionChiller.adsorptionChiller.summary.Q_flow_ads1_input +
          twoBedAdsorptionChiller.adsorptionChiller.summary.Q_flow_ads2_input;
      else
        der(Q_E) = 0;
        der(Q_A_input) = 0;
      end if;

      //
      // Annotations
      //
      annotation (experiment(
          StopTime=25000,
          Tolerance=0.001,
          __Dymola_Algorithm="Dassl"), Documentation(revisions="<html>
<ul>
  <li>
  January 29, 2021, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>",     info="<html>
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
    end TwoBedAdsorptionChiller_SG_EtOH;

    model TwoBedAdsorptionChiller_SG_H2O_5EtOH
      "Test model for two-bed adsorption chiller with silicagel / water + ethanol as working pair / 5-mol% ethanol"
      extends BasesClasses.PartialModelicaTester(redeclare
          MUSCOD.TwoBedAdsorptionChiller_SG_H2O_5EtOH twoBedAdsorptionChiller);

      //
      // For dymola optimization
      //
      Integer integrate(start=0)
        " = 1, if ready for integration";

      Modelica.SIunits.Energy Q_E(start=0, fixed=true)
        "Integrated heat flow of evaporator";
      Modelica.SIunits.Energy Q_A_input(start=0, fixed=true)
        "Provided energy to adsorber for isosteric heating and desorption";

      Real COP(unit="J/J") = Q_E /
        (Q_A_input+Modelica.Constants.small)
        "Coefficient of performance";

      Real SCP_sor(unit="W/kg") = Q_E /
        ((2*cycleController.t_firstHalfe) * (2 * twoBedAdsorptionChiller.m_sorbent))
        "Specific cooling power";
      Real SCP_sor_ads(unit="W/kg") = Q_E /
        ((2*cycleController.t_firstHalfe) * (2 * twoBedAdsorptionChiller.m_sorbent +
        twoBedAdsorptionChiller.adsorptionChiller.summary.mass_hx_ads))
        "Specific cooling power";
      Real SCP_sor_ads_evp_cond(unit="W/kg") = Q_E /
        ((2*cycleController.t_firstHalfe) * (2 * twoBedAdsorptionChiller.m_sorbent +
        twoBedAdsorptionChiller.adsorptionChiller.summary.mass_hx_ads +
        twoBedAdsorptionChiller.adsorptionChiller.summary.mass_hx_evap +
        twoBedAdsorptionChiller.adsorptionChiller.summary.mass_hx_cond))
        "Specific cooling power";

    algorithm
      when (cycleController.cycle==cyclicSteadyState) then
        integrate :=1;
      end when;
      when not (cycleController.cycle==cyclicSteadyState) then
        integrate :=0;
      end when;
    equation
      if (integrate==1) then
        der(Q_E) =
          twoBedAdsorptionChiller.adsorptionChiller.summary.evaporator.DH_liquid;
        der(Q_A_input) =
          twoBedAdsorptionChiller.adsorptionChiller.summary.Q_flow_ads1_input +
          twoBedAdsorptionChiller.adsorptionChiller.summary.Q_flow_ads2_input;
      else
        der(Q_E) = 0;
        der(Q_A_input) = 0;
      end if;

      //
      // Annotations
      //
      annotation (experiment(
          StopTime=25000,
          Tolerance=0.001,
          __Dymola_Algorithm="Dassl"), Documentation(revisions="<html>
<ul>
  <li>
  January 29, 2021, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>",     info="<html>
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
    end TwoBedAdsorptionChiller_SG_H2O_5EtOH;

    model TwoBedAdsorptionChiller_SG_H2O_10EtOH
      "Test model for two-bed adsorption chiller with silicagel / water + ethanol as working pair / 10-mol% ethanol"
      extends BasesClasses.PartialModelicaTester(redeclare
          MUSCOD.TwoBedAdsorptionChiller_SG_H2O_10EtOH twoBedAdsorptionChiller);

      //
      // For dymola optimization
      //
      Integer integrate(start=0)
        " = 1, if ready for integration";

      Modelica.SIunits.Energy Q_E(start=0, fixed=true)
        "Integrated heat flow of evaporator";
      Modelica.SIunits.Energy Q_A_input(start=0, fixed=true)
        "Provided energy to adsorber for isosteric heating and desorption";

      Real COP(unit="J/J") = Q_E /
        (Q_A_input+Modelica.Constants.small)
        "Coefficient of performance";

      Real SCP_sor(unit="W/kg") = Q_E /
        ((2*cycleController.t_firstHalfe) * (2 * twoBedAdsorptionChiller.m_sorbent))
        "Specific cooling power";
      Real SCP_sor_ads(unit="W/kg") = Q_E /
        ((2*cycleController.t_firstHalfe) * (2 * twoBedAdsorptionChiller.m_sorbent +
        twoBedAdsorptionChiller.adsorptionChiller.summary.mass_hx_ads))
        "Specific cooling power";
      Real SCP_sor_ads_evp_cond(unit="W/kg") = Q_E /
        ((2*cycleController.t_firstHalfe) * (2 * twoBedAdsorptionChiller.m_sorbent +
        twoBedAdsorptionChiller.adsorptionChiller.summary.mass_hx_ads +
        twoBedAdsorptionChiller.adsorptionChiller.summary.mass_hx_evap +
        twoBedAdsorptionChiller.adsorptionChiller.summary.mass_hx_cond))
        "Specific cooling power";

    algorithm
      when (cycleController.cycle==cyclicSteadyState) then
        integrate :=1;
      end when;
      when not (cycleController.cycle==cyclicSteadyState) then
        integrate :=0;
      end when;
    equation
      if (integrate==1) then
        der(Q_E) =
          twoBedAdsorptionChiller.adsorptionChiller.summary.evaporator.DH_liquid;
        der(Q_A_input) =
          twoBedAdsorptionChiller.adsorptionChiller.summary.Q_flow_ads1_input +
          twoBedAdsorptionChiller.adsorptionChiller.summary.Q_flow_ads2_input;
      else
        der(Q_E) = 0;
        der(Q_A_input) = 0;
      end if;

      //
      // Annotations
      //
      annotation (experiment(
          StopTime=25000,
          Tolerance=0.001,
          __Dymola_Algorithm="Dassl"), Documentation(revisions="<html>
<ul>
  <li>
  January 29, 2021, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>",     info="<html>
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
    end TwoBedAdsorptionChiller_SG_H2O_10EtOH;

    model TwoBedAdsorptionChiller_SG_H2O_15EtOH
      "Test model for two-bed adsorption chiller with silicagel / water + ethanol as working pair / 15-mol% ethanol"
      extends BasesClasses.PartialModelicaTester(redeclare
          MUSCOD.TwoBedAdsorptionChiller_SG_H2O_15EtOH twoBedAdsorptionChiller);

      //
      // For dymola optimization
      //
      Integer integrate(start=0)
        " = 1, if ready for integration";

      Modelica.SIunits.Energy Q_E(start=0, fixed=true)
        "Integrated heat flow of evaporator";
      Modelica.SIunits.Energy Q_A_input(start=0, fixed=true)
        "Provided energy to adsorber for isosteric heating and desorption";

      Real COP(unit="J/J") = Q_E /
        (Q_A_input+Modelica.Constants.small)
        "Coefficient of performance";

      Real SCP_sor(unit="W/kg") = Q_E /
        ((2*cycleController.t_firstHalfe) * (2 * twoBedAdsorptionChiller.m_sorbent))
        "Specific cooling power";
      Real SCP_sor_ads(unit="W/kg") = Q_E /
        ((2*cycleController.t_firstHalfe) * (2 * twoBedAdsorptionChiller.m_sorbent +
        twoBedAdsorptionChiller.adsorptionChiller.summary.mass_hx_ads))
        "Specific cooling power";
      Real SCP_sor_ads_evp_cond(unit="W/kg") = Q_E /
        ((2*cycleController.t_firstHalfe) * (2 * twoBedAdsorptionChiller.m_sorbent +
        twoBedAdsorptionChiller.adsorptionChiller.summary.mass_hx_ads +
        twoBedAdsorptionChiller.adsorptionChiller.summary.mass_hx_evap +
        twoBedAdsorptionChiller.adsorptionChiller.summary.mass_hx_cond))
        "Specific cooling power";

    algorithm
      when (cycleController.cycle==cyclicSteadyState) then
        integrate :=1;
      end when;
      when not (cycleController.cycle==cyclicSteadyState) then
        integrate :=0;
      end when;
    equation
      if (integrate==1) then
        der(Q_E) =
          twoBedAdsorptionChiller.adsorptionChiller.summary.evaporator.DH_liquid;
        der(Q_A_input) =
          twoBedAdsorptionChiller.adsorptionChiller.summary.Q_flow_ads1_input +
          twoBedAdsorptionChiller.adsorptionChiller.summary.Q_flow_ads2_input;
      else
        der(Q_E) = 0;
        der(Q_A_input) = 0;
      end if;

      //
      // Annotations
      //
      annotation (experiment(
          StopTime=25000,
          Tolerance=0.001,
          __Dymola_Algorithm="Dassl"), Documentation(revisions="<html>
<ul>
  <li>
  January 29, 2021, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>",     info="<html>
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
    end TwoBedAdsorptionChiller_SG_H2O_15EtOH;

    model TwoBedAdsorptionChiller_SG_H2O_20EtOH
      "Test model for two-bed adsorption chiller with silicagel / water + ethanol as working pair / 20-mol% ethanol"
      extends BasesClasses.PartialModelicaTester(redeclare
          MUSCOD.TwoBedAdsorptionChiller_SG_H2O_20EtOH twoBedAdsorptionChiller);

      //
      // For dymola optimization
      //
      Integer integrate(start=0)
        " = 1, if ready for integration";

      Modelica.SIunits.Energy Q_E(start=0, fixed=true)
        "Integrated heat flow of evaporator";
      Modelica.SIunits.Energy Q_A_input(start=0, fixed=true)
        "Provided energy to adsorber for isosteric heating and desorption";

      Real COP(unit="J/J") = Q_E /
        (Q_A_input+Modelica.Constants.small)
        "Coefficient of performance";

      Real SCP_sor(unit="W/kg") = Q_E /
        ((2*cycleController.t_firstHalfe) * (2 * twoBedAdsorptionChiller.m_sorbent))
        "Specific cooling power";
      Real SCP_sor_ads(unit="W/kg") = Q_E /
        ((2*cycleController.t_firstHalfe) * (2 * twoBedAdsorptionChiller.m_sorbent +
        twoBedAdsorptionChiller.adsorptionChiller.summary.mass_hx_ads))
        "Specific cooling power";
      Real SCP_sor_ads_evp_cond(unit="W/kg") = Q_E /
        ((2*cycleController.t_firstHalfe) * (2 * twoBedAdsorptionChiller.m_sorbent +
        twoBedAdsorptionChiller.adsorptionChiller.summary.mass_hx_ads +
        twoBedAdsorptionChiller.adsorptionChiller.summary.mass_hx_evap +
        twoBedAdsorptionChiller.adsorptionChiller.summary.mass_hx_cond))
        "Specific cooling power";

    algorithm
      when (cycleController.cycle==cyclicSteadyState) then
        integrate :=1;
      end when;
      when not (cycleController.cycle==cyclicSteadyState) then
        integrate :=0;
      end when;
    equation
      if (integrate==1) then
        der(Q_E) =
          twoBedAdsorptionChiller.adsorptionChiller.summary.evaporator.DH_liquid;
        der(Q_A_input) =
          twoBedAdsorptionChiller.adsorptionChiller.summary.Q_flow_ads1_input +
          twoBedAdsorptionChiller.adsorptionChiller.summary.Q_flow_ads2_input;
      else
        der(Q_E) = 0;
        der(Q_A_input) = 0;
      end if;

      //
      // Annotations
      //
      annotation (experiment(
          StopTime=25000,
          Tolerance=0.001,
          __Dymola_Algorithm="Dassl"), Documentation(revisions="<html>
<ul>
  <li>
  January 29, 2021, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>",     info="<html>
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
    end TwoBedAdsorptionChiller_SG_H2O_20EtOH;

    model TwoBedAdsorptionChiller_SG_H2O_25EtOH
      "Test model for two-bed adsorption chiller with silicagel / water + ethanol as working pair / 25-mol% ethanol"
      extends BasesClasses.PartialModelicaTester(redeclare
          MUSCOD.TwoBedAdsorptionChiller_SG_H2O_25EtOH twoBedAdsorptionChiller);

      //
      // For dymola optimization
      //
      Integer integrate(start=0)
        " = 1, if ready for integration";

      Modelica.SIunits.Energy Q_E(start=0, fixed=true)
        "Integrated heat flow of evaporator";
      Modelica.SIunits.Energy Q_A_input(start=0, fixed=true)
        "Provided energy to adsorber for isosteric heating and desorption";

      Real COP(unit="J/J") = Q_E /
        (Q_A_input+Modelica.Constants.small)
        "Coefficient of performance";

      Real SCP_sor(unit="W/kg") = Q_E /
        ((2*cycleController.t_firstHalfe) * (2 * twoBedAdsorptionChiller.m_sorbent))
        "Specific cooling power";
      Real SCP_sor_ads(unit="W/kg") = Q_E /
        ((2*cycleController.t_firstHalfe) * (2 * twoBedAdsorptionChiller.m_sorbent +
        twoBedAdsorptionChiller.adsorptionChiller.summary.mass_hx_ads))
        "Specific cooling power";
      Real SCP_sor_ads_evp_cond(unit="W/kg") = Q_E /
        ((2*cycleController.t_firstHalfe) * (2 * twoBedAdsorptionChiller.m_sorbent +
        twoBedAdsorptionChiller.adsorptionChiller.summary.mass_hx_ads +
        twoBedAdsorptionChiller.adsorptionChiller.summary.mass_hx_evap +
        twoBedAdsorptionChiller.adsorptionChiller.summary.mass_hx_cond))
        "Specific cooling power";

    algorithm
      when (cycleController.cycle==cyclicSteadyState) then
        integrate :=1;
      end when;
      when not (cycleController.cycle==cyclicSteadyState) then
        integrate :=0;
      end when;
    equation
      if (integrate==1) then
        der(Q_E) =
          twoBedAdsorptionChiller.adsorptionChiller.summary.evaporator.DH_liquid;
        der(Q_A_input) =
          twoBedAdsorptionChiller.adsorptionChiller.summary.Q_flow_ads1_input +
          twoBedAdsorptionChiller.adsorptionChiller.summary.Q_flow_ads2_input;
      else
        der(Q_E) = 0;
        der(Q_A_input) = 0;
      end if;

      //
      // Annotations
      //
      annotation (experiment(
          StopTime=25000,
          Tolerance=0.001,
          __Dymola_Algorithm="Dassl"), Documentation(revisions="<html>
<ul>
  <li>
  January 29, 2021, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>",     info="<html>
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
    end TwoBedAdsorptionChiller_SG_H2O_25EtOH;

    model TwoBedAdsorptionChiller_SG_H2O_40EtOH
      "Test model for two-bed adsorption chiller with silicagel / water + ethanol as working pair / 40-mol% ethanol"
      extends BasesClasses.PartialModelicaTester(redeclare
          MUSCOD.TwoBedAdsorptionChiller_SG_H2O_40EtOH twoBedAdsorptionChiller);

      //
      // For dymola optimization
      //
      Integer integrate(start=0)
        " = 1, if ready for integration";

      Modelica.SIunits.Energy Q_E(start=0, fixed=true)
        "Integrated heat flow of evaporator";
      Modelica.SIunits.Energy Q_A_input(start=0, fixed=true)
        "Provided energy to adsorber for isosteric heating and desorption";

      Real COP(unit="J/J") = Q_E /
        (Q_A_input+Modelica.Constants.small)
        "Coefficient of performance";

      Real SCP_sor(unit="W/kg") = Q_E /
        ((2*cycleController.t_firstHalfe) * (2 * twoBedAdsorptionChiller.m_sorbent))
        "Specific cooling power";
      Real SCP_sor_ads(unit="W/kg") = Q_E /
        ((2*cycleController.t_firstHalfe) * (2 * twoBedAdsorptionChiller.m_sorbent +
        twoBedAdsorptionChiller.adsorptionChiller.summary.mass_hx_ads))
        "Specific cooling power";
      Real SCP_sor_ads_evp_cond(unit="W/kg") = Q_E /
        ((2*cycleController.t_firstHalfe) * (2 * twoBedAdsorptionChiller.m_sorbent +
        twoBedAdsorptionChiller.adsorptionChiller.summary.mass_hx_ads +
        twoBedAdsorptionChiller.adsorptionChiller.summary.mass_hx_evap +
        twoBedAdsorptionChiller.adsorptionChiller.summary.mass_hx_cond))
        "Specific cooling power";

    algorithm
      when (cycleController.cycle==cyclicSteadyState) then
        integrate :=1;
      end when;
      when not (cycleController.cycle==cyclicSteadyState) then
        integrate :=0;
      end when;
    equation
      if (integrate==1) then
        der(Q_E) =
          twoBedAdsorptionChiller.adsorptionChiller.summary.evaporator.DH_liquid;
        der(Q_A_input) =
          twoBedAdsorptionChiller.adsorptionChiller.summary.Q_flow_ads1_input +
          twoBedAdsorptionChiller.adsorptionChiller.summary.Q_flow_ads2_input;
      else
        der(Q_E) = 0;
        der(Q_A_input) = 0;
      end if;

      //
      // Annotations
      //
      annotation (experiment(
          StopTime=25000,
          Tolerance=0.001,
          __Dymola_Algorithm="Dassl"), Documentation(revisions="<html>
<ul>
  <li>
  January 29, 2021, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>",     info="<html>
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
    end TwoBedAdsorptionChiller_SG_H2O_40EtOH;

    model TwoBedAdsorptionChiller_SG_H2O_55EtOH
      "Test model for two-bed adsorption chiller with silicagel / water + ethanol as working pair / 55-mol% ethanol"
      extends BasesClasses.PartialModelicaTester(redeclare
          MUSCOD.TwoBedAdsorptionChiller_SG_H2O_55EtOH twoBedAdsorptionChiller);

      //
      // For dymola optimization
      //
      Integer integrate(start=0)
        " = 1, if ready for integration";

      Modelica.SIunits.Energy Q_E(start=0, fixed=true)
        "Integrated heat flow of evaporator";
      Modelica.SIunits.Energy Q_A_input(start=0, fixed=true)
        "Provided energy to adsorber for isosteric heating and desorption";

      Real COP(unit="J/J") = Q_E /
        (Q_A_input+Modelica.Constants.small)
        "Coefficient of performance";

      Real SCP_sor(unit="W/kg") = Q_E /
        ((2*cycleController.t_firstHalfe) * (2 * twoBedAdsorptionChiller.m_sorbent))
        "Specific cooling power";
      Real SCP_sor_ads(unit="W/kg") = Q_E /
        ((2*cycleController.t_firstHalfe) * (2 * twoBedAdsorptionChiller.m_sorbent +
        twoBedAdsorptionChiller.adsorptionChiller.summary.mass_hx_ads))
        "Specific cooling power";
      Real SCP_sor_ads_evp_cond(unit="W/kg") = Q_E /
        ((2*cycleController.t_firstHalfe) * (2 * twoBedAdsorptionChiller.m_sorbent +
        twoBedAdsorptionChiller.adsorptionChiller.summary.mass_hx_ads +
        twoBedAdsorptionChiller.adsorptionChiller.summary.mass_hx_evap +
        twoBedAdsorptionChiller.adsorptionChiller.summary.mass_hx_cond))
        "Specific cooling power";

    algorithm
      when (cycleController.cycle==cyclicSteadyState) then
        integrate :=1;
      end when;
      when not (cycleController.cycle==cyclicSteadyState) then
        integrate :=0;
      end when;
    equation
      if (integrate==1) then
        der(Q_E) =
          twoBedAdsorptionChiller.adsorptionChiller.summary.evaporator.DH_liquid;
        der(Q_A_input) =
          twoBedAdsorptionChiller.adsorptionChiller.summary.Q_flow_ads1_input +
          twoBedAdsorptionChiller.adsorptionChiller.summary.Q_flow_ads2_input;
      else
        der(Q_E) = 0;
        der(Q_A_input) = 0;
      end if;

      //
      // Annotations
      //
      annotation (experiment(
          StopTime=25000,
          Tolerance=0.001,
          __Dymola_Algorithm="Dassl"), Documentation(revisions="<html>
<ul>
  <li>
  January 29, 2021, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>",     info="<html>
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
    end TwoBedAdsorptionChiller_SG_H2O_55EtOH;

    model TwoBedAdsorptionChiller_SG_H2O_70EtOH
      "Test model for two-bed adsorption chiller with silicagel / water + ethanol as working pair / 70-mol% ethanol"
      extends BasesClasses.PartialModelicaTester(redeclare
          MUSCOD.TwoBedAdsorptionChiller_SG_H2O_70EtOH twoBedAdsorptionChiller);

      //
      // For dymola optimization
      //
      Integer integrate(start=0)
        " = 1, if ready for integration";

      Modelica.SIunits.Energy Q_E(start=0, fixed=true)
        "Integrated heat flow of evaporator";
      Modelica.SIunits.Energy Q_A_input(start=0, fixed=true)
        "Provided energy to adsorber for isosteric heating and desorption";

      Real COP(unit="J/J") = Q_E /
        (Q_A_input+Modelica.Constants.small)
        "Coefficient of performance";

      Real SCP_sor(unit="W/kg") = Q_E /
        ((2*cycleController.t_firstHalfe) * (2 * twoBedAdsorptionChiller.m_sorbent))
        "Specific cooling power";
      Real SCP_sor_ads(unit="W/kg") = Q_E /
        ((2*cycleController.t_firstHalfe) * (2 * twoBedAdsorptionChiller.m_sorbent +
        twoBedAdsorptionChiller.adsorptionChiller.summary.mass_hx_ads))
        "Specific cooling power";
      Real SCP_sor_ads_evp_cond(unit="W/kg") = Q_E /
        ((2*cycleController.t_firstHalfe) * (2 * twoBedAdsorptionChiller.m_sorbent +
        twoBedAdsorptionChiller.adsorptionChiller.summary.mass_hx_ads +
        twoBedAdsorptionChiller.adsorptionChiller.summary.mass_hx_evap +
        twoBedAdsorptionChiller.adsorptionChiller.summary.mass_hx_cond))
        "Specific cooling power";

    algorithm
      when (cycleController.cycle==cyclicSteadyState) then
        integrate :=1;
      end when;
      when not (cycleController.cycle==cyclicSteadyState) then
        integrate :=0;
      end when;
    equation
      if (integrate==1) then
        der(Q_E) =
          twoBedAdsorptionChiller.adsorptionChiller.summary.evaporator.DH_liquid;
        der(Q_A_input) =
          twoBedAdsorptionChiller.adsorptionChiller.summary.Q_flow_ads1_input +
          twoBedAdsorptionChiller.adsorptionChiller.summary.Q_flow_ads2_input;
      else
        der(Q_E) = 0;
        der(Q_A_input) = 0;
      end if;

      //
      // Annotations
      //
      annotation (experiment(
          StopTime=25000,
          Tolerance=0.001,
          __Dymola_Algorithm="Dassl"), Documentation(revisions="<html>
<ul>
  <li>
  January 29, 2021, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>",     info="<html>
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
    end TwoBedAdsorptionChiller_SG_H2O_70EtOH;

    model TwoBedAdsorptionChiller_SG_H2O_85EtOH
      "Test model for two-bed adsorption chiller with silicagel / water + ethanol as working pair / 85-mol% ethanol"
      extends BasesClasses.PartialModelicaTester(redeclare
          MUSCOD.TwoBedAdsorptionChiller_SG_H2O_85EtOH twoBedAdsorptionChiller);

      //
      // For dymola optimization
      //
      Integer integrate(start=0)
        " = 1, if ready for integration";

      Modelica.SIunits.Energy Q_E(start=0, fixed=true)
        "Integrated heat flow of evaporator";
      Modelica.SIunits.Energy Q_A_input(start=0, fixed=true)
        "Provided energy to adsorber for isosteric heating and desorption";

      Real COP(unit="J/J") = Q_E /
        (Q_A_input+Modelica.Constants.small)
        "Coefficient of performance";

      Real SCP_sor(unit="W/kg") = Q_E /
        ((2*cycleController.t_firstHalfe) * (2 * twoBedAdsorptionChiller.m_sorbent))
        "Specific cooling power";
      Real SCP_sor_ads(unit="W/kg") = Q_E /
        ((2*cycleController.t_firstHalfe) * (2 * twoBedAdsorptionChiller.m_sorbent +
        twoBedAdsorptionChiller.adsorptionChiller.summary.mass_hx_ads))
        "Specific cooling power";
      Real SCP_sor_ads_evp_cond(unit="W/kg") = Q_E /
        ((2*cycleController.t_firstHalfe) * (2 * twoBedAdsorptionChiller.m_sorbent +
        twoBedAdsorptionChiller.adsorptionChiller.summary.mass_hx_ads +
        twoBedAdsorptionChiller.adsorptionChiller.summary.mass_hx_evap +
        twoBedAdsorptionChiller.adsorptionChiller.summary.mass_hx_cond))
        "Specific cooling power";

    algorithm
      when (cycleController.cycle==cyclicSteadyState) then
        integrate :=1;
      end when;
      when not (cycleController.cycle==cyclicSteadyState) then
        integrate :=0;
      end when;
    equation
      if (integrate==1) then
        der(Q_E) =
          twoBedAdsorptionChiller.adsorptionChiller.summary.evaporator.DH_liquid;
        der(Q_A_input) =
          twoBedAdsorptionChiller.adsorptionChiller.summary.Q_flow_ads1_input +
          twoBedAdsorptionChiller.adsorptionChiller.summary.Q_flow_ads2_input;
      else
        der(Q_E) = 0;
        der(Q_A_input) = 0;
      end if;

      //
      // Annotations
      //
      annotation (experiment(
          StopTime=25000,
          Tolerance=0.001,
          __Dymola_Algorithm="Dassl"), Documentation(revisions="<html>
<ul>
  <li>
  January 29, 2021, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>",     info="<html>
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
    end TwoBedAdsorptionChiller_SG_H2O_85EtOH;
  annotation (Documentation(revisions="<html>
<ul>
  <li>
  January 29, 2021, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>",   info="<html>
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
  end Tester;
annotation (Documentation(revisions="<html>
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
end Paper2021_AC_BinaryMixture;
