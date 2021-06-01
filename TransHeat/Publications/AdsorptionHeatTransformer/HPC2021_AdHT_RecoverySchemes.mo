within TransHeat.Publications.AdsorptionHeatTransformer;
package HPC2021_AdHT_RecoverySchemes
  "Package containing two-bed AdHT with different recovery schemes"
extends Internals.ClassTypes.ApplicationPackage;

  package BaseClasses "Package containing base models for AdHT models w/wo recovery schemes"
  extends Internals.ClassTypes.PartialPackage;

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

      parameter Modelica.SIunits.Temperature T_low = 293.15
        "Low-temperature level";
      parameter Modelica.SIunits.Temperature T_med = 363.15
        "Medium-temperature level";
      parameter Modelica.SIunits.Temperature T_hot = 383.15
        "Hot-temperature level";

      parameter Modelica.SIunits.TemperatureDifference DT_SHC = 2.5
        "Superheating or -cooling determining adsorber mass flow rate";

      parameter Modelica.SIunits.VolumeFlowRate V_flow_evap = 11.5/60/1000
        "Volume flow rate of evaporator";
      parameter Modelica.SIunits.VolumeFlowRate V_flow_cond = 6.7/60/1000
        "Volume flow rate of condenser";
      parameter Modelica.SIunits.VolumeFlowRate V_flow_ads = 1/60/1000
        "Volume flow rate of adsorbers during adsorption";
      parameter Modelica.SIunits.VolumeFlowRate V_flow_des = 10/60/1000
        "Volume flow rate of adsorbers during desorption";

      parameter Real scale_evap = 1
        "Factor to scale evaporator"
        annotation(Evaluate=false);
      parameter Real scale_cond = 1
        "Factor to scale condenser"
        annotation(Evaluate=false);
      parameter Real scale_ads = 1
        "Factor to scale adsorber";

      parameter Real use_LanzerathAdsorber = 0
        "= 1, if adsorber is used from Lanzerath; = 0, use finned-tube adsorber heat exchanger";
      parameter Real n_fin_outer = 465
        "Number of fins";
      parameter Modelica.SIunits.Length t_fin_outer = 0.12/1000
        "Thickness of fins: Production possible down to 0.12 mm";
      parameter Modelica.SIunits.Length h_fin_outer=6.9025/1000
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

      //
      // Definition of final parameters
      //
      final parameter TransHeat.Publications.Geometry.PhDThesis_Lanzerath_ads adsorberGeometryLanzerath(
        final length_hx = 7.355*scale_ads)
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
      TransHeat.Publications.Geometry.CalcGeometry_FinnedTubedHeatExchanger
                                                     geometryModel(
        final n_tube=10,
        d_inner(displayUnit="mm") = 0.00888,
        t_wall(displayUnit="mm") = 0.00032,
        final l_tube=0.5*scale_ads,
        final l_tube_wFins=0.475*scale_ads,
        final n_fin_outer=n_fin_outer*scale_ads,
        final t_fin_outer=t_fin_outer,
        final h_fin_outer=h_fin_outer,
        final rho_bulk=761,
        final d_sorbent(displayUnit="mm") = 0.0009,
        final alpha=0.482*331)
                   "Model to calculate geometric and kinetic properties of the adsorber heat 
     exchanger: Made from aluminium, data according to Wätas GmbH (W 3522)"
        annotation (Placement(transformation(extent={{-18,52},{18,88}})));

      //
      // Definition of boundaries
      //
    protected
      replaceable Components.Boundaries.BaseClasses.PartialMediaLibraryBoundary
        evaporatorInlet(
        final no_components=1,
        final boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.VolumeFlow,
        final boundaryType_S=TransHeat.Internals.Types.BoundaryStream.Temperature,
        final use_VFlowInput=false,
        final V_flow=-V_flow_evap*scale_evap,
        final use_TInput=false,
        final T=T_med) "Boundary for evaporator inlet"
        annotation (Placement(transformation(extent={{-70,-50},{-50,-30}})));

      replaceable Components.Boundaries.BaseClasses.PartialMediaLibraryBoundary
        evaporatorOutlet(
        final no_components=1,
        final boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.Pressure,
        final boundaryType_S=TransHeat.Internals.Types.BoundaryStream.SpecificEnthalpy,
        final use_pInput=false,
        final p=200000) "Boundary for evaporaotr outlet"
        annotation (Placement(transformation(extent={{70,-50},{50,-30}})));

      replaceable Components.Boundaries.BaseClasses.PartialMediaLibraryBoundary
        condenserInlet(
        final no_components=1,
        final boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.VolumeFlow,
        final boundaryType_S=TransHeat.Internals.Types.BoundaryStream.Temperature,
        final use_VFlowInput=false,
        final V_flow=-V_flow_cond*scale_cond,
        final use_TInput=false,
        final T=T_low) "Boundary for condenser inlet"
        annotation (Placement(transformation(extent={{-70,30},{-50,50}})));

      replaceable Components.Boundaries.BaseClasses.PartialMediaLibraryBoundary
        condenserOutlet(
        final no_components=1,
        final boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.Pressure,
        final boundaryType_S=TransHeat.Internals.Types.BoundaryStream.SpecificEnthalpy,
        final use_pInput=false,
        final p=200000) "Boundary for condenser outlet"
        annotation (Placement(transformation(extent={{70,30},{50,50}})));

      replaceable Components.Boundaries.BaseClasses.PartialMediaLibraryBoundary adsorberBedOneInlet(
        final no_components=1,
        boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.VolumeFlow,
        boundaryType_S=TransHeat.Internals.Types.BoundaryStream.Temperature,
        use_VFlowInput=true,
        use_TInput=true) "Boundary for inlet of adsorber bed"
        annotation (Placement(transformation(extent={{-70,-24},{-50,-4}})));

      replaceable Components.Boundaries.BaseClasses.PartialMediaLibraryBoundary adsorberBedOneOutlet(
        final no_components=1,
        final boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.Pressure,
        final boundaryType_S=TransHeat.Internals.Types.BoundaryStream.SpecificEnthalpy,
        final use_pInput=false,
        final p=1000000) "Boundary for inlet of adsorber bed"
        annotation (Placement(transformation(extent={{-70,4},{-50,24}})));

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
  January 28, 2021, by Mirko Engelpracht:<br/>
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
    end PartialAdHT;

    partial model PartialTwoBedAdHT
      "Base model for all one-bed adsorption heat transformer models"
      extends PartialAdHT;

      //
      // Definition of models
      //
      replaceable Applications.BasesClasses.PartialTwoBedSystem_N1 AdHT(
        no_evap_cells_liquid=5,
        no_cond_cells_liquid=5,
        no_ads_cells_liquid=10,
        redeclare final TransHeat.Publications.Geometry.PhDThesis_Lanzerath_evp
          evaporatorGeometry(
          final length=2.31*scale_evap,
          final refrigerantArea=0.051*scale_evap,
          final refrigerantVolume=3/1000*scale_evap),
        redeclare final
          TransHeat.Publications.Geometry.PhDThesis_Lanzerath_cond
          condenserGeometry(
          final length=4.55*scale_cond,
          final refrigerantArea=9.503317777e-3*scale_cond,
          final refrigerantVolume=3.373677811/1000*scale_cond),
        final adsorberGeometry=if use_LanzerathAdsorber > 0.5 then
            adsorberGeometryLanzerath else adsorberGeometryFinnedTube,
        redeclare final model HeatTransfer_evap_VLESide =
            Components.HeatTransfers.TransportPhenomena.Internal.General.ConstantAlphaA
            (constantAlphaA=alphaA_evp*scale_evap),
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
            TransHeat.Components.Fittings.HydraulicResistors.TransportPhenomena.LiquidTube.ZeroPressureDrop,

        redeclare final model HeatTransfer_cond_VLESide =
            Components.HeatTransfers.TransportPhenomena.Internal.General.ConstantAlphaA
            (constantAlphaA=alphaA_cond*scale_cond),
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
            TransHeat.Components.Fittings.HydraulicResistors.TransportPhenomena.LiquidTube.ZeroPressureDrop,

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
            TransportPhenomena.HeatTransfer.GnielinskiDittusBoelter,
        redeclare final model PressureDropModel_ads =
            TransHeat.Components.Fittings.HydraulicResistors.TransportPhenomena.LiquidTube.ZeroPressureDrop,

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
        final pInitial_cond_liquidCell_1=100000,
        final pInitial_cond_liquidCell_N=100000,
        final pInitial_ads_liquidCell_1=1000000,
        final pInitial_ads_liquidCell_N=1000000,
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
        rhoInitial_evap_VLE=300,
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

      annotation (Documentation(revisions="<html>
<ul>
  <li>
  January 28, 2021, by Mirko Engelpracht:<br/>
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
    end PartialTwoBedAdHT;

    partial model PartialModelicaTester
      "Base model for all Modelica testers"
      extends Modelica.Icons.Example;

      //
      // Definition of models
      //
      replaceable PartialAdHT twoBedAdHT
        "Model of the two-bed adsorption heat transformer"
        annotation (Placement(transformation(extent={{20,-30},{80,30}})));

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
  January 28, 2021, by Mirko Engelpracht:<br/>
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
  end BaseClasses;

  package MUSCOD "Package containing AdHT models required by MUSCOD"
  extends Internals.ClassTypes.ComponentPackage;

    package ModelicaMediaLibrary "Package containing models based on the Modelica.Media library"
    extends Internals.ClassTypes.ModelPackage;

      model TwoBedAdHT
        "Model of a two-bed adsorption heat transformer"

        //
        // Definition of inputs
        //
        input Real activateAdsorberVolumeFlow_ads1(start=0)
          "Status of volume flow rate"
          annotation (Dialog(tab="General", group="Inputs"));
        input Real openEvaporator_ads1(start=1)
          "Status of valve between evaporator and adsorber"
          annotation (Dialog(tab="General", group="Inputs"));
        input Real openCondenser_ads1(start=0)
          "Status of valve between adsorber and condenser"
          annotation (Dialog(tab="General", group="Inputs"));
        input Modelica.SIunits.Temperature T_input_ads1(start=388.15)
          "Input temperature of adsorber"
          annotation (Dialog(tab="General", group="Inputs"));

        input Real activateAdsorberVolumeFlow_ads2(start=0)
          "Status of volume flow rate"
          annotation (Dialog(tab="General", group="Inputs"));
        input Real openEvaporator_ads2(start=0)
          "Status of valve between evaporator and adsorber"
          annotation (Dialog(tab="General", group="Inputs"));
        input Real openCondenser_ads2(start=1)
          "Status of valve between adsorber and condenser"
          annotation (Dialog(tab="General", group="Inputs"));
        input Modelica.SIunits.Temperature T_input_ads2(start=388.15)
          "Input temperature of adsorber"
          annotation (Dialog(tab="General", group="Inputs"));

        //
        // Definition of the AdHT model
        //
        extends BaseClasses.PartialTwoBedAdHT(
          EvaporatorInput_ads1(y=openEvaporator_ads1),
          CondenserInput_ads1(y=openCondenser_ads1),
          redeclare
            Applications.AdsorptionHeatTransformer.ModelicaMediaLibrary.TwoBedHeatTransformer
            AdHT(
            redeclare final model WorkingPair =
                Media.WorkingPair.SingleComponent.Modelica_VLE.H2O_Silicagel123_Schawe
                (type_isotherm=TransHeat.Internals.Types.Isotherm.Inverse),
            redeclare final package Medium_VLE =
                Modelica.Media.Water.WaterIF97_ph,
            redeclare final package Medium_evap_Liquid = Medium_Liquid,
            redeclare final package Medium_cond_Liquid = Medium_Liquid,
            redeclare final package Medium_ads_Liquid = Medium_Liquid,
            redeclare final model Solid_evap =
                Media.SolidMediaDefinition.SimpleSolidMediaDefinition.Copper,
            redeclare final model Solid_cond =
                Media.SolidMediaDefinition.SimpleSolidMediaDefinition.Copper),
          redeclare Components.Boundaries.ModelicaMediaLibrary.LiquidBoundary
            condenserInlet(redeclare final package Medium = Medium_Liquid),
          redeclare Components.Boundaries.ModelicaMediaLibrary.LiquidBoundary
            condenserOutlet(redeclare final package Medium = Medium_Liquid),
          redeclare Components.Boundaries.ModelicaMediaLibrary.LiquidBoundary
            adsorberBedOneOutlet(redeclare final package Medium = Medium_Liquid),
          redeclare Components.Boundaries.ModelicaMediaLibrary.LiquidBoundary
            adsorberBedOneInlet(redeclare final package Medium = Medium_Liquid),
          redeclare Components.Boundaries.ModelicaMediaLibrary.LiquidBoundary
            evaporatorInlet(redeclare final package Medium = Medium_Liquid),
          redeclare Components.Boundaries.ModelicaMediaLibrary.LiquidBoundary
            evaporatorOutlet(redeclare final package Medium = Medium_Liquid),
          redeclare Components.Boundaries.ModelicaMediaLibrary.LiquidBoundary
            adsorberBedTwoOutlet(redeclare final package Medium = Medium_Liquid),
          redeclare Components.Boundaries.ModelicaMediaLibrary.LiquidBoundary
            adsorberBedTwoInlet(redeclare final package Medium = Medium_Liquid),
          EvaporatorInput_ads2(y=openEvaporator_ads2),
          CondenserInput_ads2(y=openCondenser_ads2));

        //
        // Definition of paramters
        //
      //     replaceable package Medium_Liquid =
      //       Modelica.Media.Water.ConstantPropertyLiquidWater
      //       annotation (choicesAllMatching=true);
          replaceable package Medium_Liquid =
            Modelica.Media.Water.WaterIF97_R1pT
            annotation (choicesAllMatching=true);

        //
        // Definition of boundaries
        //
      protected
        Modelica.Blocks.Sources.RealExpression VFlowInput_ads1(y=-scale_ads*
              activateAdsorberVolumeFlow_ads1*(openEvaporator_ads1*V_flow_ads +
              openCondenser_ads1*V_flow_des))
          "Volume flow input"
          annotation (Placement(transformation(extent={{-100,-20},{-80,0}})));
        Modelica.Blocks.Sources.RealExpression TInput_ads1(y=T_input_ads1)
          "Temperature input"
          annotation (Placement(transformation(extent={{-100,-14},{-80,-34}})));
        Modelica.Blocks.Sources.RealExpression TInput_ads2(y=T_input_ads2)
          "Temperature input"
          annotation (Placement(transformation(extent={{100,-14},{80,-34}})));
        Modelica.Blocks.Sources.RealExpression VFlowInput_ads2(y=-scale_ads*
              activateAdsorberVolumeFlow_ads2*(openEvaporator_ads2*V_flow_ads +
              openCondenser_ads2*V_flow_des))
          "Volume flow input"
          annotation (Placement(transformation(extent={{100,-20},{80,0}})));

        //
        // Definition of variables
        //
      public
        Real aux = AdHT.summary.evaporator.DH_liquid * COP_min * T_amb * T_low *
          T_med * T_hot * DT_SHC
          "Auxillary variable to see variables in MoBA MUSCOD";

        Modelica.SIunits.Energy E_E(start=0, fixed=true)
          "Integrated exergy flow of evaporator";
        Modelica.SIunits.Energy E_C(start=0, fixed=true)
          "Integrated exergy flow of condenser";
        Modelica.SIunits.Energy E_A2(start=0, fixed=true)
          "Integrated exergy flow of adsorber 1";
        Modelica.SIunits.Energy E_A1(start=0, fixed=true)
          "Integrated exergy flow of adsorber 2";

        Modelica.SIunits.Energy Q_A_use1(start=0, fixed=true)
          "Useful heat provided by adsorber during adsorption";
        Modelica.SIunits.Energy Q_A_use2(start=0, fixed=true)
          "Useful heat provided by adsorber during adsorption";

        Modelica.SIunits.Energy E_A_input1(start=0, fixed=true)
          "Provided exergy to adsorber for desorption";
        Modelica.SIunits.Energy E_A_use1(start=0, fixed=true)
          "Useful exergy provided by adsorber during adsorption";
        Modelica.SIunits.Energy E_A_input2(start=0, fixed=true)
          "Provided exergy to adsorber for desorption";
        Modelica.SIunits.Energy E_A_use2(start=0, fixed=true)
          "Useful exergy provided by adsorber during adsorption";

        Real Q_E_SHP_sor(unit="J/kg", start=0, fixed=true)
          "Integrated useful heat flows of adsorbers for SHP_sor";
        Real Q_E_SHP_sor_ads(unit="J/kg", start=0, fixed=true)
          "Integrated useful heat flows of adsorbers for SHP_sor_ads";
        Real Q_E_SHP_sor_ads_evp_cond(unit="J/kg", start=0, fixed=true)
          "Integrated useful heat flows of adsorbers for SHP_sor_ads_evp_cond";

        Real COP(unit="J/J") = -(Q_A_use1 + Q_A_use2) /
          (AdHT.summary.Q_A_ads1_input+
           AdHT.summary.Q_A_ads2_input+
           AdHT.summary.Q_E+
           Modelica.Constants.small)
          "Exergy coefficient of performance";

        Real COP_ex(unit="J/J") = -(E_A_use1 + E_A_use2) /
          (E_A_input1+E_A_input2+E_E+Modelica.Constants.small)
          "Exergy coefficient of performance";

        Modelica.SIunits.HeatFlowRate E_flow_E=
          AdHT.summary.evaporator.DH_liquid -
          AdHT.summary.evaporator.m_flow_liq_inlet*T_amb*(
          Medium_Liquid.specificEntropy(
            AdHT.evaporator.heatExchangerTubes.stateProperties_portA) -
          Medium_Liquid.specificEntropy(
            AdHT.evaporator.heatExchangerTubes.stateProperties_portB))
          "Evaporator exergy flow rate: Positive value = From liquid into wall";

        Modelica.SIunits.HeatFlowRate E_flow_C=
          AdHT.summary.condenser.DH_liquid -
          AdHT.summary.condenser.m_flow_liq_inlet*T_amb*(
          Medium_Liquid.specificEntropy(
            AdHT.condenser.heatExchangerTubes.stateProperties_portA) -
          Medium_Liquid.specificEntropy(
            AdHT.condenser.heatExchangerTubes.stateProperties_portB))
          "Condenser exergy flow rate: Positive value = From liquid into wall";

        Modelica.SIunits.HeatFlowRate E_flow_A1=
          AdHT.summary.adsorberBedOne.DH_liquid -
          AdHT.summary.adsorberBedOne.m_flow_liq_inlet*T_amb*(
          Medium_Liquid.specificEntropy(
            AdHT.adsorberBedOne.liquidHeatExchanger.stateProperties_portA) -
          Medium_Liquid.specificEntropy(
            AdHT.adsorberBedOne.liquidHeatExchanger.stateProperties_portB))
          "Exergy flow rate of adsorber: Positive value = From liquid into wall";

        Modelica.SIunits.HeatFlowRate E_flow_A2=
          AdHT.summary.adsorberBedTwo.DH_liquid -
          AdHT.summary.adsorberBedTwo.m_flow_liq_inlet*T_amb*(
          Medium_Liquid.specificEntropy(
            AdHT.adsorberBedTwo.liquidHeatExchanger.stateProperties_portA) -
          Medium_Liquid.specificEntropy(
            AdHT.adsorberBedTwo.liquidHeatExchanger.stateProperties_portB))
          "Exergy flow rate of adsorber: Positive value = From liquid into wall";

        Modelica.SIunits.HeatFlowRate Q_flow_A_use1=
          if noEvent(AdHT.summary.adsorberBedOne.DH_liquid < 0 and openEvaporator_ads1 > 0.5 and AdHT.summary.adsorberBedOne.T_liq_outlet > T_hot)
          then AdHT.summary.adsorberBedOne.DH_liquid else 0
          "Heat flow rate of adsorber: Positive value = From wall into liquid";

        Modelica.SIunits.HeatFlowRate Q_flow_A_use2=
          if noEvent(AdHT.summary.adsorberBedTwo.DH_liquid < 0 and openEvaporator_ads2 > 0.5 and AdHT.summary.adsorberBedTwo.T_liq_outlet > T_hot)
          then AdHT.summary.adsorberBedTwo.DH_liquid else 0
          "Heat flow rate of adsorber: Positive value = From wall into liquid";

        Modelica.SIunits.HeatFlowRate E_flow_A_input1=
          if noEvent(AdHT.summary.adsorberBedOne.DH_liquid > 0 and openCondenser_ads1 > 0.5)
          then E_flow_A1 else 0
          "Exergy flow rate of adsorber: Positive value = From liquid into wall";

        Modelica.SIunits.HeatFlowRate E_flow_A_use1=
          if noEvent(AdHT.summary.adsorberBedOne.DH_liquid < 0 and openEvaporator_ads1 > 0.5 and AdHT.summary.adsorberBedOne.T_liq_outlet > T_hot)
          then E_flow_A1 else 0
          "Exergy flow rate of adsorber: Positive value = From wall into liquid";

        Modelica.SIunits.HeatFlowRate E_flow_A_input2=
          if noEvent(AdHT.summary.adsorberBedTwo.DH_liquid > 0 and openCondenser_ads2 > 0.5)
          then E_flow_A2 else 0
          "Exergy flow rate of adsorber: Positive value = From liquid into wall";

        Modelica.SIunits.HeatFlowRate E_flow_A_use2=
          if noEvent(AdHT.summary.adsorberBedTwo.DH_liquid < 0 and openEvaporator_ads2 > 0.5 and AdHT.summary.adsorberBedTwo.T_liq_outlet > T_hot)
          then E_flow_A2 else 0
          "Exergy flow rate of adsorber: Positive value = From wall into liquid";

      equation
        //
        // Calculation of energies
        //
        der(E_E) = E_flow_E;
        der(E_C) = E_flow_C;
        der(E_A1) = E_flow_A1;
        der(E_A2) = E_flow_A2;

        der(Q_A_use1) = Q_flow_A_use1;
        der(Q_A_use2) = Q_flow_A_use2;

        der(E_A_input1) = E_flow_A_input1;
        der(E_A_use1) = E_flow_A_use1;
        der(E_A_input2) = E_flow_A_input2;
        der(E_A_use2) = E_flow_A_use2;

        der(Q_E_SHP_sor) = -(Q_flow_A_use1+
          Q_flow_A_use2)/
          (2*m_sorbent);
        der(Q_E_SHP_sor_ads) = -(Q_flow_A_use1+
          Q_flow_A_use2)/
          (2*m_sorbent +
          AdHT.summary.mass_hx_ads);
        der(Q_E_SHP_sor_ads_evp_cond) = -(Q_flow_A_use1+
          Q_flow_A_use2)/
          (2*m_sorbent +
          AdHT.summary.mass_hx_ads +
          AdHT.summary.mass_hx_evap +
          AdHT.summary.mass_hx_cond);

        //
        // Connection of signals
        //
        connect(VFlowInput_ads1.y, adsorberBedOneInlet.V_flow_input) annotation (
            Line(points={{-79,-10},{-76,-10},{-76,-13},{-61.2,-13}}, color={0,0,127}));
        connect(VFlowInput_ads2.y, adsorberBedTwoInlet.V_flow_input) annotation (
            Line(points={{79,-10},{74,-10},{74,-13},{61.2,-13}}, color={0,0,127}));
        connect(AdHT.statusValveEvaporator_adsorberBedOne, EvaporatorInput_ads1.y)
          annotation (Line(points={{-9,-33},{-9,-44},{-16,-44},{-16,-49}}, color={0,
                0,127}));
        connect(CondenserInput_ads1.y, AdHT.statusValveCondenser_adsorberBedOne)
          annotation (Line(points={{-24,-49},{-24,-40},{-15,-40},{-15,-33}}, color={
                0,0,127}));
        connect(AdHT.statusValveEvaporator_adsorberBedTwo, EvaporatorInput_ads2.y)
          annotation (Line(points={{9,-33},{9,-44},{16,-44},{16,-49}}, color={0,0,127}));
        connect(AdHT.statusValveCondenser_adsorberBedTwo, CondenserInput_ads2.y)
          annotation (Line(points={{15,-33},{15,-40},{24,-40},{24,-49}}, color={0,0,
                127}));
        connect(TInput_ads1.y, adsorberBedOneInlet.T_input) annotation (Line(points=
               {{-79,-24},{-76,-24},{-76,-21},{-61.2,-21}}, color={0,0,127}));
        connect(TInput_ads2.y, adsorberBedTwoInlet.T_input) annotation (Line(points=
               {{79,-24},{74,-24},{74,-21},{61.2,-21}}, color={0,0,127}));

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
</html>",       info="<html>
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
      end TwoBedAdHT;

      model TwoBedAdHT_HR
        "Model of a two-bed adsorption heat transformer with heat recovery"

        //
        // Definition of inputs
        //
        input Real activateAdsorberVolumeFlow_ads1(start=0)
          "Status of volume flow rate"
          annotation (Dialog(tab="General", group="Inputs"));
        input Real openEvaporator_ads1(start=1)
          "Status of valve between evaporator and adsorber"
          annotation (Dialog(tab="General", group="Inputs"));
        input Real openCondenser_ads1(start=0)
          "Status of valve between adsorber and condenser"
          annotation (Dialog(tab="General", group="Inputs"));
        input Modelica.SIunits.Temperature T_input_ads1(start=388.15)
          "Input temperature of adsorber"
          annotation (Dialog(tab="General", group="Inputs"));

        input Real activateAdsorberVolumeFlow_ads2(start=0)
          "Status of volume flow rate"
          annotation (Dialog(tab="General", group="Inputs"));
        input Real openEvaporator_ads2(start=0)
          "Status of valve between evaporator and adsorber"
          annotation (Dialog(tab="General", group="Inputs"));
        input Real openCondenser_ads2(start=1)
          "Status of valve between adsorber and condenser"
          annotation (Dialog(tab="General", group="Inputs"));
        input Modelica.SIunits.Temperature T_input_ads2(start=388.15)
          "Input temperature of adsorber"
          annotation (Dialog(tab="General", group="Inputs"));

        //
        // Definition of the AdHT model
        //
        extends
          TransHeat.Publications.AdsorptionHeatTransformer.HPC2021_AdHT_RecoverySchemes.BaseClasses.PartialTwoBedAdHT(
          EvaporatorInput_ads1(y=openEvaporator_ads1),
          CondenserInput_ads1(y=openCondenser_ads1),
          redeclare
            TransHeat.Applications.AdsorptionHeatTransformer.ModelicaMediaLibrary.TwoBedHeatTransformer
            AdHT(
            redeclare final model WorkingPair =
                Media.WorkingPair.SingleComponent.Modelica_VLE.H2O_Silicagel123_Schawe
                (type_isotherm=TransHeat.Internals.Types.Isotherm.Inverse),
            redeclare final package Medium_VLE =
                Modelica.Media.Water.WaterIF97_ph,
            redeclare final package Medium_evap_Liquid = Medium_Liquid,
            redeclare final package Medium_cond_Liquid = Medium_Liquid,
            redeclare final package Medium_ads_Liquid = Medium_Liquid,
            redeclare final model Solid_evap =
                Media.SolidMediaDefinition.SimpleSolidMediaDefinition.Copper,
            redeclare final model Solid_cond =
                Media.SolidMediaDefinition.SimpleSolidMediaDefinition.Copper),
          redeclare Components.Boundaries.ModelicaMediaLibrary.LiquidBoundary
            condenserInlet(redeclare final package Medium = Medium_Liquid),
          redeclare Components.Boundaries.ModelicaMediaLibrary.LiquidBoundary
            condenserOutlet(redeclare final package Medium = Medium_Liquid),
          redeclare Components.Boundaries.ModelicaMediaLibrary.LiquidBoundary
            adsorberBedOneOutlet(redeclare final package Medium = Medium_Liquid),

          redeclare Components.Boundaries.ModelicaMediaLibrary.LiquidBoundary
            adsorberBedOneInlet(
            boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.MassFlow,

            boundaryType_S=TransHeat.Internals.Types.BoundaryStream.SpecificEnthalpy,

            use_mFlowInput=true,
            use_xiInput=false,
            use_hInput=true,
            use_VFlowInput=false,
            use_TInput=false,
            redeclare final package Medium = Medium_Liquid),
          redeclare Components.Boundaries.ModelicaMediaLibrary.LiquidBoundary
            evaporatorInlet(redeclare final package Medium = Medium_Liquid),
          redeclare Components.Boundaries.ModelicaMediaLibrary.LiquidBoundary
            evaporatorOutlet(redeclare final package Medium = Medium_Liquid),
          redeclare Components.Boundaries.ModelicaMediaLibrary.LiquidBoundary
            adsorberBedTwoOutlet(redeclare final package Medium = Medium_Liquid),

          redeclare Components.Boundaries.ModelicaMediaLibrary.LiquidBoundary
            adsorberBedTwoInlet(
            boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.MassFlow,

            boundaryType_S=TransHeat.Internals.Types.BoundaryStream.SpecificEnthalpy,

            use_mFlowInput=true,
            use_hInput=true,
            use_VFlowInput=false,
            use_TInput=false,
            redeclare final package Medium = Medium_Liquid),
          EvaporatorInput_ads2(y=openEvaporator_ads2),
          CondenserInput_ads2(y=openCondenser_ads2));

        //
        // Definition of paramters
        //
      //     replaceable package Medium_Liquid =
      //       Modelica.Media.Water.ConstantPropertyLiquidWater
      //       annotation (choicesAllMatching=true);
          replaceable package Medium_Liquid =
            Modelica.Media.Water.WaterIF97_R1pT
            annotation (choicesAllMatching=true);

      protected
        final parameter Modelica.SIunits.Density d_liq_recovery=
          Medium_Liquid.density_pT(p=10*1e5, T=(T_med+T_hot)/2)
          "Density of heat transfer fluid during recovery phase (i.e., introduced to
    avoid nonlinear system of equations";

        //
        // Definition of boundaries
        //
      protected
        Modelica.Blocks.Sources.RealExpression MFlowInput_ads1(y=if noEvent(
          openEvaporator_ads1 < 0.5 and openCondenser_ads1 < 0.5) then -scale_ads*
          V_flow_des*d_liq_recovery else -scale_ads*
          activateAdsorberVolumeFlow_ads1*(openEvaporator_ads1*V_flow_ads +
          openCondenser_ads1*V_flow_des)*
          Medium_Liquid.density_pT(p=adsorberBedOneInlet.port.p, T=T_input_ads1))
          "Mass flow input"
          annotation (Placement(transformation(extent={{-100,-20},{-80,0}})));
        Modelica.Blocks.Sources.RealExpression hInput_ads1(y=if noEvent(
          openEvaporator_ads1 < 0.5 and openCondenser_ads1 < 0.5) then
          Medium_Liquid.specificEnthalpy(AdHT.adsorberBedTwo.liquidHeatExchanger.stateProperties_portB)
          else
          Medium_Liquid.specificEnthalpy_pT(p=adsorberBedOneInlet.port.p, T=T_input_ads1))
          "Specific enthalpy input"
          annotation (Placement(transformation(extent={{-100,-8},{-80,-28}})));
        Modelica.Blocks.Sources.RealExpression hInput_ads2(y=if noEvent(
          openEvaporator_ads2 < 0.5 and openCondenser_ads2 < 0.5) then
          Medium_Liquid.specificEnthalpy(AdHT.adsorberBedOne.liquidHeatExchanger.stateProperties_portB)
          else
          Medium_Liquid.specificEnthalpy_pT(p=adsorberBedTwoInlet.port.p, T=T_input_ads2))
          "Specific enthalpy input"
          annotation (Placement(transformation(extent={{100,-8},{80,-28}})));
        Modelica.Blocks.Sources.RealExpression MFlowInput_ads2(y=if noEvent(
          openEvaporator_ads2 < 0.5 and openCondenser_ads2 < 0.5) then
          -scale_ads*V_flow_des*d_liq_recovery else -scale_ads*
          activateAdsorberVolumeFlow_ads2*(openEvaporator_ads2*V_flow_ads +
          openCondenser_ads2*V_flow_des)*
          Medium_Liquid.density_pT(p=adsorberBedTwoInlet.port.p, T=T_input_ads2))
          "Mass flow input"
        annotation (Placement(transformation(extent={{100,-20},{80,0}})));

        //
        // Definition of variables
        //
      public
        Real aux = AdHT.summary.evaporator.DH_liquid * COP_min * T_amb * T_low *
          T_med * T_hot * DT_SHC
          "Auxillary variable to see variables in MoBA MUSCOD";

        Modelica.SIunits.Energy E_E(start=0, fixed=true)
          "Integrated exergy flow of evaporator";
        Modelica.SIunits.Energy E_C(start=0, fixed=true)
          "Integrated exergy flow of condenser";
        Modelica.SIunits.Energy E_A2(start=0, fixed=true)
          "Integrated exergy flow of adsorber 1";
        Modelica.SIunits.Energy E_A1(start=0, fixed=true)
          "Integrated exergy flow of adsorber 2";

        Modelica.SIunits.Energy Q_A_use1(start=0, fixed=true)
          "Useful heat provided by adsorber during adsorption";
        Modelica.SIunits.Energy Q_A_use2(start=0, fixed=true)
          "Useful heat provided by adsorber during adsorption";

        Modelica.SIunits.Energy E_A_input1(start=0, fixed=true)
          "Provided exergy to adsorber for desorption";
        Modelica.SIunits.Energy E_A_use1(start=0, fixed=true)
          "Useful exergy provided by adsorber during adsorption";
        Modelica.SIunits.Energy E_A_input2(start=0, fixed=true)
          "Provided exergy to adsorber for desorption";
        Modelica.SIunits.Energy E_A_use2(start=0, fixed=true)
          "Useful exergy provided by adsorber during adsorption";

        Real Q_E_SHP_sor(unit="J/kg", start=0, fixed=true)
          "Integrated useful heat flows of adsorbers for SHP_sor";
        Real Q_E_SHP_sor_ads(unit="J/kg", start=0, fixed=true)
          "Integrated useful heat flows of adsorbers for SHP_sor_ads";
        Real Q_E_SHP_sor_ads_evp_cond(unit="J/kg", start=0, fixed=true)
          "Integrated useful heat flows of adsorbers for SHP_sor_ads_evp_cond";

        Real COP(unit="J/J") = -(Q_A_use1 + Q_A_use2) /
          (AdHT.summary.Q_A_ads1_input+
           AdHT.summary.Q_A_ads2_input+
           AdHT.summary.Q_E+
           Modelica.Constants.small)
          "Exergy coefficient of performance";

        Real COP_ex(unit="J/J") = -(E_A_use1 + E_A_use2) /
          (E_A_input1+E_A_input2+E_E+Modelica.Constants.small)
          "Exergy coefficient of performance";

        Modelica.SIunits.HeatFlowRate E_flow_E=
          AdHT.summary.evaporator.DH_liquid -
          AdHT.summary.evaporator.m_flow_liq_inlet*T_amb*(
          Medium_Liquid.specificEntropy(
            AdHT.evaporator.heatExchangerTubes.stateProperties_portA) -
          Medium_Liquid.specificEntropy(
            AdHT.evaporator.heatExchangerTubes.stateProperties_portB))
          "Evaporator exergy flow rate: Positive value = From liquid into wall";

        Modelica.SIunits.HeatFlowRate E_flow_C=
          AdHT.summary.condenser.DH_liquid -
          AdHT.summary.condenser.m_flow_liq_inlet*T_amb*(
          Medium_Liquid.specificEntropy(
            AdHT.condenser.heatExchangerTubes.stateProperties_portA) -
          Medium_Liquid.specificEntropy(
            AdHT.condenser.heatExchangerTubes.stateProperties_portB))
          "Condenser exergy flow rate: Positive value = From liquid into wall";

        Modelica.SIunits.HeatFlowRate E_flow_A1=
          AdHT.summary.adsorberBedOne.DH_liquid -
          AdHT.summary.adsorberBedOne.m_flow_liq_inlet*T_amb*(
          Medium_Liquid.specificEntropy(
            AdHT.adsorberBedOne.liquidHeatExchanger.stateProperties_portA) -
          Medium_Liquid.specificEntropy(
            AdHT.adsorberBedOne.liquidHeatExchanger.stateProperties_portB))
          "Exergy flow rate of adsorber: Positive value = From liquid into wall";

        Modelica.SIunits.HeatFlowRate E_flow_A2=
          AdHT.summary.adsorberBedTwo.DH_liquid -
          AdHT.summary.adsorberBedTwo.m_flow_liq_inlet*T_amb*(
          Medium_Liquid.specificEntropy(
            AdHT.adsorberBedTwo.liquidHeatExchanger.stateProperties_portA) -
          Medium_Liquid.specificEntropy(
            AdHT.adsorberBedTwo.liquidHeatExchanger.stateProperties_portB))
          "Exergy flow rate of adsorber: Positive value = From liquid into wall";

        Modelica.SIunits.HeatFlowRate Q_flow_A_use1=
          if noEvent(AdHT.summary.adsorberBedOne.DH_liquid < 0 and openEvaporator_ads1 > 0.5 and AdHT.summary.adsorberBedOne.T_liq_outlet > T_hot)
          then AdHT.summary.adsorberBedOne.DH_liquid else 0
          "Heat flow rate of adsorber: Positive value = From wall into liquid";

        Modelica.SIunits.HeatFlowRate Q_flow_A_use2=
          if noEvent(AdHT.summary.adsorberBedTwo.DH_liquid < 0 and openEvaporator_ads2 > 0.5 and AdHT.summary.adsorberBedTwo.T_liq_outlet > T_hot)
          then AdHT.summary.adsorberBedTwo.DH_liquid else 0
          "Heat flow rate of adsorber: Positive value = From wall into liquid";

        Modelica.SIunits.HeatFlowRate E_flow_A_input1=
          if noEvent(AdHT.summary.adsorberBedOne.DH_liquid > 0 and openCondenser_ads1 > 0.5)
          then E_flow_A1 else 0
          "Exergy flow rate of adsorber: Positive value = From liquid into wall";

        Modelica.SIunits.HeatFlowRate E_flow_A_use1=
          if noEvent(AdHT.summary.adsorberBedOne.DH_liquid < 0 and openEvaporator_ads1 > 0.5 and AdHT.summary.adsorberBedOne.T_liq_outlet > T_hot)
          then E_flow_A1 else 0
          "Exergy flow rate of adsorber: Positive value = From wall into liquid";

        Modelica.SIunits.HeatFlowRate E_flow_A_input2=
          if noEvent(AdHT.summary.adsorberBedTwo.DH_liquid > 0 and openCondenser_ads2 > 0.5)
          then E_flow_A2 else 0
          "Exergy flow rate of adsorber: Positive value = From liquid into wall";

        Modelica.SIunits.HeatFlowRate E_flow_A_use2=
          if noEvent(AdHT.summary.adsorberBedTwo.DH_liquid < 0 and openEvaporator_ads2 > 0.5 and AdHT.summary.adsorberBedTwo.T_liq_outlet > T_hot)
          then E_flow_A2 else 0
          "Exergy flow rate of adsorber: Positive value = From wall into liquid";

      equation
        //
        // Calculation of energies
        //
        der(E_E) = E_flow_E;
        der(E_C) = E_flow_C;
        der(E_A1) = E_flow_A1;
        der(E_A2) = E_flow_A2;

        der(Q_A_use1) = Q_flow_A_use1;
        der(Q_A_use2) = Q_flow_A_use2;

        der(E_A_input1) = E_flow_A_input1;
        der(E_A_use1) = E_flow_A_use1;
        der(E_A_input2) = E_flow_A_input2;
        der(E_A_use2) = E_flow_A_use2;

        der(Q_E_SHP_sor) = -(Q_flow_A_use1+
          Q_flow_A_use2)/
          (2*m_sorbent);
        der(Q_E_SHP_sor_ads) = -(Q_flow_A_use1+
          Q_flow_A_use2)/
          (2*m_sorbent +
          AdHT.summary.mass_hx_ads);
        der(Q_E_SHP_sor_ads_evp_cond) = -(Q_flow_A_use1+
          Q_flow_A_use2)/
          (2*m_sorbent +
          AdHT.summary.mass_hx_ads +
          AdHT.summary.mass_hx_evap +
          AdHT.summary.mass_hx_cond);

        //
        // Connection of signals
        //
        connect(AdHT.statusValveEvaporator_adsorberBedOne, EvaporatorInput_ads1.y)
          annotation (Line(points={{-9,-33},{-9,-44},{-16,-44},{-16,-49}}, color={0,
                0,127}));
        connect(CondenserInput_ads1.y, AdHT.statusValveCondenser_adsorberBedOne)
          annotation (Line(points={{-24,-49},{-24,-40},{-15,-40},{-15,-33}}, color={
                0,0,127}));
        connect(AdHT.statusValveEvaporator_adsorberBedTwo, EvaporatorInput_ads2.y)
          annotation (Line(points={{9,-33},{9,-44},{16,-44},{16,-49}}, color={0,0,127}));
        connect(AdHT.statusValveCondenser_adsorberBedTwo, CondenserInput_ads2.y)
          annotation (Line(points={{15,-33},{15,-40},{24,-40},{24,-49}}, color={0,0,
                127}));
        connect(hInput_ads1.y, adsorberBedOneInlet.h_input)
          annotation (Line(points={{-79,-18},{-61.2,-18}}, color={0,0,127}));
        connect(MFlowInput_ads2.y, adsorberBedTwoInlet.m_flow_input)
          annotation (Line(points={{79,-10},{61.2,-10}}, color={0,0,127}));
        connect(hInput_ads2.y, adsorberBedTwoInlet.h_input)
          annotation (Line(points={{79,-18},{61.2,-18}}, color={0,0,127}));
        connect(MFlowInput_ads1.y, adsorberBedOneInlet.m_flow_input)
          annotation (Line(points={{-79,-10},{-61.2,-10}}, color={0,0,127}));
        annotation (Documentation(revisions="<html>
<ul>
  <li>
  January 28, 2021, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>",       info="<html>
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
      end TwoBedAdHT_HR;

      model TwoBedAdHT_MR
        "Model of a two-bed adsorption heat transformer with mass recovery"
        extends TwoBedAdHT(AdHT(
          final allow_massRecovery=true,
          redeclare final model MassTransfer_massRecovery =
                TransHeat.Components.MassTransfers.TransportPhenomena.LoadingDriven.Glueckauf
                (
                m_sorbent=m_sorbent,
                r_sorbent=geometryModel.r_sorbent,
                D=(D_ads + D_des)/2)));

        //
        // Definition of inputs
        //
        input Real massRecovery(start=0)
          "Status of valve between adsorebrs"
          annotation (Dialog(tab="General", group="Inputs"));

        //
        // Definition of boundaries
        //
      protected
        Modelica.Blocks.Sources.RealExpression massRecoveryInput(y=massRecovery)
          "Status of mass recovery valve" annotation (Placement(transformation(
              extent={{-10,10},{10,-10}},
              rotation=90,
              origin={0,-80})));

      equation
        //
        // Connections of signals
        //
        connect(massRecoveryInput.y, AdHT.statusValveMassRecovery_adsorberBedOne)
          annotation (Line(points={{0,-69},{0,-40},{-3,-40},{-3,-33}}, color={0,0,127}));
        connect(AdHT.statusValveMassRecovery_adsorberBedTwo, AdHT.statusValveMassRecovery_adsorberBedOne)
          annotation (Line(points={{3,-33},{3,-40},{-3,-40},{-3,-33}}, color={0,0,127}));
        annotation (Documentation(revisions="<html>
<ul>
  <li>
  January 28, 2021, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>",       info="<html>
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
      end TwoBedAdHT_MR;

      model TwoBedAdHT_HMR
        "Model of a two-bed adsorption heat transformer with heat and mass recovery"
        extends TwoBedAdHT_HR(AdHT(
          final allow_massRecovery=true,
          redeclare final model MassTransfer_massRecovery =
                TransHeat.Components.MassTransfers.TransportPhenomena.LoadingDriven.Glueckauf
                (
                m_sorbent=m_sorbent,
                r_sorbent=geometryModel.r_sorbent,
                D=(D_ads + D_des)/2)));

        //
        // Definition of inputs
        //
        input Real massRecovery(start=0)
          "Status of valve between adsorebrs"
          annotation (Dialog(tab="General", group="Inputs"));

        //
        // Definition of boundaries
        //
      protected
        Modelica.Blocks.Sources.RealExpression massRecoveryInput(y=massRecovery)
          "Status of mass recovery valve" annotation (Placement(transformation(
              extent={{-10,10},{10,-10}},
              rotation=90,
              origin={0,-80})));

      equation
        //
        // Connections of signals
        //
        connect(massRecoveryInput.y, AdHT.statusValveMassRecovery_adsorberBedOne)
          annotation (Line(points={{0,-69},{0,-40},{-3,-40},{-3,-33}}, color={0,0,127}));
        connect(AdHT.statusValveMassRecovery_adsorberBedTwo, AdHT.statusValveMassRecovery_adsorberBedOne)
          annotation (Line(points={{3,-33},{3,-40},{-3,-40},{-3,-33}}, color={0,0,127}));
        annotation (Documentation(revisions="<html>
<ul>
  <li>
  January 28, 2021, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>",       info="<html>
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
      end TwoBedAdHT_HMR;
    annotation (Documentation(revisions="<html>
<ul>
  <li>
  January 28, 2021, by Mirko Engelpracht:<br/>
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
    end ModelicaMediaLibrary;

    package TILMediaLibrary "Package containing models based on the TILMedia library"
    extends Internals.ClassTypes.ModelPackage;

      model TwoBedAdHT
        "Model of a two-bed adsorption heat transformer"

        //
        // Definition of inputs
        //
        input Real activateAdsorberVolumeFlow_ads1(start=0)
          "Status of volume flow rate"
          annotation (Dialog(tab="General", group="Inputs"));
        input Real openEvaporator_ads1(start=1)
          "Status of valve between evaporator and adsorber"
          annotation (Dialog(tab="General", group="Inputs"));
        input Real openCondenser_ads1(start=0)
          "Status of valve between adsorber and condenser"
          annotation (Dialog(tab="General", group="Inputs"));
        input Modelica.SIunits.Temperature T_input_ads1(start=388.15)
          "Input temperature of adsorber"
          annotation (Dialog(tab="General", group="Inputs"));

        input Real activateAdsorberVolumeFlow_ads2(start=0)
          "Status of volume flow rate"
          annotation (Dialog(tab="General", group="Inputs"));
        input Real openEvaporator_ads2(start=0)
          "Status of valve between evaporator and adsorber"
          annotation (Dialog(tab="General", group="Inputs"));
        input Real openCondenser_ads2(start=1)
          "Status of valve between adsorber and condenser"
          annotation (Dialog(tab="General", group="Inputs"));
        input Modelica.SIunits.Temperature T_input_ads2(start=388.15)
          "Input temperature of adsorber"
          annotation (Dialog(tab="General", group="Inputs"));

        //
        // Definition of the AdHT model
        //
        extends
          TransHeat.Publications.AdsorptionHeatTransformer.HPC2021_AdHT_RecoverySchemes.BaseClasses.PartialTwoBedAdHT(
          EvaporatorInput_ads1(y=openEvaporator_ads1),
          CondenserInput_ads1(y=openCondenser_ads1),
          redeclare
            Applications.AdsorptionHeatTransformer.TILMediaLibrary.TwoBedHeatTransformer
            AdHT(
            redeclare final TILMedia.VLEFluidTypes.TILMedia_Water Medium_VLE,
            redeclare final TILMedia.LiquidTypes.TILMedia_Water
              Medium_evap_Liquid,
            redeclare final TILMedia.LiquidTypes.TILMedia_Water
              Medium_cond_Liquid,
            redeclare final TILMedia.LiquidTypes.TILMedia_Water
              Medium_ads_Liquid,
            redeclare final model Solid_evap =
                TILMedia.SolidTypes.TILMedia_Copper,
            redeclare final model Solid_cond =
                TILMedia.SolidTypes.TILMedia_Copper,
            redeclare final model WorkingPair =
                Media.WorkingPair.SingleComponent.Modelica_VLE.H2O_Silicagel123_Schawe
                (type_isotherm=TransHeat.Internals.Types.Isotherm.Inverse)),
          redeclare Components.Boundaries.TILMediaLibrary.LiquidBoundary
            condenserInlet(redeclare final TILMedia.LiquidTypes.TILMedia_Water
              Medium),
          redeclare Components.Boundaries.TILMediaLibrary.LiquidBoundary
            condenserOutlet(redeclare final TILMedia.LiquidTypes.TILMedia_Water
              Medium),
          redeclare Components.Boundaries.TILMediaLibrary.LiquidBoundary
            adsorberBedOneOutlet(redeclare final
              TILMedia.LiquidTypes.TILMedia_Water Medium),
          redeclare Components.Boundaries.TILMediaLibrary.LiquidBoundary
            adsorberBedOneInlet(redeclare final
              TILMedia.LiquidTypes.TILMedia_Water Medium),
          redeclare Components.Boundaries.TILMediaLibrary.LiquidBoundary
            evaporatorInlet(redeclare final TILMedia.LiquidTypes.TILMedia_Water
              Medium),
          redeclare Components.Boundaries.TILMediaLibrary.LiquidBoundary
            evaporatorOutlet(redeclare final
              TILMedia.LiquidTypes.TILMedia_Water Medium),
          redeclare Components.Boundaries.TILMediaLibrary.LiquidBoundary
            adsorberBedTwoOutlet(redeclare final
              TILMedia.LiquidTypes.TILMedia_Water Medium),
          redeclare Components.Boundaries.TILMediaLibrary.LiquidBoundary
            adsorberBedTwoInlet(redeclare final
              TILMedia.LiquidTypes.TILMedia_Water Medium),
          EvaporatorInput_ads2(y=openEvaporator_ads2),
          CondenserInput_ads2(y=openCondenser_ads2));

        //
        // Definition of boundaries
        //
      protected
        Modelica.Blocks.Sources.RealExpression VFlowInput_ads1(y=-scale_ads*
              activateAdsorberVolumeFlow_ads1*(openEvaporator_ads1*V_flow_ads +
              openCondenser_ads1*V_flow_des))
          "Volume flow input"
          annotation (Placement(transformation(extent={{-100,-20},{-80,0}})));
        Modelica.Blocks.Sources.RealExpression TInput_ads1(y=T_input_ads1)
          "Temperature input"
          annotation (Placement(transformation(extent={{-100,-14},{-80,-34}})));
        Modelica.Blocks.Sources.RealExpression TInput_ads2(y=T_input_ads2)
          "Temperature input"
          annotation (Placement(transformation(extent={{100,-14},{80,-34}})));
        Modelica.Blocks.Sources.RealExpression VFlowInput_ads2(y=-scale_ads*
              activateAdsorberVolumeFlow_ads2*(openEvaporator_ads2*V_flow_ads +
              openCondenser_ads2*V_flow_des))
          "Volume flow input"
          annotation (Placement(transformation(extent={{100,-20},{80,0}})));

        //
        // Definition of variables
        //
      public
        Real aux = AdHT.summary.evaporator.DH_liquid * COP_min * T_amb * T_low *
          T_med * T_hot * DT_SHC
          "Auxillary variable to see variables in MoBA MUSCOD";

        Modelica.SIunits.Energy E_E(start=0, fixed=true)
          "Integrated exergy flow of evaporator";
        Modelica.SIunits.Energy E_C(start=0, fixed=true)
          "Integrated exergy flow of condenser";
        Modelica.SIunits.Energy E_A2(start=0, fixed=true)
          "Integrated exergy flow of adsorber 1";
        Modelica.SIunits.Energy E_A1(start=0, fixed=true)
          "Integrated exergy flow of adsorber 2";

        Modelica.SIunits.Energy Q_A_use1(start=0, fixed=true)
          "Useful heat provided by adsorber during adsorption";
        Modelica.SIunits.Energy Q_A_use2(start=0, fixed=true)
          "Useful heat provided by adsorber during adsorption";

        Modelica.SIunits.Energy E_A_input1(start=0, fixed=true)
          "Provided exergy to adsorber for desorption";
        Modelica.SIunits.Energy E_A_use1(start=0, fixed=true)
          "Useful exergy provided by adsorber during adsorption";
        Modelica.SIunits.Energy E_A_input2(start=0, fixed=true)
          "Provided exergy to adsorber for desorption";
        Modelica.SIunits.Energy E_A_use2(start=0, fixed=true)
          "Useful exergy provided by adsorber during adsorption";

        Real Q_E_SHP_sor(unit="J/kg", start=0, fixed=true)
          "Integrated useful heat flows of adsorbers for SHP_sor";
        Real Q_E_SHP_sor_ads(unit="J/kg", start=0, fixed=true)
          "Integrated useful heat flows of adsorbers for SHP_sor_ads";
        Real Q_E_SHP_sor_ads_evp_cond(unit="J/kg", start=0, fixed=true)
          "Integrated useful heat flows of adsorbers for SHP_sor_ads_evp_cond";

        Real COP(unit="J/J") = -(Q_A_use1 + Q_A_use2) /
          (AdHT.summary.Q_A_ads1_input+
           AdHT.summary.Q_A_ads2_input+
           AdHT.summary.Q_E+
           Modelica.Constants.small)
          "Exergy coefficient of performance";

        Real COP_ex(unit="J/J") = -(E_A_use1 + E_A_use2) /
          (E_A_input1+E_A_input2+E_E+Modelica.Constants.small)
          "Exergy coefficient of performance";

        Modelica.SIunits.HeatFlowRate E_flow_E=
          AdHT.summary.evaporator.DH_liquid -
          AdHT.summary.evaporator.m_flow_liq_inlet*T_amb*(
          AdHT.evaporator.heatExchangerTubes.stateProperties_portA.s -
          AdHT.evaporator.heatExchangerTubes.stateProperties_portB.s)
          "Evaporator exergy flow rate: Positive value = From liquid into wall";

        Modelica.SIunits.HeatFlowRate E_flow_C=
          AdHT.summary.condenser.DH_liquid -
          AdHT.summary.condenser.m_flow_liq_inlet*T_amb*(
          AdHT.condenser.heatExchangerTubes.stateProperties_portA.s -
          AdHT.condenser.heatExchangerTubes.stateProperties_portB.s)
          "Condenser exergy flow rate: Positive value = From liquid into wall";

        Modelica.SIunits.HeatFlowRate E_flow_A1=
          AdHT.summary.adsorberBedOne.DH_liquid -
          AdHT.summary.adsorberBedOne.m_flow_liq_inlet*T_amb*(
          AdHT.adsorberBedOne.liquidHeatExchanger.stateProperties_portA.s -
          AdHT.adsorberBedOne.liquidHeatExchanger.stateProperties_portB.s)
          "Exergy flow rate of adsorber: Positive value = From liquid into wall";

        Modelica.SIunits.HeatFlowRate E_flow_A2=
          AdHT.summary.adsorberBedTwo.DH_liquid -
          AdHT.summary.adsorberBedTwo.m_flow_liq_inlet*T_amb*(
          AdHT.adsorberBedTwo.liquidHeatExchanger.stateProperties_portA.s -
          AdHT.adsorberBedTwo.liquidHeatExchanger.stateProperties_portB.s)
          "Exergy flow rate of adsorber: Positive value = From liquid into wall";

        Modelica.SIunits.HeatFlowRate Q_flow_A_use1=
          if noEvent(AdHT.summary.adsorberBedOne.DH_liquid < 0 and openEvaporator_ads1 > 0.5 and AdHT.summary.adsorberBedOne.T_liq_outlet > T_hot)
          then AdHT.summary.adsorberBedOne.DH_liquid else 0
          "Heat flow rate of adsorber: Positive value = From wall into liquid";

        Modelica.SIunits.HeatFlowRate Q_flow_A_use2=
          if noEvent(AdHT.summary.adsorberBedTwo.DH_liquid < 0 and openEvaporator_ads2 > 0.5 and AdHT.summary.adsorberBedTwo.T_liq_outlet > T_hot)
          then AdHT.summary.adsorberBedTwo.DH_liquid else 0
          "Heat flow rate of adsorber: Positive value = From wall into liquid";

        Modelica.SIunits.HeatFlowRate E_flow_A_input1=
          if noEvent(AdHT.summary.adsorberBedOne.DH_liquid > 0 and openCondenser_ads1 > 0.5)
          then E_flow_A1 else 0
          "Exergy flow rate of adsorber: Positive value = From liquid into wall";

        Modelica.SIunits.HeatFlowRate E_flow_A_use1=
          if noEvent(AdHT.summary.adsorberBedOne.DH_liquid < 0 and openEvaporator_ads1 > 0.5 and AdHT.summary.adsorberBedOne.T_liq_outlet > T_hot)
          then E_flow_A1 else 0
          "Exergy flow rate of adsorber: Positive value = From wall into liquid";

        Modelica.SIunits.HeatFlowRate E_flow_A_input2=
          if noEvent(AdHT.summary.adsorberBedTwo.DH_liquid > 0 and openCondenser_ads2 > 0.5)
          then E_flow_A2 else 0
          "Exergy flow rate of adsorber: Positive value = From liquid into wall";

        Modelica.SIunits.HeatFlowRate E_flow_A_use2=
          if noEvent(AdHT.summary.adsorberBedTwo.DH_liquid < 0 and openEvaporator_ads2 > 0.5 and AdHT.summary.adsorberBedTwo.T_liq_outlet > T_hot)
          then E_flow_A2 else 0
          "Exergy flow rate of adsorber: Positive value = From wall into liquid";

      equation
        //
        // Calculation of energies
        //
        der(E_E) = E_flow_E;
        der(E_C) = E_flow_C;
        der(E_A1) = E_flow_A1;
        der(E_A2) = E_flow_A2;

        der(Q_A_use1) = Q_flow_A_use1;
        der(Q_A_use2) = Q_flow_A_use2;

        der(E_A_input1) = E_flow_A_input1;
        der(E_A_use1) = E_flow_A_use1;
        der(E_A_input2) = E_flow_A_input2;
        der(E_A_use2) = E_flow_A_use2;

        der(Q_E_SHP_sor) = -(Q_flow_A_use1+
          Q_flow_A_use2)/
          (2*m_sorbent);
        der(Q_E_SHP_sor_ads) = -(Q_flow_A_use1+
          Q_flow_A_use2)/
          (2*m_sorbent +
          AdHT.summary.mass_hx_ads);
        der(Q_E_SHP_sor_ads_evp_cond) = -(Q_flow_A_use1+
          Q_flow_A_use2)/
          (2*m_sorbent +
          AdHT.summary.mass_hx_ads +
          AdHT.summary.mass_hx_evap +
          AdHT.summary.mass_hx_cond);

        //
        // Connection of signals
        //
        connect(VFlowInput_ads1.y, adsorberBedOneInlet.V_flow_input) annotation (
            Line(points={{-79,-10},{-76,-10},{-76,-13},{-61.2,-13}}, color={0,0,127}));
        connect(VFlowInput_ads2.y, adsorberBedTwoInlet.V_flow_input) annotation (
            Line(points={{79,-10},{74,-10},{74,-13},{61.2,-13}}, color={0,0,127}));
        connect(AdHT.statusValveEvaporator_adsorberBedOne, EvaporatorInput_ads1.y)
          annotation (Line(points={{-9,-33},{-9,-44},{-16,-44},{-16,-49}}, color={0,
                0,127}));
        connect(CondenserInput_ads1.y, AdHT.statusValveCondenser_adsorberBedOne)
          annotation (Line(points={{-24,-49},{-24,-40},{-15,-40},{-15,-33}}, color={
                0,0,127}));
        connect(AdHT.statusValveEvaporator_adsorberBedTwo, EvaporatorInput_ads2.y)
          annotation (Line(points={{9,-33},{9,-44},{16,-44},{16,-49}}, color={0,0,127}));
        connect(AdHT.statusValveCondenser_adsorberBedTwo, CondenserInput_ads2.y)
          annotation (Line(points={{15,-33},{15,-40},{24,-40},{24,-49}}, color={0,0,
                127}));
        connect(TInput_ads1.y, adsorberBedOneInlet.T_input) annotation (Line(points=
               {{-79,-24},{-76,-24},{-76,-21},{-61.2,-21}}, color={0,0,127}));
        connect(TInput_ads2.y, adsorberBedTwoInlet.T_input) annotation (Line(points=
               {{79,-24},{74,-24},{74,-21},{61.2,-21}}, color={0,0,127}));

        annotation (Documentation(revisions="<html>
<ul>
  <li>
  January 28, 2021, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>",       info="<html>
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
      end TwoBedAdHT;

      model TwoBedAdHT_HR
        "Model of a two-bed adsorption heat transformer with heat recovery"

        //
        // Definition of inputs
        //
        input Real activateAdsorberVolumeFlow_ads1(start=0)
          "Status of volume flow rate"
          annotation (Dialog(tab="General", group="Inputs"));
        input Real openEvaporator_ads1(start=1)
          "Status of valve between evaporator and adsorber"
          annotation (Dialog(tab="General", group="Inputs"));
        input Real openCondenser_ads1(start=0)
          "Status of valve between adsorber and condenser"
          annotation (Dialog(tab="General", group="Inputs"));
        input Modelica.SIunits.Temperature T_input_ads1(start=388.15)
          "Input temperature of adsorber"
          annotation (Dialog(tab="General", group="Inputs"));

        input Real activateAdsorberVolumeFlow_ads2(start=0)
          "Status of volume flow rate"
          annotation (Dialog(tab="General", group="Inputs"));
        input Real openEvaporator_ads2(start=0)
          "Status of valve between evaporator and adsorber"
          annotation (Dialog(tab="General", group="Inputs"));
        input Real openCondenser_ads2(start=1)
          "Status of valve between adsorber and condenser"
          annotation (Dialog(tab="General", group="Inputs"));
        input Modelica.SIunits.Temperature T_input_ads2(start=388.15)
          "Input temperature of adsorber"
          annotation (Dialog(tab="General", group="Inputs"));

        //
        // Definition of the AdHT model
        //
        extends
          TransHeat.Publications.AdsorptionHeatTransformer.HPC2021_AdHT_RecoverySchemes.BaseClasses.PartialTwoBedAdHT(
          EvaporatorInput_ads1(y=openEvaporator_ads1),
          CondenserInput_ads1(y=openCondenser_ads1),
          redeclare
            Applications.AdsorptionHeatTransformer.TILMediaLibrary.TwoBedHeatTransformer
            AdHT(
            redeclare final TILMedia.VLEFluidTypes.TILMedia_Water Medium_VLE,
            redeclare final TILMedia.LiquidTypes.TILMedia_Water
              Medium_evap_Liquid,
            redeclare final TILMedia.LiquidTypes.TILMedia_Water
              Medium_cond_Liquid,
            redeclare final TILMedia.LiquidTypes.TILMedia_Water
              Medium_ads_Liquid,
            redeclare final model Solid_evap =
                TILMedia.SolidTypes.TILMedia_Copper,
            redeclare final model Solid_cond =
                TILMedia.SolidTypes.TILMedia_Copper,
            redeclare final model WorkingPair =
                Media.WorkingPair.SingleComponent.Modelica_VLE.H2O_Silicagel123_Schawe
                (type_isotherm=TransHeat.Internals.Types.Isotherm.Inverse)),
          redeclare Components.Boundaries.TILMediaLibrary.LiquidBoundary
            condenserInlet(redeclare final TILMedia.LiquidTypes.TILMedia_Water
              Medium),
          redeclare Components.Boundaries.TILMediaLibrary.LiquidBoundary
            condenserOutlet(redeclare final TILMedia.LiquidTypes.TILMedia_Water
              Medium),
          redeclare Components.Boundaries.TILMediaLibrary.LiquidBoundary
            adsorberBedOneOutlet(redeclare final
              TILMedia.LiquidTypes.TILMedia_Water Medium),
          redeclare Components.Boundaries.TILMediaLibrary.LiquidBoundary
            adsorberBedOneInlet(
            boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.MassFlow,

            boundaryType_S=TransHeat.Internals.Types.BoundaryStream.SpecificEnthalpy,

            use_mFlowInput=true,
            use_hInput=true,
            use_VFlowInput=false,
            use_TInput=false,
            redeclare final TILMedia.LiquidTypes.TILMedia_Water Medium),
          redeclare Components.Boundaries.TILMediaLibrary.LiquidBoundary
            evaporatorInlet(redeclare final TILMedia.LiquidTypes.TILMedia_Water
              Medium),
          redeclare Components.Boundaries.TILMediaLibrary.LiquidBoundary
            evaporatorOutlet(redeclare final
              TILMedia.LiquidTypes.TILMedia_Water Medium),
          redeclare Components.Boundaries.TILMediaLibrary.LiquidBoundary
            adsorberBedTwoOutlet(redeclare final
              TILMedia.LiquidTypes.TILMedia_Water Medium),
          redeclare Components.Boundaries.TILMediaLibrary.LiquidBoundary
            adsorberBedTwoInlet(
            boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.MassFlow,

            boundaryType_S=TransHeat.Internals.Types.BoundaryStream.SpecificEnthalpy,

            use_mFlowInput=true,
            use_hInput=true,
            use_VFlowInput=false,
            use_TInput=false,
            redeclare final TILMedia.LiquidTypes.TILMedia_Water Medium),
          EvaporatorInput_ads2(y=openEvaporator_ads2),
          CondenserInput_ads2(y=openCondenser_ads2));

        //
        // Definition of parameters
        //
        replaceable parameter TILMedia.LiquidTypes.TILMedia_Water Medium_Liquid
          constrainedby TILMedia.LiquidTypes.BaseLiquid
          "Liquid media";

      protected
        final parameter Modelica.SIunits.Density d_liq_recovery=
          TILMedia.LiquidFunctions.density_Txi(Medium_Liquid, (T_med+T_hot)/2)
          "Density of heat transfer fluid during recovery phase (i.e., introduced to
    avoid nonlinear system of equations";

        //
        // Definition of media models
        //
        TILMedia.Liquid_pT liquid_ads1_inlet(
          redeclare final TILMedia.LiquidTypes.TILMedia_Water liquidType,
          final computeTransportProperties=false,
          final p = adsorberBedOneInlet.port.p,
          final T = T_input_ads1)
          "Media model to calculate inlet properties of adsorber 1";

        TILMedia.Liquid_pT liquid_ads2_inlet(
          redeclare final TILMedia.LiquidTypes.TILMedia_Water liquidType,
          final computeTransportProperties=false,
          final p = adsorberBedTwoInlet.port.p,
          final T = T_input_ads2)
          "Media model to calculate inlet properties of adsorber 2";

        //
        // Definition of boundaries
        //
      protected
        Modelica.Blocks.Sources.RealExpression MFlowInput_ads1(y=if noEvent(
          openEvaporator_ads1 < 0.5 and openCondenser_ads1 < 0.5) then -scale_ads*
          V_flow_des*d_liq_recovery else -scale_ads*
          activateAdsorberVolumeFlow_ads1*(openEvaporator_ads1*V_flow_ads +
          openCondenser_ads1*V_flow_des)*liquid_ads1_inlet.d)
          "Mass flow input"
          annotation (Placement(transformation(extent={{-100,-20},{-80,0}})));
        Modelica.Blocks.Sources.RealExpression hInput_ads1(y=if noEvent(
          openEvaporator_ads1 < 0.5 and openCondenser_ads1 < 0.5) then
          AdHT.adsorberBedTwo.liquidHeatExchanger.stateProperties_portB.h
          else
          liquid_ads1_inlet.h)
          "Specific enthalpy input"
          annotation (Placement(transformation(extent={{-100,-8},{-80,-28}})));
        Modelica.Blocks.Sources.RealExpression hInput_ads2(y=if noEvent(
          openEvaporator_ads2 < 0.5 and openCondenser_ads2 < 0.5) then
          AdHT.adsorberBedOne.liquidHeatExchanger.stateProperties_portB.h
          else
          liquid_ads2_inlet.h)
          "Specific enthalpy input"
          annotation (Placement(transformation(extent={{100,-8},{80,-28}})));
        Modelica.Blocks.Sources.RealExpression MFlowInput_ads2(y=if noEvent(
          openEvaporator_ads2 < 0.5 and openCondenser_ads2 < 0.5) then
          -scale_ads*V_flow_des*d_liq_recovery else -scale_ads*
          activateAdsorberVolumeFlow_ads2*(openEvaporator_ads2*V_flow_ads +
          openCondenser_ads2*V_flow_des)*liquid_ads2_inlet.d)
          "Mass flow input"
        annotation (Placement(transformation(extent={{100,-20},{80,0}})));

        //
        // Definition of variables
        //
      public
        Real aux = AdHT.summary.evaporator.DH_liquid * COP_min * T_amb * T_low *
          T_med * T_hot * DT_SHC
          "Auxillary variable to see variables in MoBA MUSCOD";

        Modelica.SIunits.Energy E_E(start=0, fixed=true)
          "Integrated exergy flow of evaporator";
        Modelica.SIunits.Energy E_C(start=0, fixed=true)
          "Integrated exergy flow of condenser";
        Modelica.SIunits.Energy E_A2(start=0, fixed=true)
          "Integrated exergy flow of adsorber 1";
        Modelica.SIunits.Energy E_A1(start=0, fixed=true)
          "Integrated exergy flow of adsorber 2";

        Modelica.SIunits.Energy Q_A_use1(start=0, fixed=true)
          "Useful heat provided by adsorber during adsorption";
        Modelica.SIunits.Energy Q_A_use2(start=0, fixed=true)
          "Useful heat provided by adsorber during adsorption";

        Modelica.SIunits.Energy E_A_input1(start=0, fixed=true)
          "Provided exergy to adsorber for desorption";
        Modelica.SIunits.Energy E_A_use1(start=0, fixed=true)
          "Useful exergy provided by adsorber during adsorption";
        Modelica.SIunits.Energy E_A_input2(start=0, fixed=true)
          "Provided exergy to adsorber for desorption";
        Modelica.SIunits.Energy E_A_use2(start=0, fixed=true)
          "Useful exergy provided by adsorber during adsorption";

        Real Q_E_SHP_sor(unit="J/kg", start=0, fixed=true)
          "Integrated useful heat flows of adsorbers for SHP_sor";
        Real Q_E_SHP_sor_ads(unit="J/kg", start=0, fixed=true)
          "Integrated useful heat flows of adsorbers for SHP_sor_ads";
        Real Q_E_SHP_sor_ads_evp_cond(unit="J/kg", start=0, fixed=true)
          "Integrated useful heat flows of adsorbers for SHP_sor_ads_evp_cond";

        Real COP(unit="J/J") = -(Q_A_use1 + Q_A_use2) /
          (AdHT.summary.Q_A_ads1_input+
           AdHT.summary.Q_A_ads2_input+
           AdHT.summary.Q_E+
           Modelica.Constants.small)
          "Exergy coefficient of performance";

        Real COP_ex(unit="J/J") = -(E_A_use1 + E_A_use2) /
          (E_A_input1+E_A_input2+E_E+Modelica.Constants.small)
          "Exergy coefficient of performance";

        Modelica.SIunits.HeatFlowRate E_flow_E=
          AdHT.summary.evaporator.DH_liquid -
          AdHT.summary.evaporator.m_flow_liq_inlet*T_amb*(
          AdHT.evaporator.heatExchangerTubes.stateProperties_portA.s -
          AdHT.evaporator.heatExchangerTubes.stateProperties_portB.s)
          "Evaporator exergy flow rate: Positive value = From liquid into wall";

        Modelica.SIunits.HeatFlowRate E_flow_C=
          AdHT.summary.condenser.DH_liquid -
          AdHT.summary.condenser.m_flow_liq_inlet*T_amb*(
          AdHT.condenser.heatExchangerTubes.stateProperties_portA.s -
          AdHT.condenser.heatExchangerTubes.stateProperties_portB.s)
          "Condenser exergy flow rate: Positive value = From liquid into wall";

        Modelica.SIunits.HeatFlowRate E_flow_A1=
          AdHT.summary.adsorberBedOne.DH_liquid -
          AdHT.summary.adsorberBedOne.m_flow_liq_inlet*T_amb*(
          AdHT.adsorberBedOne.liquidHeatExchanger.stateProperties_portA.s -
          AdHT.adsorberBedOne.liquidHeatExchanger.stateProperties_portB.s)
          "Exergy flow rate of adsorber: Positive value = From liquid into wall";

        Modelica.SIunits.HeatFlowRate E_flow_A2=
          AdHT.summary.adsorberBedTwo.DH_liquid -
          AdHT.summary.adsorberBedTwo.m_flow_liq_inlet*T_amb*(
          AdHT.adsorberBedTwo.liquidHeatExchanger.stateProperties_portA.s -
          AdHT.adsorberBedTwo.liquidHeatExchanger.stateProperties_portB.s)
          "Exergy flow rate of adsorber: Positive value = From liquid into wall";

        Modelica.SIunits.HeatFlowRate Q_flow_A_use1=
          if noEvent(AdHT.summary.adsorberBedOne.DH_liquid < 0 and openEvaporator_ads1 > 0.5 and AdHT.summary.adsorberBedOne.T_liq_outlet > T_hot)
          then AdHT.summary.adsorberBedOne.DH_liquid else 0
          "Heat flow rate of adsorber: Positive value = From wall into liquid";

        Modelica.SIunits.HeatFlowRate Q_flow_A_use2=
          if noEvent(AdHT.summary.adsorberBedTwo.DH_liquid < 0 and openEvaporator_ads2 > 0.5 and AdHT.summary.adsorberBedTwo.T_liq_outlet > T_hot)
          then AdHT.summary.adsorberBedTwo.DH_liquid else 0
          "Heat flow rate of adsorber: Positive value = From wall into liquid";

        Modelica.SIunits.HeatFlowRate E_flow_A_input1=
          if noEvent(AdHT.summary.adsorberBedOne.DH_liquid > 0 and openCondenser_ads1 > 0.5)
          then E_flow_A1 else 0
          "Exergy flow rate of adsorber: Positive value = From liquid into wall";

        Modelica.SIunits.HeatFlowRate E_flow_A_use1=
          if noEvent(AdHT.summary.adsorberBedOne.DH_liquid < 0 and openEvaporator_ads1 > 0.5 and AdHT.summary.adsorberBedOne.T_liq_outlet > T_hot)
          then E_flow_A1 else 0
          "Exergy flow rate of adsorber: Positive value = From wall into liquid";

        Modelica.SIunits.HeatFlowRate E_flow_A_input2=
          if noEvent(AdHT.summary.adsorberBedTwo.DH_liquid > 0 and openCondenser_ads2 > 0.5)
          then E_flow_A2 else 0
          "Exergy flow rate of adsorber: Positive value = From liquid into wall";

        Modelica.SIunits.HeatFlowRate E_flow_A_use2=
          if noEvent(AdHT.summary.adsorberBedTwo.DH_liquid < 0 and openEvaporator_ads2 > 0.5 and AdHT.summary.adsorberBedTwo.T_liq_outlet > T_hot)
          then E_flow_A2 else 0
          "Exergy flow rate of adsorber: Positive value = From wall into liquid";

      equation
        //
        // Calculation of energies
        //
        der(E_E) = E_flow_E;
        der(E_C) = E_flow_C;
        der(E_A1) = E_flow_A1;
        der(E_A2) = E_flow_A2;

        der(Q_A_use1) = Q_flow_A_use1;
        der(Q_A_use2) = Q_flow_A_use2;

        der(E_A_input1) = E_flow_A_input1;
        der(E_A_use1) = E_flow_A_use1;
        der(E_A_input2) = E_flow_A_input2;
        der(E_A_use2) = E_flow_A_use2;

        der(Q_E_SHP_sor) = -(Q_flow_A_use1+
          Q_flow_A_use2)/
          (2*m_sorbent);
        der(Q_E_SHP_sor_ads) = -(Q_flow_A_use1+
          Q_flow_A_use2)/
          (2*m_sorbent +
          AdHT.summary.mass_hx_ads);
        der(Q_E_SHP_sor_ads_evp_cond) = -(Q_flow_A_use1+
          Q_flow_A_use2)/
          (2*m_sorbent +
          AdHT.summary.mass_hx_ads +
          AdHT.summary.mass_hx_evap +
          AdHT.summary.mass_hx_cond);

        //
        // Connection of signals
        //
        connect(AdHT.statusValveEvaporator_adsorberBedOne, EvaporatorInput_ads1.y)
          annotation (Line(points={{-9,-33},{-9,-44},{-16,-44},{-16,-49}}, color={0,
                0,127}));
        connect(CondenserInput_ads1.y, AdHT.statusValveCondenser_adsorberBedOne)
          annotation (Line(points={{-24,-49},{-24,-40},{-15,-40},{-15,-33}}, color={
                0,0,127}));
        connect(AdHT.statusValveEvaporator_adsorberBedTwo, EvaporatorInput_ads2.y)
          annotation (Line(points={{9,-33},{9,-44},{16,-44},{16,-49}}, color={0,0,127}));
        connect(AdHT.statusValveCondenser_adsorberBedTwo, CondenserInput_ads2.y)
          annotation (Line(points={{15,-33},{15,-40},{24,-40},{24,-49}}, color={0,0,
                127}));
        connect(hInput_ads1.y, adsorberBedOneInlet.h_input)
          annotation (Line(points={{-79,-18},{-61.2,-18}}, color={0,0,127}));
        connect(hInput_ads2.y, adsorberBedTwoInlet.h_input)
          annotation (Line(points={{79,-18},{61.2,-18}}, color={0,0,127}));
        connect(MFlowInput_ads2.y, adsorberBedTwoInlet.m_flow_input)
          annotation (Line(points={{79,-10},{61.2,-10}}, color={0,0,127}));
        connect(MFlowInput_ads1.y, adsorberBedOneInlet.m_flow_input)
          annotation (Line(points={{-79,-10},{-61.2,-10}}, color={0,0,127}));
        annotation (Documentation(revisions="<html>
<ul>
  <li>
  January 28, 2021, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>",       info="<html>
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
      end TwoBedAdHT_HR;

      model TwoBedAdHT_MR
        "Model of a two-bed adsorption heat transformer with mass recovery"
        extends TwoBedAdHT(AdHT(
          final allow_massRecovery=true,
          redeclare final model MassTransfer_massRecovery =
                TransHeat.Components.MassTransfers.TransportPhenomena.LoadingDriven.Glueckauf
                (
                m_sorbent=m_sorbent,
                r_sorbent=geometryModel.r_sorbent,
                D=(D_ads + D_des)/2)));

        //
        // Definition of inputs
        //
        input Real massRecovery(start=0)
          "Status of valve between adsorebrs"
          annotation (Dialog(tab="General", group="Inputs"));

        //
        // Definition of boundaries
        //
      protected
        Modelica.Blocks.Sources.RealExpression massRecoveryInput(y=massRecovery)
          "Status of mass recovery valve" annotation (Placement(transformation(
              extent={{-10,10},{10,-10}},
              rotation=90,
              origin={0,-80})));

      equation
        //
        // Connections of signals
        //
        connect(massRecoveryInput.y, AdHT.statusValveMassRecovery_adsorberBedOne)
          annotation (Line(points={{0,-69},{0,-40},{-3,-40},{-3,-33}}, color={0,0,127}));
        connect(AdHT.statusValveMassRecovery_adsorberBedTwo, AdHT.statusValveMassRecovery_adsorberBedOne)
          annotation (Line(points={{3,-33},{3,-40},{-3,-40},{-3,-33}}, color={0,0,127}));
        annotation (Documentation(revisions="<html>
<ul>
  <li>
  January 28, 2021, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>",       info="<html>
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
      end TwoBedAdHT_MR;

      model TwoBedAdHT_HMR
        "Model of a two-bed adsorption heat transformer with heat and mass recovery"
        extends TwoBedAdHT_HR(AdHT(
          final allow_massRecovery=true,
          redeclare final model MassTransfer_massRecovery =
                TransHeat.Components.MassTransfers.TransportPhenomena.LoadingDriven.Glueckauf
                (
                m_sorbent=m_sorbent,
                r_sorbent=geometryModel.r_sorbent,
                D=(D_ads + D_des)/2)));

        //
        // Definition of inputs
        //
        input Real massRecovery(start=0)
          "Status of valve between adsorebrs"
          annotation (Dialog(tab="General", group="Inputs"));

        //
        // Definition of boundaries
        //
      protected
        Modelica.Blocks.Sources.RealExpression massRecoveryInput(y=massRecovery)
          "Status of mass recovery valve" annotation (Placement(transformation(
              extent={{-10,10},{10,-10}},
              rotation=90,
              origin={0,-80})));

      equation
        //
        // Connections of signals
        //
        connect(massRecoveryInput.y, AdHT.statusValveMassRecovery_adsorberBedOne)
          annotation (Line(points={{0,-69},{0,-40},{-3,-40},{-3,-33}}, color={0,0,127}));
        connect(AdHT.statusValveMassRecovery_adsorberBedTwo, AdHT.statusValveMassRecovery_adsorberBedOne)
          annotation (Line(points={{3,-33},{3,-40},{-3,-40},{-3,-33}}, color={0,0,127}));
        annotation (Documentation(revisions="<html>
<ul>
  <li>
  January 28, 2021, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>",       info="<html>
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
      end TwoBedAdHT_HMR;
    annotation (Documentation(revisions="<html>
<ul>
  <li>
  January 28, 2021, by Mirko Engelpracht:<br/>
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
    end TILMediaLibrary;
  annotation (Documentation(revisions="<html>
<ul>
  <li>
  January 28, 2021, by Mirko Engelpracht:<br/>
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

  package Tester "Package containing tester for AdHT models"
  extends Internals.ClassTypes.ApplicationPackage;

    package ModelicaMediaLibrary "Package containing models based on the Modelica.Media library"
    extends Internals.ClassTypes.ModelPackage;

      package UseCaseVaporization "Use case 'vaporization': T_low / T_med / T_high || T_high is adsorber inlet temperature during use phase"
      extends Internals.ClassTypes.ModelPackage;
        model TwoBedAdHT_EqualPHPD
          "Test model for a two-bed adsorption heat transformer"
          extends
            TransHeat.Publications.AdsorptionHeatTransformer.HPC2021_AdHT_RecoverySchemes.BaseClasses.PartialModelicaTester(
              redeclare MUSCOD.ModelicaMediaLibrary.TwoBedAdHT twoBedAdHT(
              activateAdsorberVolumeFlow_ads1=cycleController.V_flow_A1,
              openEvaporator_ads1=cycleController.openEvaporator_ads1,
              openCondenser_ads1=cycleController.openCondenser_ads1,
              T_input_ads1=cycleController.T_A1,
              activateAdsorberVolumeFlow_ads2=cycleController.V_flow_A2,
              openEvaporator_ads2=cycleController.openEvaporator_ads2,
              openCondenser_ads2=cycleController.openCondenser_ads2,
              T_input_ads2=cycleController.T_A2,
              T_low=cycleController.T_low,
              T_med=cycleController.T_medium,
              T_hot=cycleController.T_hot,
              V_flow_ads(displayUnit="m3/s") = 10/60/1000));

          //
          // Definition of models
          //
          PhaseTimeController.TwoBedlAdsorptionHeatTransformer_4Phases__CycleCount
            cycleController(
            T_ads_inlet=cycleController.T_hot,
            t_ph_pc=50,
            t_use_des=450,
            t_pc_ph=50,
            t_des_use=450) "Model of the phase time controller"
            annotation (Placement(transformation(extent={{-80,-30},{-20,30}})));

          //
          // Annotations
          //
            annotation (experiment(
              StopTime=25000,
              __Dymola_NumberOfIntervals=25000,
              __Dymola_Algorithm="Dassl"),          Documentation(revisions="<html>
<ul>
  <li>
  January 28, 2021, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>",         info="<html>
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
        end TwoBedAdHT_EqualPHPD;

        model TwoBedAdHT_PreHeating_Greater_PreDesorption
          "Test model for a two-bed adsorption heat transformer"
          extends
            TransHeat.Publications.AdsorptionHeatTransformer.HPC2021_AdHT_RecoverySchemes.BaseClasses.PartialModelicaTester(
              redeclare MUSCOD.ModelicaMediaLibrary.TwoBedAdHT twoBedAdHT(
              activateAdsorberVolumeFlow_ads1=cycleController.V_flow_A1,
              openEvaporator_ads1=cycleController.openEvaporator_ads1,
              openCondenser_ads1=cycleController.openCondenser_ads1,
              T_input_ads1=cycleController.T_A1,
              activateAdsorberVolumeFlow_ads2=cycleController.V_flow_A2,
              openEvaporator_ads2=cycleController.openEvaporator_ads2,
              openCondenser_ads2=cycleController.openCondenser_ads2,
              T_input_ads2=cycleController.T_A2,
              T_low=cycleController.T_low,
              T_med=cycleController.T_medium,
              T_hot=cycleController.T_hot));

          //
          // Definition of models
          //
          Components.Controller.PhaseTimeController.AdsorptionHeatTransformer.TwoBedlAdsorptionHeatTransformer_6Phases_PHgPD_CycleCount
            cycleController
            "Model of the phase time controller"
            annotation (Placement(transformation(extent={{-80,-30},{-20,30}})));

          //
          // Annotations
          //
          annotation (experiment(StopTime=25000), Documentation(revisions="<html>
<ul>
  <li>
  January 28, 2021, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>",         info="<html>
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
        end TwoBedAdHT_PreHeating_Greater_PreDesorption;

        model TwoBedAdHT_PreHeating_Smaller_PreDesorption
          "Test model for a two-bed adsorption heat transformer"
          extends
            TransHeat.Publications.AdsorptionHeatTransformer.HPC2021_AdHT_RecoverySchemes.BaseClasses.PartialModelicaTester(
              redeclare MUSCOD.ModelicaMediaLibrary.TwoBedAdHT twoBedAdHT(
              activateAdsorberVolumeFlow_ads1=cycleController.V_flow_A1,
              openEvaporator_ads1=cycleController.openEvaporator_ads1,
              openCondenser_ads1=cycleController.openCondenser_ads1,
              T_input_ads1=cycleController.T_A1,
              activateAdsorberVolumeFlow_ads2=cycleController.V_flow_A2,
              openEvaporator_ads2=cycleController.openEvaporator_ads2,
              openCondenser_ads2=cycleController.openCondenser_ads2,
              T_input_ads2=cycleController.T_A2,
              T_low=cycleController.T_low,
              T_med=cycleController.T_medium,
              T_hot=cycleController.T_hot));

          //
          // Definition of models
          //
          Components.Controller.PhaseTimeController.AdsorptionHeatTransformer.TwoBedlAdsorptionHeatTransformer_6Phases_PDgPH_CycleCount
            cycleController
            "Model of the phase time controller"
            annotation (Placement(transformation(extent={{-80,-30},{-20,30}})));

          //
          // Annotations
          //
          annotation (experiment(StopTime=25000), Documentation(revisions="<html>
<ul>
  <li>
  January 28, 2021, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>",         info="<html>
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
        end TwoBedAdHT_PreHeating_Smaller_PreDesorption;

        model TwoBedAdHT_HR_EqualPHPD
          "Test model for a two-bed adsorption heat transformer with heat recovery"
          extends
            TransHeat.Publications.AdsorptionHeatTransformer.HPC2021_AdHT_RecoverySchemes.BaseClasses.PartialModelicaTester(
              redeclare MUSCOD.ModelicaMediaLibrary.TwoBedAdHT_HR twoBedAdHT(
              activateAdsorberVolumeFlow_ads1=cycleController.V_flow_A1,
              openEvaporator_ads1=cycleController.openEvaporator_ads1,
              openCondenser_ads1=cycleController.openCondenser_ads1,
              T_input_ads1=cycleController.T_A1,
              activateAdsorberVolumeFlow_ads2=cycleController.V_flow_A2,
              openEvaporator_ads2=cycleController.openEvaporator_ads2,
              openCondenser_ads2=cycleController.openCondenser_ads2,
              T_input_ads2=cycleController.T_A2,
              T_low=cycleController.T_low,
              T_med=cycleController.T_medium,
              T_hot=cycleController.T_hot,
              V_flow_ads(displayUnit="m3/s") = 10/60/1000));

          //
          // Definition of models
          //
          PhaseTimeController.TwoBedlAdsorptionHeatTransformer_Recovery_6Phases__CycleCount
            cycleController(
            T_ads_inlet=cycleController.T_hot,
            t_ph_pc=50,
            t_use_des=450,
            t_pc_ph=50,
            t_des_use=450) "Model of the phase time controller"
            annotation (Placement(transformation(extent={{-80,-30},{-20,30}})));

          //
          // Annotations
          //
            annotation (experiment(
              StopTime=25000,
              __Dymola_NumberOfIntervals=25000,
              __Dymola_Algorithm="Dassl"),          Documentation(revisions="<html>
<ul>
  <li>
  January 28, 2021, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>",         info="<html>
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
        end TwoBedAdHT_HR_EqualPHPD;

        model TwoBedAdHT_HR_PreHeating_Greater_PreDesorption
          "Test model for a two-bed adsorption heat transformer"
          extends
            TransHeat.Publications.AdsorptionHeatTransformer.HPC2021_AdHT_RecoverySchemes.BaseClasses.PartialModelicaTester(
              redeclare MUSCOD.ModelicaMediaLibrary.TwoBedAdHT_HR twoBedAdHT(
              activateAdsorberVolumeFlow_ads1=cycleController.V_flow_A1,
              openEvaporator_ads1=cycleController.openEvaporator_ads1,
              openCondenser_ads1=cycleController.openCondenser_ads1,
              T_input_ads1=cycleController.T_A1,
              activateAdsorberVolumeFlow_ads2=cycleController.V_flow_A2,
              openEvaporator_ads2=cycleController.openEvaporator_ads2,
              openCondenser_ads2=cycleController.openCondenser_ads2,
              T_input_ads2=cycleController.T_A2,
              T_low=cycleController.T_low,
              T_med=cycleController.T_medium,
              T_hot=cycleController.T_hot));

          //
          // Definition of models
          //
          Components.Controller.PhaseTimeController.AdsorptionHeatTransformer.TwoBedlAdsorptionHeatTransformer_HR_8Phases_PHgPD_CycleCount
            cycleController
            "Model of the phase time controller"
            annotation (Placement(transformation(extent={{-80,-30},{-20,30}})));

          //
          // Annotations
          //
          annotation (experiment(StopTime=25000), Documentation(revisions="<html>
<ul>
  <li>
  January 28, 2021, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>",         info="<html>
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
        end TwoBedAdHT_HR_PreHeating_Greater_PreDesorption;

        model TwoBedAdHT_HR_PreHeating_Smaller_PreDesorption
          "Test model for a two-bed adsorption heat transformer"
          extends
            TransHeat.Publications.AdsorptionHeatTransformer.HPC2021_AdHT_RecoverySchemes.BaseClasses.PartialModelicaTester(
              redeclare MUSCOD.ModelicaMediaLibrary.TwoBedAdHT_HR twoBedAdHT(
              activateAdsorberVolumeFlow_ads1=cycleController.V_flow_A1,
              openEvaporator_ads1=cycleController.openEvaporator_ads1,
              openCondenser_ads1=cycleController.openCondenser_ads1,
              T_input_ads1=cycleController.T_A1,
              activateAdsorberVolumeFlow_ads2=cycleController.V_flow_A2,
              openEvaporator_ads2=cycleController.openEvaporator_ads2,
              openCondenser_ads2=cycleController.openCondenser_ads2,
              T_input_ads2=cycleController.T_A2,
              T_low=cycleController.T_low,
              T_med=cycleController.T_medium,
              T_hot=cycleController.T_hot));

          //
          // Definition of models
          //
          Components.Controller.PhaseTimeController.AdsorptionHeatTransformer.TwoBedlAdsorptionHeatTransformer_HR_8Phases_PDgPH_CycleCount
            cycleController
            "Model of the phase time controller"
            annotation (Placement(transformation(extent={{-80,-30},{-20,30}})));

          //
          // Annotations
          //
          annotation (experiment(StopTime=25000), Documentation(revisions="<html>
<ul>
  <li>
  January 28, 2021, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>",         info="<html>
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
        end TwoBedAdHT_HR_PreHeating_Smaller_PreDesorption;

        model TwoBedAdHT_MR_EqualPHPD
          "Test model for a two-bed adsorption heat transformer with mass recovery"
          extends
            TransHeat.Publications.AdsorptionHeatTransformer.HPC2021_AdHT_RecoverySchemes.BaseClasses.PartialModelicaTester(
              redeclare MUSCOD.ModelicaMediaLibrary.TwoBedAdHT_MR twoBedAdHT(
              activateAdsorberVolumeFlow_ads1=cycleController.V_flow_A1,
              openEvaporator_ads1=cycleController.openEvaporator_ads1,
              openCondenser_ads1=cycleController.openCondenser_ads1,
              T_input_ads1=cycleController.T_A1,
              activateAdsorberVolumeFlow_ads2=cycleController.V_flow_A2,
              openEvaporator_ads2=cycleController.openEvaporator_ads2,
              openCondenser_ads2=cycleController.openCondenser_ads2,
              T_input_ads2=cycleController.T_A2,
              T_low=cycleController.T_low,
              T_med=cycleController.T_medium,
              T_hot=cycleController.T_hot,
              V_flow_ads(displayUnit="m3/s") = 10/60/1000,
              massRecovery=cycleController.openRecoveryValves));

          //
          // Definition of models
          //
          PhaseTimeController.TwoBedlAdsorptionHeatTransformer_Recovery_6Phases__CycleCount
            cycleController(
            T_ads_inlet=cycleController.T_hot,
            t_ph_pc=50,
            t_use_des=450,
            t_pc_ph=50,
            t_des_use=450) "Model of the phase time controller"
            annotation (Placement(transformation(extent={{-80,-30},{-20,30}})));

          //
          // Annotations
          //
            annotation (experiment(
              StopTime=25000,
              __Dymola_NumberOfIntervals=25000,
              __Dymola_Algorithm="Dassl"),          Documentation(revisions="<html>
<ul>
  <li>
  January 28, 2021, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>",         info="<html>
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
        end TwoBedAdHT_MR_EqualPHPD;

        model TwoBedAdHT_MR_PreHeating_Greater_PreDesorption
          "Test model for a two-bed adsorption heat transformer"
          extends
            TransHeat.Publications.AdsorptionHeatTransformer.HPC2021_AdHT_RecoverySchemes.BaseClasses.PartialModelicaTester(
              redeclare MUSCOD.ModelicaMediaLibrary.TwoBedAdHT_MR twoBedAdHT(
              activateAdsorberVolumeFlow_ads1=cycleController.V_flow_A1,
              openEvaporator_ads1=cycleController.openEvaporator_ads1,
              openCondenser_ads1=cycleController.openCondenser_ads1,
              T_input_ads1=cycleController.T_A1,
              activateAdsorberVolumeFlow_ads2=cycleController.V_flow_A2,
              openEvaporator_ads2=cycleController.openEvaporator_ads2,
              openCondenser_ads2=cycleController.openCondenser_ads2,
              T_input_ads2=cycleController.T_A2,
              T_low=cycleController.T_low,
              T_med=cycleController.T_medium,
              T_hot=cycleController.T_hot,
              massRecovery=cycleController.openMassRecoveryValves));

          //
          // Definition of models
          //
          Components.Controller.PhaseTimeController.AdsorptionHeatTransformer.TwoBedlAdsorptionHeatTransformer_MR_8Phases_PHgPD_CycleCount
            cycleController
            "Model of the phase time controller"
            annotation (Placement(transformation(extent={{-80,-30},{-20,30}})));

          //
          // Annotations
          //
          annotation (experiment(StopTime=25000), Documentation(revisions="<html>
<ul>
  <li>
  January 28, 2021, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>",         info="<html>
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
        end TwoBedAdHT_MR_PreHeating_Greater_PreDesorption;

        model TwoBedAdHT_MR_PreHeating_Smaller_PreDesorption
          "Test model for a two-bed adsorption heat transformer"
          extends
            TransHeat.Publications.AdsorptionHeatTransformer.HPC2021_AdHT_RecoverySchemes.BaseClasses.PartialModelicaTester(
              redeclare MUSCOD.ModelicaMediaLibrary.TwoBedAdHT_MR twoBedAdHT(
              activateAdsorberVolumeFlow_ads1=cycleController.V_flow_A1,
              openEvaporator_ads1=cycleController.openEvaporator_ads1,
              openCondenser_ads1=cycleController.openCondenser_ads1,
              T_input_ads1=cycleController.T_A1,
              activateAdsorberVolumeFlow_ads2=cycleController.V_flow_A2,
              openEvaporator_ads2=cycleController.openEvaporator_ads2,
              openCondenser_ads2=cycleController.openCondenser_ads2,
              T_input_ads2=cycleController.T_A2,
              T_low=cycleController.T_low,
              T_med=cycleController.T_medium,
              T_hot=cycleController.T_hot,
              massRecovery=cycleController.openMassRecoveryValves));

          //
          // Definition of models
          //
          Components.Controller.PhaseTimeController.AdsorptionHeatTransformer.TwoBedlAdsorptionHeatTransformer_MR_8Phases_PDgPH_CycleCount
            cycleController
            "Model of the phase time controller"
            annotation (Placement(transformation(extent={{-80,-30},{-20,30}})));

          //
          // Annotations
          //
          annotation (experiment(StopTime=25000), Documentation(revisions="<html>
<ul>
  <li>
  January 28, 2021, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>",         info="<html>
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
        end TwoBedAdHT_MR_PreHeating_Smaller_PreDesorption;

        model TwoBedAdHT_HMR_EqualPHPD
          "Test model for a two-bed adsorption heat transformer with heat and mass recovery"
          extends
            TransHeat.Publications.AdsorptionHeatTransformer.HPC2021_AdHT_RecoverySchemes.BaseClasses.PartialModelicaTester(
              redeclare MUSCOD.ModelicaMediaLibrary.TwoBedAdHT_HMR twoBedAdHT(
              activateAdsorberVolumeFlow_ads1=cycleController.V_flow_A1,
              openEvaporator_ads1=cycleController.openEvaporator_ads1,
              openCondenser_ads1=cycleController.openCondenser_ads1,
              T_input_ads1=cycleController.T_A1,
              activateAdsorberVolumeFlow_ads2=cycleController.V_flow_A2,
              openEvaporator_ads2=cycleController.openEvaporator_ads2,
              openCondenser_ads2=cycleController.openCondenser_ads2,
              T_input_ads2=cycleController.T_A2,
              T_low=cycleController.T_low,
              T_med=cycleController.T_medium,
              T_hot=cycleController.T_hot,
              V_flow_ads(displayUnit="m3/s") = 10/60/1000,
              massRecovery=cycleController.openRecoveryValves));

          //
          // Definition of models
          //
          PhaseTimeController.TwoBedlAdsorptionHeatTransformer_Recovery_6Phases__CycleCount
            cycleController(
            T_ads_inlet=cycleController.T_hot,
            t_ph_pc=50,
            t_use_des=450,
            t_pc_ph=50,
            t_des_use=450) "Model of the phase time controller"
            annotation (Placement(transformation(extent={{-80,-30},{-20,30}})));

          //
          // Annotations
          //
            annotation (experiment(
              StopTime=25000,
              __Dymola_NumberOfIntervals=25000,
              __Dymola_Algorithm="Dassl"),          Documentation(revisions="<html>
<ul>
  <li>
  January 28, 2021, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>",         info="<html>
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
        end TwoBedAdHT_HMR_EqualPHPD;
      end UseCaseVaporization;

      package UseCaseUpgrade "Use case 'vaporization': T_low / T_med / T_med->T_high || T_med  is adsorber inlet temperature during use phase"
      extends Internals.ClassTypes.ModelPackage;
        model TwoBedAdHT_EqualPHPD
          "Test model for a two-bed adsorption heat transformer"
          extends
            TransHeat.Publications.AdsorptionHeatTransformer.HPC2021_AdHT_RecoverySchemes.BaseClasses.PartialModelicaTester(
              redeclare MUSCOD.ModelicaMediaLibrary.TwoBedAdHT twoBedAdHT(
              activateAdsorberVolumeFlow_ads1=cycleController.V_flow_A1,
              openEvaporator_ads1=cycleController.openEvaporator_ads1,
              openCondenser_ads1=cycleController.openCondenser_ads1,
              T_input_ads1=cycleController.T_A1,
              activateAdsorberVolumeFlow_ads2=cycleController.V_flow_A2,
              openEvaporator_ads2=cycleController.openEvaporator_ads2,
              openCondenser_ads2=cycleController.openCondenser_ads2,
              T_input_ads2=cycleController.T_A2,
              T_low=cycleController.T_low,
              T_med=cycleController.T_medium,
              T_hot=cycleController.T_hot,
              V_flow_ads(displayUnit="l/min") = 8.3333333333333e-06));

          //
          // Definition of models
          //
          PhaseTimeController.TwoBedlAdsorptionHeatTransformer_4Phases__CycleCount
            cycleController(
            t_ph_pc=50,
            t_use_des=75,
            t_pc_ph=50,
            t_des_use=75) "Model of the phase time controller"
            annotation (Placement(transformation(extent={{-80,-30},{-20,30}})));

          //
          // Definition of variables
          //
          Real SHP_sor(unit="W/kg") = twoBedAdHT.Q_E_SHP_sor /
            (time + Modelica.Constants.small)
            "Specific heating power normalized to sorbent mass";
          Real SHP_sor_ads(unit="W/kg") = twoBedAdHT.Q_E_SHP_sor_ads /
            (time + Modelica.Constants.small)
            "Specific heating power normalized to sorbent mass and adsorber heat
     exchangers";
          Real SHP_sor_ads_evp_con(unit="W/kg") = twoBedAdHT.Q_E_SHP_sor_ads_evp_cond /
            (time + Modelica.Constants.small)
            "Specific heating power normalized to sorbent mass, adsorber heat
     exchangers, evaporator and condenser";

          //
          // Annotations
          //
            annotation (experiment(
              StopTime=25000,
              __Dymola_NumberOfIntervals=25000,
              __Dymola_Algorithm="Dassl"),          Documentation(revisions="<html>
<ul>
  <li>
  January 28, 2021, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>",         info="<html>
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
        end TwoBedAdHT_EqualPHPD;

        model TwoBedAdHT_HR_EqualPHPD
          "Test model for a two-bed adsorption heat transformer with heat recovery"
          extends
            TransHeat.Publications.AdsorptionHeatTransformer.HPC2021_AdHT_RecoverySchemes.BaseClasses.PartialModelicaTester(
              redeclare MUSCOD.ModelicaMediaLibrary.TwoBedAdHT_HR twoBedAdHT(
              activateAdsorberVolumeFlow_ads1=cycleController.V_flow_A1,
              openEvaporator_ads1=cycleController.openEvaporator_ads1,
              openCondenser_ads1=cycleController.openCondenser_ads1,
              T_input_ads1=cycleController.T_A1,
              activateAdsorberVolumeFlow_ads2=cycleController.V_flow_A2,
              openEvaporator_ads2=cycleController.openEvaporator_ads2,
              openCondenser_ads2=cycleController.openCondenser_ads2,
              T_input_ads2=cycleController.T_A2,
              T_low=cycleController.T_low,
              T_med=cycleController.T_medium,
              T_hot=cycleController.T_hot,
              V_flow_ads(displayUnit="l/min") = 8.3333333333333e-06));

          //
          // Definition of models
          //
          PhaseTimeController.TwoBedlAdsorptionHeatTransformer_Recovery_6Phases__CycleCount
            cycleController(
            t_ph_pc=50,
            t_use_des=75,
            t_pc_ph=50,
            t_des_use=75) "Model of the phase time controller"
            annotation (Placement(transformation(extent={{-80,-30},{-20,30}})));

          //
          // Definition of variables
          //
          Real SHP_sor(unit="W/kg") = twoBedAdHT.Q_E_SHP_sor /
            (time + Modelica.Constants.small)
            "Specific heating power normalized to sorbent mass";
          Real SHP_sor_ads(unit="W/kg") = twoBedAdHT.Q_E_SHP_sor_ads /
            (time + Modelica.Constants.small)
            "Specific heating power normalized to sorbent mass and adsorber heat
     exchangers";
          Real SHP_sor_ads_evp_con(unit="W/kg") = twoBedAdHT.Q_E_SHP_sor_ads_evp_cond /
            (time + Modelica.Constants.small)
            "Specific heating power normalized to sorbent mass, adsorber heat
     exchangers, evaporator and condenser";

          //
          // Annotations
          //
            annotation (experiment(
              StopTime=25000,
              __Dymola_NumberOfIntervals=25000,
              __Dymola_Algorithm="Dassl"),          Documentation(revisions="<html>
<ul>
  <li>
  January 28, 2021, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>",         info="<html>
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
        end TwoBedAdHT_HR_EqualPHPD;

        model TwoBedAdHT_MR_EqualPHPD
          "Test model for a two-bed adsorption heat transformer with mass recovery"
          extends
            TransHeat.Publications.AdsorptionHeatTransformer.HPC2021_AdHT_RecoverySchemes.BaseClasses.PartialModelicaTester(
              redeclare MUSCOD.ModelicaMediaLibrary.TwoBedAdHT_MR twoBedAdHT(
              activateAdsorberVolumeFlow_ads1=cycleController.V_flow_A1,
              openEvaporator_ads1=cycleController.openEvaporator_ads1,
              openCondenser_ads1=cycleController.openCondenser_ads1,
              T_input_ads1=cycleController.T_A1,
              activateAdsorberVolumeFlow_ads2=cycleController.V_flow_A2,
              openEvaporator_ads2=cycleController.openEvaporator_ads2,
              openCondenser_ads2=cycleController.openCondenser_ads2,
              T_input_ads2=cycleController.T_A2,
              T_low=cycleController.T_low,
              T_med=cycleController.T_medium,
              T_hot=cycleController.T_hot,
              V_flow_ads(displayUnit="l/min") = 8.3333333333333e-06,
              massRecovery=cycleController.openRecoveryValves));

          //
          // Definition of models
          //
          PhaseTimeController.TwoBedlAdsorptionHeatTransformer_Recovery_6Phases__CycleCount
            cycleController(
            t_ph_pc=50,
            t_use_des=75,
            t_pc_ph=50,
            t_des_use=75) "Model of the phase time controller"
            annotation (Placement(transformation(extent={{-80,-30},{-20,30}})));

          //
          // Definition of variables
          //
          Real SHP_sor(unit="W/kg") = twoBedAdHT.Q_E_SHP_sor /
            (time + Modelica.Constants.small)
            "Specific heating power normalized to sorbent mass";
          Real SHP_sor_ads(unit="W/kg") = twoBedAdHT.Q_E_SHP_sor_ads /
            (time + Modelica.Constants.small)
            "Specific heating power normalized to sorbent mass and adsorber heat
     exchangers";
          Real SHP_sor_ads_evp_con(unit="W/kg") = twoBedAdHT.Q_E_SHP_sor_ads_evp_cond /
            (time + Modelica.Constants.small)
            "Specific heating power normalized to sorbent mass, adsorber heat
     exchangers, evaporator and condenser";

          //
          // Annotations
          //
            annotation (experiment(
              StopTime=25000,
              __Dymola_NumberOfIntervals=25000,
              __Dymola_Algorithm="Dassl"),          Documentation(revisions="<html>
<ul>
  <li>
  January 28, 2021, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>",         info="<html>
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
        end TwoBedAdHT_MR_EqualPHPD;

        model TwoBedAdHT_HMR_EqualPHPD
          "Test model for a two-bed adsorption heat transformer with heat and mass recovery"
          extends
            TransHeat.Publications.AdsorptionHeatTransformer.HPC2021_AdHT_RecoverySchemes.BaseClasses.PartialModelicaTester(
              redeclare MUSCOD.ModelicaMediaLibrary.TwoBedAdHT_HMR twoBedAdHT(
              activateAdsorberVolumeFlow_ads1=cycleController.V_flow_A1,
              openEvaporator_ads1=cycleController.openEvaporator_ads1,
              openCondenser_ads1=cycleController.openCondenser_ads1,
              T_input_ads1=cycleController.T_A1,
              activateAdsorberVolumeFlow_ads2=cycleController.V_flow_A2,
              openEvaporator_ads2=cycleController.openEvaporator_ads2,
              openCondenser_ads2=cycleController.openCondenser_ads2,
              T_input_ads2=cycleController.T_A2,
              T_low=cycleController.T_low,
              T_med=cycleController.T_medium,
              T_hot=cycleController.T_hot,
              V_flow_ads(displayUnit="l/min") = 8.3333333333333e-06,
              massRecovery=cycleController.openRecoveryValves));

          //
          // Definition of models
          //
          PhaseTimeController.TwoBedlAdsorptionHeatTransformer_Recovery_6Phases__CycleCount
            cycleController(
            t_ph_pc=50,
            t_use_des=75,
            t_pc_ph=50,
            t_des_use=75) "Model of the phase time controller"
            annotation (Placement(transformation(extent={{-80,-30},{-20,30}})));

          //
          // Definition of variables
          //
          Real SHP_sor(unit="W/kg") = twoBedAdHT.Q_E_SHP_sor /
            (time + Modelica.Constants.small)
            "Specific heating power normalized to sorbent mass";
          Real SHP_sor_ads(unit="W/kg") = twoBedAdHT.Q_E_SHP_sor_ads /
            (time + Modelica.Constants.small)
            "Specific heating power normalized to sorbent mass and adsorber heat
     exchangers";
          Real SHP_sor_ads_evp_con(unit="W/kg") = twoBedAdHT.Q_E_SHP_sor_ads_evp_cond /
            (time + Modelica.Constants.small)
            "Specific heating power normalized to sorbent mass, adsorber heat
     exchangers, evaporator and condenser";

          //
          // Annotations
          //
            annotation (experiment(
              StopTime=25000,
              __Dymola_NumberOfIntervals=25000,
              __Dymola_Algorithm="Dassl"),          Documentation(revisions="<html>
<ul>
  <li>
  January 28, 2021, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>",         info="<html>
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
        end TwoBedAdHT_HMR_EqualPHPD;
      end UseCaseUpgrade;
    annotation (Documentation(revisions="<html>
<ul>
  <li>
  January 28, 2021, by Mirko Engelpracht:<br/>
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
    end ModelicaMediaLibrary;

    package TILMediaLibrary "Package containing models based on the TILMedia library"
    extends Internals.ClassTypes.ModelPackage;

      package UseCaseVaporization "Use case 'vaporization': T_low / T_med / T_high || T_high is adsorber inlet temperature during use phase"
      extends Internals.ClassTypes.ModelPackage;
        model TwoBedAdHT_EqualPHPD
          "Test model for a two-bed adsorption heat transformer"
          extends
            TransHeat.Publications.AdsorptionHeatTransformer.HPC2021_AdHT_RecoverySchemes.BaseClasses.PartialModelicaTester(
              redeclare MUSCOD.TILMediaLibrary.TwoBedAdHT twoBedAdHT(
              activateAdsorberVolumeFlow_ads1=cycleController.V_flow_A1,
              openEvaporator_ads1=cycleController.openEvaporator_ads1,
              openCondenser_ads1=cycleController.openCondenser_ads1,
              T_input_ads1=cycleController.T_A1,
              activateAdsorberVolumeFlow_ads2=cycleController.V_flow_A2,
              openEvaporator_ads2=cycleController.openEvaporator_ads2,
              openCondenser_ads2=cycleController.openCondenser_ads2,
              T_input_ads2=cycleController.T_A2,
              T_low=cycleController.T_low,
              T_med=cycleController.T_medium,
              T_hot=cycleController.T_hot,
              V_flow_ads(displayUnit="m3/s") = 10/60/1000));

          //
          // Definition of models
          //
          PhaseTimeController.TwoBedlAdsorptionHeatTransformer_4Phases__CycleCount
            cycleController(
            T_ads_inlet=cycleController.T_hot,
            t_ph_pc=250,
            t_use_des=2500,
            t_pc_ph=cycleController.t_ph_pc,
            t_des_use=cycleController.t_use_des)
            "Model of the phase time controller"
            annotation (Placement(transformation(extent={{-80,-30},{-20,30}})));

          //
          // For dymola optimization
          //
          parameter Integer cyclicSteadyState= 25
            "Cycle at which cyclic-steady-state condition is assmued";

          Integer integrate(start=0)
            " = 1, if ready for integration";

          Modelica.SIunits.Energy Q_E(start=0, fixed=true)
            "Integrated heat flow of evaporator";
          Modelica.SIunits.Energy Q_A_input(start=0, fixed=true)
            "Provided energy to adsorber";
          Modelica.SIunits.Energy Q_A_use(start=0, fixed=true)
            "Useful energy of adsorber";

          Modelica.SIunits.Energy E_E(start=0, fixed=true)
            "Integrated exergy flow of evaporator";
          Modelica.SIunits.Energy E_A_input(start=0, fixed=true)
            "Provided exergy to adsorber";
          Modelica.SIunits.Energy E_A_use(start=0, fixed=true)
            "Useful exergy of adsorber";

          Real COP(unit="J/J") = -Q_A_use /
            (Q_A_input+Q_E+Modelica.Constants.small)
            "Coefficient of performance";

          Real COP_ex(unit="J/J") = -E_A_use /
            (E_A_input+E_E+Modelica.Constants.small)
            "Exergetic coefficient of performance";

          Real SHP_sor(unit="W/kg") = -Q_A_use /
            ((cycleController.t_cycle) * (twoBedAdHT.AdHT.summary.mass_sorbent))
            "Specific heating power";
          Real SHP_sor_ads(unit="W/kg") = -Q_A_use /
            ((cycleController.t_cycle) * (twoBedAdHT.AdHT.summary.mass_sorbent +
            twoBedAdHT.AdHT.summary.mass_hx_ads))
            "Specific heating power";
          Real SHP_sor_ads_evp_cond(unit="W/kg") = -Q_A_use /
            ((cycleController.t_cycle) * (twoBedAdHT.AdHT.summary.mass_sorbent +
            twoBedAdHT.AdHT.summary.mass_hx_ads +
            twoBedAdHT.AdHT.summary.mass_hx_evap +
            twoBedAdHT.AdHT.summary.mass_hx_cond))
            "Specific heating power";

          Modelica.SIunits.Temperature T_sor1(start=0, fixed=true);
          Modelica.SIunits.Temperature T_wall1(start=0, fixed=true);
          Modelica.SIunits.Temperature T_fluid1(start=0, fixed=true);
          Modelica.SIunits.Temperature T_fluid1_use(start=0, fixed=true);
          Modelica.SIunits.Temperature T_sor2(start=0, fixed=true);
          Modelica.SIunits.Temperature T_wall2(start=0, fixed=true);
          Modelica.SIunits.Temperature T_fluid2(start=0, fixed=true);
          Modelica.SIunits.Temperature T_fluid2_use(start=0, fixed=true);

        algorithm
          when (cycleController.cycle==cyclicSteadyState) then
            integrate :=1;
          end when;
          when not (cycleController.cycle==cyclicSteadyState) then
            integrate :=0;
          end when;

          when integrate==1 and cycleController.phase==1 then
            T_sor1 :=twoBedAdHT.AdHT.summary.adsorberBedOne.T_adsorpt_avg;
            T_wall1 :=twoBedAdHT.AdHT.summary.adsorberBedOne.T_wall_avg;
            T_fluid1 := twoBedAdHT.AdHT.summary.adsorberBedOne.T_liq_outlet;
          end when;

          when integrate==1 and cycleController.phase==2 then
            T_fluid1_use := twoBedAdHT.AdHT.summary.adsorberBedOne.T_liq_outlet;
          end when;

          when integrate==1 and cycleController.phase==3 then
            T_sor2 :=twoBedAdHT.AdHT.summary.adsorberBedTwo.T_adsorpt_avg;
            T_wall2 :=twoBedAdHT.AdHT.summary.adsorberBedTwo.T_wall_avg;
            T_fluid2 :=twoBedAdHT.AdHT.summary.adsorberBedTwo.T_liq_outlet;
          end when;

          when integrate==1 and cycleController.phase==0 then
            T_fluid2_use := twoBedAdHT.AdHT.summary.adsorberBedTwo.T_liq_outlet;
          end when;

        equation
          if (integrate==1) then
            der(Q_E) = der(twoBedAdHT.AdHT.summary.Q_E);
            der(Q_A_input) = der(twoBedAdHT.AdHT.summary.Q_A_ads1_input) +
              der(twoBedAdHT.AdHT.summary.Q_A_ads2_input);
            der(Q_A_use) = der(twoBedAdHT.Q_A_use1) +
              der(twoBedAdHT.Q_A_use2);

            der(E_E) = der(twoBedAdHT.E_E);
            der(E_A_input) = der(twoBedAdHT.E_A_input1) +
              der(twoBedAdHT.E_A_input2);
            der(E_A_use) = der(twoBedAdHT.E_A_use1) +
              der(twoBedAdHT.E_A_use2);

          else
            der(Q_E) = 0;
            der(Q_A_input) = 0;
            der(Q_A_use) = 0;

            der(E_E) = 0;
            der(E_A_input) = 0;
            der(E_A_use) = 0;

          end if;

          //
          // Annotations
          //
            annotation (experiment(
              StopTime=25000,
              __Dymola_NumberOfIntervals=25000,
              Tolerance=1e-08,
              __Dymola_Algorithm="Cvode"),          Documentation(revisions="<html>
<ul>
  <li>
  January 28, 2021, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>",         info="<html>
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
        end TwoBedAdHT_EqualPHPD;

        model TwoBedAdHT_EqualPHPD_SHPmax
          "Parametrization leading to maximum SHP_tot"
          extends TwoBedAdHT_EqualPHPD(
            cycleController(
              final t_ph_pc=58.06336183,
              final t_use_des=242.6239775),
            twoBedAdHT(
              final V_flow_ads=0.00025,
              final scale_evap=0.4816387052,
              final scale_cond=0.3128288884,
              final n_fin_outer=290.504254,
              final h_fin_outer=0.004463559062));

          annotation (experiment(
              StopTime=15035,
              __Dymola_NumberOfIntervals=15035,
              Tolerance=1e-08,
              __Dymola_Algorithm="Cvode"));
        end TwoBedAdHT_EqualPHPD_SHPmax;

        model TwoBedAdHT_EqualPHPD_COPmax
          "Parametrization leading to maximum COP_ex"
          extends TwoBedAdHT_EqualPHPD(
            cycleController(
              final t_ph_pc=249.9999999,
              final t_use_des=2499.996268),
            twoBedAdHT(
              final V_flow_ads=2.306947202e-05,
              final scale_evap=1.025125432,
              final scale_cond=0.70080405,
              final n_fin_outer=251.1630629,
              final h_fin_outer=0.01306265138));

          annotation (experiment(
              StopTime=137500,
              __Dymola_NumberOfIntervals=137500,
              Tolerance=1e-08,
              __Dymola_Algorithm="Cvode"));
        end TwoBedAdHT_EqualPHPD_COPmax;

        model TwoBedAdHT_HR_EqualPHPD
          "Test model for a two-bed adsorption heat transformer with heat recovery"
          extends
            TransHeat.Publications.AdsorptionHeatTransformer.HPC2021_AdHT_RecoverySchemes.BaseClasses.PartialModelicaTester(
              redeclare MUSCOD.TILMediaLibrary.TwoBedAdHT_HR twoBedAdHT(
              activateAdsorberVolumeFlow_ads1=cycleController.V_flow_A1,
              openEvaporator_ads1=cycleController.openEvaporator_ads1,
              openCondenser_ads1=cycleController.openCondenser_ads1,
              T_input_ads1=cycleController.T_A1,
              activateAdsorberVolumeFlow_ads2=cycleController.V_flow_A2,
              openEvaporator_ads2=cycleController.openEvaporator_ads2,
              openCondenser_ads2=cycleController.openCondenser_ads2,
              T_input_ads2=cycleController.T_A2,
              T_low=cycleController.T_low,
              T_med=cycleController.T_medium,
              T_hot=cycleController.T_hot,
              V_flow_ads(displayUnit="m3/s") = 10/60/1000));

          //
          // Definition of models
          //
          PhaseTimeController.TwoBedlAdsorptionHeatTransformer_Recovery_6Phases__CycleCount
            cycleController(
            T_ads_inlet=cycleController.T_hot,
            t_ph_pc=50,
            t_use_des=450,
            t_recovery=25,
            t_pc_ph=cycleController.t_ph_pc,
            t_des_use=cycleController.t_use_des)
            "Model of the phase time controller"
            annotation (Placement(transformation(extent={{-80,-30},{-20,30}})));

          //
          // For dymola optimization
          //
          parameter Integer cyclicSteadyState= 25
            "Cycle at which cyclic-steady-state condition is assmued";

          Integer integrate(start=0)
            " = 1, if ready for integration";

          Modelica.SIunits.Energy Q_E(start=0, fixed=true)
            "Integrated heat flow of evaporator";
          Modelica.SIunits.Energy Q_A_input(start=0, fixed=true)
            "Provided energy to adsorber";
          Modelica.SIunits.Energy Q_A_use(start=0, fixed=true)
            "Useful energy of adsorber";

          Modelica.SIunits.Energy E_E(start=0, fixed=true)
            "Integrated exergy flow of evaporator";
          Modelica.SIunits.Energy E_A_input(start=0, fixed=true)
            "Provided exergy to adsorber";
          Modelica.SIunits.Energy E_A_use(start=0, fixed=true)
            "Useful exergy of adsorber";

          Real COP(unit="J/J") = -Q_A_use /
            (Q_A_input+Q_E+Modelica.Constants.small)
            "Coefficient of performance";

          Real COP_ex(unit="J/J") = -E_A_use /
            (E_A_input+E_E+Modelica.Constants.small)
            "Exergetic coefficient of performance";

          Real SHP_sor(unit="W/kg") = -Q_A_use /
            ((cycleController.t_cycle) * (twoBedAdHT.AdHT.summary.mass_sorbent))
            "Specific heating power";
          Real SHP_sor_ads(unit="W/kg") = -Q_A_use /
            ((cycleController.t_cycle) * (twoBedAdHT.AdHT.summary.mass_sorbent +
            twoBedAdHT.AdHT.summary.mass_hx_ads))
            "Specific heating power";
          Real SHP_sor_ads_evp_cond(unit="W/kg") = -Q_A_use /
            ((cycleController.t_cycle) * (twoBedAdHT.AdHT.summary.mass_sorbent +
            twoBedAdHT.AdHT.summary.mass_hx_ads +
            twoBedAdHT.AdHT.summary.mass_hx_evap +
            twoBedAdHT.AdHT.summary.mass_hx_cond))
            "Specific heating power";

          Modelica.SIunits.Temperature T_sor1_rec(start=0, fixed=true);
          Modelica.SIunits.Temperature T_wall1_rec(start=0, fixed=true);
          Modelica.SIunits.Temperature T_fluid1_rec(start=0, fixed=true);

          Modelica.SIunits.Temperature T_sor1(start=0, fixed=true);
          Modelica.SIunits.Temperature T_wall1(start=0, fixed=true);
          Modelica.SIunits.Temperature T_fluid1(start=0, fixed=true);

          Modelica.SIunits.Temperature T_fluid1_use(start=0, fixed=true);

          Modelica.SIunits.Temperature T_sor2_rec(start=0, fixed=true);
          Modelica.SIunits.Temperature T_wall2_rec(start=0, fixed=true);
          Modelica.SIunits.Temperature T_fluid2_rec(start=0, fixed=true);

          Modelica.SIunits.Temperature T_sor2(start=0, fixed=true);
          Modelica.SIunits.Temperature T_wall2(start=0, fixed=true);
          Modelica.SIunits.Temperature T_fluid2(start=0, fixed=true);

          Modelica.SIunits.Temperature T_fluid2_use(start=0, fixed=true);

          Modelica.SIunits.Energy U_rec(start=0, fixed=true) = U_rec_heat
            "Energy recoverd during recovery phase";
          Modelica.SIunits.Energy U_rec_heat(start=0, fixed=true)
            "Energy recoverd during recovery phase";
        //   Modelica.SIunits.Energy U_rec_mass(start=0, fixed=true)
        //     "Energy recoverd during recovery phase";

          Modelica.SIunits.HeatFlowRate Q_flow_rec_heat=
            if (twoBedAdHT.openEvaporator_ads1 < 0.5 and
                twoBedAdHT.openCondenser_ads1 < 0.5 and
                cycleController.phase==2)
            then -twoBedAdHT.AdHT.summary.adsorberBedOne.DH_liquid
            else 0
            "Absolute value of recoverd enthalpy flow";
        //   Modelica.SIunits.HeatFlowRate Q_flow_rec_mass=
        //     if (twoBedAdHT.openEvaporator_ads1 < 0.5 and
        //         twoBedAdHT.openCondenser_ads1 < 0.5 and
        //         cycleController.phase==2)
        //     then twoBedAdHT.AdHT.adsorberBedTwo.VLE_massRecovery.m_flow*
        //          actualStream(twoBedAdHT.AdHT.adsorberBedOne.VLE_massRecovery.h_outflow)
        //     else 0
        //     "Absolute value of recoverd enthalpy flow";

        algorithm
          when (cycleController.cycle==cyclicSteadyState) then
            integrate :=1;
          end when;
          when not (cycleController.cycle==cyclicSteadyState) then
            integrate :=0;
          end when;

          when integrate==1 and cycleController.phase==0 then
            T_sor1_rec :=twoBedAdHT.AdHT.summary.adsorberBedOne.T_adsorpt_avg;
            T_wall1_rec :=twoBedAdHT.AdHT.summary.adsorberBedOne.T_wall_avg;
            T_fluid1_rec := twoBedAdHT.AdHT.summary.adsorberBedOne.T_liq_outlet;
          end when;

          when integrate==1 and cycleController.phase==1 then
            T_sor1 :=twoBedAdHT.AdHT.summary.adsorberBedOne.T_adsorpt_avg;
            T_wall1 :=twoBedAdHT.AdHT.summary.adsorberBedOne.T_wall_avg;
            T_fluid1 := twoBedAdHT.AdHT.summary.adsorberBedOne.T_liq_outlet;
          end when;

          when integrate==1 and cycleController.phase==2 then
            T_fluid1_use := twoBedAdHT.AdHT.summary.adsorberBedOne.T_liq_outlet;
          end when;

          when integrate==1 and cycleController.phase==3 then
            T_sor2_rec :=twoBedAdHT.AdHT.summary.adsorberBedTwo.T_adsorpt_avg;
            T_wall2_rec :=twoBedAdHT.AdHT.summary.adsorberBedTwo.T_wall_avg;
            T_fluid2_rec :=twoBedAdHT.AdHT.summary.adsorberBedTwo.T_liq_outlet;
          end when;

          when integrate==1 and cycleController.phase==4 then
            T_sor2 :=twoBedAdHT.AdHT.summary.adsorberBedTwo.T_adsorpt_avg;
            T_wall2 :=twoBedAdHT.AdHT.summary.adsorberBedTwo.T_wall_avg;
            T_fluid2 :=twoBedAdHT.AdHT.summary.adsorberBedTwo.T_liq_outlet;
          end when;

          when integrate==1 and cycleController.phase==5 then
            T_fluid2_use := twoBedAdHT.AdHT.summary.adsorberBedTwo.T_liq_outlet;
          end when;

        equation

          if (integrate==1) then
            der(Q_E) = der(twoBedAdHT.AdHT.summary.Q_E);
            der(Q_A_input) = der(twoBedAdHT.AdHT.summary.Q_A_ads1_input) +
              der(twoBedAdHT.AdHT.summary.Q_A_ads2_input);
            der(Q_A_use) = der(twoBedAdHT.Q_A_use1) +
              der(twoBedAdHT.Q_A_use2);

            der(E_E) = der(twoBedAdHT.E_E);
            der(E_A_input) = der(twoBedAdHT.E_A_input1) +
              der(twoBedAdHT.E_A_input2);
            der(E_A_use) = der(twoBedAdHT.E_A_use1) +
              der(twoBedAdHT.E_A_use2);

            der(U_rec_heat) = Q_flow_rec_heat;
        //     der(U_rec_mass) = Q_flow_rec_mass;

          else
            der(Q_E) = 0;
            der(Q_A_input) = 0;
            der(Q_A_use) = 0;

            der(E_E) = 0;
            der(E_A_input) = 0;
            der(E_A_use) = 0;

            der(U_rec_heat) = 0;
        //     der(U_rec_mass) = 0;

          end if;

          //
          // Annotations
          //
            annotation (experiment(
              StopTime=25000,
              __Dymola_NumberOfIntervals=25000,
              __Dymola_Algorithm="Dassl"),          Documentation(revisions="<html>
<ul>
  <li>
  January 28, 2021, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>",         info="<html>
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
        end TwoBedAdHT_HR_EqualPHPD;

        model TwoBedAdHT_HR_EqualPHPD_SHPmax
          "Parametrization leading to maximum SHP_tot"
          extends TwoBedAdHT_HR_EqualPHPD(
            cycleController(
              final t_ph_pc=35.76556856,
              final t_use_des=190.1809534,
              final t_recovery=3.064020717),
            twoBedAdHT(
              final V_flow_ads=0.00025,
              final scale_evap=1.051767255,
              final scale_cond=0.4056740513,
              final n_fin_outer=362.913,
              final h_fin_outer=0.005046270672,
              final t_fin_outer = 0.00012,
              AdHT(
                final rhoInitial_evap_VLE = 75.8903820100299,
                final rhoInitial_cond_VLE = 150.389373735086,
                final xInitial_Wpair_ads1 = (0.051333554178742+0.14700515885938)/2,
                final xInitial_Wpair_ads2 = (0.051333554178742+0.14700515885938)/2)));

          annotation (experiment(
              StopTime=11475,
              __Dymola_NumberOfIntervals=11475,
              Tolerance=1e-08,
              __Dymola_Algorithm="Dassl"));
        end TwoBedAdHT_HR_EqualPHPD_SHPmax;

        model TwoBedAdHT_HR_EqualPHPD_COPmax
          "Parametrization leading to maximum COP_ex"
          extends TwoBedAdHT_HR_EqualPHPD(
            cycleController(
              final t_ph_pc=162.562338,
              final t_use_des=2924.888288,
              final t_recovery=188.2850897),
            twoBedAdHT(
              final V_flow_ads=5.330534025e-05,
              final scale_evap=11.71576638,
              final scale_cond=7.374513197,
              final n_fin_outer=466.5686275,
              final h_fin_outer=0.03,
              final t_fin_outer = 0.00012,
              AdHT(
                final rhoInitial_evap_VLE = 205.0000116141056,
                final rhoInitial_cond_VLE = 149.570116642533,
                final xInitial_Wpair_ads1 = (0.0375208663755349+0.159276872015069)/2,
                final xInitial_Wpair_ads2 = (0.0375208663755349+0.159276872015069)/2)));

          annotation (experiment(
              StopTime=163788,
              __Dymola_NumberOfIntervals=163788,
              Tolerance=1e-08,
              __Dymola_Algorithm="Dassl"));
        end TwoBedAdHT_HR_EqualPHPD_COPmax;

        model TwoBedAdHT_MR_EqualPHPD
          "Test model for a two-bed adsorption heat transformer with mass recovery"
          extends
            TransHeat.Publications.AdsorptionHeatTransformer.HPC2021_AdHT_RecoverySchemes.BaseClasses.PartialModelicaTester(
              redeclare MUSCOD.TILMediaLibrary.TwoBedAdHT_MR twoBedAdHT(
              activateAdsorberVolumeFlow_ads1=cycleController.V_flow_A1,
              openEvaporator_ads1=cycleController.openEvaporator_ads1,
              openCondenser_ads1=cycleController.openCondenser_ads1,
              T_input_ads1=cycleController.T_A1,
              activateAdsorberVolumeFlow_ads2=cycleController.V_flow_A2,
              openEvaporator_ads2=cycleController.openEvaporator_ads2,
              openCondenser_ads2=cycleController.openCondenser_ads2,
              T_input_ads2=cycleController.T_A2,
              T_low=cycleController.T_low,
              T_med=cycleController.T_medium,
              T_hot=cycleController.T_hot,
              V_flow_ads(displayUnit="m3/s") = 10/60/1000,
              massRecovery=cycleController.openRecoveryValves));

          //
          // Definition of models
          //
          PhaseTimeController.TwoBedlAdsorptionHeatTransformer_Recovery_6Phases__CycleCount
            cycleController(
            T_ads_inlet=cycleController.T_hot,
            t_ph_pc=50,
            t_use_des=450,
            t_recovery=25,
            t_pc_ph=cycleController.t_ph_pc,
            t_des_use=cycleController.t_use_des)
            "Model of the phase time controller"
            annotation (Placement(transformation(extent={{-80,-30},{-20,30}})));

          //
          // For dymola optimization
          //
          parameter Integer cyclicSteadyState= 25
            "Cycle at which cyclic-steady-state condition is assmued";

          Integer integrate(start=0)
            " = 1, if ready for integration";

          Modelica.SIunits.Energy Q_E(start=0, fixed=true)
            "Integrated heat flow of evaporator";
          Modelica.SIunits.Energy Q_A_input(start=0, fixed=true)
            "Provided energy to adsorber";
          Modelica.SIunits.Energy Q_A_use(start=0, fixed=true)
            "Useful energy of adsorber";

          Modelica.SIunits.Energy E_E(start=0, fixed=true)
            "Integrated exergy flow of evaporator";
          Modelica.SIunits.Energy E_A_input(start=0, fixed=true)
            "Provided exergy to adsorber";
          Modelica.SIunits.Energy E_A_use(start=0, fixed=true)
            "Useful exergy of adsorber";

          Real COP(unit="J/J") = -Q_A_use /
            (Q_A_input+Q_E+Modelica.Constants.small)
            "Coefficient of performance";

          Real COP_ex(unit="J/J") = -E_A_use /
            (E_A_input+E_E+Modelica.Constants.small)
            "Exergetic coefficient of performance";

          Real SHP_sor(unit="W/kg") = -Q_A_use /
            ((cycleController.t_cycle) * (twoBedAdHT.AdHT.summary.mass_sorbent))
            "Specific heating power";
          Real SHP_sor_ads(unit="W/kg") = -Q_A_use /
            ((cycleController.t_cycle) * (twoBedAdHT.AdHT.summary.mass_sorbent +
            twoBedAdHT.AdHT.summary.mass_hx_ads))
            "Specific heating power";
          Real SHP_sor_ads_evp_cond(unit="W/kg") = -Q_A_use /
            ((cycleController.t_cycle) * (twoBedAdHT.AdHT.summary.mass_sorbent +
            twoBedAdHT.AdHT.summary.mass_hx_ads +
            twoBedAdHT.AdHT.summary.mass_hx_evap +
            twoBedAdHT.AdHT.summary.mass_hx_cond))
            "Specific heating power";

          Modelica.SIunits.Temperature T_sor1_rec(start=0, fixed=true);
          Modelica.SIunits.Temperature T_wall1_rec(start=0, fixed=true);
          Modelica.SIunits.Temperature T_fluid1_rec(start=0, fixed=true);

          Modelica.SIunits.Temperature T_sor1(start=0, fixed=true);
          Modelica.SIunits.Temperature T_wall1(start=0, fixed=true);
          Modelica.SIunits.Temperature T_fluid1(start=0, fixed=true);

          Modelica.SIunits.Temperature T_fluid1_use(start=0, fixed=true);

          Modelica.SIunits.Temperature T_sor2_rec(start=0, fixed=true);
          Modelica.SIunits.Temperature T_wall2_rec(start=0, fixed=true);
          Modelica.SIunits.Temperature T_fluid2_rec(start=0, fixed=true);

          Modelica.SIunits.Temperature T_sor2(start=0, fixed=true);
          Modelica.SIunits.Temperature T_wall2(start=0, fixed=true);
          Modelica.SIunits.Temperature T_fluid2(start=0, fixed=true);

          Modelica.SIunits.Temperature T_fluid2_use(start=0, fixed=true);

          Modelica.SIunits.Energy U_rec(start=0, fixed=true) = U_rec_mass
            "Energy recoverd during recovery phase";
          // Modelica.SIunits.Energy U_rec_heat(start=0, fixed=true)
          //   "Energy recoverd during recovery phase";
          Modelica.SIunits.Energy U_rec_mass(start=0, fixed=true)
            "Energy recoverd during recovery phase";

          // Modelica.SIunits.HeatFlowRate Q_flow_rec_heat=
          //   if (twoBedAdHT.openEvaporator_ads1 < 0.5 and
          //       twoBedAdHT.openCondenser_ads1 < 0.5 and
          //       cycleController.phase==2)
          //   then -twoBedAdHT.AdHT.summary.adsorberBedOne.DH_liquid
          //   else 0
          //   "Absolute value of recoverd enthalpy flow";
          Modelica.SIunits.HeatFlowRate Q_flow_rec_mass=
            if (twoBedAdHT.openEvaporator_ads1 < 0.5 and
                twoBedAdHT.openCondenser_ads1 < 0.5 and
                cycleController.phase==2)
            then twoBedAdHT.AdHT.adsorberBedTwo.VLE_massRecovery.m_flow*
                 actualStream(twoBedAdHT.AdHT.adsorberBedOne.VLE_massRecovery.h_outflow)
            else 0
            "Absolute value of recoverd enthalpy flow";

        algorithm
          when (cycleController.cycle==cyclicSteadyState) then
            integrate :=1;
          end when;
          when not (cycleController.cycle==cyclicSteadyState) then
            integrate :=0;
          end when;

          when integrate==1 and cycleController.phase==0 then
            T_sor1_rec :=twoBedAdHT.AdHT.summary.adsorberBedOne.T_adsorpt_avg;
            T_wall1_rec :=twoBedAdHT.AdHT.summary.adsorberBedOne.T_wall_avg;
            T_fluid1_rec := twoBedAdHT.AdHT.summary.adsorberBedOne.T_liq_outlet;
          end when;

          when integrate==1 and cycleController.phase==1 then
            T_sor1 :=twoBedAdHT.AdHT.summary.adsorberBedOne.T_adsorpt_avg;
            T_wall1 :=twoBedAdHT.AdHT.summary.adsorberBedOne.T_wall_avg;
            T_fluid1 := twoBedAdHT.AdHT.summary.adsorberBedOne.T_liq_outlet;
          end when;

          when integrate==1 and cycleController.phase==2 then
            T_fluid1_use := twoBedAdHT.AdHT.summary.adsorberBedOne.T_liq_outlet;
          end when;

          when integrate==1 and cycleController.phase==3 then
            T_sor2_rec :=twoBedAdHT.AdHT.summary.adsorberBedTwo.T_adsorpt_avg;
            T_wall2_rec :=twoBedAdHT.AdHT.summary.adsorberBedTwo.T_wall_avg;
            T_fluid2_rec :=twoBedAdHT.AdHT.summary.adsorberBedTwo.T_liq_outlet;
          end when;

          when integrate==1 and cycleController.phase==4 then
            T_sor2 :=twoBedAdHT.AdHT.summary.adsorberBedTwo.T_adsorpt_avg;
            T_wall2 :=twoBedAdHT.AdHT.summary.adsorberBedTwo.T_wall_avg;
            T_fluid2 :=twoBedAdHT.AdHT.summary.adsorberBedTwo.T_liq_outlet;
          end when;

          when integrate==1 and cycleController.phase==5 then
            T_fluid2_use := twoBedAdHT.AdHT.summary.adsorberBedTwo.T_liq_outlet;
          end when;

        equation

          if (integrate==1) then
            der(Q_E) = der(twoBedAdHT.AdHT.summary.Q_E);
            der(Q_A_input) = der(twoBedAdHT.AdHT.summary.Q_A_ads1_input) +
              der(twoBedAdHT.AdHT.summary.Q_A_ads2_input);
            der(Q_A_use) = der(twoBedAdHT.Q_A_use1) +
              der(twoBedAdHT.Q_A_use2);

            der(E_E) = der(twoBedAdHT.E_E);
            der(E_A_input) = der(twoBedAdHT.E_A_input1) +
              der(twoBedAdHT.E_A_input2);
            der(E_A_use) = der(twoBedAdHT.E_A_use1) +
              der(twoBedAdHT.E_A_use2);

            // der(U_rec_heat) = Q_flow_rec_heat;
            der(U_rec_mass) = Q_flow_rec_mass;

          else
            der(Q_E) = 0;
            der(Q_A_input) = 0;
            der(Q_A_use) = 0;

            der(E_E) = 0;
            der(E_A_input) = 0;
            der(E_A_use) = 0;

            // der(U_rec_heat) = 0;
            der(U_rec_mass) = 0;

          end if;
          //
          // Annotations
          //
            annotation (experiment(
              StopTime=25000,
              __Dymola_NumberOfIntervals=25000,
              __Dymola_Algorithm="Dassl"),          Documentation(revisions="<html>
<ul>
  <li>
  January 28, 2021, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>",         info="<html>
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
        end TwoBedAdHT_MR_EqualPHPD;

        model TwoBedAdHT_MR_EqualPHPD_SHPmax
          "Parametrization leading to maximum SHP_tot"
          extends TwoBedAdHT_MR_EqualPHPD(
            cycleController(
              final t_ph_pc=49.23853269,
              final t_use_des=229.771887,
              final t_recovery=3.013738228),
            twoBedAdHT(
              final V_flow_ads=0.00025,
              final scale_evap=1.344193906,
              final scale_cond=0.4797550553,
              final n_fin_outer=345.5899619,
              final h_fin_outer=0.006500898022,
              final t_fin_outer = 0.00012,
              AdHT(
                final rhoInitial_evap_VLE = 75.169930678883,
                final rhoInitial_cond_VLE = 150.322211396867,
                final xInitial_Wpair_ads1 = (0.0526887118216977+0.148147054880901)/2,
                final xInitial_Wpair_ads2 = (0.0526887118216977+0.148147054880901)/2)));

          annotation (experiment(
              StopTime=14072,
              __Dymola_NumberOfIntervals=14072,
              Tolerance=1e-08,
              __Dymola_Algorithm="Dassl"));
        end TwoBedAdHT_MR_EqualPHPD_SHPmax;

        model TwoBedAdHT_MR_EqualPHPD_COPmax
          "Parametrization leading to maximum COP_ex"
          extends TwoBedAdHT_MR_EqualPHPD(
            cycleController(
              final t_ph_pc=150.2959273,
              final t_use_des=2891.355577,
              final t_recovery=173.7888153),
            twoBedAdHT(
              final V_flow_ads=4.834926988e-05,
              final scale_evap=11.85926457,
              final scale_cond=8.879594269,
              final n_fin_outer=466.5687326,
              final h_fin_outer=0.03,
              final t_fin_outer = 0.00012,
              AdHT(
                final rhoInitial_evap_VLE = 205.0000107384868,
                final rhoInitial_cond_VLE = 149.570116388529,
                final xInitial_Wpair_ads1 = (0.0559305799047663+0.141501712175584)/2,
                final xInitial_Wpair_ads2 = (0.0559305799047663+0.141501712175584)/2)));

          annotation (experiment(
              StopTime=160772,
              __Dymola_NumberOfIntervals=160772,
              Tolerance=1e-08,
              __Dymola_Algorithm="Dassl"));
        end TwoBedAdHT_MR_EqualPHPD_COPmax;

        model TwoBedAdHT_HMR_EqualPHPD
          "Test model for a two-bed adsorption heat transformer with heat and mass recovery"
          extends
            TransHeat.Publications.AdsorptionHeatTransformer.HPC2021_AdHT_RecoverySchemes.BaseClasses.PartialModelicaTester(
              redeclare MUSCOD.TILMediaLibrary.TwoBedAdHT_HMR twoBedAdHT(
              activateAdsorberVolumeFlow_ads1=cycleController.V_flow_A1,
              openEvaporator_ads1=cycleController.openEvaporator_ads1,
              openCondenser_ads1=cycleController.openCondenser_ads1,
              T_input_ads1=cycleController.T_A1,
              activateAdsorberVolumeFlow_ads2=cycleController.V_flow_A2,
              openEvaporator_ads2=cycleController.openEvaporator_ads2,
              openCondenser_ads2=cycleController.openCondenser_ads2,
              T_input_ads2=cycleController.T_A2,
              T_low=cycleController.T_low,
              T_med=cycleController.T_medium,
              T_hot=cycleController.T_hot,
              V_flow_ads(displayUnit="m3/s") = 10/60/1000,
              massRecovery=cycleController.openRecoveryValves));

          //
          // Definition of models
          //
          PhaseTimeController.TwoBedlAdsorptionHeatTransformer_Recovery_6Phases__CycleCount
            cycleController(
            T_ads_inlet=cycleController.T_hot,
            t_ph_pc=50,
            t_use_des=450,
            t_recovery=25,
            t_pc_ph=cycleController.t_ph_pc,
            t_des_use=cycleController.t_use_des)
            "Model of the phase time controller"
            annotation (Placement(transformation(extent={{-80,-30},{-20,30}})));

          //
          // For dymola optimization
          //
          parameter Integer cyclicSteadyState= 25
            "Cycle at which cyclic-steady-state condition is assmued";

          Integer integrate(start=0)
            " = 1, if ready for integration";

          Modelica.SIunits.Energy Q_E(start=0, fixed=true)
            "Integrated heat flow of evaporator";
          Modelica.SIunits.Energy Q_A_input(start=0, fixed=true)
            "Provided energy to adsorber";
          Modelica.SIunits.Energy Q_A_use(start=0, fixed=true)
            "Useful energy of adsorber";

          Modelica.SIunits.Energy E_E(start=0, fixed=true)
            "Integrated exergy flow of evaporator";
          Modelica.SIunits.Energy E_A_input(start=0, fixed=true)
            "Provided exergy to adsorber";
          Modelica.SIunits.Energy E_A_use(start=0, fixed=true)
            "Useful exergy of adsorber";

          Real COP(unit="J/J") = -Q_A_use /
            (Q_A_input+Q_E+Modelica.Constants.small)
            "Coefficient of performance";

          Real COP_ex(unit="J/J") = -E_A_use /
            (E_A_input+E_E+Modelica.Constants.small)
            "Exergetic coefficient of performance";

          Real SHP_sor(unit="W/kg") = -Q_A_use /
            ((cycleController.t_cycle) * (twoBedAdHT.AdHT.summary.mass_sorbent))
            "Specific heating power";
          Real SHP_sor_ads(unit="W/kg") = -Q_A_use /
            ((cycleController.t_cycle) * (twoBedAdHT.AdHT.summary.mass_sorbent +
            twoBedAdHT.AdHT.summary.mass_hx_ads))
            "Specific heating power";
          Real SHP_sor_ads_evp_cond(unit="W/kg") = -Q_A_use /
            ((cycleController.t_cycle) * (twoBedAdHT.AdHT.summary.mass_sorbent +
            twoBedAdHT.AdHT.summary.mass_hx_ads +
            twoBedAdHT.AdHT.summary.mass_hx_evap +
            twoBedAdHT.AdHT.summary.mass_hx_cond))
            "Specific heating power";

          Modelica.SIunits.Temperature T_sor1_rec(start=0, fixed=true);
          Modelica.SIunits.Temperature T_wall1_rec(start=0, fixed=true);
          Modelica.SIunits.Temperature T_fluid1_rec(start=0, fixed=true);

          Modelica.SIunits.Temperature T_sor1(start=0, fixed=true);
          Modelica.SIunits.Temperature T_wall1(start=0, fixed=true);
          Modelica.SIunits.Temperature T_fluid1(start=0, fixed=true);

          Modelica.SIunits.Temperature T_fluid1_use(start=0, fixed=true);

          Modelica.SIunits.Temperature T_sor2_rec(start=0, fixed=true);
          Modelica.SIunits.Temperature T_wall2_rec(start=0, fixed=true);
          Modelica.SIunits.Temperature T_fluid2_rec(start=0, fixed=true);

          Modelica.SIunits.Temperature T_sor2(start=0, fixed=true);
          Modelica.SIunits.Temperature T_wall2(start=0, fixed=true);
          Modelica.SIunits.Temperature T_fluid2(start=0, fixed=true);

          Modelica.SIunits.Temperature T_fluid2_use(start=0, fixed=true);

          Modelica.SIunits.Energy U_rec(start=0, fixed=true) = U_rec_mass + U_rec_heat
            "Energy recoverd during recovery phase";
          Modelica.SIunits.Energy U_rec_heat(start=0, fixed=true)
            "Energy recoverd during recovery phase";
          Modelica.SIunits.Energy U_rec_mass(start=0, fixed=true)
            "Energy recoverd during recovery phase";

          Modelica.SIunits.HeatFlowRate Q_flow_rec_heat=
            if (twoBedAdHT.openEvaporator_ads1 < 0.5 and
                twoBedAdHT.openCondenser_ads1 < 0.5 and
                cycleController.phase==2)
            then -twoBedAdHT.AdHT.summary.adsorberBedOne.DH_liquid
            else 0
            "Absolute value of recoverd enthalpy flow";
          Modelica.SIunits.HeatFlowRate Q_flow_rec_mass=
            if (twoBedAdHT.openEvaporator_ads1 < 0.5 and
                twoBedAdHT.openCondenser_ads1 < 0.5 and
                cycleController.phase==2)
            then twoBedAdHT.AdHT.adsorberBedTwo.VLE_massRecovery.m_flow*
                 actualStream(twoBedAdHT.AdHT.adsorberBedOne.VLE_massRecovery.h_outflow)
            else 0
            "Absolute value of recoverd enthalpy flow";

        algorithm
          when (cycleController.cycle==cyclicSteadyState) then
            integrate :=1;
          end when;
          when not (cycleController.cycle==cyclicSteadyState) then
            integrate :=0;
          end when;

          when integrate==1 and cycleController.phase==0 then
            T_sor1_rec :=twoBedAdHT.AdHT.summary.adsorberBedOne.T_adsorpt_avg;
            T_wall1_rec :=twoBedAdHT.AdHT.summary.adsorberBedOne.T_wall_avg;
            T_fluid1_rec := twoBedAdHT.AdHT.summary.adsorberBedOne.T_liq_outlet;
          end when;

          when integrate==1 and cycleController.phase==1 then
            T_sor1 :=twoBedAdHT.AdHT.summary.adsorberBedOne.T_adsorpt_avg;
            T_wall1 :=twoBedAdHT.AdHT.summary.adsorberBedOne.T_wall_avg;
            T_fluid1 := twoBedAdHT.AdHT.summary.adsorberBedOne.T_liq_outlet;
          end when;

          when integrate==1 and cycleController.phase==2 then
            T_fluid1_use := twoBedAdHT.AdHT.summary.adsorberBedOne.T_liq_outlet;
          end when;

          when integrate==1 and cycleController.phase==3 then
            T_sor2_rec :=twoBedAdHT.AdHT.summary.adsorberBedTwo.T_adsorpt_avg;
            T_wall2_rec :=twoBedAdHT.AdHT.summary.adsorberBedTwo.T_wall_avg;
            T_fluid2_rec :=twoBedAdHT.AdHT.summary.adsorberBedTwo.T_liq_outlet;
          end when;

          when integrate==1 and cycleController.phase==4 then
            T_sor2 :=twoBedAdHT.AdHT.summary.adsorberBedTwo.T_adsorpt_avg;
            T_wall2 :=twoBedAdHT.AdHT.summary.adsorberBedTwo.T_wall_avg;
            T_fluid2 :=twoBedAdHT.AdHT.summary.adsorberBedTwo.T_liq_outlet;
          end when;

          when integrate==1 and cycleController.phase==5 then
            T_fluid2_use := twoBedAdHT.AdHT.summary.adsorberBedTwo.T_liq_outlet;
          end when;

        equation

          if (integrate==1) then
            der(Q_E) = der(twoBedAdHT.AdHT.summary.Q_E);
            der(Q_A_input) = der(twoBedAdHT.AdHT.summary.Q_A_ads1_input) +
              der(twoBedAdHT.AdHT.summary.Q_A_ads2_input);
            der(Q_A_use) = der(twoBedAdHT.Q_A_use1) +
              der(twoBedAdHT.Q_A_use2);

            der(E_E) = der(twoBedAdHT.E_E);
            der(E_A_input) = der(twoBedAdHT.E_A_input1) +
              der(twoBedAdHT.E_A_input2);
            der(E_A_use) = der(twoBedAdHT.E_A_use1) +
              der(twoBedAdHT.E_A_use2);

            der(U_rec_heat) = Q_flow_rec_heat;
            der(U_rec_mass) = Q_flow_rec_mass;

          else
            der(Q_E) = 0;
            der(Q_A_input) = 0;
            der(Q_A_use) = 0;

            der(E_E) = 0;
            der(E_A_input) = 0;
            der(E_A_use) = 0;

            der(U_rec_heat) = 0;
            der(U_rec_mass) = 0;

          end if;
          //
          // Annotations
          //
            annotation (experiment(
              StopTime=25000,
              __Dymola_NumberOfIntervals=25000,
              __Dymola_Algorithm="Dassl"),          Documentation(revisions="<html>
<ul>
  <li>
  January 28, 2021, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>",         info="<html>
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
        end TwoBedAdHT_HMR_EqualPHPD;

        model TwoBedAdHT_HMR_EqualPHPD_SHPmax
          "Parametrization leading to maximum SHP_tot"
          extends TwoBedAdHT_HMR_EqualPHPD(
            cycleController(
              final t_ph_pc=31.52524631,
              final t_use_des=187.439289,
              final t_recovery=3.097448306),
            twoBedAdHT(
              final V_flow_ads=0.00025,
              final scale_evap=1.069964585,
              final scale_cond=0.4124249392,
              final n_fin_outer=360.6358504,
              final h_fin_outer=0.005136975227,
              final t_fin_outer = 0.00012,
              AdHT(
                final rhoInitial_evap_VLE = 75.7895329344634,
                final rhoInitial_cond_VLE = 150.413656787625,
                final xInitial_Wpair_ads1 = (0.0568133188296078+0.140568420161899)/2,
                final xInitial_Wpair_ads2 = (0.0568133188296078+0.140568420161899)/2)));

          annotation (experiment(
              StopTime=11103,
              __Dymola_NumberOfIntervals=11103,
              Tolerance=1e-08,
              __Dymola_Algorithm="Dassl"));
        end TwoBedAdHT_HMR_EqualPHPD_SHPmax;

        model TwoBedAdHT_HMR_EqualPHPD_COPmax
          "Parametrization leading to maximum COP_ex"
          extends TwoBedAdHT_HMR_EqualPHPD(
            cycleController(
              final t_ph_pc=151.4108963,
              final t_use_des=2803.054519,
              final t_recovery=26.80462066),
            twoBedAdHT(
              final V_flow_ads=5.651447351e-05,
              final scale_evap=12.16650051,
              final scale_cond=8.173370455,
              final n_fin_outer=466.569,
              final h_fin_outer=0.03,
              final t_fin_outer = 0.00012,
              AdHT(
                final rhoInitial_evap_VLE = 205.0001472212778,
                final rhoInitial_cond_VLE = 149.570206585099,
                final xInitial_Wpair_ads1 = (0.0509940354223475+0.139217973468785)/2,
                final xInitial_Wpair_ads2 = (0.0509940354223475+0.139217973468785)/2)));

          annotation (experiment(
              StopTime=149064,
              __Dymola_NumberOfIntervals=149064,
              Tolerance=1e-08,
              __Dymola_Algorithm="Dassl"));
        end TwoBedAdHT_HMR_EqualPHPD_COPmax;
      end UseCaseVaporization;

      package UseCaseUpgrade "Use case 'vaporization': T_low / T_med / T_med->T_high || T_med  is adsorber inlet temperature during use phase"
      extends Internals.ClassTypes.ModelPackage;
        model TwoBedAdHT_EqualPHPD
          "Test model for a two-bed adsorption heat transformer"
          extends
            TransHeat.Publications.AdsorptionHeatTransformer.HPC2021_AdHT_RecoverySchemes.BaseClasses.PartialModelicaTester(
              redeclare MUSCOD.TILMediaLibrary.TwoBedAdHT twoBedAdHT(
              activateAdsorberVolumeFlow_ads1=cycleController.V_flow_A1,
              openEvaporator_ads1=cycleController.openEvaporator_ads1,
              openCondenser_ads1=cycleController.openCondenser_ads1,
              T_input_ads1=cycleController.T_A1,
              activateAdsorberVolumeFlow_ads2=cycleController.V_flow_A2,
              openEvaporator_ads2=cycleController.openEvaporator_ads2,
              openCondenser_ads2=cycleController.openCondenser_ads2,
              T_input_ads2=cycleController.T_A2,
              T_low=cycleController.T_low,
              T_med=cycleController.T_medium,
              T_hot=cycleController.T_hot,
              V_flow_ads(displayUnit="l/min") = 8.3333333333333e-06));

          //
          // Definition of models
          //
          PhaseTimeController.TwoBedlAdsorptionHeatTransformer_4Phases__CycleCount
            cycleController(
            t_ph_pc=50,
            t_use_des=75,
            t_pc_ph=cycleController.t_ph_pc,
            t_des_use=cycleController.t_use_des)
            "Model of the phase time controller"
            annotation (Placement(transformation(extent={{-80,-30},{-20,30}})));

          //
          // For dymola optimization
          //
          parameter Integer cyclicSteadyState= 25
            "Cycle at which cyclic-steady-state condition is assmued";

          Integer integrate(start=0)
            " = 1, if ready for integration";

          Modelica.SIunits.Energy Q_E(start=0, fixed=true)
            "Integrated heat flow of evaporator";
          Modelica.SIunits.Energy Q_A_input(start=0, fixed=true)
            "Provided energy to adsorber";
          Modelica.SIunits.Energy Q_A_use(start=0, fixed=true)
            "Useful energy of adsorber";

          Modelica.SIunits.Energy E_E(start=0, fixed=true)
            "Integrated exergy flow of evaporator";
          Modelica.SIunits.Energy E_A_input(start=0, fixed=true)
            "Provided exergy to adsorber";
          Modelica.SIunits.Energy E_A_use(start=0, fixed=true)
            "Useful exergy of adsorber";

          Real COP(unit="J/J") = -Q_A_use /
            (Q_A_input+Q_E+Modelica.Constants.small)
            "Coefficient of performance";

          Real COP_ex(unit="J/J") = -E_A_use /
            (E_A_input+E_E+Modelica.Constants.small)
            "Exergetic coefficient of performance";

          Real SHP_sor(unit="W/kg") = -Q_A_use /
            ((cycleController.t_cycle) * (twoBedAdHT.AdHT.summary.mass_sorbent))
            "Specific heating power";
          Real SHP_sor_ads(unit="W/kg") = -Q_A_use /
            ((cycleController.t_cycle) * (twoBedAdHT.AdHT.summary.mass_sorbent +
            twoBedAdHT.AdHT.summary.mass_hx_ads))
            "Specific heating power";
          Real SHP_sor_ads_evp_cond(unit="W/kg") = -Q_A_use /
            ((cycleController.t_cycle) * (twoBedAdHT.AdHT.summary.mass_sorbent +
            twoBedAdHT.AdHT.summary.mass_hx_ads +
            twoBedAdHT.AdHT.summary.mass_hx_evap +
            twoBedAdHT.AdHT.summary.mass_hx_cond))
            "Specific heating power";

          Modelica.SIunits.Temperature T_sor1(start=0, fixed=true);
          Modelica.SIunits.Temperature T_wall1(start=0, fixed=true);
          Modelica.SIunits.Temperature T_fluid1(start=0, fixed=true);
          Modelica.SIunits.Temperature T_fluid1_use(start=0, fixed=true);
          Modelica.SIunits.Temperature T_sor2(start=0, fixed=true);
          Modelica.SIunits.Temperature T_wall2(start=0, fixed=true);
          Modelica.SIunits.Temperature T_fluid2(start=0, fixed=true);
          Modelica.SIunits.Temperature T_fluid2_use(start=0, fixed=true);

        algorithm
          when (cycleController.cycle==cyclicSteadyState) then
            integrate :=1;
          end when;
          when not (cycleController.cycle==cyclicSteadyState) then
            integrate :=0;
          end when;

          when integrate==1 and cycleController.phase==1 then
            T_sor1 :=twoBedAdHT.AdHT.summary.adsorberBedOne.T_adsorpt_avg;
            T_wall1 :=twoBedAdHT.AdHT.summary.adsorberBedOne.T_wall_avg;
            T_fluid1 := twoBedAdHT.AdHT.summary.adsorberBedOne.T_liq_outlet;
          end when;

          when integrate==1 and cycleController.phase==2 then
            T_fluid1_use := twoBedAdHT.AdHT.summary.adsorberBedOne.T_liq_outlet;
          end when;

          when integrate==1 and cycleController.phase==3 then
            T_sor2 :=twoBedAdHT.AdHT.summary.adsorberBedTwo.T_adsorpt_avg;
            T_wall2 :=twoBedAdHT.AdHT.summary.adsorberBedTwo.T_wall_avg;
            T_fluid2 :=twoBedAdHT.AdHT.summary.adsorberBedTwo.T_liq_outlet;
          end when;

          when integrate==1 and cycleController.phase==0 then
            T_fluid2_use := twoBedAdHT.AdHT.summary.adsorberBedTwo.T_liq_outlet;
          end when;

        equation
          if (integrate==1) then
            der(Q_E) = der(twoBedAdHT.AdHT.summary.Q_E);
            der(Q_A_input) = der(twoBedAdHT.AdHT.summary.Q_A_ads1_input) +
              der(twoBedAdHT.AdHT.summary.Q_A_ads2_input);
            der(Q_A_use) = der(twoBedAdHT.Q_A_use1) +
              der(twoBedAdHT.Q_A_use2);

            der(E_E) = der(twoBedAdHT.E_E);
            der(E_A_input) = der(twoBedAdHT.E_A_input1) +
              der(twoBedAdHT.E_A_input2);
            der(E_A_use) = der(twoBedAdHT.E_A_use1) +
              der(twoBedAdHT.E_A_use2);

          else
            der(Q_E) = 0;
            der(Q_A_input) = 0;
            der(Q_A_use) = 0;

            der(E_E) = 0;
            der(E_A_input) = 0;
            der(E_A_use) = 0;

          end if;

          //
          // Annotations
          //
            annotation (experiment(
              StopTime=25000,
              __Dymola_NumberOfIntervals=25000,
              __Dymola_Algorithm="Dassl"),          Documentation(revisions="<html>
<ul>
  <li>
  January 28, 2021, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>",         info="<html>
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
        end TwoBedAdHT_EqualPHPD;

        model TwoBedAdHT_HR_EqualPHPD
          "Test model for a two-bed adsorption heat transformer with heat recovery"
          extends
            TransHeat.Publications.AdsorptionHeatTransformer.HPC2021_AdHT_RecoverySchemes.BaseClasses.PartialModelicaTester(
              redeclare MUSCOD.TILMediaLibrary.TwoBedAdHT_HR twoBedAdHT(
              activateAdsorberVolumeFlow_ads1=cycleController.V_flow_A1,
              openEvaporator_ads1=cycleController.openEvaporator_ads1,
              openCondenser_ads1=cycleController.openCondenser_ads1,
              T_input_ads1=cycleController.T_A1,
              activateAdsorberVolumeFlow_ads2=cycleController.V_flow_A2,
              openEvaporator_ads2=cycleController.openEvaporator_ads2,
              openCondenser_ads2=cycleController.openCondenser_ads2,
              T_input_ads2=cycleController.T_A2,
              T_low=cycleController.T_low,
              T_med=cycleController.T_medium,
              T_hot=cycleController.T_hot,
              V_flow_ads(displayUnit="l/min") = 8.3333333333333e-06));

          //
          // Definition of models
          //
          PhaseTimeController.TwoBedlAdsorptionHeatTransformer_Recovery_6Phases__CycleCount
            cycleController(
            t_ph_pc=50,
            t_use_des=75,
            t_pc_ph=cycleController.t_ph_pc,
            t_des_use=cycleController.t_use_des)
            "Model of the phase time controller"
            annotation (Placement(transformation(extent={{-80,-30},{-20,30}})));

          //
          // For dymola optimization
          //
          parameter Integer cyclicSteadyState= 25
            "Cycle at which cyclic-steady-state condition is assmued";

          Integer integrate(start=0)
            " = 1, if ready for integration";

          Modelica.SIunits.Energy Q_E(start=0, fixed=true)
            "Integrated heat flow of evaporator";
          Modelica.SIunits.Energy Q_A_input(start=0, fixed=true)
            "Provided energy to adsorber";
          Modelica.SIunits.Energy Q_A_use(start=0, fixed=true)
            "Useful energy of adsorber";

          Modelica.SIunits.Energy E_E(start=0, fixed=true)
            "Integrated exergy flow of evaporator";
          Modelica.SIunits.Energy E_A_input(start=0, fixed=true)
            "Provided exergy to adsorber";
          Modelica.SIunits.Energy E_A_use(start=0, fixed=true)
            "Useful exergy of adsorber";

          Real COP(unit="J/J") = -Q_A_use /
            (Q_A_input+Q_E+Modelica.Constants.small)
            "Coefficient of performance";

          Real COP_ex(unit="J/J") = -E_A_use /
            (E_A_input+E_E+Modelica.Constants.small)
            "Exergetic coefficient of performance";

          Real SHP_sor(unit="W/kg") = -Q_A_use /
            ((cycleController.t_cycle) * (twoBedAdHT.AdHT.summary.mass_sorbent))
            "Specific heating power";
          Real SHP_sor_ads(unit="W/kg") = -Q_A_use /
            ((cycleController.t_cycle) * (twoBedAdHT.AdHT.summary.mass_sorbent +
            twoBedAdHT.AdHT.summary.mass_hx_ads))
            "Specific heating power";
          Real SHP_sor_ads_evp_cond(unit="W/kg") = -Q_A_use /
            ((cycleController.t_cycle) * (twoBedAdHT.AdHT.summary.mass_sorbent +
            twoBedAdHT.AdHT.summary.mass_hx_ads +
            twoBedAdHT.AdHT.summary.mass_hx_evap +
            twoBedAdHT.AdHT.summary.mass_hx_cond))
            "Specific heating power";

          Modelica.SIunits.Temperature T_sor1(start=0, fixed=true);
          Modelica.SIunits.Temperature T_wall1(start=0, fixed=true);
          Modelica.SIunits.Temperature T_fluid1(start=0, fixed=true);
          Modelica.SIunits.Temperature T_fluid1_use(start=0, fixed=true);
          Modelica.SIunits.Temperature T_sor2(start=0, fixed=true);
          Modelica.SIunits.Temperature T_wall2(start=0, fixed=true);
          Modelica.SIunits.Temperature T_fluid2(start=0, fixed=true);
          Modelica.SIunits.Temperature T_fluid2_use(start=0, fixed=true);

        algorithm
          when (cycleController.cycle==cyclicSteadyState) then
            integrate :=1;
          end when;
          when not (cycleController.cycle==cyclicSteadyState) then
            integrate :=0;
          end when;

          when integrate==1 and cycleController.phase==1 then
            T_sor1 :=twoBedAdHT.AdHT.summary.adsorberBedOne.T_adsorpt_avg;
            T_wall1 :=twoBedAdHT.AdHT.summary.adsorberBedOne.T_wall_avg;
            T_fluid1 := twoBedAdHT.AdHT.summary.adsorberBedOne.T_liq_outlet;
          end when;

          when integrate==1 and cycleController.phase==2 then
            T_fluid1_use := twoBedAdHT.AdHT.summary.adsorberBedOne.T_liq_outlet;
          end when;

          when integrate==1 and cycleController.phase==4 then
            T_sor2 :=twoBedAdHT.AdHT.summary.adsorberBedTwo.T_adsorpt_avg;
            T_wall2 :=twoBedAdHT.AdHT.summary.adsorberBedTwo.T_wall_avg;
            T_fluid2 :=twoBedAdHT.AdHT.summary.adsorberBedTwo.T_liq_outlet;
          end when;

          when integrate==1 and cycleController.phase==5 then
            T_fluid2_use := twoBedAdHT.AdHT.summary.adsorberBedTwo.T_liq_outlet;
          end when;

        equation
          if (integrate==1) then
            der(Q_E) = der(twoBedAdHT.AdHT.summary.Q_E);
            der(Q_A_input) = der(twoBedAdHT.AdHT.summary.Q_A_ads1_input) +
              der(twoBedAdHT.AdHT.summary.Q_A_ads2_input);
            der(Q_A_use) = der(twoBedAdHT.Q_A_use1) +
              der(twoBedAdHT.Q_A_use2);

            der(E_E) = der(twoBedAdHT.E_E);
            der(E_A_input) = der(twoBedAdHT.E_A_input1) +
              der(twoBedAdHT.E_A_input2);
            der(E_A_use) = der(twoBedAdHT.E_A_use1) +
              der(twoBedAdHT.E_A_use2);

          else
            der(Q_E) = 0;
            der(Q_A_input) = 0;
            der(Q_A_use) = 0;

            der(E_E) = 0;
            der(E_A_input) = 0;
            der(E_A_use) = 0;

          end if;

          //
          // Annotations
          //
            annotation (experiment(
              StopTime=25000,
              __Dymola_NumberOfIntervals=25000,
              __Dymola_Algorithm="Dassl"),          Documentation(revisions="<html>
<ul>
  <li>
  January 28, 2021, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>",         info="<html>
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
        end TwoBedAdHT_HR_EqualPHPD;

        model TwoBedAdHT_MR_EqualPHPD
          "Test model for a two-bed adsorption heat transformer with mass recovery"
          extends
            TransHeat.Publications.AdsorptionHeatTransformer.HPC2021_AdHT_RecoverySchemes.BaseClasses.PartialModelicaTester(
              redeclare MUSCOD.TILMediaLibrary.TwoBedAdHT_MR twoBedAdHT(
              activateAdsorberVolumeFlow_ads1=cycleController.V_flow_A1,
              openEvaporator_ads1=cycleController.openEvaporator_ads1,
              openCondenser_ads1=cycleController.openCondenser_ads1,
              T_input_ads1=cycleController.T_A1,
              activateAdsorberVolumeFlow_ads2=cycleController.V_flow_A2,
              openEvaporator_ads2=cycleController.openEvaporator_ads2,
              openCondenser_ads2=cycleController.openCondenser_ads2,
              T_input_ads2=cycleController.T_A2,
              T_low=cycleController.T_low,
              T_med=cycleController.T_medium,
              T_hot=cycleController.T_hot,
              V_flow_ads(displayUnit="l/min") = 8.3333333333333e-06,
              massRecovery=cycleController.openRecoveryValves));

          //
          // Definition of models
          //
          PhaseTimeController.TwoBedlAdsorptionHeatTransformer_Recovery_6Phases__CycleCount
            cycleController(
            t_ph_pc=50,
            t_use_des=75,
            t_pc_ph=cycleController.t_ph_pc,
            t_des_use=cycleController.t_use_des)
            "Model of the phase time controller"
            annotation (Placement(transformation(extent={{-80,-30},{-20,30}})));

          //
          // For dymola optimization
          //
          parameter Integer cyclicSteadyState= 25
            "Cycle at which cyclic-steady-state condition is assmued";

          Integer integrate(start=0)
            " = 1, if ready for integration";

          Modelica.SIunits.Energy Q_E(start=0, fixed=true)
            "Integrated heat flow of evaporator";
          Modelica.SIunits.Energy Q_A_input(start=0, fixed=true)
            "Provided energy to adsorber";
          Modelica.SIunits.Energy Q_A_use(start=0, fixed=true)
            "Useful energy of adsorber";

          Modelica.SIunits.Energy E_E(start=0, fixed=true)
            "Integrated exergy flow of evaporator";
          Modelica.SIunits.Energy E_A_input(start=0, fixed=true)
            "Provided exergy to adsorber";
          Modelica.SIunits.Energy E_A_use(start=0, fixed=true)
            "Useful exergy of adsorber";

          Real COP(unit="J/J") = -Q_A_use /
            (Q_A_input+Q_E+Modelica.Constants.small)
            "Coefficient of performance";

          Real COP_ex(unit="J/J") = -E_A_use /
            (E_A_input+E_E+Modelica.Constants.small)
            "Exergetic coefficient of performance";

          Real SHP_sor(unit="W/kg") = -Q_A_use /
            ((cycleController.t_cycle) * (twoBedAdHT.AdHT.summary.mass_sorbent))
            "Specific heating power";
          Real SHP_sor_ads(unit="W/kg") = -Q_A_use /
            ((cycleController.t_cycle) * (twoBedAdHT.AdHT.summary.mass_sorbent +
            twoBedAdHT.AdHT.summary.mass_hx_ads))
            "Specific heating power";
          Real SHP_sor_ads_evp_cond(unit="W/kg") = -Q_A_use /
            ((cycleController.t_cycle) * (twoBedAdHT.AdHT.summary.mass_sorbent +
            twoBedAdHT.AdHT.summary.mass_hx_ads +
            twoBedAdHT.AdHT.summary.mass_hx_evap +
            twoBedAdHT.AdHT.summary.mass_hx_cond))
            "Specific heating power";

          Modelica.SIunits.Temperature T_sor1(start=0, fixed=true);
          Modelica.SIunits.Temperature T_wall1(start=0, fixed=true);
          Modelica.SIunits.Temperature T_fluid1(start=0, fixed=true);
          Modelica.SIunits.Temperature T_fluid1_use(start=0, fixed=true);
          Modelica.SIunits.Temperature T_sor2(start=0, fixed=true);
          Modelica.SIunits.Temperature T_wall2(start=0, fixed=true);
          Modelica.SIunits.Temperature T_fluid2(start=0, fixed=true);
          Modelica.SIunits.Temperature T_fluid2_use(start=0, fixed=true);

        algorithm
          when (cycleController.cycle==cyclicSteadyState) then
            integrate :=1;
          end when;
          when not (cycleController.cycle==cyclicSteadyState) then
            integrate :=0;
          end when;

          when integrate==1 and cycleController.phase==1 then
            T_sor1 :=twoBedAdHT.AdHT.summary.adsorberBedOne.T_adsorpt_avg;
            T_wall1 :=twoBedAdHT.AdHT.summary.adsorberBedOne.T_wall_avg;
            T_fluid1 := twoBedAdHT.AdHT.summary.adsorberBedOne.T_liq_outlet;
          end when;

          when integrate==1 and cycleController.phase==2 then
            T_fluid1_use := twoBedAdHT.AdHT.summary.adsorberBedOne.T_liq_outlet;
          end when;

          when integrate==1 and cycleController.phase==4 then
            T_sor2 :=twoBedAdHT.AdHT.summary.adsorberBedTwo.T_adsorpt_avg;
            T_wall2 :=twoBedAdHT.AdHT.summary.adsorberBedTwo.T_wall_avg;
            T_fluid2 :=twoBedAdHT.AdHT.summary.adsorberBedTwo.T_liq_outlet;
          end when;

          when integrate==1 and cycleController.phase==5 then
            T_fluid2_use := twoBedAdHT.AdHT.summary.adsorberBedTwo.T_liq_outlet;
          end when;

        equation
          if (integrate==1) then
            der(Q_E) = der(twoBedAdHT.AdHT.summary.Q_E);
            der(Q_A_input) = der(twoBedAdHT.AdHT.summary.Q_A_ads1_input) +
              der(twoBedAdHT.AdHT.summary.Q_A_ads2_input);
            der(Q_A_use) = der(twoBedAdHT.Q_A_use1) +
              der(twoBedAdHT.Q_A_use2);

            der(E_E) = der(twoBedAdHT.E_E);
            der(E_A_input) = der(twoBedAdHT.E_A_input1) +
              der(twoBedAdHT.E_A_input2);
            der(E_A_use) = der(twoBedAdHT.E_A_use1) +
              der(twoBedAdHT.E_A_use2);

          else
            der(Q_E) = 0;
            der(Q_A_input) = 0;
            der(Q_A_use) = 0;

            der(E_E) = 0;
            der(E_A_input) = 0;
            der(E_A_use) = 0;

          end if;

          //
          // Annotations
          //
            annotation (experiment(
              StopTime=25000,
              __Dymola_NumberOfIntervals=25000,
              __Dymola_Algorithm="Dassl"),          Documentation(revisions="<html>
<ul>
  <li>
  January 28, 2021, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>",         info="<html>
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
        end TwoBedAdHT_MR_EqualPHPD;

        model TwoBedAdHT_HMR_EqualPHPD
          "Test model for a two-bed adsorption heat transformer with heat and mass recovery"
          extends
            TransHeat.Publications.AdsorptionHeatTransformer.HPC2021_AdHT_RecoverySchemes.BaseClasses.PartialModelicaTester(
              redeclare MUSCOD.TILMediaLibrary.TwoBedAdHT_HMR twoBedAdHT(
              activateAdsorberVolumeFlow_ads1=cycleController.V_flow_A1,
              openEvaporator_ads1=cycleController.openEvaporator_ads1,
              openCondenser_ads1=cycleController.openCondenser_ads1,
              T_input_ads1=cycleController.T_A1,
              activateAdsorberVolumeFlow_ads2=cycleController.V_flow_A2,
              openEvaporator_ads2=cycleController.openEvaporator_ads2,
              openCondenser_ads2=cycleController.openCondenser_ads2,
              T_input_ads2=cycleController.T_A2,
              T_low=cycleController.T_low,
              T_med=cycleController.T_medium,
              T_hot=cycleController.T_hot,
              V_flow_ads(displayUnit="l/min") = 8.3333333333333e-06,
              massRecovery=cycleController.openRecoveryValves));

          //
          // Definition of models
          //
          PhaseTimeController.TwoBedlAdsorptionHeatTransformer_Recovery_6Phases__CycleCount
            cycleController(
            t_ph_pc=50,
            t_use_des=75,
            t_pc_ph=cycleController.t_ph_pc,
            t_des_use=cycleController.t_use_des)
            "Model of the phase time controller"
            annotation (Placement(transformation(extent={{-80,-30},{-20,30}})));

          //
          // For dymola optimization
          //
          parameter Integer cyclicSteadyState= 25
            "Cycle at which cyclic-steady-state condition is assmued";

          Integer integrate(start=0)
            " = 1, if ready for integration";

          Modelica.SIunits.Energy Q_E(start=0, fixed=true)
            "Integrated heat flow of evaporator";
          Modelica.SIunits.Energy Q_A_input(start=0, fixed=true)
            "Provided energy to adsorber";
          Modelica.SIunits.Energy Q_A_use(start=0, fixed=true)
            "Useful energy of adsorber";

          Modelica.SIunits.Energy E_E(start=0, fixed=true)
            "Integrated exergy flow of evaporator";
          Modelica.SIunits.Energy E_A_input(start=0, fixed=true)
            "Provided exergy to adsorber";
          Modelica.SIunits.Energy E_A_use(start=0, fixed=true)
            "Useful exergy of adsorber";

          Real COP(unit="J/J") = -Q_A_use /
            (Q_A_input+Q_E+Modelica.Constants.small)
            "Coefficient of performance";

          Real COP_ex(unit="J/J") = -E_A_use /
            (E_A_input+E_E+Modelica.Constants.small)
            "Exergetic coefficient of performance";

          Real SHP_sor(unit="W/kg") = -Q_A_use /
            ((cycleController.t_cycle) * (twoBedAdHT.AdHT.summary.mass_sorbent))
            "Specific heating power";
          Real SHP_sor_ads(unit="W/kg") = -Q_A_use /
            ((cycleController.t_cycle) * (twoBedAdHT.AdHT.summary.mass_sorbent +
            twoBedAdHT.AdHT.summary.mass_hx_ads))
            "Specific heating power";
          Real SHP_sor_ads_evp_cond(unit="W/kg") = -Q_A_use /
            ((cycleController.t_cycle) * (twoBedAdHT.AdHT.summary.mass_sorbent +
            twoBedAdHT.AdHT.summary.mass_hx_ads +
            twoBedAdHT.AdHT.summary.mass_hx_evap +
            twoBedAdHT.AdHT.summary.mass_hx_cond))
            "Specific heating power";

          Modelica.SIunits.Temperature T_sor1(start=0, fixed=true);
          Modelica.SIunits.Temperature T_wall1(start=0, fixed=true);
          Modelica.SIunits.Temperature T_fluid1(start=0, fixed=true);
          Modelica.SIunits.Temperature T_fluid1_use(start=0, fixed=true);
          Modelica.SIunits.Temperature T_sor2(start=0, fixed=true);
          Modelica.SIunits.Temperature T_wall2(start=0, fixed=true);
          Modelica.SIunits.Temperature T_fluid2(start=0, fixed=true);
          Modelica.SIunits.Temperature T_fluid2_use(start=0, fixed=true);

        algorithm
          when (cycleController.cycle==cyclicSteadyState) then
            integrate :=1;
          end when;
          when not (cycleController.cycle==cyclicSteadyState) then
            integrate :=0;
          end when;

          when integrate==1 and cycleController.phase==1 then
            T_sor1 :=twoBedAdHT.AdHT.summary.adsorberBedOne.T_adsorpt_avg;
            T_wall1 :=twoBedAdHT.AdHT.summary.adsorberBedOne.T_wall_avg;
            T_fluid1 := twoBedAdHT.AdHT.summary.adsorberBedOne.T_liq_outlet;
          end when;

          when integrate==1 and cycleController.phase==2 then
            T_fluid1_use := twoBedAdHT.AdHT.summary.adsorberBedOne.T_liq_outlet;
          end when;

          when integrate==1 and cycleController.phase==4 then
            T_sor2 :=twoBedAdHT.AdHT.summary.adsorberBedTwo.T_adsorpt_avg;
            T_wall2 :=twoBedAdHT.AdHT.summary.adsorberBedTwo.T_wall_avg;
            T_fluid2 :=twoBedAdHT.AdHT.summary.adsorberBedTwo.T_liq_outlet;
          end when;

          when integrate==1 and cycleController.phase==5 then
            T_fluid2_use := twoBedAdHT.AdHT.summary.adsorberBedTwo.T_liq_outlet;
          end when;

        equation
          if (integrate==1) then
            der(Q_E) = der(twoBedAdHT.AdHT.summary.Q_E);
            der(Q_A_input) = der(twoBedAdHT.AdHT.summary.Q_A_ads1_input) +
              der(twoBedAdHT.AdHT.summary.Q_A_ads2_input);
            der(Q_A_use) = der(twoBedAdHT.Q_A_use1) +
              der(twoBedAdHT.Q_A_use2);

            der(E_E) = der(twoBedAdHT.E_E);
            der(E_A_input) = der(twoBedAdHT.E_A_input1) +
              der(twoBedAdHT.E_A_input2);
            der(E_A_use) = der(twoBedAdHT.E_A_use1) +
              der(twoBedAdHT.E_A_use2);

          else
            der(Q_E) = 0;
            der(Q_A_input) = 0;
            der(Q_A_use) = 0;

            der(E_E) = 0;
            der(E_A_input) = 0;
            der(E_A_use) = 0;

          end if;

          //
          // Annotations
          //
            annotation (experiment(
              StopTime=25000,
              __Dymola_NumberOfIntervals=25000,
              __Dymola_Algorithm="Dassl"),          Documentation(revisions="<html>
<ul>
  <li>
  January 28, 2021, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>",         info="<html>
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
        end TwoBedAdHT_HMR_EqualPHPD;
      end UseCaseUpgrade;
    annotation (Documentation(revisions="<html>
<ul>
  <li>
  January 28, 2021, by Mirko Engelpracht:<br/>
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
    end TILMediaLibrary;
  annotation (Documentation(revisions="<html>
<ul>
  <li>
  January 28, 2021, by Mirko Engelpracht:<br/>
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
end HPC2021_AdHT_RecoverySchemes;
