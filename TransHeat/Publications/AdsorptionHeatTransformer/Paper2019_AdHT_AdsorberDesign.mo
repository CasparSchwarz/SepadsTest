within TransHeat.Publications.AdsorptionHeatTransformer;
package Paper2019_AdHT_AdsorberDesign
  "Package containing models used for paper of simulative adsorber design"
  extends Internals.ClassTypes.ApplicationPackage;

  package BasesClasses "Package containing base models"
  extends Internals.ClassTypes.PartialPackage;

    partial model PartialIdealHeatTransformer
      "Base model for all ideal heat transformers"

      //
      // Definition of inputs
      //
      input Real openEvaporator(start=1)
        "Status of valve between evaporator and adsorber"
        annotation (Dialog(tab="General",group="Inputs"));
      input Real openCondenser(start=0)
        "Status of valve between adsorber and condenser"
        annotation (Dialog(tab="General",group="Inputs"));
      input Modelica.SIunits.VolumeFlowRate V_flow_ads(start=-0)
        "Volume flow rate of secondary fluid of adsorber heat exchanger"
        annotation (Dialog(tab="General",group="Inputs"));
      input Modelica.SIunits.Temperature T_ads(start=273.15+90)
        "Inlet temperature of secondary fluid of adsorber heat exchanger"
        annotation (Dialog(tab="General",group="Inputs"));

      //
      // Definition of parameters describing the setting
      //
    protected
      final parameter Integer nCells_sorbent(min=1)=5
        "Discretization number of working pair cells"
        annotation (Dialog(tab = "General", group = "Discretisation"));
      final parameter Integer nCells_wall(min=1)=10
        "Discretization number of wall cells"
        annotation (Dialog(tab = "General", group = "Discretisation"));
      final parameter Integer nCells_liquid(min=2)=30
        "Discretization number of liquid cells"
        annotation (Dialog(tab = "General", group = "Discretisation"));

    public
      parameter Modelica.SIunits.Temperature T_low = 273.15 + 35
        "Fixed value for low temperature (i.e., condenser)"
        annotation (Dialog(tab="General", group="Settings"));
      parameter Modelica.SIunits.Temperature T_medium = 273.15 + 90
        "Fixed value for medium temperature (i.e., evaporator and desorption)"
        annotation (Dialog(tab="General", group="Settings"));
      parameter Modelica.SIunits.Temperature T_hot = 273.15 + 110
        "Fixed value for hot temperature (i.e., adsorption)"
        annotation (Dialog(tab="General", group="Settings"));

    protected
      parameter Modelica.SIunits.SpecificEnthalpy h_evp_l
        "Bubble specific enthalpy at medium temperature";
      parameter Modelica.SIunits.SpecificEnthalpy h_evp_v
        "Dew specific enthalpy at medium temperature";
      parameter Modelica.SIunits.SpecificEnthalpy h_cond_l
        "Bubble specific enthalpy at low temperature";
      parameter Modelica.SIunits.SpecificEnthalpy h_cond_v
        "Dew specific enthalpy at low temperature";
      parameter Modelica.SIunits.Pressure p_evp
        "Vapor pressure at medium temperature";
      parameter Modelica.SIunits.Pressure p_cond
        "Vapor pressure at low temperature";

      //
      // Definition of parameters describing the adsorber and adsorber geometry
      //
    public
      parameter Real n_fin_outer=250
        "Number of fins"
        annotation (Dialog(tab="General", group="Geometry"));
      parameter Modelica.SIunits.Length t_fin_outer=0.0001
        "Thickness of fins"
        annotation (Dialog(tab="General", group="Geometry"));
      parameter Modelica.SIunits.Length h_fin_outer=0.0075
        "Length of fins"
        annotation (Dialog(tab="General", group="Geometry"));

      parameter Real D(unit="m2/s")=2.73288e-10
        "Diffusion coefficient"
        annotation (Dialog(tab="General", group="Working Pair"));
      parameter Modelica.SIunits.CoefficientOfHeatTransfer alpha=130
        "Constant coefficient of heat transfer between wall and adsorbent"
        annotation (Dialog(tab="General", group="Working Pair"));

      //
      // Definition of additional parameters required for MUSCOD constraints
      //
      parameter Real COP_min(unit="J/J") = 0.1
        "Minimum coefficient of performance"
        annotation (Dialog(tab="General", group="Evaluation"));
      parameter Real fin_pich(unit="m") = 0.0007
        "Minimum fin pitch"
        annotation (Dialog(tab="General", group="Evaluation"));

      //
      // Definition of models
      //
      replaceable Components.ClosedAdsorbers.BaseClasses.PartialAdsorber_N1
        adsorberBed(
        final no_cells_liquid=nCells_liquid,
        final no_cells_wall=nCells_wall,
        final no_cells_sorbent=nCells_sorbent,
        final adsorberGeometry(
          final d_inner_hx=geometryModel.d_inner,
          final d_outer_hx=geometryModel.d_inner + 2*geometryModel.t_wall,
          final length_hx=geometryModel.l_hx,
          final length_heatTransfer_hx=geometryModel.n_tube*geometryModel.l_tube_wFins,
          final wallVolume_hx=geometryModel.m_hx/geometryModel.rho_hx),
        redeclare final model HeatTransfer_WPair_to_TubeWall =
            Components.HeatTransfers.TransportPhenomena.Internal.General.ConstantAlphaA
            (constantAlphaA=geometryModel.alphaA),
        redeclare final model HeatTransferModel_NS =
            Components.HeatTransfers.TransportPhenomena.Internal.Wall.LambdaCircular_GeometryBased
            (d_inner=geometryModel.d_inner, d_outer=geometryModel.d_outer),
        redeclare final model HeatTransferModel_WE =
            Components.HeatTransfers.TransportPhenomena.Internal.Wall.ConstantR
            ( constantR=1e12*nCells_wall),
        redeclare final model HeatTransferModel_TubeSide =
            Components.HeatTransfers.TransportPhenomena.External.LiquidTube.SiederTate,
        redeclare final model PressureDropModel =
            Components.Fittings.HydraulicResistors.TransportPhenomena.LiquidTube.ZeroPressureDrop,
        final no_components_VLE=1,
        final no_components_liquid=1,
        final m_sorbent=geometryModel.m_sor,
        pInitial_liquidCell_1=100000,
        TInitial_liquidCell_1=T_medium,
        TInitial_liquidCell_N=T_medium,
        TInitial_wallCell_1=T_medium,
        TInitial_wallCell_N=T_medium,
        TInitial_WPair=T_medium,
        final avoid_events=true,
        final is_activelyCloseable=true,
        final is_flapValve=false,
        redeclare model MassTransfer_evaporator =
            Components.MassTransfers.TransportPhenomena.LoadingDriven.Glueckauf
            (
            m_sorbent=geometryModel.m_sor/nCells_sorbent,
            r_sorbent=geometryModel.r_sorbent,
            D=D),
        redeclare model MassTransfer_condenser =
            Components.MassTransfers.TransportPhenomena.LoadingDriven.Glueckauf
            (
            m_sorbent=geometryModel.m_sor/nCells_sorbent,
            r_sorbent=geometryModel.r_sorbent,
            D=D),
        xInitial_Wpair=0.1) "Model of the adsorber bed"
        annotation (Placement(transformation(extent={{-20,-20},{20,20}})));

    protected
      TransHeat.Publications.Geometry.CalcGeometry_FinnedTubedHeatExchanger
        geometryModel(
        final n_fin_outer=n_fin_outer,
        final t_fin_outer=t_fin_outer,
        final h_fin_outer=h_fin_outer,
        final rho_bulk(displayUnit="kg/m3") = 849.777,
        final d_sorbent=0.0007,
        final alpha=alpha)
        "Model to calculate geometric parameters and parameters of transport phenomena of adsorber heat exchanger"
        annotation (Placement(transformation(extent={{-98,62},{-62,98}})));

      replaceable Components.Boundaries.BaseClasses.PartialMediaLibraryBoundary evaporator(
        final avoid_events=true,
        final boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.Pressure,
        final boundaryType_S=TransHeat.Internals.Types.BoundaryStream.SpecificEnthalpy,
        final use_pInput=false,
        final p=p_evp,
        final use_hInput=false,
        final h=h_evp_v)        "Model of ideal evaporator" annotation (Placement(
            transformation(
            extent={{-10,-10},{10,10}},
            rotation=90,
            origin={0,-80})));

      replaceable Components.Boundaries.BaseClasses.PartialMediaLibraryBoundary condenser(
        final avoid_events=true,
        final boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.Pressure,
        final boundaryType_S=TransHeat.Internals.Types.BoundaryStream.SpecificEnthalpy,
        final use_pInput=false,
        final p=p_cond,
        final use_hInput=false,
        final h=h_cond_v)       "Model of ideal condenser" annotation (Placement(
            transformation(
            extent={{-10,-10},{10,10}},
            rotation=90,
            origin={0,80})));

      replaceable Components.Boundaries.BaseClasses.PartialMediaLibraryBoundary
        adsorberInlet(
        final avoid_events=true,
        final boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.VolumeFlow,
        final boundaryType_S=TransHeat.Internals.Types.BoundaryStream.Temperature,
        final use_VFlowInput=true,
        final use_TInput=true)
        "Boundary model for adsorber inlet"
        annotation (Placement(transformation(extent={{70,-30},{50,-10}})));
      replaceable Components.Boundaries.BaseClasses.PartialMediaLibraryBoundary
        adsorberOutlet(
        final avoid_events=true,
                       final boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.Pressure,
        final boundaryType_S=TransHeat.Internals.Types.BoundaryStream.Temperature,
        final p=1000000,
        final T=T_medium)  "Boundary model for adsorber outlet"
        annotation (Placement(transformation(extent={{70,10},{50,30}})));

      replaceable Components.Sensors.Fluid.BaseClasses.PartialFlowSensor
        sensor_m_flow_evap(final avoid_events=true)
        "Mass flow sensor to measure evaporated mass flow rate"
        annotation (Placement(transformation(
            extent={{-6,-6},{6,6}},
            rotation=90,
            origin={0,-36})));
      replaceable Components.Sensors.Fluid.BaseClasses.PartialFlowSensor
        sensor_m_flow_cond(final avoid_events=true)
        "Mass flow sensor to measure condensed mass flow rate"
        annotation (Placement(transformation(
            extent={{-6,-6},{6,6}},
            rotation=90,
            origin={0,36})));
      replaceable Components.Sensors.Fluid.BaseClasses.PartialFlowSensor
        sensor_specificEnthalpy_cond(final avoid_events=true)
        "Specific enthalpy sensor to measure specific enthalpy entering condenser"
        annotation (Placement(transformation(
            extent={{-6,-6},{6,6}},
            rotation=90,
            origin={0,56})));

      Modelica.Blocks.Sources.RealExpression condenserValve(final y=openCondenser)
        "Status of condenser valve"
        annotation (Placement(transformation(extent={{-60,-12},{-40,8}})));
      Modelica.Blocks.Sources.RealExpression evaporatorValve(final y=openEvaporator)
        "Status of evaporator valve"
        annotation (Placement(transformation(extent={{-60,-2},{-40,-22}})));
      Modelica.Blocks.Sources.RealExpression volumeFlow(final y=V_flow_ads)
        "Status of volume flow of adsorber"
        annotation (Placement(transformation(extent={{100,-28},{80,-8}})));
      Modelica.Blocks.Sources.RealExpression inletTemperature(final y=T_ads)
        "Status of inlet temperature of adsorber"
        annotation (Placement(transformation(extent={{100,-18},{80,-38}})));

    equation
      //
      // Connections of fluid ports
      //
      connect(evaporator.port, sensor_m_flow_evap.port_a) annotation (Line(
          points={{0,-80},{0,-42}},
          color={0,140,72},
          thickness=1));
      connect(sensor_m_flow_evap.port_b,adsorberBed. VLE_evaporator) annotation (
          Line(
          points={{0,-30},{0,-20}},
          color={0,140,72},
          thickness=1));
      connect(adsorberBed.VLE_condenser, sensor_m_flow_cond.port_a) annotation (
          Line(
          points={{0,20},{0,30}},
          color={0,140,72},
          thickness=1));
      connect(sensor_m_flow_cond.port_b, sensor_specificEnthalpy_cond.port_a)
        annotation (Line(
          points={{0,42},{0,50}},
          color={0,140,72},
          thickness=1));
      connect(sensor_specificEnthalpy_cond.port_b, condenser.port) annotation (Line(
          points={{0,62},{0,80}},
          color={0,140,72},
          thickness=1));
      connect(adsorberInlet.port,adsorberBed. liquid_a) annotation (Line(
          points={{60,-20},{40,-20},{40,-8},{20,-8}},
          color={28,108,200},
          thickness=1));
      connect(adsorberOutlet.port,adsorberBed. liquid_b) annotation (Line(
          points={{60,20},{40,20},{40,8.4},{20,8.4}},
          color={28,108,200},
          thickness=1));

      //
      // Connections of signals
      //
      connect(condenserValve.y,adsorberBed. statusValveCondenser) annotation (Line(
            points={{-39,-2},{-32,-2},{-32,-4},{-20,-4}}, color={0,0,127}));
      connect(evaporatorValve.y,adsorberBed. statusValveEvaporator) annotation (
          Line(points={{-39,-12},{-32,-12},{-32,-10},{-20,-10}}, color={0,0,127}));
      connect(volumeFlow.y, adsorberInlet.V_flow_input) annotation (Line(points={{79,-18},
              {74,-18},{74,-19},{61.2,-19}},      color={0,0,127}));
      connect(inletTemperature.y, adsorberInlet.T_input) annotation (Line(points={{79,
              -28},{74,-28},{74,-27},{61.2,-27}}, color={0,0,127}));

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
              textString="AdHT"),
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
    end PartialIdealHeatTransformer;

    partial model PartialIdealHeatTransformer_IP "Base model for alle ideal, one-bed adsorption heat transformer models used 
   to optimize ideal Pareto Frontiers"
      extends PartialIdealHeatTransformer;

      //
      // Definition of variables
      //
      Real aux = Q_flow_E * COP_min * fin_pich
        "Auxillary variable to see COP_min and fin_pich in MoBA MUSCOD";

      Modelica.SIunits.Energy Q_A(start=0, fixed=true)
        "Adsorber energy";
      Modelica.SIunits.Energy Q_C(start=0, fixed=true)
        "Condenser energy";
      Modelica.SIunits.Energy Q_E(start=0, fixed=true)
        "Evaporator energy";

      Modelica.SIunits.Energy Q_A_use(start=0, fixed=true)
        "Useful adsorber energy";
      Modelica.SIunits.Energy Q_A_input(start=0, fixed=true)
        "Input adsorber energy";

      Real COP(unit="J/J", start=0) = -Q_A_use /
        (Q_E+Q_A_input+Modelica.Constants.small)
        "Coefficient of performance";
      Real COP_num(unit="J/J", start=0, fixed=true)
        "Numerical calculated coefficient of performance";

      Real SHP_sor(unit="W/kg", start=0) = -Q_A_use /
        ((Modelica.Constants.small + time) * (geometryModel.m_sor))
        "Specific heating power";
      Real SHP_sor_hx(unit="W/kg", start=0) = -Q_A_use /
        ((Modelica.Constants.small + time) * (geometryModel.m_sor + geometryModel.m_hx))
        "Specific heating power";
      Real SHP_sor_hx_fl(unit="W/kg", start=0) = -Q_A_use /
        ((Modelica.Constants.small + time) * (geometryModel.m_sor +
        geometryModel.m_hx + geometryModel.m_hx_fluid))
        "Specific heating power";
      Real SHP_sor_num(unit="W/kg", start=0, fixed=true)
        "Numerical calculated specific heating power";
      Real SHP_sor_hx_num(unit="W/kg", start=0, fixed=true)
        "Numerical calculated specific heating power";
      Real SHP_sor_hx_fl_num(unit="W/kg", start=0, fixed=true)
        "Numerical calculated specific heating power";

      //
      // Definition of outputs
      //
      output Modelica.SIunits.HeatFlowRate Q_flow_A=
        adsorberBed.liquidHeatExchanger.DH_flow
        "Adsorber heat flow rate is assumed to be differential enthalpy flow rate"
        annotation(Dialog(tab="General",group="Outputs",enable=false));
      output Modelica.SIunits.HeatFlowRate Q_flow_E=
        sensor_m_flow_evap.value*(h_evp_v-h_evp_l) +
        sensor_m_flow_cond.value*(h_evp_l-h_cond_l)
        "Evaporator heat flow rate"
        annotation(Dialog(tab="General",group="Outputs",enable=false));
      output Modelica.SIunits.HeatFlowRate Q_flow_C=
        sensor_m_flow_cond.value*(sensor_specificEnthalpy_cond.value-h_cond_l)
        "Condenser heat flow rate"
        annotation(Dialog(tab="General",group="Outputs",enable=false));

      output Modelica.SIunits.HeatFlowRate Q_flow_A_use=if
        noEvent((adsorberBed.liquidHeatExchanger.DH_flow < 0)
        and (openEvaporator >= 1)) then Q_flow_A else 0
        "Adsorber heat flow rate is assumed to be differential enthalpy flow rate"
        annotation(Dialog(tab="General",group="Outputs",enable=false));
      output Modelica.SIunits.HeatFlowRate Q_flow_A_input=if
        noEvent((adsorberBed.liquidHeatExchanger.DH_flow > 0)
        and (openCondenser >= 1)) then Q_flow_A else 0
        "Adsorber heat flow rate is assumed to be differential enthalpy flow rate"
        annotation(Dialog(tab="General",group="Outputs",enable=false));

    equation
      //
      // Calculation of energies:
      // Depends on adsorption heat transformer phase
      // Numerical expressions of characteristic numbers are necessary to see
      // characteristic numbers in MUSCOD
      //
      der(Q_E) = Q_flow_E;
      der(Q_A) = Q_flow_A;
      der(Q_C) = Q_flow_C;

      der(Q_A_use) = Q_flow_A_use;
      der(Q_A_input) = Q_flow_A_input;

      der(COP_num) = -1/(Q_E+Q_A_input+Modelica.Constants.small) *
        (Q_flow_A_use - Q_A_use/(Q_E+Q_A_input+Modelica.Constants.small) *
        (Q_flow_E + Q_flow_A_input));

      der(SHP_sor_num) = -Q_flow_A_use /
        ((Modelica.Constants.small+time) * (geometryModel.m_sor)) + Q_A_use /
        ((Modelica.Constants.small+time)^2 * (geometryModel.m_sor)) * der(time);
      der(SHP_sor_hx_num) = -Q_flow_A_use /
        ((Modelica.Constants.small+time) * (geometryModel.m_sor + geometryModel.m_hx)) + Q_A_use /
        ((Modelica.Constants.small+time)^2 * (geometryModel.m_sor + geometryModel.m_hx)) * der(time);
      der(SHP_sor_hx_fl_num) = -Q_flow_A_use /
        ((Modelica.Constants.small+time) * (geometryModel.m_sor + geometryModel.m_hx + geometryModel.m_hx_fluid)) + Q_A_use /
        ((Modelica.Constants.small+time)^2 * (geometryModel.m_sor + geometryModel.m_hx + geometryModel.m_hx_fluid)) * der(time);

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
    end PartialIdealHeatTransformer_IP;

    partial model PartialIdealHeatTransformer_FHP "Base model for alle ideal, one-bed adsorption heat transformer models used 
   to optimize the flex-hand Pareto Frontier"
      extends PartialIdealHeatTransformer;

      //
      // Definition of inputs
      //
      input Real cycle(start=0)
        "Actual cycle"
        annotation(Dialog(tab="General",group="Inputs"));

      //
      // Definition of parameters for transition stages
      //
      parameter Real p_1_1 = 363.15;  // Wall cell
      parameter Real p_1_2 = 363.15;  // Wall cell
      parameter Real p_1_3 = 363.15;  // Wall cell
      parameter Real p_1_4 = 363.15;  // Wall cell
      parameter Real p_1_5 = 363.15;  // Wall cell
      parameter Real p_1_6 = 363.15;  // Wall cell
      parameter Real p_1_7 = 363.15;  // Wall cell
      parameter Real p_1_8 = 363.15;  // Wall cell
      parameter Real p_1_9 = 363.15;  // Wall cell
      parameter Real p_1_10 = 363.15;  // Wall cell
      parameter Real p_1_11 = 363.15;  // Fluid cell
      parameter Real p_1_12 = 363.15;  // Fluid cell
      parameter Real p_1_13 = 363.15;  // Fluid cell
      parameter Real p_1_14 = 363.15;  // Fluid cell
      parameter Real p_1_15 = 363.15;  // Fluid cell
      parameter Real p_1_16 = 363.15;  // Fluid cell
      parameter Real p_1_17 = 363.15;  // Fluid cell
      parameter Real p_1_18 = 363.15;  // Fluid cell
      parameter Real p_1_19 = 363.15;  // Fluid cell
      parameter Real p_1_20 = 363.15;  // Fluid cell
      parameter Real p_1_21 = 363.15;  // Fluid cell
      parameter Real p_1_22 = 363.15;  // Fluid cell
      parameter Real p_1_23 = 363.15;  // Fluid cell
      parameter Real p_1_24 = 363.15;  // Fluid cell
      parameter Real p_1_25 = 363.15;  // Fluid cell
      parameter Real p_1_26 = 363.15;  // Fluid cell
      parameter Real p_1_27 = 363.15;  // Fluid cell
      parameter Real p_1_28 = 363.15;  // Fluid cell
      parameter Real p_1_29 = 363.15;  // Fluid cell
      parameter Real p_1_30 = 363.15;  // Fluid cell
      parameter Real p_1_31 = 363.15;  // Fluid cell
      parameter Real p_1_32 = 363.15;  // Fluid cell
      parameter Real p_1_33 = 363.15;  // Fluid cell
      parameter Real p_1_34 = 363.15;  // Fluid cell
      parameter Real p_1_35 = 363.15;  // Fluid cell
      parameter Real p_1_36 = 363.15;  // Fluid cell
      parameter Real p_1_37 = 363.15;  // Fluid cell
      parameter Real p_1_38 = 363.15;  // Fluid cell
      parameter Real p_1_39 = 363.15;  // Fluid cell
      parameter Real p_1_40 = 363.15;  // Fluid cell
      parameter Real p_1_41 = 363.15;  // Sorbent cell
      parameter Real p_1_42 = 0.1;  // Sorbent cell
      parameter Real p_1_43 = 363.15;  // Sorbent cell
      parameter Real p_1_44 = 0.1;  // Sorbent cell
      parameter Real p_1_45 = 363.15;  // Sorbent cell
      parameter Real p_1_46 = 0.1;  // Sorbent cell
      parameter Real p_1_47 = 363.15;  // Sorbent cell
      parameter Real p_1_48 = 0.1;  // Sorbent cell
      parameter Real p_1_49 = 363.15;  // Sorbent cell
      parameter Real p_1_50 = 0.1;  // Sorbent cell

      parameter Real p_2_1 = 363.15;  // Wall cell
      parameter Real p_2_2 = 363.15;  // Wall cell
      parameter Real p_2_3 = 363.15;  // Wall cell
      parameter Real p_2_4 = 363.15;  // Wall cell
      parameter Real p_2_5 = 363.15;  // Wall cell
      parameter Real p_2_6 = 363.15;  // Wall cell
      parameter Real p_2_7 = 363.15;  // Wall cell
      parameter Real p_2_8 = 363.15;  // Wall cell
      parameter Real p_2_9 = 363.15;  // Wall cell
      parameter Real p_2_10 = 363.15;  // Wall cell
      parameter Real p_2_11 = 363.15;  // Fluid cell
      parameter Real p_2_12 = 363.15;  // Fluid cell
      parameter Real p_2_13 = 363.15;  // Fluid cell
      parameter Real p_2_14 = 363.15;  // Fluid cell
      parameter Real p_2_15 = 363.15;  // Fluid cell
      parameter Real p_2_16 = 363.15;  // Fluid cell
      parameter Real p_2_17 = 363.15;  // Fluid cell
      parameter Real p_2_18 = 363.15;  // Fluid cell
      parameter Real p_2_19 = 363.15;  // Fluid cell
      parameter Real p_2_20 = 363.15;  // Fluid cell
      parameter Real p_2_21 = 363.15;  // Fluid cell
      parameter Real p_2_22 = 363.15;  // Fluid cell
      parameter Real p_2_23 = 363.15;  // Fluid cell
      parameter Real p_2_24 = 363.15;  // Fluid cell
      parameter Real p_2_25 = 363.15;  // Fluid cell
      parameter Real p_2_26 = 363.15;  // Fluid cell
      parameter Real p_2_27 = 363.15;  // Fluid cell
      parameter Real p_2_28 = 363.15;  // Fluid cell
      parameter Real p_2_29 = 363.15;  // Fluid cell
      parameter Real p_2_30 = 363.15;  // Fluid cell
      parameter Real p_2_31 = 363.15;  // Fluid cell
      parameter Real p_2_32 = 363.15;  // Fluid cell
      parameter Real p_2_33 = 363.15;  // Fluid cell
      parameter Real p_2_34 = 363.15;  // Fluid cell
      parameter Real p_2_35 = 363.15;  // Fluid cell
      parameter Real p_2_36 = 363.15;  // Fluid cell
      parameter Real p_2_37 = 363.15;  // Fluid cell
      parameter Real p_2_38 = 363.15;  // Fluid cell
      parameter Real p_2_39 = 363.15;  // Fluid cell
      parameter Real p_2_40 = 363.15;  // Fluid cell
      parameter Real p_2_41 = 363.15;  // Sorbent cell
      parameter Real p_2_42 = 0.1;  // Sorbent cell
      parameter Real p_2_43 = 363.15;  // Sorbent cell
      parameter Real p_2_44 = 0.1;  // Sorbent cell
      parameter Real p_2_45 = 363.15;  // Sorbent cell
      parameter Real p_2_46 = 0.1;  // Sorbent cell
      parameter Real p_2_47 = 363.15;  // Sorbent cell
      parameter Real p_2_48 = 0.1;  // Sorbent cell
      parameter Real p_2_49 = 363.15;  // Sorbent cell
      parameter Real p_2_50 = 0.1;  // Sorbent cell

      parameter Real p_3_1 = 363.15;  // Wall cell
      parameter Real p_3_2 = 363.15;  // Wall cell
      parameter Real p_3_3 = 363.15;  // Wall cell
      parameter Real p_3_4 = 363.15;  // Wall cell
      parameter Real p_3_5 = 363.15;  // Wall cell
      parameter Real p_3_6 = 363.15;  // Wall cell
      parameter Real p_3_7 = 363.15;  // Wall cell
      parameter Real p_3_8 = 363.15;  // Wall cell
      parameter Real p_3_9 = 363.15;  // Wall cell
      parameter Real p_3_10 = 363.15;  // Wall cell
      parameter Real p_3_11 = 363.15;  // Fluid cell
      parameter Real p_3_12 = 363.15;  // Fluid cell
      parameter Real p_3_13 = 363.15;  // Fluid cell
      parameter Real p_3_14 = 363.15;  // Fluid cell
      parameter Real p_3_15 = 363.15;  // Fluid cell
      parameter Real p_3_16 = 363.15;  // Fluid cell
      parameter Real p_3_17 = 363.15;  // Fluid cell
      parameter Real p_3_18 = 363.15;  // Fluid cell
      parameter Real p_3_19 = 363.15;  // Fluid cell
      parameter Real p_3_20 = 363.15;  // Fluid cell
      parameter Real p_3_21 = 363.15;  // Fluid cell
      parameter Real p_3_22 = 363.15;  // Fluid cell
      parameter Real p_3_23 = 363.15;  // Fluid cell
      parameter Real p_3_24 = 363.15;  // Fluid cell
      parameter Real p_3_25 = 363.15;  // Fluid cell
      parameter Real p_3_26 = 363.15;  // Fluid cell
      parameter Real p_3_27 = 363.15;  // Fluid cell
      parameter Real p_3_28 = 363.15;  // Fluid cell
      parameter Real p_3_29 = 363.15;  // Fluid cell
      parameter Real p_3_30 = 363.15;  // Fluid cell
      parameter Real p_3_31 = 363.15;  // Fluid cell
      parameter Real p_3_32 = 363.15;  // Fluid cell
      parameter Real p_3_33 = 363.15;  // Fluid cell
      parameter Real p_3_34 = 363.15;  // Fluid cell
      parameter Real p_3_35 = 363.15;  // Fluid cell
      parameter Real p_3_36 = 363.15;  // Fluid cell
      parameter Real p_3_37 = 363.15;  // Fluid cell
      parameter Real p_3_38 = 363.15;  // Fluid cell
      parameter Real p_3_39 = 363.15;  // Fluid cell
      parameter Real p_3_40 = 363.15;  // Fluid cell
      parameter Real p_3_41 = 363.15;  // Sorbent cell
      parameter Real p_3_42 = 0.1;  // Sorbent cell
      parameter Real p_3_43 = 363.15;  // Sorbent cell
      parameter Real p_3_44 = 0.1;  // Sorbent cell
      parameter Real p_3_45 = 363.15;  // Sorbent cell
      parameter Real p_3_46 = 0.1;  // Sorbent cell
      parameter Real p_3_47 = 363.15;  // Sorbent cell
      parameter Real p_3_48 = 0.1;  // Sorbent cell
      parameter Real p_3_49 = 363.15;  // Sorbent cell
      parameter Real p_3_50 = 0.1;  // Sorbent cell

      parameter Real p_4_1 = 363.15;  // Wall cell
      parameter Real p_4_2 = 363.15;  // Wall cell
      parameter Real p_4_3 = 363.15;  // Wall cell
      parameter Real p_4_4 = 363.15;  // Wall cell
      parameter Real p_4_5 = 363.15;  // Wall cell
      parameter Real p_4_6 = 363.15;  // Wall cell
      parameter Real p_4_7 = 363.15;  // Wall cell
      parameter Real p_4_8 = 363.15;  // Wall cell
      parameter Real p_4_9 = 363.15;  // Wall cell
      parameter Real p_4_10 = 363.15;  // Wall cell
      parameter Real p_4_11 = 363.15;  // Fluid cell
      parameter Real p_4_12 = 363.15;  // Fluid cell
      parameter Real p_4_13 = 363.15;  // Fluid cell
      parameter Real p_4_14 = 363.15;  // Fluid cell
      parameter Real p_4_15 = 363.15;  // Fluid cell
      parameter Real p_4_16 = 363.15;  // Fluid cell
      parameter Real p_4_17 = 363.15;  // Fluid cell
      parameter Real p_4_18 = 363.15;  // Fluid cell
      parameter Real p_4_19 = 363.15;  // Fluid cell
      parameter Real p_4_20 = 363.15;  // Fluid cell
      parameter Real p_4_21 = 363.15;  // Fluid cell
      parameter Real p_4_22 = 363.15;  // Fluid cell
      parameter Real p_4_23 = 363.15;  // Fluid cell
      parameter Real p_4_24 = 363.15;  // Fluid cell
      parameter Real p_4_25 = 363.15;  // Fluid cell
      parameter Real p_4_26 = 363.15;  // Fluid cell
      parameter Real p_4_27 = 363.15;  // Fluid cell
      parameter Real p_4_28 = 363.15;  // Fluid cell
      parameter Real p_4_29 = 363.15;  // Fluid cell
      parameter Real p_4_30 = 363.15;  // Fluid cell
      parameter Real p_4_31 = 363.15;  // Fluid cell
      parameter Real p_4_32 = 363.15;  // Fluid cell
      parameter Real p_4_33 = 363.15;  // Fluid cell
      parameter Real p_4_34 = 363.15;  // Fluid cell
      parameter Real p_4_35 = 363.15;  // Fluid cell
      parameter Real p_4_36 = 363.15;  // Fluid cell
      parameter Real p_4_37 = 363.15;  // Fluid cell
      parameter Real p_4_38 = 363.15;  // Fluid cell
      parameter Real p_4_39 = 363.15;  // Fluid cell
      parameter Real p_4_40 = 363.15;  // Fluid cell
      parameter Real p_4_41 = 363.15;  // Sorbent cell
      parameter Real p_4_42 = 0.1;  // Sorbent cell
      parameter Real p_4_43 = 363.15;  // Sorbent cell
      parameter Real p_4_44 = 0.1;  // Sorbent cell
      parameter Real p_4_45 = 363.15;  // Sorbent cell
      parameter Real p_4_46 = 0.1;  // Sorbent cell
      parameter Real p_4_47 = 363.15;  // Sorbent cell
      parameter Real p_4_48 = 0.1;  // Sorbent cell
      parameter Real p_4_49 = 363.15;  // Sorbent cell
      parameter Real p_4_50 = 0.1;  // Sorbent cell

      //
      // Definition of variables
      //
      Real aux = Q_flow_E * COP_min * fin_pich*
        p_1_1 * p_1_2 * p_1_3 * p_1_4 * p_1_5 * p_1_6 * p_1_7 * p_1_8 * p_1_9 * p_1_10 * p_1_11 * p_1_12 *p_1_13 *p_1_14 * p_1_15 * p_1_16 * p_1_17 * p_1_18 * p_1_19 * p_1_20 * p_1_21 * p_1_22 * p_1_23 * p_1_24 * p_1_25 * p_1_26 * p_1_27 * p_1_28 * p_1_29 * p_1_30 * p_1_31 * p_1_32 * p_1_33 * p_1_34 * p_1_35 * p_1_36 * p_1_37 * p_1_38 * p_1_39 * p_1_40 * p_1_41 * p_1_42 * p_1_43 * p_1_44 * p_1_45 * p_1_46 * p_1_47 * p_1_48 * p_1_49 * p_1_50*
        p_2_1 * p_2_2 * p_2_3 * p_2_4 * p_2_5 * p_2_6 * p_2_7 * p_2_8 * p_2_9 * p_2_10 * p_2_11 * p_2_12 *p_2_13 *p_2_14 * p_2_15 * p_2_16 * p_2_17 * p_2_18 * p_2_19 * p_2_20 * p_2_21 * p_2_22 * p_2_23 * p_2_24 * p_2_25 * p_2_26 * p_2_27 * p_2_28 * p_2_29 * p_2_30 * p_2_31 * p_2_32 * p_2_33 * p_2_34 * p_2_35 * p_2_36 * p_2_37 * p_2_38 * p_2_39 * p_2_40 * p_2_41 * p_2_42 * p_2_43 * p_2_44 * p_2_45 * p_2_46 * p_2_47 * p_2_48 * p_2_49 * p_2_50*
        p_3_1 * p_3_2 * p_3_3 * p_3_4 * p_3_5 * p_3_6 * p_3_7 * p_3_8 * p_3_9 * p_3_10 * p_3_11 * p_3_12 *p_3_13 *p_3_14 * p_3_15 * p_3_16 * p_3_17 * p_3_18 * p_3_19 * p_3_20 * p_3_21 * p_3_22 * p_3_23 * p_3_24 * p_3_25 * p_3_26 * p_3_27 * p_3_28 * p_3_29 * p_3_30 * p_3_31 * p_3_32 * p_3_33 * p_3_34 * p_3_35 * p_3_36 * p_3_37 * p_3_38 * p_3_39 * p_3_40 * p_3_41 * p_3_42 * p_3_43 * p_3_44 * p_3_45 * p_3_46 * p_3_47 * p_3_48 * p_3_49 * p_3_50*
        p_4_1 * p_4_2 * p_4_3 * p_4_4 * p_4_5 * p_4_6 * p_4_7 * p_4_8 * p_4_9 * p_4_10 * p_4_11 * p_4_12 *p_4_13 *p_4_14 * p_4_15 * p_4_16 * p_4_17 * p_4_18 * p_4_19 * p_4_20 * p_4_21 * p_4_22 * p_4_23 * p_4_24 * p_4_25 * p_4_26 * p_4_27 * p_4_28 * p_4_29 * p_4_30 * p_4_31 * p_4_32 * p_4_33 * p_4_34 * p_4_35 * p_4_36 * p_4_37 * p_4_38 * p_4_39 * p_4_40 * p_4_41 * p_4_42 * p_4_43 * p_4_44 * p_4_45 * p_4_46 * p_4_47 * p_4_48 * p_4_49 * p_4_50
        "Auxillary variable to see COP_min and fin_pich in MoBA MUSCOD";

      Modelica.SIunits.Energy Q_A(start=0, fixed=true)
        "Adsorber energy";
      Modelica.SIunits.Energy Q_C(start=0, fixed=true)
        "Condenser energy";
      Modelica.SIunits.Energy Q_E(start=0, fixed=true)
        "Evaporator energy";
      Modelica.SIunits.Energy Q_E1(start=0, fixed=true)
        "Evaporator energy";
      Modelica.SIunits.Energy Q_E2(start=0, fixed=true)
        "Evaporator energy";
      Modelica.SIunits.Energy Q_E3(start=0, fixed=true)
        "Evaporator energy";
      Modelica.SIunits.Energy Q_E4(start=0, fixed=true)
        "Evaporator energy";

      Modelica.SIunits.Energy Q_A_use(start=0, fixed=true)
        "Useful adsorber energy";
      Modelica.SIunits.Energy Q_A_use1(start=0, fixed=true)
        "Useful adsorber energy";
      Modelica.SIunits.Energy Q_A_use2(start=0, fixed=true)
        "Useful adsorber energy";
      Modelica.SIunits.Energy Q_A_use3(start=0, fixed=true)
        "Useful adsorber energy";
      Modelica.SIunits.Energy Q_A_use4(start=0, fixed=true)
        "Useful adsorber energy";
      Modelica.SIunits.Energy Q_A_input(start=0, fixed=true)
        "Input adsorber energy";
      Modelica.SIunits.Energy Q_A_input1(start=0, fixed=true)
        "Input adsorber energy";
      Modelica.SIunits.Energy Q_A_input2(start=0, fixed=true)
        "Input adsorber energy";
      Modelica.SIunits.Energy Q_A_input3(start=0, fixed=true)
        "Input adsorber energy";
      Modelica.SIunits.Energy Q_A_input4(start=0, fixed=true)
        "Input adsorber energy";

      Real COP(unit="J/J", start=0) = -Q_A_use /
        (Q_E+Q_A_input+Modelica.Constants.small)
        "Coefficient of performance";
      Real COP_num(unit="J/J", start=0, fixed=true)
        "Numerical calculated coefficient of performance";
      Real COP_num1(unit="J/J", start=0, fixed=true)
        "Numerical calculated coefficient of performance";
      Real COP_num2(unit="J/J", start=0, fixed=true)
        "Numerical calculated coefficient of performance";
      Real COP_num3(unit="J/J", start=0, fixed=true)
        "Numerical calculated coefficient of performance";
      Real COP_num4(unit="J/J", start=0, fixed=true)
        "Numerical calculated coefficient of performance";

      Real SHP_sor(unit="W/kg", start=0) = -Q_A_use /
        ((Modelica.Constants.small + time) * (geometryModel.m_sor))
        "Specific heating power";
      Real SHP_sor_hx(unit="W/kg", start=0) = -Q_A_use /
        ((Modelica.Constants.small + time) * (geometryModel.m_sor + geometryModel.m_hx))
        "Specific heating power";
      Real SHP_sor_hx_fl(unit="W/kg", start=0) = -Q_A_use /
        ((Modelica.Constants.small + time) * (geometryModel.m_sor +
        geometryModel.m_hx + geometryModel.m_hx_fluid))
        "Specific heating power";
      Real SHP_sor_hx_fl_num(unit="W/kg", start=0, fixed=true)
        "Numerical calculated specific heating power";
      Real SHP_sor_hx_fl_num1(unit="W/kg", start=0, fixed=true)
        "Numerical calculated specific heating power";
      Real SHP_sor_hx_fl_num2(unit="W/kg", start=0, fixed=true)
        "Numerical calculated specific heating power";
      Real SHP_sor_hx_fl_num3(unit="W/kg", start=0, fixed=true)
        "Numerical calculated specific heating power";
      Real SHP_sor_hx_fl_num4(unit="W/kg", start=0, fixed=true)
        "Numerical calculated specific heating power";

      Real time1(unit="s", start=0, fixed=true)
        "Actual simulation time";
      Real time2(unit="s", start=0, fixed=true)
        "Actual simulation time";
      Real time3(unit="s", start=0, fixed=true)
        "Actual simulation time";
      Real time4(unit="s", start=0, fixed=true)
        "Actual simulation time";

      //
      // Definition of outputs
      //
      output Modelica.SIunits.HeatFlowRate Q_flow_A=
        adsorberBed.liquidHeatExchanger.DH_flow
        "Adsorber heat flow rate is assumed to be differential enthalpy flow rate"
        annotation(Dialog(tab="General",group="Outputs",enable=false));
      output Modelica.SIunits.HeatFlowRate Q_flow_E=
        sensor_m_flow_evap.value*(h_evp_v-h_evp_l) +
        sensor_m_flow_cond.value*(h_evp_l-h_cond_l)
        "Evaporator heat flow rate"
        annotation(Dialog(tab="General",group="Outputs",enable=false));
      output Modelica.SIunits.HeatFlowRate Q_flow_C=
        sensor_m_flow_cond.value*(sensor_specificEnthalpy_cond.value-h_cond_l)
        "Condenser heat flow rate"
        annotation(Dialog(tab="General",group="Outputs",enable=false));

      output Modelica.SIunits.HeatFlowRate Q_flow_A_use=if
        noEvent((adsorberBed.liquidHeatExchanger.DH_flow < 0)
        and (openEvaporator >= 1)) then Q_flow_A else 0
        "Adsorber heat flow rate is assumed to be differential enthalpy flow rate"
        annotation(Dialog(tab="General",group="Outputs",enable=false));
      output Modelica.SIunits.HeatFlowRate Q_flow_A_input=if
        noEvent((adsorberBed.liquidHeatExchanger.DH_flow > 0)
        and (openCondenser >= 1)) then Q_flow_A else 0
        "Adsorber heat flow rate is assumed to be differential enthalpy flow rate"
        annotation(Dialog(tab="General",group="Outputs",enable=false));

    equation
      //
      // Calculation of energies:
      // Depends on adsorption heat transformer phase
      // Numerical expressions of characteristic numbers are necessary to see
      // characteristic numbers in MUSCOD
      //
      der(Q_E) = Q_flow_E;
      der(Q_E1) = if noEvent(cycle < 0.5) then 0 else Q_flow_E;
      der(Q_E2) = if noEvent(cycle < 1.5) then 0 else Q_flow_E;
      der(Q_E3) = if noEvent(cycle < 2.5) then 0 else Q_flow_E;
      der(Q_E4) = if noEvent(cycle < 3.5) then 0 else Q_flow_E;
      der(Q_A) = Q_flow_A;
      der(Q_C) = Q_flow_C;

      der(Q_A_use) = Q_flow_A_use;
      der(Q_A_use1) = if noEvent(cycle < 0.5) then 0 else Q_flow_A_use;
      der(Q_A_use2) = if noEvent(cycle < 1.5) then 0 else Q_flow_A_use;
      der(Q_A_use3) = if noEvent(cycle < 2.5) then 0 else Q_flow_A_use;
      der(Q_A_use4) = if noEvent(cycle < 3.5) then 0 else Q_flow_A_use;
      der(Q_A_input) = Q_flow_A_input;
      der(Q_A_input1) = if noEvent(cycle < 0.5) then 0 else Q_flow_A_input;
      der(Q_A_input2) = if noEvent(cycle < 1.5) then 0 else Q_flow_A_input;
      der(Q_A_input3) = if noEvent(cycle < 2.5) then 0 else Q_flow_A_input;
      der(Q_A_input4) = if noEvent(cycle < 3.5) then 0 else Q_flow_A_input;

      der(COP_num) = -1/(Q_E+Q_A_input+Modelica.Constants.small) *
        (Q_flow_A_use - Q_A_use/(Q_E+Q_A_input+Modelica.Constants.small) *
        (Q_flow_E + Q_flow_A_input));
      der(COP_num1) = if noEvent(cycle < 0.5) then 0 else
        -1/(Q_E1+Q_A_input1+Modelica.Constants.small) *
        (Q_flow_A_use - Q_A_use1/(Q_E1+Q_A_input1+Modelica.Constants.small) *
        (Q_flow_E + Q_flow_A_input));
      der(COP_num2) = if noEvent(cycle < 1.5) then 0 else
        -1/(Q_E2+Q_A_input2+Modelica.Constants.small) *
        (Q_flow_A_use - Q_A_use2/(Q_E2+Q_A_input2+Modelica.Constants.small) *
        (Q_flow_E + Q_flow_A_input));
      der(COP_num3) = if noEvent(cycle < 2.5) then 0 else
        -1/(Q_E3+Q_A_input3+Modelica.Constants.small) *
        (Q_flow_A_use - Q_A_use3/(Q_E3+Q_A_input3+Modelica.Constants.small) *
        (Q_flow_E + Q_flow_A_input));
      der(COP_num4) = if noEvent(cycle < 3.5) then 0 else
        -1/(Q_E4+Q_A_input4+Modelica.Constants.small) *
        (Q_flow_A_use - Q_A_use4/(Q_E4+Q_A_input4+Modelica.Constants.small) *
        (Q_flow_E + Q_flow_A_input));

      der(SHP_sor_hx_fl_num) = -Q_flow_A_use /
        ((Modelica.Constants.small+time) * (geometryModel.m_sor + geometryModel.m_hx + geometryModel.m_hx_fluid)) + Q_A_use /
        ((Modelica.Constants.small+time)^2 * (geometryModel.m_sor + geometryModel.m_hx + geometryModel.m_hx_fluid)) * der(time);
      der(SHP_sor_hx_fl_num1) = if noEvent(cycle < 0.5) then 0 else -Q_flow_A_use /
        ((Modelica.Constants.small+time-(1-1e-12)*time1) * (geometryModel.m_sor + geometryModel.m_hx + geometryModel.m_hx_fluid)) + Q_A_use1 /
        ((Modelica.Constants.small+time-(1-1e-12)*time1)^2 * (geometryModel.m_sor + geometryModel.m_hx + geometryModel.m_hx_fluid)) * der(time);
      der(SHP_sor_hx_fl_num2) = if noEvent(cycle < 1.5) then 0 else -Q_flow_A_use /
        ((Modelica.Constants.small+time-(1-1e-12)*time2) * (geometryModel.m_sor + geometryModel.m_hx + geometryModel.m_hx_fluid)) + Q_A_use2 /
        ((Modelica.Constants.small+time-(1-1e-12)*time2)^2 * (geometryModel.m_sor + geometryModel.m_hx + geometryModel.m_hx_fluid)) * der(time);
      der(SHP_sor_hx_fl_num3) = if noEvent(cycle < 2.5) then 0 else -Q_flow_A_use /
        ((Modelica.Constants.small+time-(1-1e-12)*time3) * (geometryModel.m_sor + geometryModel.m_hx + geometryModel.m_hx_fluid)) + Q_A_use3 /
        ((Modelica.Constants.small+time-(1-1e-12)*time3)^2 * (geometryModel.m_sor + geometryModel.m_hx + geometryModel.m_hx_fluid)) * der(time);
      der(SHP_sor_hx_fl_num4) = if noEvent(cycle < 3.5) then 0 else -Q_flow_A_use /
        ((Modelica.Constants.small+time-(1-1e-12)*time4) * (geometryModel.m_sor + geometryModel.m_hx + geometryModel.m_hx_fluid)) + Q_A_use4 /
        ((Modelica.Constants.small+time-(1-1e-12)*time4)^2 * (geometryModel.m_sor + geometryModel.m_hx + geometryModel.m_hx_fluid)) * der(time);

      der(time1) = if noEvent(cycle < 0.5) then der(time) else 0;
      der(time2) = if noEvent(cycle < 1.5) then der(time) else 0;
      der(time3) = if noEvent(cycle < 2.5) then der(time) else 0;
      der(time4) = if noEvent(cycle < 3.5) then der(time) else 0;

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
    end PartialIdealHeatTransformer_FHP;

    partial model PartialModelicaTester
      "Base model to execute MUSCOD models in Modelica"
      extends Modelica.Icons.Example;

      //
      // Definition of models
      //
      Components.Controller.PhaseTimeController.AdsorptionHeatTransformer.IdealAdsorptionHeatTransformer_CycleCount
        cycleController
        "Cycle controller for phase times"
        annotation (Placement(transformation(extent={{-80,-30},{-20,30}})));
      replaceable PartialIdealHeatTransformer idealHeatTransformer(
        final openEvaporator=cycleController.openEvaporator,
        final openCondenser=cycleController.openCondenser,
        final V_flow_ads=cycleController.V_flow_A,
        final T_ads=cycleController.T_A,
        final T_low=cycleController.T_low,
        final T_medium=cycleController.T_medium,
        final T_hot=cycleController.T_hot)
        "Ideal heat transformer model"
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
  end BasesClasses;

  package MUSCOD "Package containing models executable by MoBa MUSCOD II"
  extends Internals.ClassTypes.ComponentPackage;

    package ModelicaMediaLibrary "Package containing models based on the Modelica.Media library"
    extends Internals.ClassTypes.ModelPackage;

      model IdealHeatTransformer_IP
        "Ideal, one-bed adsorption heat transformer models used to optimize ideal 
  Pareto Frontiers and based on the Modelica.Media library"
        extends BasesClasses.PartialIdealHeatTransformer_IP(
          final h_evp_l=Modelica.Media.Water.WaterIF97_ph.bubbleEnthalpy(
              Modelica.Media.Water.WaterIF97_ph.setSat_T(T_medium)),
          final h_evp_v=Modelica.Media.Water.WaterIF97_ph.dewEnthalpy(
              Modelica.Media.Water.WaterIF97_ph.setSat_T(T_medium)),
          final h_cond_l=Modelica.Media.Water.WaterIF97_ph.bubbleEnthalpy(
              Modelica.Media.Water.WaterIF97_ph.setSat_T(T_low)),
          final h_cond_v=Modelica.Media.Water.WaterIF97_ph.dewEnthalpy(
              Modelica.Media.Water.WaterIF97_ph.setSat_T(T_low)),
          final p_evp=Modelica.Media.Water.WaterIF97_ph.saturationPressure(T_medium),
          final p_cond=Modelica.Media.Water.WaterIF97_ph.saturationPressure(T_low),
          redeclare Components.Boundaries.ModelicaMediaLibrary.VLEBoundary evaporator(
              redeclare final package Medium =
                Modelica.Media.Water.StandardWater),
          redeclare Components.Boundaries.ModelicaMediaLibrary.VLEBoundary condenser(
              redeclare final package Medium =
                Modelica.Media.Water.StandardWater),
          redeclare Components.Boundaries.ModelicaMediaLibrary.LiquidBoundary
            adsorberOutlet(redeclare final package Medium =
                Modelica.Media.Water.WaterIF97_R1pT),
          redeclare Components.Boundaries.ModelicaMediaLibrary.LiquidBoundary
            adsorberInlet(redeclare final package Medium =
                Modelica.Media.Water.WaterIF97_R1pT),
          redeclare Components.Sensors.Fluid.ModelicaMediaLibrary.VLE_MassFlowRate
            sensor_m_flow_cond(redeclare final package Medium =
                Modelica.Media.Water.StandardWater),
          redeclare Components.Sensors.Fluid.ModelicaMediaLibrary.VLE_MassFlowRate
            sensor_m_flow_evap(redeclare final package Medium =
                Modelica.Media.Water.StandardWater),
          redeclare
            Components.Sensors.Fluid.ModelicaMediaLibrary.VLE_SpecificEnthalpy
            sensor_specificEnthalpy_cond(redeclare final package Medium =
                Modelica.Media.Water.StandardWater),
          redeclare Components.ClosedAdsorbers.ModelicaMediaLibrary.ClosedAdsorber
            adsorberBed(
            redeclare final model WorkingPair =
                TransHeat.Media.WorkingPair.SingleComponent.Modelica_VLE.H2O_AQSOAZ02_Goldsworthy
                (type_isotherm=Internals.Types.Isotherm.Inverse),
            redeclare final package Medium_VLE =
                Modelica.Media.Water.WaterIF97_ph,
            redeclare final package Medium_Liquid =
                Modelica.Media.Water.WaterIF97_R1pT,
            redeclare final model Solid =
                Media.SolidMediaDefinition.SimpleSolidMediaDefinition.Aluminium));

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
      end IdealHeatTransformer_IP;

      model IdealHeatTransformer_FHP
        "Ideal, one-bed adsorption heat transformer models used to optimize the 
  flex-hand Pareto Frontier and based on the Modelica.Media library"
        extends BasesClasses.PartialIdealHeatTransformer_FHP(
          final h_evp_l=Modelica.Media.Water.WaterIF97_ph.bubbleEnthalpy(
              Modelica.Media.Water.WaterIF97_ph.setSat_T(T_medium)),
          final h_evp_v=Modelica.Media.Water.WaterIF97_ph.dewEnthalpy(
              Modelica.Media.Water.WaterIF97_ph.setSat_T(T_medium)),
          final h_cond_l=Modelica.Media.Water.WaterIF97_ph.bubbleEnthalpy(
              Modelica.Media.Water.WaterIF97_ph.setSat_T(T_low)),
          final h_cond_v=Modelica.Media.Water.WaterIF97_ph.dewEnthalpy(
              Modelica.Media.Water.WaterIF97_ph.setSat_T(T_low)),
          final p_evp=Modelica.Media.Water.WaterIF97_ph.saturationPressure(T_medium),
          final p_cond=Modelica.Media.Water.WaterIF97_ph.saturationPressure(T_low),
          redeclare Components.Boundaries.ModelicaMediaLibrary.VLEBoundary evaporator(
              redeclare final package Medium =
                Modelica.Media.Water.StandardWater),
          redeclare Components.Boundaries.ModelicaMediaLibrary.VLEBoundary condenser(
              redeclare final package Medium =
                Modelica.Media.Water.StandardWater),
          redeclare Components.Boundaries.ModelicaMediaLibrary.LiquidBoundary
            adsorberOutlet(redeclare final package Medium =
                Modelica.Media.Water.WaterIF97_R1pT),
          redeclare Components.Boundaries.ModelicaMediaLibrary.LiquidBoundary
            adsorberInlet(redeclare final package Medium =
                Modelica.Media.Water.WaterIF97_R1pT),
          redeclare Components.Sensors.Fluid.ModelicaMediaLibrary.VLE_MassFlowRate
            sensor_m_flow_cond(redeclare final package Medium =
                Modelica.Media.Water.StandardWater),
          redeclare Components.Sensors.Fluid.ModelicaMediaLibrary.VLE_MassFlowRate
            sensor_m_flow_evap(redeclare final package Medium =
                Modelica.Media.Water.StandardWater),
          redeclare
            Components.Sensors.Fluid.ModelicaMediaLibrary.VLE_SpecificEnthalpy
            sensor_specificEnthalpy_cond(redeclare final package Medium =
                Modelica.Media.Water.StandardWater),
          redeclare Components.ClosedAdsorbers.ModelicaMediaLibrary.ClosedAdsorber
            adsorberBed(
            redeclare final model WorkingPair =
                TransHeat.Media.WorkingPair.SingleComponent.Modelica_VLE.H2O_AQSOAZ02_Goldsworthy
                (type_isotherm=Internals.Types.Isotherm.Inverse),
            redeclare final package Medium_VLE =
                Modelica.Media.Water.WaterIF97_R1pT,
            redeclare final package Medium_Liquid =
                Modelica.Media.Water.ConstantPropertyLiquidWater,
            redeclare final model Solid =
                Media.SolidMediaDefinition.SimpleSolidMediaDefinition.Aluminium));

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
      end IdealHeatTransformer_FHP;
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

      model IdealHeatTransformer_IP
        "Ideal, one-bed adsorption heat transformer models used to optimize ideal 
  Pareto Frontiers and based on the TILMedia library"
        extends BasesClasses.PartialIdealHeatTransformer_IP(
          final h_evp_l=TILMedia.VLEFluidFunctions.bubbleSpecificEnthalpy_Txi(T=
                T_medium, vleFluidType=Medium_VLE),
          final h_evp_v=TILMedia.VLEFluidFunctions.dewSpecificEnthalpy_Txi(T=
                T_medium, vleFluidType=Medium_VLE),
          final h_cond_l=TILMedia.VLEFluidFunctions.bubbleSpecificEnthalpy_Txi(T=
                T_low, vleFluidType=Medium_VLE),
          final h_cond_v=TILMedia.VLEFluidFunctions.dewSpecificEnthalpy_Txi(T=
                T_low, vleFluidType=Medium_VLE),
          final p_evp=TILMedia.VLEFluidFunctions.bubblePressure_Txi(T=
                T_medium, vleFluidType=Medium_VLE),
          final p_cond=TILMedia.VLEFluidFunctions.bubblePressure_Txi(T=
                T_low, vleFluidType=Medium_VLE),
          redeclare Components.Boundaries.TILMediaLibrary.VLEBoundary      evaporator,
          redeclare Components.Boundaries.TILMediaLibrary.VLEBoundary      condenser,
          redeclare Components.Boundaries.TILMediaLibrary.LiquidBoundary
            adsorberOutlet,
          redeclare Components.Boundaries.TILMediaLibrary.LiquidBoundary
            adsorberInlet,
          redeclare Components.Sensors.Fluid.TILMediaLibrary.VLE_MassFlowRate
            sensor_m_flow_cond,
          redeclare Components.Sensors.Fluid.TILMediaLibrary.VLE_MassFlowRate
            sensor_m_flow_evap,
          redeclare
            Components.Sensors.Fluid.TILMediaLibrary.VLE_SpecificEnthalpy
            sensor_specificEnthalpy_cond,
          redeclare Components.ClosedAdsorbers.TILMediaLibrary.ClosedAdsorber
            adsorberBed(
            redeclare final model WorkingPair =
                TransHeat.Media.WorkingPair.SingleComponent.TIL_VLE.H2O_AQSOAZ02_Goldsworthy
                (type_isotherm=Internals.Types.Isotherm.Inverse)));

        //
        // Definition of parameters describing the medium
        //
        final parameter TILMedia.VLEFluidTypes.TILMedia_Water Medium_VLE
          "VLE media"
          annotation (Dialog(tab = "Media", group = "Media Model"),
                      choicesAllMatching=true,
                      Evaluate=true,
                      Hide=true);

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
      end IdealHeatTransformer_IP;

      model IdealHeatTransformer_FHP
        "Ideal, one-bed adsorption heat transformer models used to optimize the 
  flex-hand Pareto Frontier and based on the Modelica.Media library"
        extends BasesClasses.PartialIdealHeatTransformer_FHP(
          final h_evp_l=TILMedia.VLEFluidFunctions.bubbleSpecificEnthalpy_Txi(T=
                T_medium, vleFluidType=Medium_VLE),
          final h_evp_v=TILMedia.VLEFluidFunctions.dewSpecificEnthalpy_Txi(T=
                T_medium, vleFluidType=Medium_VLE),
          final h_cond_l=TILMedia.VLEFluidFunctions.bubbleSpecificEnthalpy_Txi(T=
                T_low, vleFluidType=Medium_VLE),
          final h_cond_v=TILMedia.VLEFluidFunctions.dewSpecificEnthalpy_Txi(T=
                T_low, vleFluidType=Medium_VLE),
          final p_evp=TILMedia.VLEFluidFunctions.bubblePressure_Txi(T=
                T_medium, vleFluidType=Medium_VLE),
          final p_cond=TILMedia.VLEFluidFunctions.bubblePressure_Txi(T=
                T_low, vleFluidType=Medium_VLE),
          redeclare Components.Boundaries.TILMediaLibrary.VLEBoundary      evaporator,
          redeclare Components.Boundaries.TILMediaLibrary.VLEBoundary      condenser,
          redeclare Components.Boundaries.TILMediaLibrary.LiquidBoundary
            adsorberOutlet,
          redeclare Components.Boundaries.TILMediaLibrary.LiquidBoundary
            adsorberInlet,
          redeclare Components.Sensors.Fluid.TILMediaLibrary.VLE_MassFlowRate
            sensor_m_flow_cond,
          redeclare Components.Sensors.Fluid.TILMediaLibrary.VLE_MassFlowRate
            sensor_m_flow_evap,
          redeclare
            Components.Sensors.Fluid.TILMediaLibrary.VLE_SpecificEnthalpy
            sensor_specificEnthalpy_cond,
          redeclare Components.ClosedAdsorbers.TILMediaLibrary.ClosedAdsorber
            adsorberBed(
            redeclare final model WorkingPair =
                TransHeat.Media.WorkingPair.SingleComponent.TIL_VLE.H2O_AQSOAZ02_Goldsworthy
                (type_isotherm=Internals.Types.Isotherm.Inverse)));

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
      end IdealHeatTransformer_FHP;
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

  package Tester "Package containing test models that can be executed in Modelica"
  extends Internals.ClassTypes.ApplicationPackage;

    package ModelicaMediaLibrary "Package containing test models based on the Modelica.Media library"
    extends Internals.ClassTypes.ModelPackage;

      model IdealHeatTransformer_IP
        "Tester for ideal heat transformer models used to optimize ideal Pareto frontiers"
        extends BasesClasses.PartialModelicaTester(redeclare
            MUSCOD.ModelicaMediaLibrary.IdealHeatTransformer_IP idealHeatTransformer);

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
      end IdealHeatTransformer_IP;

      model IdealHeatTransformer_FHP
        "Tester for ideal heat transformer models used to optimize the flex-hand Pareto frontier"
        extends BasesClasses.PartialModelicaTester(redeclare
            MUSCOD.ModelicaMediaLibrary.IdealHeatTransformer_FHP idealHeatTransformer(cycle=
                cycleController.cou));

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
      end IdealHeatTransformer_FHP;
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

    package TILMediaLibrary "Package containing test models based on the TILMedia library"
    extends Internals.ClassTypes.ModelPackage;

      model IdealHeatTransformer_IP
        "Tester for ideal heat transformer models used to optimize ideal Pareto frontiers"
        extends BasesClasses.PartialModelicaTester(redeclare
            MUSCOD.TILMediaLibrary.IdealHeatTransformer_IP idealHeatTransformer);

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
      end IdealHeatTransformer_IP;

      model IdealHeatTransformer_FHP
        "Tester for ideal heat transformer models used to optimize the flex-hand Pareto frontier"
        extends BasesClasses.PartialModelicaTester(redeclare
            MUSCOD.ModelicaMediaLibrary.IdealHeatTransformer_FHP idealHeatTransformer(cycle=
                cycleController.cou));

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
      end IdealHeatTransformer_FHP;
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
end Paper2019_AdHT_AdsorberDesign;
