within TransHeat.Applications;
package Paper2019_AdHT_AdsorberDesign
  "Package containing models used for paper of simulative adsorber design"
  extends Internals.ClassTypes.ApplicationPackage;
  package MUSCOD "Package containing models executable by MoBa MUSCOD II"
  extends Internals.ClassTypes.ComponentPackage;
    model IdealAdsorptionHeatTransformer_MUSCOD
      "Model of ideal adsorption heat transformer used with MUSCOD"

      //
      // Definition of inputs
      //
      input Real openEvaporator(start=1)
        "Status of valve between evaporator and adsorber"
        annotation(Dialog(tab="General",group="Inputs"));
      input Real openCondenser(start=0)
        "Status of valve between adsorber and condenser"
        annotation(Dialog(tab="General",group="Inputs"));
      input Real m_flow_ads(start=-0)
        "Mass flow of adsorber heat exchanger"
        annotation(Dialog(tab="General",group="Inputs"));
      input Real T_ads(start=273.15+90)
        "Inlet temperature of adsorber heat exchanger"
        annotation(Dialog(tab="General",group="Inputs"));

      //
      // Definition of dosretosation parameters
      //
      parameter Integer nCells_sorbent(min=1)=5
        "Discretization number of working pair cells (must be a facotr of nCells_wall)"
        annotation(Dialog(tab = "General", group = "Discretisation"));
      parameter Integer nCells_wall(min=1)=10
        "Discretization number of wall cells (must be a facotr of nCells_liquid)"
        annotation(Dialog(tab = "General", group = "Discretisation"));
      parameter Integer nCells_liquid(min=2)=30
        "Discretization number of liquid cells"
        annotation(Dialog(tab = "General", group = "Discretisation"));

      //
      // Definition of setting parameters
      //
      parameter Modelica.SIunits.Temperature T_low = 273.15 + 35
        "Fixed value for low temperature"
        annotation (Dialog(tab="General", group="Settings"));
      parameter Modelica.SIunits.Temperature T_medium = 273.15 + 90
        "Fixed value for medium temperature"
        annotation (Dialog(tab="General", group="Settings"));
      parameter Modelica.SIunits.Temperature T_hot = 273.15 + 110
        "Fixed value for hot temperature"
        annotation (Dialog(tab="General", group="Settings"));

      parameter Real n_fin_outer=250
        "Number of fins"
        annotation (Dialog(tab="General", group="Geometry"));
      parameter Modelica.SIunits.Length t_fin_outer=0.0001
        "Thickness of fins"
        annotation (Dialog(tab="General", group="Geometry"));
      parameter Modelica.SIunits.Length h_fin_outer=0.0075
        "Length of fins"
        annotation (Dialog(tab="General", group="Geometry"));

      parameter Real COP_min(unit="J/J") = 0.1
        "Minimum coefficient of performance"
        annotation (Dialog(tab="General", group="Evaluation"));
      parameter Real fin_pich(unit="m") = 0.0007
        "Minimum fin pitch"
        annotation (Dialog(tab="General", group="Evaluation"));

      /////////////////////////////////////////
      // Calculation of geometric parameters //
      /////////////////////////////////////////
      //
      // Material properties
      //
      final parameter Modelica.SIunits.Density rho_alu = 2700
        "Density of aluminium";
      final parameter Modelica.SIunits.SpecificHeatCapacity c_alu = 920
        "Specific heat capacity of aluminium";
      final parameter Modelica.SIunits.ThermalConductivity lambda_alu = 215
        "Thermal conductivity of aluminium";

      final parameter Modelica.SIunits.Density rho_water = 1000
        "Density of water";
      final parameter Modelica.SIunits.SpecificHeatCapacity c_water = 4200
        "Specific heat capacity of water";

      //
      // Definition of parameters describing adsorber geometry
      //
      final constant Real pi = Modelica.Constants.pi
        "Pi";

      final parameter Integer n_tube = 10
        "Numer of heat exchanger tubes";
      final parameter Modelica.SIunits.Diameter d_inner = 0.010
        "Inner diameter of heat exchanger tube";
      final parameter Modelica.SIunits.Length t_wall = 0.001
        "Thickness of heat exchanger wall";
      final parameter Modelica.SIunits.Length l_tube = 0.5
        "Length of heat exchanger tube";
      final parameter Modelica.SIunits.Length l_tube_wFins = 0.475
        "Length of heat exchang containing outer fins";

      final parameter Integer n_diversions = n_tube-1
        "Numer of diversions";
      final parameter Modelica.SIunits.Diameter d_diversion_inner = d_inner
        "Inner diameter of diversions";
      final parameter Modelica.SIunits.Length t_diversion = t_wall
        "Thickness of diversions";
      final parameter Modelica.SIunits.Length l_diversion=
        pi*(2*h_fin_outer+d_outer)/2
        "Length of diversion: Mittellinie der Verbindung!";

      final parameter Modelica.SIunits.Diameter d_feed_inner = d_inner
        "Inner diameter of feed tube";
      final parameter Modelica.SIunits.Length t_feed = t_wall
        "Thickness of feed tube";
      final parameter Modelica.SIunits.Length l_feed = 0
        "Length of feed tube";

      //
      // Calculation of output parameters - Geometry
      //
      final parameter Modelica.SIunits.Diameter d_outer = d_inner + 2*t_wall
        "Outer diameter of heat exchanger tube";
      final parameter Modelica.SIunits.Diameter d_mash=
        sqrt(4/pi)*(2*h_fin_outer+d_outer)
        "Outer diameter of heat exchanger tube including outer fins (Ersatzdurchmesser)";

      final parameter Modelica.SIunits.Length l_hx=
        n_tube*l_tube + n_diversions*l_diversion + l_feed
        "Total heat exchanger length";

      final parameter Modelica.SIunits.Volume V_inner=
        l_tube*(pi/4*(d_outer^2-d_inner^2))
        "Volume of ONE heat exchanger tube";
      final parameter Modelica.SIunits.Volume V_outer=
        n_fin_outer*t_fin_outer*((2*h_fin_outer+d_outer)^2-pi/4*d_outer^2)
        "Volume of outer fins of ONE heat exchanger tube";
      final parameter Modelica.SIunits.Volume V_ad=
        ((2*h_fin_outer+d_outer)^2-pi/4*d_outer^2)*l_tube_wFins - V_outer
        "Volume of sorbens of ONE heat exchanger tube";

      //
      // Calculation of output parameters - Masses
      //
      final parameter Modelica.SIunits.Mass m_alu_feed=
        l_feed*pi/4*((d_feed_inner+2*t_feed)^2 - d_feed_inner^2)*rho_alu
        "Mass of alumina of feed tube";
      final parameter Modelica.SIunits.Mass m_alu_diversion=
        n_diversions*l_diversion*pi/4*((d_diversion_inner+2*t_diversion)^2-d_diversion_inner^2)*rho_alu
        "Mass of alumina of diversions";
      final parameter Modelica.SIunits.Mass m_alu_tube = n_tube*(V_inner+V_outer)*rho_alu
        "Mass of alumina of heat exchanger tubes including finds";
      final parameter Modelica.SIunits.Mass m_alu=
        m_alu_tube + m_alu_diversion + m_alu_feed
        "Total mass of alumina";

      final parameter Modelica.SIunits.Mass m_water_feed=
        l_feed*(pi/4*d_feed_inner^2)*rho_water
        "Mass of water of feed tube";
      final parameter Modelica.SIunits.Mass m_water_diversion=
        n_diversions*l_diversion*pi/4*(d_diversion_inner^2)*rho_water
        "Mass of water of diversions";
      final parameter Modelica.SIunits.Mass m_water_tube=
        n_tube*l_tube*(pi/4*d_inner^2)*rho_water
        "Mass of water of feed tube";
      final parameter Modelica.SIunits.Mass m_water=
        m_water_tube +m_water_diversion + m_water_feed
        "Total mass of water";

      final parameter Modelica.SIunits.Mass m_ad=n_tube*V_ad*rho_bulk
        "Mass of sorbens";

      //
      // Calculation of output parameters - Heat Transfer
      //
      final parameter Modelica.SIunits.Area A_hxOuter=
        n_tube*pi*d_outer*(l_tube_wFins-n_fin_outer*t_fin_outer)
        "Outer heat transfer area of heat exchanger tube";
      final parameter Modelica.SIunits.Area A_fin=
        n_tube*2*(n_fin_outer-1)*((2*h_fin_outer+d_outer)^2-pi/4*d_outer^2)
        "Heat transfer area of fins";

      final parameter Real phi_star=
        1.28*(d_outer+2*h_fin_outer)/d_outer*sqrt(noEvent(max((((d_outer+2*h_fin_outer)/(d_outer+2*h_fin_outer))-0.2),0)))
        "Third factor of fin efficiency";
      final parameter Real phi=
        (phi_star-1)*(1+0.35*log(phi_star))
        "Second factor of fin efficiency";
      final parameter Real X=
        phi*(d_outer/2)*sqrt(noEvent(max(((2*alpha)/(lambda_alu*t_fin_outer)),0)))
        "First factor of fin efficiency";
      final parameter Real eta_fin(unit="1")=
        Modelica.Math.tanh(X)/X
        "Fin efficiency";

      final parameter Modelica.SIunits.ThermalConductance k_outer=
        A_hxOuter*alpha
        "Thermal conductance due to heat transfer between tube and adsorbent";
      final parameter Modelica.SIunits.ThermalConductance k_fin=
        A_fin*alpha*eta_fin
        "Thermal conductance due to heat transfer between fin and adsorbent";
      final parameter Modelica.SIunits.ThermalConductance alphaA=
        k_outer + k_fin
        "Thermal conductance";

      //
      // Definition of working pair parameters
      //
      final parameter Modelica.SIunits.Mass m_sorbent=m_ad
        "Mass of dry sorbent"
        annotation (Dialog(tab="General", group="Working Pair"));
      final parameter Modelica.SIunits.Density rho_bulk = 849.777
        "Bulk density of adsorbent"
        annotation (Dialog(tab="General", group="Working Pair"));
      final parameter Modelica.SIunits.Diameter d_sorbent=0.0007
        "Diameter of sorbent material"
        annotation (Dialog(tab="General", group="Working Pair"));
      final parameter Modelica.SIunits.Radius r_sorbent=d_sorbent/2
        "Radius of sorbent material"
        annotation (Dialog(tab="General", group="Working Pair"));

      parameter Real D(unit="m2/s")=2.73288e-10
        "Diffusion coefficient"
        annotation (Dialog(tab="General", group="Working Pair"));
      parameter Modelica.SIunits.CoefficientOfHeatTransfer alpha=130
        "Constant coefficient of heat transfer between wall and adsorbent"
        annotation (Dialog(tab="General", group="Working Pair"));
      final parameter Modelica.SIunits.ThermalConductance constantAlphaA=alphaA
        "Constant value for alphaA for entire heat transfer resistance between sorbent and heat exchanger"
        annotation (Dialog(tab="General", group="Working Pair"));

      //
      // Definition of boundary parameters
      //
      final parameter Modelica.SIunits.SpecificEnthalpy h_evaporator_l=
        TILMedia.VLEFluidFunctions.bubbleSpecificEnthalpy_Txi(sim.vleFluidType1, T_medium)
        "Fixed value for evaporator's enthalpy of evaporation"
        annotation (Dialog(tab="General", group="Evaporator and Condenser"));
      final parameter Modelica.SIunits.SpecificEnthalpy h_evaporator_v=
        TILMedia.VLEFluidFunctions.dewSpecificEnthalpy_Txi(sim.vleFluidType1, T_medium)
        "Fixed value for evaporator's specific enthalpy"
        annotation (Dialog(tab="General", group="Evaporator and Condenser"));
      final parameter Modelica.SIunits.Pressure p_evaporator= 100 +
        TILMedia.VLEFluidFunctions.dewPressure_Txi(sim.vleFluidType1, T_medium)
        "Fixed value for evaporator's pressure"
        annotation (Dialog(tab="General", group="Evaporator and Condenser"));
      final parameter Modelica.SIunits.SpecificEnthalpy h_condenser=
        TILMedia.VLEFluidFunctions.bubbleSpecificEnthalpy_Txi(sim.vleFluidType1, T_low)
        "Fixed value for condenser's specific enthalpy"
        annotation (Dialog(tab="General", group="Evaporator and Condenser"));
      final parameter Modelica.SIunits.Pressure p_condenser= 100 +
        TILMedia.VLEFluidFunctions.bubblePressure_Txi(sim.vleFluidType1, T_low)
        "Fixed value for condenser's pressure"
        annotation (Dialog(tab="General", group="Evaporator and Condenser"));

      //
      // Definition of system information manager
      //
      inner TIL.SystemInformationManager sim(
        redeclare TILMedia.LiquidTypes.TILMedia_Water liquidType1,
        redeclare TILMedia.VLEFluidTypes.TILMedia_Water vleFluidType1)
        "System Information Manager"
        annotation (Placement(transformation(extent={{80,80},{100,100}})));

      //
      // Definition of models
      //
      Components.ClosedAdsorbers.ClosedAdsorber_InternalDiffusion adsorber(
        redeclare final model WallMaterial =
            TILMedia.SolidTypes.TILMedia_Aluminum,
        redeclare final model WorkingPairHeatTransfer =
            Components.HeatTransfers.HeatTransferPhenomena.ConstantAlphaA (
              constantAlphaA=constantAlphaA),
        redeclare final model PressureDropModel =
            Components.HeatExchangers.Liquid.TransportPhenomena.PressureDrop.ZeroPressureDrop,
        final c_sorbent=1000,
        final adsorberGeometry(
          final d_inner_hx=d_inner,
          final d_outer_hx=d_outer,
          final length_hx=l_hx,
          final length_heatTransfer_hx=n_tube*l_tube_wFins,
          final wallVolume_hx=m_alu/rho_alu,
          final nParallelTubes_hx=1),
        final balancingWallElement=TransHeat.Internals.Types.BalancingWallElement.NS,
        redeclare model WallHeatTransferModel_NS =
            Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Wall.LambdaCircular_GeometryBased,
        redeclare model WallHeatTransferModel_WE =
            Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Wall.ConstantR
            (constantR=1e12),
        TInitial(displayUnit="degC") = 363.15,
        xInitial=0.1,
        TInitial_wallCell1(displayUnit="degC") = 363.15,
        TInitial_wallCellN(displayUnit="degC") = 363.15,
        TInitial_liquidCell1(displayUnit="degC") = 363.15,
        TInitial_liquidCellN(displayUnit="degC") = 363.15,
        nCells_sorbent=nCells_sorbent,
        final nCells_wall=nCells_wall,
        final nCells_liquid=nCells_liquid,
        final m_sorbent=m_sorbent,
        is_activelyCloseable=true,
        is_flapValve=false,
        redeclare final model MassTransfer_portA =
            Components.MassTransfers.MassTransferPhenomena.dx_Glueckauf (
            r_sorbent=r_sorbent,
            final D=D,
            final m_sorbent=m_sorbent/nCells_sorbent),
        redeclare final model MassTransfer_portB =
            Components.MassTransfers.MassTransferPhenomena.dx_Glueckauf (
            r_sorbent=r_sorbent,
            final D=D,
            final m_sorbent=m_sorbent/nCells_sorbent),
        redeclare final model TubeSideHeatTransferModel =
            Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Liquid.SiederTate
            (final SiederTateConstant=0.027),
        redeclare final model WorkingPair =
            WillBeRemovedSoon.Media_RS.H2O_AQSOAZ02_Goldsworthy (
            type_isotherm=TransHeat.Internals.Types.Isotherm.Inverse,
            final use_CharCurveLimiter=true,
            final A_min=0),
        redeclare final model WorkingPair_diffusion =
            WillBeRemovedSoon.Media_RS.H2O_AQSOAZ02_Goldsworthy (
                                                        final
              use_CharCurveLimiter=true, final A_min=0))
        annotation (Placement(transformation(extent={{-20,-20},{20,20}})));

    protected
      TIL.VLEFluidComponents.Sensors.Sensor_m_flow sensor_m_flow_evaporator
        "Sensor for mass flow rate at evaporator-adsorber connection"
        annotation (Placement(transformation(
            extent={{-4,-4},{4,4}},
            rotation=90,
            origin={0,-32})));
      TIL.VLEFluidComponents.Sensors.Sensor_m_flow sensor_m_flow_condenser
        "Sensor for mass flow rate at adsorber-condenser connection"
        annotation (Placement(transformation(
            extent={{-4,-4},{4,4}},
            rotation=90,
            origin={0,30})));
      TIL.VLEFluidComponents.Sensors.Sensor_h sensor_h_condenser
        "Sensor for specific enthalpy at condenser's inlet"
        annotation (Placement(transformation(
            extent={{-4,-4},{4,4}},
            rotation=90,
            origin={-10,50})));

      //
      // Definition of boundaries
      //
      Modelica.Blocks.Sources.RealExpression indicator_valveEvaporatorAdsorber(y=
            openEvaporator)
        "Input for status of evaporator-adsorber valve"
        annotation (Placement(transformation(extent={{-60,-26},{-40,-6}})));
      Modelica.Blocks.Sources.RealExpression indicator_valveAdsorberCondenser(y=
            openCondenser)
        "Input for status of adsorber-condenser valve"
        annotation (Placement(transformation(extent={{-60,6},{-40,26}})));
      Modelica.Blocks.Sources.RealExpression indicator_T_ads(
        y=T_ads) "Input for inlet temperature of adsorber heat exchanger"
        annotation (Placement(transformation(extent={{80,-6},{60,-26}})));
      Modelica.Blocks.Sources.RealExpression indicator_m_flow_ads(y=m_flow_ads)
        "Input for molume flow of adsorber heat exchanger"
        annotation (Placement(transformation(extent={{80,-12},{60,8}})));

      Components.Boundaries.VLEBoundary evaporator(
        final boundaryType=Internals.Types.Boundary.Pressure,
        final h=h_evaporator_v,
        final p=p_evaporator) "Boundary for evaporator fluid properties"
        annotation (Placement(transformation(
            extent={{-4,-10},{4,10}},
            rotation=90,
            origin={0,-60})));
      Components.Boundaries.VLEBoundary condenser(
        final boundaryType=Internals.Types.Boundary.Pressure,
        final h=h_condenser,
        final p=p_condenser) "Boundary for condenser fluid properties" annotation (
          Placement(transformation(
            extent={{-4,-10},{4,10}},
            rotation=90,
            origin={0,60})));

      Components.Boundaries.LiquidBoundary adsorberHeatExchanger_inlet(
        final boundaryType=Internals.Types.Boundary.MassFlow,
        final use_TInput=true,
        final use_mFlowInput=true,
        use_h=false)
        "Fluid properties at inlet of adsorber heat exchanger"
        annotation (Placement(transformation(extent={{44,-20},{36,0}})));
      Components.Boundaries.LiquidBoundary adsorberHeatExchanger_outlet(
        final boundaryType=Internals.Types.Boundary.Pressure,
        final p=1000000)
        "Fluid properties at outlet of adsorber heat exchanger"
        annotation (Placement(transformation(extent={{36,20},{44,0}})));

      //
      // Definition of variables
      //
    public
      Real aux = Q_flow_E * COP_min * fin_pich
        "Auxillary variable to see COP_min and fin_pich in MoBA MUSCOD";

      Modelica.SIunits.Energy Q_A(start=0)
        "Adsorber energy";
      Modelica.SIunits.Energy Q_C(start=0)
        "Condenser energy";
      Modelica.SIunits.Energy Q_E(start=0)
        "Evaporator energy";

      Modelica.SIunits.Energy Q_A_use(start=0)
        "Useful adsorber energy";
      Modelica.SIunits.Energy Q_A_input(start=0)
        "Input adsorber energy";

      Real COP(unit="J/J", start=0) = Q_A_use /
        (Q_E+Q_A_input+Modelica.Constants.small)
        "Coefficient of performance";
      Real COP_num(unit="J/J", start=0)
        "Numerical calculated coefficient of performance";

      Real SHP_sor(unit="W/kg", start=0) = Q_A_use /
        ((Modelica.Constants.small + time) * (m_sorbent))
        "Specific heating power";
      Real SHP_sor_hx(unit="W/kg", start=0) = Q_A_use /
        ((Modelica.Constants.small + time) * (m_sorbent + m_alu))
        "Specific heating power";
      Real SHP_sor_hx_fl(unit="W/kg", start=0) = Q_A_use /
        ((Modelica.Constants.small + time) * (m_sorbent + m_alu + m_water))
        "Specific heating power";
      Real SHP_sor_num(unit="W/kg", start=0)
        "Numerical calculated specific heating power";
      Real SHP_sor_hx_num(unit="W/kg", start=0)
        "Numerical calculated specific heating power";
      Real SHP_sor_hx_fl_num(unit="W/kg", start=0)
        "Numerical calculated specific heating power";

      //
      // Definition of outputs
      //
      output Modelica.SIunits.HeatFlowRate Q_flow_A=
        adsorber.heatExchanger.portA.m_flow*(
        adsorber.heatExchanger.liquidA.h-adsorber.heatExchanger.liquidB.h)
        "Adsorber heat flow rate is assumed to be differential enthalpy flow rate"
        annotation(Dialog(tab="General",group="Outputs",enable=false));
      output Modelica.SIunits.HeatFlowRate Q_flow_E=
        sensor_m_flow_evaporator.sensorValue*(h_evaporator_v-h_evaporator_l) +
        sensor_m_flow_condenser.sensorValue*(h_evaporator_l-h_condenser)
        "Evaporator heat flow rate"
        annotation(Dialog(tab="General",group="Outputs",enable=false));
      output Modelica.SIunits.HeatFlowRate Q_flow_C=
        sensor_m_flow_condenser.sensorValue*(h_condenser-sensor_h_condenser.sensorValue)
        "Condenser heat flow rate"
        annotation(Dialog(tab="General",group="Outputs",enable=false));

      output Modelica.SIunits.HeatFlowRate Q_flow_A_use=if
        noEvent((adsorber.heatExchanger.liquidB.h>adsorber.heatExchanger.liquidA.h)
        and (openEvaporator >= 1)) then Q_flow_A else 0
        "Adsorber heat flow rate is assumed to be differential enthalpy flow rate"
        annotation(Dialog(tab="General",group="Outputs",enable=false));
      output Modelica.SIunits.HeatFlowRate Q_flow_A_input=if
        noEvent((adsorber.heatExchanger.liquidB.h<adsorber.heatExchanger.liquidA.h)
        and (openCondenser >= 1)) then Q_flow_A else 0
        "Adsorber heat flow rate is assumed to be differential enthalpy flow rate"
        annotation(Dialog(tab="General",group="Outputs",enable=false));
      output Modelica.SIunits.Length finDistance = (l_tube_wFins-n_fin_outer*t_fin_outer)/n_fin_outer
        "Fin pitch"
        annotation(Dialog(tab="General",group="Outputs",enable=false));

      output Real A_to_m(unit="m2/kg") = (A_hxOuter + A_fin)/m_sorbent
        "Heat transfer area related to sorbend mass";
      output Real m_to_m(unit="kg/kg") = m_alu / m_sorbent
        "Mass of heat exchanger related to sorbent mass";

      output Real k_to_C_sor(unit="1/s") = alphaA/(m_sorbent*1000)
        "Thermal conductance related to heat capacity of heat exchanger";
      output Real k_to_C_hx(unit="1/s") = alphaA/(m_alu*c_alu)
        "Thermal conductance related to heat capacity of heat exchanger";
      output Real k_to_C_sor_hx(unit="1/s") = alphaA/(m_sorbent*1000+m_alu*c_alu)
        "Thermal conductance related to heat capacity of heat exchanger";
      output Real k_to_C_sor_hx_fl(unit="1/s") = alphaA/(m_sorbent*1000+m_alu*c_alu+m_water*c_water)
        "Thermal conductance related to heat capacity of heat exchanger";

    equation
      //
      // Calculation of energies:
      // Depends on adsorption heat transformer phase
      //
      der(Q_E) = Q_flow_E;
      der(Q_A) = Q_flow_A;
      der(Q_C) = Q_flow_C;

      der(Q_A_use) = Q_flow_A_use;
      der(Q_A_input) = Q_flow_A_input;

      der(COP_num) = 1/(Q_E+Q_A_input+Modelica.Constants.small) *
        (Q_flow_A_use - Q_A_use/(Q_E+Q_A_input+Modelica.Constants.small) *
        (Q_flow_E + Q_flow_A_input));

      der(SHP_sor_num) = Q_flow_A_use /
        ((Modelica.Constants.small+time) * (m_sorbent)) - Q_A_use /
        ((Modelica.Constants.small+time)^2 * (m_sorbent)) * der(time);
      der(SHP_sor_hx_num) = Q_flow_A_use /
        ((Modelica.Constants.small+time) * (m_sorbent + m_alu)) - Q_A_use /
        ((Modelica.Constants.small+time)^2 * (m_sorbent + m_alu)) * der(time);
      der(SHP_sor_hx_fl_num) = Q_flow_A_use /
        ((Modelica.Constants.small+time) * (m_sorbent + m_alu + m_water)) - Q_A_use /
        ((Modelica.Constants.small+time)^2 * (m_sorbent + m_alu + m_water)) * der(time);

      //
      // Connections
      //
      connect(evaporator.port, sensor_m_flow_evaporator.portA) annotation (Line(
          points={{0,-60},{0,-35}},
          color={153,204,0},
          thickness=0.5));
      connect(sensor_m_flow_evaporator.portB, adsorber.vlePortB) annotation (Line(
          points={{0,-29},{0,-20}},
          color={153,204,0},
          thickness=0.5));
      connect(adsorber.vlePortA, sensor_m_flow_condenser.portA) annotation (Line(
          points={{0,20},{0,27}},
          color={153,204,0},
          thickness=0.5));
      connect(sensor_m_flow_condenser.portB, sensor_h_condenser.port) annotation (
          Line(
          points={{0,33},{0,50},{-6,50}},
          color={153,204,0},
          thickness=0.5));
      connect(sensor_m_flow_condenser.portB, condenser.port) annotation (Line(
          points={{0,33},{0,60}},
          color={153,204,0},
          thickness=0.5));
      connect(adsorberHeatExchanger_inlet.port, adsorber.liquidPortA) annotation (
          Line(
          points={{40,-10},{30,-10},{30,-8},{20,-8}},
          color={0,170,238},
          thickness=0.5));
      connect(adsorber.liquidPortB, adsorberHeatExchanger_outlet.port) annotation (
          Line(
          points={{20,8},{30,8},{30,10},{40,10}},
          color={0,170,238},
          thickness=0.5));
      connect(indicator_valveAdsorberCondenser.y, adsorber.activateMassTransfer_A)
        annotation (Line(points={{-39,16},{-20,16}}, color={0,0,127}));
      connect(indicator_valveEvaporatorAdsorber.y, adsorber.activateMassTransfer_B)
        annotation (Line(points={{-39,-16},{-20,-16}}, color={0,0,127}));
      connect(indicator_m_flow_ads.y, adsorberHeatExchanger_inlet.m_flow_input)
        annotation (Line(points={{59,-2},{52,-2},{52,-7},{40.48,-7}}, color={0,0,
              127}));
      connect(indicator_T_ads.y, adsorberHeatExchanger_inlet.T_input) annotation (
          Line(points={{59,-16},{52,-16},{52,-10},{40.48,-10}}, color={0,0,127}));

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
              textString="T_h")}),                                   Diagram(
            coordinateSystem(preserveAspectRatio=false)));
    end IdealAdsorptionHeatTransformer_MUSCOD;

    model IdealAdsorptionHeatTransformer_MUSCOD_5X
      "Model of ideal adsorption heat transformer used with MUSCOD"

      //
      // Definition of inputs
      //
      input Real openEvaporator(start=1)
        "Status of valve between evaporator and adsorber"
        annotation(Dialog(tab="General",group="Inputs"));
      input Real openCondenser(start=0)
        "Status of valve between adsorber and condenser"
        annotation(Dialog(tab="General",group="Inputs"));
      input Real m_flow_ads(start=-0)
        "Mass flow of adsorber heat exchanger"
        annotation(Dialog(tab="General",group="Inputs"));
      input Real T_ads(start=273.15+90)
        "Inlet temperature of adsorber heat exchanger"
        annotation(Dialog(tab="General",group="Inputs"));
      input Real cycle(start=0)
        "Actual cycle"
        annotation(Dialog(tab="General",group="Inputs"));

      //
      // Definition of dosretosation parameters
      //
      parameter Integer nCells_sorbent(min=1)=5
        "Discretization number of working pair cells (must be a facotr of nCells_wall)"
        annotation(Dialog(tab = "General", group = "Discretisation"));
      parameter Integer nCells_wall(min=1)=10
        "Discretization number of wall cells (must be a facotr of nCells_liquid)"
        annotation(Dialog(tab = "General", group = "Discretisation"));
      parameter Integer nCells_liquid(min=2)=30
        "Discretization number of liquid cells"
        annotation(Dialog(tab = "General", group = "Discretisation"));

      //
      // Definition of setting parameters
      //
      parameter Modelica.SIunits.Temperature T_low = 273.15 + 35
        "Fixed value for low temperature"
        annotation (Dialog(tab="General", group="Settings"));
      parameter Modelica.SIunits.Temperature T_medium = 273.15 + 90
        "Fixed value for medium temperature"
        annotation (Dialog(tab="General", group="Settings"));
      final parameter Modelica.SIunits.Temperature T_hot = 273.15 + 110
        "Fixed value for hot temperature"
        annotation (Dialog(tab="General", group="Settings"));

      parameter Real n_fin_outer=250
        "Number of fins"
        annotation (Dialog(tab="General", group="Geometry"));
      parameter Modelica.SIunits.Length t_fin_outer=0.0001
        "Thickness of fins"
        annotation (Dialog(tab="General", group="Geometry"));
      parameter Modelica.SIunits.Length h_fin_outer=0.0075
        "Length of fins"
        annotation (Dialog(tab="General", group="Geometry"));

      parameter Real COP_min(unit="J/J") = 0.1
        "Minimum coefficient of performance"
        annotation (Dialog(tab="General", group="Evaluation"));
      parameter Real fin_pich(unit="m") = 0.0007
        "Minimum fin pitch"
        annotation (Dialog(tab="General", group="Evaluation"));

      //
      // Definition of parameters for transition stage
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
      parameter Real p_1_10 = 363.15;  // Wall cell;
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
      parameter Real p_2_10 = 363.15;  // Wall cell;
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
      parameter Real p_3_10 = 363.15;  // Wall cell;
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
      parameter Real p_4_10 = 363.15;  // Wall cell;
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

      /////////////////////////////////////////
      // Calculation of geometric parameters //
      /////////////////////////////////////////
      //
      // Material properties
      //
      final parameter Modelica.SIunits.Density rho_alu = 2700
        "Density of aluminium";
      final parameter Modelica.SIunits.SpecificHeatCapacity c_alu = 920
        "Specific heat capacity of aluminium";
      final parameter Modelica.SIunits.ThermalConductivity lambda_alu = 215
        "Thermal conductivity of aluminium";

      final parameter Modelica.SIunits.Density rho_water = 1000
        "Density of water";
      final parameter Modelica.SIunits.SpecificHeatCapacity c_water = 4200
        "Specific heat capacity of water";

      //
      // Definition of parameters describing adsorber geometry
      //
      final constant Real pi = Modelica.Constants.pi
        "Pi";

      final parameter Integer n_tube = 10
        "Numer of heat exchanger tubes";
      final parameter Modelica.SIunits.Diameter d_inner = 0.010
        "Inner diameter of heat exchanger tube";
      final parameter Modelica.SIunits.Length t_wall = 0.001
        "Thickness of heat exchanger wall";
      final parameter Modelica.SIunits.Length l_tube = 0.5
        "Length of heat exchanger tube";
      final parameter Modelica.SIunits.Length l_tube_wFins = 0.475
        "Length of heat exchang containing outer fins";

      final parameter Integer n_diversions = n_tube-1
        "Numer of diversions";
      final parameter Modelica.SIunits.Diameter d_diversion_inner = d_inner
        "Inner diameter of diversions";
      final parameter Modelica.SIunits.Length t_diversion = t_wall
        "Thickness of diversions";
      final parameter Modelica.SIunits.Length l_diversion=
        pi*(2*h_fin_outer+d_outer)/2
        "Length of diversion: Mittellinie der Verbindung!";

      final parameter Modelica.SIunits.Diameter d_feed_inner = d_inner
        "Inner diameter of feed tube";
      final parameter Modelica.SIunits.Length t_feed = t_wall
        "Thickness of feed tube";
      final parameter Modelica.SIunits.Length l_feed = 0
        "Length of feed tube";

      //
      // Calculation of output parameters - Geometry
      //
      final parameter Modelica.SIunits.Diameter d_outer = d_inner + 2*t_wall
        "Outer diameter of heat exchanger tube";
      final parameter Modelica.SIunits.Diameter d_mash=
        sqrt(4/pi)*(2*h_fin_outer+d_outer)
        "Outer diameter of heat exchanger tube including outer fins (Ersatzdurchmesser)";

      final parameter Modelica.SIunits.Length l_hx=
        n_tube*l_tube + n_diversions*l_diversion + l_feed
        "Total heat exchanger length";

      final parameter Modelica.SIunits.Volume V_inner=
        l_tube*(pi/4*(d_outer^2-d_inner^2))
        "Volume of ONE heat exchanger tube";
      final parameter Modelica.SIunits.Volume V_outer=
        n_fin_outer*t_fin_outer*((2*h_fin_outer+d_outer)^2-pi/4*d_outer^2)
        "Volume of outer fins of ONE heat exchanger tube";
      final parameter Modelica.SIunits.Volume V_ad=
        ((2*h_fin_outer+d_outer)^2-pi/4*d_outer^2)*l_tube_wFins - V_outer
        "Volume of sorbens of ONE heat exchanger tube";

      //
      // Calculation of output parameters - Masses
      //
      final parameter Modelica.SIunits.Mass m_alu_feed=
        l_feed*pi/4*((d_feed_inner+2*t_feed)^2 - d_feed_inner^2)*rho_alu
        "Mass of alumina of feed tube";
      final parameter Modelica.SIunits.Mass m_alu_diversion=
        n_diversions*l_diversion*pi/4*((d_diversion_inner+2*t_diversion)^2-d_diversion_inner^2)*rho_alu
        "Mass of alumina of diversions";
      final parameter Modelica.SIunits.Mass m_alu_tube = n_tube*(V_inner+V_outer)*rho_alu
        "Mass of alumina of heat exchanger tubes including finds";
      final parameter Modelica.SIunits.Mass m_alu=
        m_alu_tube + m_alu_diversion + m_alu_feed
        "Total mass of alumina";

      final parameter Modelica.SIunits.Mass m_water_feed=
        l_feed*(pi/4*d_feed_inner^2)*rho_water
        "Mass of water of feed tube";
      final parameter Modelica.SIunits.Mass m_water_diversion=
        n_diversions*l_diversion*pi/4*(d_diversion_inner^2)*rho_water
        "Mass of water of diversions";
      final parameter Modelica.SIunits.Mass m_water_tube=
        n_tube*l_tube*(pi/4*d_inner^2)*rho_water
        "Mass of water of feed tube";
      final parameter Modelica.SIunits.Mass m_water=
        m_water_tube +m_water_diversion + m_water_feed
        "Total mass of water";

      final parameter Modelica.SIunits.Mass m_ad=n_tube*V_ad*rho_bulk
        "Mass of sorbens";

      //
      // Calculation of output parameters - Heat Transfer
      //
      final parameter Modelica.SIunits.Area A_hxOuter=
        n_tube*pi*d_outer*(l_tube_wFins-n_fin_outer*t_fin_outer)
        "Outer heat transfer area of heat exchanger tube";
      final parameter Modelica.SIunits.Area A_fin=
        n_tube*2*(n_fin_outer-1)*((2*h_fin_outer+d_outer)^2-pi/4*d_outer^2)
        "Heat transfer area of fins";

      final parameter Real phi_star=
        1.28*(d_outer+2*h_fin_outer)/d_outer*sqrt(((d_outer+2*h_fin_outer)/(d_outer+2*h_fin_outer))-0.2)
        "Third factor of fin efficiency";
      final parameter Real phi=
        (phi_star-1)*(1+0.35*log(phi_star))
        "Second factor of fin efficiency";
      final parameter Real X=
        phi*(d_outer/2)*sqrt((2*alpha)/(lambda_alu*t_fin_outer))
        "First factor of fin efficiency";
      final parameter Real eta_fin(unit="1")=
        Modelica.Math.tanh(X)/X
        "Fin efficiency";

      final parameter Modelica.SIunits.ThermalConductance k_outer=
        A_hxOuter*alpha
        "Thermal conductance due to heat transfer between tube and adsorbent";
      final parameter Modelica.SIunits.ThermalConductance k_fin=
        A_fin*alpha*eta_fin
        "Thermal conductance due to heat transfer between fin and adsorbent";
      final parameter Modelica.SIunits.ThermalConductance alphaA=
        k_outer + k_fin
        "Thermal conductance";

      //
      // Definition of working pair parameters
      //
      final parameter Modelica.SIunits.Mass m_sorbent=m_ad
        "Mass of dry sorbent"
        annotation (Dialog(tab="General", group="Working Pair"));
      final parameter Modelica.SIunits.Density rho_bulk = 849.777
        "Bulk density of adsorbent"
        annotation (Dialog(tab="General", group="Working Pair"));
      final parameter Modelica.SIunits.Diameter d_sorbent=0.0007
        "Diameter of sorbent material"
        annotation (Dialog(tab="General", group="Working Pair"));
      final parameter Modelica.SIunits.Radius r_sorbent=d_sorbent/2
        "Radius of sorbent material"
        annotation (Dialog(tab="General", group="Working Pair"));

      parameter Real D(unit="m2/s")=2.73288e-10
        "Diffusion coefficient"
        annotation (Dialog(tab="General", group="Working Pair"));
      parameter Modelica.SIunits.CoefficientOfHeatTransfer alpha=130
        "Constant coefficient of heat transfer between wall and adsorbent"
        annotation (Dialog(tab="General", group="Working Pair"));
      final parameter Modelica.SIunits.ThermalConductance constantAlphaA=alphaA
        "Constant value for alphaA for entire heat transfer resistance between sorbent and heat exchanger"
        annotation (Dialog(tab="General", group="Working Pair"));

      //
      // Definition of boundary parameters
      //
      final parameter Modelica.SIunits.SpecificEnthalpy h_evaporator_l=
        TILMedia.VLEFluidFunctions.bubbleSpecificEnthalpy_Txi(sim.vleFluidType1, T_medium)
        "Fixed value for evaporator's enthalpy of evaporation"
        annotation (Dialog(tab="General", group="Evaporator and Condenser"));
      final parameter Modelica.SIunits.SpecificEnthalpy h_evaporator_v=
        TILMedia.VLEFluidFunctions.dewSpecificEnthalpy_Txi(sim.vleFluidType1, T_medium)
        "Fixed value for evaporator's specific enthalpy"
        annotation (Dialog(tab="General", group="Evaporator and Condenser"));
      final parameter Modelica.SIunits.Pressure p_evaporator= 100 +
        TILMedia.VLEFluidFunctions.dewPressure_Txi(sim.vleFluidType1, T_medium)
        "Fixed value for evaporator's pressure"
        annotation (Dialog(tab="General", group="Evaporator and Condenser"));
      final parameter Modelica.SIunits.SpecificEnthalpy h_condenser=
        TILMedia.VLEFluidFunctions.bubbleSpecificEnthalpy_Txi(sim.vleFluidType1, T_low)
        "Fixed value for condenser's specific enthalpy"
        annotation (Dialog(tab="General", group="Evaporator and Condenser"));
      final parameter Modelica.SIunits.Pressure p_condenser= 100 +
        TILMedia.VLEFluidFunctions.bubblePressure_Txi(sim.vleFluidType1, T_low)
        "Fixed value for condenser's pressure"
        annotation (Dialog(tab="General", group="Evaporator and Condenser"));

      //
      // Definition of system information manager
      //
      inner TIL.SystemInformationManager sim(
        redeclare TILMedia.LiquidTypes.TILMedia_Water liquidType1,
        redeclare TILMedia.VLEFluidTypes.TILMedia_Water vleFluidType1)
        "System Information Manager"
        annotation (Placement(transformation(extent={{80,80},{100,100}})));

      //
      // Definition of models
      //
      Components.ClosedAdsorbers.ClosedAdsorber_InternalDiffusion adsorber(
        redeclare final model WallMaterial =
            TILMedia.SolidTypes.TILMedia_Aluminum,
        redeclare final model WorkingPairHeatTransfer =
            Components.HeatTransfers.HeatTransferPhenomena.ConstantAlphaA (
              constantAlphaA=constantAlphaA),
        redeclare final model PressureDropModel =
            Components.HeatExchangers.Liquid.TransportPhenomena.PressureDrop.ZeroPressureDrop,
        final c_sorbent=1000,
        final adsorberGeometry(
          final d_inner_hx=d_inner,
          final d_outer_hx=d_outer,
          final length_hx=l_hx,
          final length_heatTransfer_hx=n_tube*l_tube_wFins,
          final wallVolume_hx=m_alu/rho_alu,
          final nParallelTubes_hx=1),
        final balancingWallElement=TransHeat.Internals.Types.BalancingWallElement.NS,
        redeclare model WallHeatTransferModel_NS =
            Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Wall.LambdaCircular_GeometryBased,
        redeclare model WallHeatTransferModel_WE =
            Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Wall.ConstantR
            (constantR=1e12),
        TInitial(displayUnit="degC") = 363.15,
        xInitial=0.1,
        TInitial_wallCell1(displayUnit="degC") = 363.15,
        TInitial_wallCellN(displayUnit="degC") = 363.15,
        TInitial_liquidCell1(displayUnit="degC") = 363.15,
        TInitial_liquidCellN(displayUnit="degC") = 363.15,
        nCells_sorbent=nCells_sorbent,
        final nCells_wall=nCells_wall,
        final nCells_liquid=nCells_liquid,
        final m_sorbent=m_sorbent,
        is_activelyCloseable=true,
        is_flapValve=false,
        redeclare final model MassTransfer_portA =
            Components.MassTransfers.MassTransferPhenomena.dx_Glueckauf (
            r_sorbent=r_sorbent,
            final D=D,
            final m_sorbent=m_sorbent/nCells_sorbent),
        redeclare final model MassTransfer_portB =
            Components.MassTransfers.MassTransferPhenomena.dx_Glueckauf (
            r_sorbent=r_sorbent,
            final D=D,
            final m_sorbent=m_sorbent/nCells_sorbent),
        redeclare final model TubeSideHeatTransferModel =
            Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Liquid.SiederTate
            (final SiederTateConstant=0.027),
        redeclare final model WorkingPair_diffusion =
            WillBeRemovedSoon.Media_RS.H2O_AQSOAZ02_Goldsworthy (
                                                        final
              use_CharCurveLimiter=true, final A_min=0),
        redeclare final model WorkingPair =
            WillBeRemovedSoon.Media_RS.H2O_AQSOAZ02_Goldsworthy (
            type_isotherm=TransHeat.Internals.Types.Isotherm.Inverse,
            final use_CharCurveLimiter=true,
            final A_min=0))
        annotation (Placement(transformation(extent={{-20,-20},{20,20}})));

    protected
      TIL.VLEFluidComponents.Sensors.Sensor_m_flow sensor_m_flow_evaporator
        "Sensor for mass flow rate at evaporator-adsorber connection"
        annotation (Placement(transformation(
            extent={{-4,-4},{4,4}},
            rotation=90,
            origin={0,-32})));
      TIL.VLEFluidComponents.Sensors.Sensor_m_flow sensor_m_flow_condenser
        "Sensor for mass flow rate at adsorber-condenser connection"
        annotation (Placement(transformation(
            extent={{-4,-4},{4,4}},
            rotation=90,
            origin={0,30})));
      TIL.VLEFluidComponents.Sensors.Sensor_h sensor_h_condenser
        "Sensor for specific enthalpy at condenser's inlet"
        annotation (Placement(transformation(
            extent={{-4,-4},{4,4}},
            rotation=90,
            origin={-10,50})));

      //
      // Definition of boundaries
      //
      Modelica.Blocks.Sources.RealExpression indicator_valveEvaporatorAdsorber(y=
            openEvaporator)
        "Input for status of evaporator-adsorber valve"
        annotation (Placement(transformation(extent={{-60,-26},{-40,-6}})));
      Modelica.Blocks.Sources.RealExpression indicator_valveAdsorberCondenser(y=
            openCondenser)
        "Input for status of adsorber-condenser valve"
        annotation (Placement(transformation(extent={{-60,6},{-40,26}})));
      Modelica.Blocks.Sources.RealExpression indicator_T_ads(
        y=T_ads)
        "Input for inlet temperature of adsorber heat exchanger"
        annotation (Placement(transformation(extent={{80,-6},{60,-26}})));
      Modelica.Blocks.Sources.RealExpression indicator_m_flow_ads(y=m_flow_ads)
        "Input for molume flow of adsorber heat exchanger"
        annotation (Placement(transformation(extent={{80,-12},{60,8}})));

      Components.Boundaries.VLEBoundary evaporator(
        final boundaryType=Internals.Types.Boundary.Pressure,
        final h=h_evaporator_v,
        final p=p_evaporator) "Boundary for evaporator fluid properties"
        annotation (Placement(transformation(
            extent={{-4,-10},{4,10}},
            rotation=90,
            origin={0,-60})));
      Components.Boundaries.VLEBoundary condenser(
        final boundaryType=Internals.Types.Boundary.Pressure,
        final h=h_condenser,
        final p=p_condenser) "Boundary for condenser fluid properties" annotation (
          Placement(transformation(
            extent={{-4,-10},{4,10}},
            rotation=90,
            origin={0,60})));

      Components.Boundaries.LiquidBoundary adsorberHeatExchanger_inlet(
        final boundaryType=Internals.Types.Boundary.MassFlow,
        final use_TInput=true,
        final use_mFlowInput=true,
        use_h=false)
        "Fluid properties at inlet of adsorber heat exchanger"
        annotation (Placement(transformation(extent={{44,-20},{36,0}})));
      Components.Boundaries.LiquidBoundary adsorberHeatExchanger_outlet(
        final boundaryType=Internals.Types.Boundary.Pressure,
        final p=1000000)
        "Fluid properties at outlet of adsorber heat exchanger"
        annotation (Placement(transformation(extent={{36,20},{44,0}})));

      //
      // Definition of variables
      //
    public
      Real aux = Q_flow_E * COP_min * fin_pich *
        p_1_1 * p_1_2 * p_1_3 * p_1_4 * p_1_5 * p_1_6 * p_1_7 * p_1_8 * p_1_9 * p_1_10 * p_1_11 * p_1_12 *p_1_13 *p_1_14 * p_1_15 * p_1_16 * p_1_17 * p_1_18 * p_1_19 * p_1_20 * p_1_21 * p_1_22 * p_1_23 * p_1_24 * p_1_25 * p_1_26 * p_1_27 * p_1_28 * p_1_29 * p_1_30 * p_1_31 * p_1_32 * p_1_33 * p_1_34 * p_1_35 * p_1_36 * p_1_37 * p_1_38 * p_1_39 * p_1_40 * p_1_41 * p_1_42 * p_1_43 * p_1_44 * p_1_45 * p_1_46 * p_1_47 * p_1_48 * p_1_49 * p_1_50*
        p_2_1 * p_2_2 * p_2_3 * p_2_4 * p_2_5 * p_2_6 * p_2_7 * p_2_8 * p_2_9 * p_2_10 * p_2_11 * p_2_12 *p_2_13 *p_2_14 * p_2_15 * p_2_16 * p_2_17 * p_2_18 * p_2_19 * p_2_20 * p_2_21 * p_2_22 * p_2_23 * p_2_24 * p_2_25 * p_2_26 * p_2_27 * p_2_28 * p_2_29 * p_2_30 * p_2_31 * p_2_32 * p_2_33 * p_2_34 * p_2_35 * p_2_36 * p_2_37 * p_2_38 * p_2_39 * p_2_40 * p_2_41 * p_2_42 * p_2_43 * p_2_44 * p_2_45 * p_2_46 * p_2_47 * p_2_48 * p_2_49 * p_2_50*
        p_3_1 * p_3_2 * p_3_3 * p_3_4 * p_3_5 * p_3_6 * p_3_7 * p_3_8 * p_3_9 * p_3_10 * p_3_11 * p_3_12 *p_3_13 *p_3_14 * p_3_15 * p_3_16 * p_3_17 * p_3_18 * p_3_19 * p_3_20 * p_3_21 * p_3_22 * p_3_23 * p_3_24 * p_3_25 * p_3_26 * p_3_27 * p_3_28 * p_3_29 * p_3_30 * p_3_31 * p_3_32 * p_3_33 * p_3_34 * p_3_35 * p_3_36 * p_3_37 * p_3_38 * p_3_39 * p_3_40 * p_3_41 * p_3_42 * p_3_43 * p_3_44 * p_3_45 * p_3_46 * p_3_47 * p_3_48 * p_3_49 * p_3_50*
        p_4_1 * p_4_2 * p_4_3 * p_4_4 * p_4_5 * p_4_6 * p_4_7 * p_4_8 * p_4_9 * p_4_10 * p_4_11 * p_4_12 *p_4_13 *p_4_14 * p_4_15 * p_4_16 * p_4_17 * p_4_18 * p_4_19 * p_4_20 * p_4_21 * p_4_22 * p_4_23 * p_4_24 * p_4_25 * p_4_26 * p_4_27 * p_4_28 * p_4_29 * p_4_30 * p_4_31 * p_4_32 * p_4_33 * p_4_34 * p_4_35 * p_4_36 * p_4_37 * p_4_38 * p_4_39 * p_4_40 * p_4_41 * p_4_42 * p_4_43 * p_4_44 * p_4_45 * p_4_46 * p_4_47 * p_4_48 * p_4_49 * p_4_50
        "Auxillary variable to see COP_min and fin_pich in MoBA MUSCOD";

      Modelica.SIunits.Energy Q_A(start=0)
        "Adsorber energy";
      Modelica.SIunits.Energy Q_C(start=0)
        "Condenser energy";
      Modelica.SIunits.Energy Q_E(start=0)
        "Evaporator energy";
      Modelica.SIunits.Energy Q_E1(start=0)
        "Evaporator energy";
      Modelica.SIunits.Energy Q_E2(start=0)
        "Evaporator energy";
      Modelica.SIunits.Energy Q_E3(start=0)
        "Evaporator energy";
      Modelica.SIunits.Energy Q_E4(start=0)
        "Evaporator energy";

      Modelica.SIunits.Energy Q_A_use(start=0)
        "Useful adsorber energy";
      Modelica.SIunits.Energy Q_A_use1(start=0)
        "Useful adsorber energy";
      Modelica.SIunits.Energy Q_A_use2(start=0)
        "Useful adsorber energy";
      Modelica.SIunits.Energy Q_A_use3(start=0)
        "Useful adsorber energy";
      Modelica.SIunits.Energy Q_A_use4(start=0)
        "Useful adsorber energy";
      Modelica.SIunits.Energy Q_A_input(start=0)
        "Input adsorber energy";
      Modelica.SIunits.Energy Q_A_input1(start=0)
        "Input adsorber energy";
      Modelica.SIunits.Energy Q_A_input2(start=0)
        "Input adsorber energy";
      Modelica.SIunits.Energy Q_A_input3(start=0)
        "Input adsorber energy";
      Modelica.SIunits.Energy Q_A_input4(start=0)
        "Input adsorber energy";

      Real COP(unit="J/J", start=0) = Q_A_use /
        (Q_E+Q_A_input+Modelica.Constants.small)
        "Coefficient of performance";

      Real COP_num(unit="J/J", start=0)
        "Numerical calculated coefficient of performance";
      Real COP_num1(unit="J/J", start=0)
        "Numerical calculated coefficient of performance";
      Real COP_num2(unit="J/J", start=0)
        "Numerical calculated coefficient of performance";
      Real COP_num3(unit="J/J", start=0)
        "Numerical calculated coefficient of performance";
      Real COP_num4(unit="J/J", start=0)
        "Numerical calculated coefficient of performance";

      Real SHP_sor(unit="W/kg", start=0) = Q_A_use /
        ((Modelica.Constants.small + time) * (m_sorbent))
        "Specific heating power";
      Real SHP_sor_hx(unit="W/kg", start=0) = Q_A_use /
        ((Modelica.Constants.small + time) * (m_sorbent + m_alu))
        "Specific heating power";
      Real SHP_sor_hx_fl(unit="W/kg", start=0) = Q_A_use /
        ((Modelica.Constants.small + time) * (m_sorbent + m_alu + m_water))
        "Specific heating power";

      Real SHP_sor_hx_fl_num(unit="W/kg", start=0)
        "Numerical calculated specific heating power";
      Real SHP_sor_hx_fl_num1(unit="W/kg", start=0)
        "Numerical calculated specific heating power";
      Real SHP_sor_hx_fl_num2(unit="W/kg", start=0)
        "Numerical calculated specific heating power";
      Real SHP_sor_hx_fl_num3(unit="W/kg", start=0)
        "Numerical calculated specific heating power";
      Real SHP_sor_hx_fl_num4(unit="W/kg", start=0)
        "Numerical calculated specific heating power";

      Real time1(unit="s", start=0)
        "Actual simulation time";
      Real time2(unit="s", start=0)
        "Actual simulation time";
      Real time3(unit="s", start=0)
        "Actual simulation time";
      Real time4(unit="s", start=0)
        "Actual simulation time";

      //
      // Definition of outputs
      //
      output Modelica.SIunits.HeatFlowRate Q_flow_A=
        adsorber.heatExchanger.portA.m_flow*(
        adsorber.heatExchanger.liquidA.h-adsorber.heatExchanger.liquidB.h)
        "Adsorber heat flow rate is assumed to be differential enthalpy flow rate"
        annotation(Dialog(tab="General",group="Outputs",enable=false));
      output Modelica.SIunits.HeatFlowRate Q_flow_E=
        sensor_m_flow_evaporator.sensorValue*(h_evaporator_v-h_evaporator_l) +
        sensor_m_flow_condenser.sensorValue*(h_evaporator_l-h_condenser)
        "Evaporator heat flow rate"
        annotation(Dialog(tab="General",group="Outputs",enable=false));
      output Modelica.SIunits.HeatFlowRate Q_flow_C=
        sensor_m_flow_condenser.sensorValue*(h_condenser-sensor_h_condenser.sensorValue)
        "Condenser heat flow rate"
        annotation(Dialog(tab="General",group="Outputs",enable=false));

      output Modelica.SIunits.HeatFlowRate Q_flow_A_use=if
        noEvent((adsorber.heatExchanger.liquidB.h>adsorber.heatExchanger.liquidA.h)
        and (openEvaporator >= 0.5)) then Q_flow_A else 0
        "Adsorber heat flow rate is assumed to be differential enthalpy flow rate"
        annotation(Dialog(tab="General",group="Outputs",enable=false));
      output Modelica.SIunits.HeatFlowRate Q_flow_A_input=if
        noEvent((adsorber.heatExchanger.liquidB.h<adsorber.heatExchanger.liquidA.h)
        and (openCondenser >= 0.5)) then Q_flow_A else 0
        "Adsorber heat flow rate is assumed to be differential enthalpy flow rate"
        annotation(Dialog(tab="General",group="Outputs",enable=false));
      output Modelica.SIunits.Length finDistance = (l_tube_wFins-n_fin_outer*t_fin_outer)/n_fin_outer
        "Fin pitch"
        annotation(Dialog(tab="General",group="Outputs",enable=false));

      output Real A_to_m(unit="m2/kg") = (A_hxOuter + A_fin)/m_sorbent
        "Heat transfer area related to sorbend mass";
      output Real m_to_m(unit="kg/kg") = m_alu / m_sorbent
        "Mass of heat exchanger related to sorbent mass";

      output Real k_to_C_sor(unit="1/s") = alphaA/(m_sorbent*1000)
        "Thermal conductance related to heat capacity of heat exchanger";
      output Real k_to_C_hx(unit="1/s") = alphaA/(m_alu*c_alu)
        "Thermal conductance related to heat capacity of heat exchanger";
      output Real k_to_C_sor_hx(unit="1/s") = alphaA/(m_sorbent*1000+m_alu*c_alu)
        "Thermal conductance related to heat capacity of heat exchanger";
      output Real k_to_C_sor_hx_fl(unit="1/s") = alphaA/(m_sorbent*1000+m_alu*c_alu+m_water*c_water)
        "Thermal conductance related to heat capacity of heat exchanger";

    equation
      //
      // Calculation of energies:
      // Depends on adsorption heat transformer phase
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

      der(COP_num) = 1/(Q_E+Q_A_input+Modelica.Constants.small) *
        (Q_flow_A_use - Q_A_use/(Q_E+Q_A_input+Modelica.Constants.small) *
        (Q_flow_E + Q_flow_A_input));
      der(COP_num1) = if noEvent(cycle < 0.5) then 0 else
        1/(Q_E1+Q_A_input1+Modelica.Constants.small) *
        (Q_flow_A_use - Q_A_use1/(Q_E1+Q_A_input1+Modelica.Constants.small) *
        (Q_flow_E + Q_flow_A_input));
      der(COP_num2) = if noEvent(cycle < 1.5) then 0 else
        1/(Q_E2+Q_A_input2+Modelica.Constants.small) *
        (Q_flow_A_use - Q_A_use2/(Q_E2+Q_A_input2+Modelica.Constants.small) *
        (Q_flow_E + Q_flow_A_input));
      der(COP_num3) = if noEvent(cycle < 2.5) then 0 else
        1/(Q_E3+Q_A_input3+Modelica.Constants.small) *
        (Q_flow_A_use - Q_A_use3/(Q_E3+Q_A_input3+Modelica.Constants.small) *
        (Q_flow_E + Q_flow_A_input));
      der(COP_num4) = if noEvent(cycle < 3.5) then 0 else
        1/(Q_E4+Q_A_input4+Modelica.Constants.small) *
        (Q_flow_A_use - Q_A_use4/(Q_E4+Q_A_input4+Modelica.Constants.small) *
        (Q_flow_E + Q_flow_A_input));

      der(SHP_sor_hx_fl_num) = Q_flow_A_use /
        ((Modelica.Constants.small+time) * (m_sorbent + m_alu + m_water)) - Q_A_use /
        ((Modelica.Constants.small+time)^2 * (m_sorbent + m_alu + m_water)) * der(time);
      der(SHP_sor_hx_fl_num1) = if noEvent(cycle < 0.5) then 0 else Q_flow_A_use /
        ((Modelica.Constants.small+time-(1-1e-12)*time1) * (m_sorbent + m_alu + m_water)) - Q_A_use1 /
        ((Modelica.Constants.small+time-(1-1e-12)*time1)^2 * (m_sorbent + m_alu + m_water)) * der(time);
      der(SHP_sor_hx_fl_num2) = if noEvent(cycle < 1.5) then 0 else Q_flow_A_use /
        ((Modelica.Constants.small+time-(1-1e-12)*time2) * (m_sorbent + m_alu + m_water)) - Q_A_use2 /
        ((Modelica.Constants.small+time-(1-1e-12)*time2)^2 * (m_sorbent + m_alu + m_water)) * der(time);
      der(SHP_sor_hx_fl_num3) = if noEvent(cycle < 2.5) then 0 else Q_flow_A_use /
        ((Modelica.Constants.small+time-(1-1e-12)*time3) * (m_sorbent + m_alu + m_water)) - Q_A_use3 /
        ((Modelica.Constants.small+time-(1-1e-12)*time3)^2 * (m_sorbent + m_alu + m_water)) * der(time);
      der(SHP_sor_hx_fl_num4) = if noEvent(cycle < 3.5) then 0 else Q_flow_A_use /
        ((Modelica.Constants.small+time-(1-1e-12)*time4) * (m_sorbent + m_alu + m_water)) - Q_A_use4 /
        ((Modelica.Constants.small+time-(1-1e-12)*time4)^2 * (m_sorbent + m_alu + m_water)) * der(time);

      der(time1) = if noEvent(cycle < 0.5) then der(time) else 0;
      der(time2) = if noEvent(cycle < 1.5) then der(time) else 0;
      der(time3) = if noEvent(cycle < 2.5) then der(time) else 0;
      der(time4) = if noEvent(cycle < 3.5) then der(time) else 0;

      //
      // Connections
      //
      connect(evaporator.port, sensor_m_flow_evaporator.portA) annotation (Line(
          points={{0,-60},{0,-35}},
          color={153,204,0},
          thickness=0.5));
      connect(sensor_m_flow_evaporator.portB, adsorber.vlePortB) annotation (Line(
          points={{0,-29},{0,-20}},
          color={153,204,0},
          thickness=0.5));
      connect(adsorber.vlePortA, sensor_m_flow_condenser.portA) annotation (Line(
          points={{0,20},{0,27}},
          color={153,204,0},
          thickness=0.5));
      connect(sensor_m_flow_condenser.portB, sensor_h_condenser.port) annotation (
          Line(
          points={{0,33},{0,50},{-6,50}},
          color={153,204,0},
          thickness=0.5));
      connect(sensor_m_flow_condenser.portB, condenser.port) annotation (Line(
          points={{0,33},{0,60}},
          color={153,204,0},
          thickness=0.5));

      connect(adsorberHeatExchanger_inlet.port, adsorber.liquidPortA) annotation (
          Line(
          points={{40,-10},{30,-10},{30,-8},{20,-8}},
          color={0,170,238},
          thickness=0.5));
      connect(adsorber.liquidPortB, adsorberHeatExchanger_outlet.port) annotation (
          Line(
          points={{20,8},{30,8},{30,10},{40,10}},
          color={0,170,238},
          thickness=0.5));

      connect(indicator_valveAdsorberCondenser.y, adsorber.activateMassTransfer_A)
        annotation (Line(points={{-39,16},{-20,16}}, color={0,0,127}));
      connect(indicator_valveEvaporatorAdsorber.y, adsorber.activateMassTransfer_B)
        annotation (Line(points={{-39,-16},{-20,-16}}, color={0,0,127}));

      //
      // Annotations
      //
      connect(indicator_m_flow_ads.y, adsorberHeatExchanger_inlet.m_flow_input)
        annotation (Line(points={{59,-2},{50,-2},{50,-7},{40.48,-7}}, color={0,0,
              127}));
      connect(indicator_T_ads.y, adsorberHeatExchanger_inlet.T_input) annotation (
          Line(points={{59,-16},{50,-16},{50,-10},{40.48,-10}}, color={0,0,127}));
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
              textString="T_h")}),                                   Diagram(
            coordinateSystem(preserveAspectRatio=false)));
    end IdealAdsorptionHeatTransformer_MUSCOD_5X;
  end MUSCOD;

  model IdealAdsorptionHeatTransformer
    "Model of ideal adsorption heat transformer used with MUSCOD"

    //
    // Definition of parameters
    //
    parameter Integer nCells_sorbent(min=1)=5
      "Discretization number of working pair cells (must be a facotr of nCells_wall)"
      annotation(Dialog(tab = "General", group = "Discretisation"));
    parameter Integer nCells_wall(min=1)=10
      "Discretization number of wall cells (must be a facotr of nCells_liquid)"
      annotation(Dialog(tab = "General", group = "Discretisation"));
    parameter Integer nCells_liquid(min=2)=30
      "Discretization number of liquid cells"
      annotation(Dialog(tab = "General", group = "Discretisation"));

    parameter Modelica.SIunits.Temperature T_low = 273.15 + 35
      "Fixed value for low temperature"
      annotation (Dialog(tab="General", group="Settings"));
    parameter Modelica.SIunits.Temperature T_medium = 273.15 + 90
      "Fixed value for medium temperature"
      annotation (Dialog(tab="General", group="Settings"));
    parameter Modelica.SIunits.Temperature T_hot = 273.15 + 110
      "Fixed value for hot temperature"
      annotation (Dialog(tab="General", group="Settings"));
    parameter Modelica.SIunits.MassFlowRate m_flow_ads = 0.158352
      "Mass flow of adsorber heat exchanger during adsorption"
      annotation (Dialog(tab="General", group="Settings"));
    parameter Modelica.SIunits.MassFlowRate m_flow_des = 0.160948
      "Mass flow of adsorber heat exchanger during desorption"
      annotation (Dialog(tab="General", group="Settings"));

     parameter Modelica.SIunits.Time t_ph = 5.813346554
       "Adsorption-based pre-heating time 3.291831277"
       annotation (Dialog(tab="General", group="Control"));
     parameter Modelica.SIunits.Time t_use = 80.1132368
       "Use time 260.9243054"
       annotation (Dialog(tab="General", group="Control"));
     parameter Modelica.SIunits.Time t_pc = 5.973011144
       "Use time 84.51133625"
       annotation (Dialog(tab="General", group="Control"));
     parameter Modelica.SIunits.Time t_des = 101.5246242
       "Desorption 1500"
       annotation (Dialog(tab="General", group="Control"));

    parameter Real n_fin_outer=642.6882821
      "Number of fins"
      annotation (Dialog(tab="General", group="Geometry"));
    parameter Modelica.SIunits.Length t_fin_outer=3.90830255e-05
      "Thickness of fins"
      annotation (Dialog(tab="General", group="Geometry"));
    parameter Modelica.SIunits.Length h_fin_outer=0.004157851605
      "Length of fins"
      annotation (Dialog(tab="General", group="Geometry"));

    //
    // Mittelwerte für Transheat-Paper
    //
    Integer integrate(start=0);

    Real dx_ads(start=0);
    Real dx_des(start=0);
    Real dx_ads_mean = dx_ads / (t_ph+t_use);
    Real dx_des_mean = dx_des / (t_pc+t_des);

    Real der_ads = if (phaseTimeController.phase<=1) then
      sum(abs(idealAdsorptionHeatTransformer.adsorber.massTransferDiffusion_B[i].x_Bequ-idealAdsorptionHeatTransformer.adsorber.massTransferDiffusion_B[i].workingPair_AEqu.x_adsorpt) for i in 1:5)/5 else 0;
    Real der_des = if (phaseTimeController.phase>1) then
      sum(abs(idealAdsorptionHeatTransformer.adsorber.massTransferDiffusion_A[i].x_Bequ-idealAdsorptionHeatTransformer.adsorber.massTransferDiffusion_A[i].workingPair_AEqu.x_adsorpt) for i in 1:5)/5 else 0;

    Real dp_ads(start=0);
    Real dp_des(start=0);
    Real dp_ads_mean = dp_ads / (t_ph+t_use);
    Real dp_des_mean = dp_des / (t_pc+t_des);

    Real der_p_ads = if (phaseTimeController.phase<=1) then
      sum(abs(idealAdsorptionHeatTransformer.adsorber.workingPairCell[i].p-idealAdsorptionHeatTransformer.p_evaporator) for i in 1:5)/5 else 0;
    Real der_p_des = if (phaseTimeController.phase>1) then
      sum(abs(idealAdsorptionHeatTransformer.adsorber.workingPairCell[i].p-idealAdsorptionHeatTransformer.p_condenser) for i in 1:5)/5 else 0;

    Real dT_ads(start=0);
    Real dT_des(start=0);
    Real dT_ads_mean = dT_ads / (t_use);
    Real dT_des_mean = dT_des / (t_des);

    Real der_Tads = if (phaseTimeController.phase==1) then
      sum(abs(idealAdsorptionHeatTransformer.adsorber.workingPairCell[i].T-(idealAdsorptionHeatTransformer.adsorber.heatTransfer.heatPortB[(i-1)*1+1].T + idealAdsorptionHeatTransformer.adsorber.heatTransfer.heatPortB[(i-1)*1+2].T)/2) for i in 1:5)/5 else 0;
    Real der_Tdes = if (phaseTimeController.phase==3) then
      sum(abs(idealAdsorptionHeatTransformer.adsorber.workingPairCell[i].T-(idealAdsorptionHeatTransformer.adsorber.heatTransfer.heatPortB[(i-1)*1+1].T + idealAdsorptionHeatTransformer.adsorber.heatTransfer.heatPortB[(i-1)*1+2].T)/2) for i in 1:5)/5 else 0;

    //
    // Definition of models
    //
    Components.Controller.PhaseTimeController.IdealAdsorptionHeatTransformer_CycleCount
      phaseTimeController(
      final T_low=T_low,
      final T_medium=T_medium,
      final T_hot=T_hot,
      final m_flow_ads=m_flow_ads,
      final m_flow_des=m_flow_des,
      final t_ph=t_ph,
      final t_use=t_use,
      final t_pc=t_pc,
      final t_des=t_des) "Phase time controller for adsorption heat transformer"
      annotation (Placement(transformation(extent={{-70,-30},{-10,30}})));

    MUSCOD.IdealAdsorptionHeatTransformer_MUSCOD idealAdsorptionHeatTransformer(
      final T_low=T_low,
      final T_medium=T_medium,
      T_hot=T_hot,
      final n_fin_outer=n_fin_outer,
      final t_fin_outer=t_fin_outer,
      final h_fin_outer=h_fin_outer,
      final m_flow_ads=phaseTimeController.m_flow_A,
      final T_ads=phaseTimeController.T_A,
      nCells_sorbent=nCells_sorbent,
      nCells_wall=nCells_wall,
      nCells_liquid=nCells_liquid,
      final openEvaporator=if noEvent(phaseTimeController.openEvaporator) then
          1 else 0,
      final openCondenser=if noEvent(phaseTimeController.openCondenser) then 1
           else 0) "Adsorption heat transformer"
      annotation (Placement(transformation(extent={{10,-30},{70,30}})));

  algorithm

    when (phaseTimeController.cou==100) then
      integrate :=1;
    end when;
    when not
            (phaseTimeController.cou==100) then
      integrate :=0;
    end when;
  equation
    if (integrate==1) then
      der(dx_ads) = der_ads;
      der(dx_des) = der_des;
      der(dp_ads) = der_p_ads;
      der(dp_des) = der_p_des;
      der(dT_ads) = der_Tads;
      der(dT_des) = der_Tdes;
    else
      der(dx_ads) = 0;
      der(dx_des) = 0;
      der(dp_ads) = 0;
      der(dp_des) = 0;
      der(dT_ads) = 0;
      der(dT_des) = 0;
    end if;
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
            textString="T_h")}),                                   Diagram(
          coordinateSystem(preserveAspectRatio=false)),
      experiment(StopTime=50000));
  end IdealAdsorptionHeatTransformer;

  model IdealAdsorptionHeatTransformer_5X
    "Model of ideal adsorption heat transformer used with MUSCOD"

    //
    // Definition of parameters
    //
    parameter Integer nCells_sorbent(min=1)=15
      "Discretization number of working pair cells (must be a facotr of nCells_wall)"
      annotation(Dialog(tab = "General", group = "Discretisation"));
    parameter Integer nCells_wall(min=1)=5
      "Discretization number of wall cells (must be a facotr of nCells_liquid)"
      annotation(Dialog(tab = "General", group = "Discretisation"));
    parameter Integer nCells_liquid(min=2)=30
      "Discretization number of liquid cells"
      annotation(Dialog(tab = "General", group = "Discretisation"));

    parameter Modelica.SIunits.Temperature T_low = 273.15 + 35
      "Fixed value for low temperature"
      annotation (Dialog(tab="General", group="Settings"));
    parameter Modelica.SIunits.Temperature T_medium = 273.15 + 90
      "Fixed value for medium temperature"
      annotation (Dialog(tab="General", group="Settings"));
    parameter Modelica.SIunits.Temperature T_hot = 273.15 + 110
      "Fixed value for hot temperature"
      annotation (Dialog(tab="General", group="Settings"));
    parameter Modelica.SIunits.MassFlowRate m_flow_ads = 0.158352
      "Mass flow of adsorber heat exchanger during adsorption"
      annotation (Dialog(tab="General", group="Settings"));
    parameter Modelica.SIunits.MassFlowRate m_flow_des = 0.160948
      "Mass flow of adsorber heat exchanger during desorption"
      annotation (Dialog(tab="General", group="Settings"));

    parameter Modelica.SIunits.Time t_ph = 5
      "Adsorption-based pre-heating time"
      annotation (Dialog(tab="General", group="Control"));
    parameter Modelica.SIunits.Time t_use = 250
      "Use time"
      annotation (Dialog(tab="General", group="Control"));
    parameter Modelica.SIunits.Time t_pc = 3
      "Use time"
      annotation (Dialog(tab="General", group="Control"));
    parameter Modelica.SIunits.Time t_des = 250
      "Desorption"
      annotation (Dialog(tab="General", group="Control"));

    parameter Real n_fin_outer=600
      "Number of fins"
      annotation (Dialog(tab="General", group="Geometry"));
    parameter Modelica.SIunits.Length t_fin_outer=0.00005
      "Thickness of fins"
      annotation (Dialog(tab="General", group="Geometry"));
    parameter Modelica.SIunits.Length h_fin_outer=0.005
      "Length of fins"
      annotation (Dialog(tab="General", group="Geometry"));

    //
    // Definition of models
    //
    Components.Controller.PhaseTimeController.IdealAdsorptionHeatTransformer_CycleCount
      phaseTimeController(
      final T_low=T_low,
      final T_medium=T_medium,
      final T_hot=T_hot,
      final m_flow_ads=m_flow_ads,
      final m_flow_des=m_flow_des,
      final t_ph=t_ph,
      final t_use=t_use,
      final t_pc=t_pc,
      final t_des=t_des) "Phase time controller for adsorption heat transformer"
      annotation (Placement(transformation(extent={{-70,-30},{-10,30}})));

    MUSCOD.IdealAdsorptionHeatTransformer_MUSCOD_5X
      idealAdsorptionHeatTransformer(
      final T_low=T_low,
      final T_medium=T_medium,
      final n_fin_outer=n_fin_outer,
      final t_fin_outer=t_fin_outer,
      final h_fin_outer=h_fin_outer,
      final m_flow_ads=phaseTimeController.m_flow_A,
      final T_ads=phaseTimeController.T_A,
      final cycle=phaseTimeController.cycle,
      nCells_sorbent=nCells_sorbent,
      nCells_wall=nCells_wall,
      nCells_liquid=nCells_liquid,
      final openEvaporator=if noEvent(phaseTimeController.openEvaporator) then
          1 else 0,
      final openCondenser=if noEvent(phaseTimeController.openCondenser) then 1
           else 0)                 "Adsorption heat transformer"
      annotation (Placement(transformation(extent={{10,-30},{70,30}})));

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
            textString="T_h")}),                                   Diagram(
          coordinateSystem(preserveAspectRatio=false)),
      experiment(StopTime=1100));
  end IdealAdsorptionHeatTransformer_5X;
end Paper2019_AdHT_AdsorberDesign;
