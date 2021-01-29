within TransHeat.WillBeRemoved.A_old.Paper2019_AdHT_AdsorberDesign.MUSCOD;
model IdealAdsorptionHeatTransformer_MUSCOD1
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
  C_old.ClosedAdsorbers.ClosedAdsorber_InternalDiffusion         adsorber(
    redeclare final model WallMaterial = TILMedia.SolidTypes.TILMedia_Aluminum,
    redeclare final model WorkingPairHeatTransfer =
        Components.HeatTransfers.HeatTransferPhenomena.ConstantAlphaA (
          constantAlphaA=constantAlphaA),
    redeclare final model PressureDropModel =
        TransHeat.WillBeRemoved.C_old.Cells.TransportPhenomena.PressureDrop.Liquid.ZeroPressureDrop,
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
        C_old.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Wall.LambdaCircular_GeometryBased,
    redeclare model WallHeatTransferModel_WE =
        C_old.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Wall.ConstantR
        (                                                                                                                  constantR=
            1e12),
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
        TransHeat.WillBeRemoved.C_old.MassTransfers.MassTransferPhenomena.dx_GlueckaufArrhenius
        (
        r_sorbent=r_sorbent,
        final D=D,
        final m_sorbent=m_sorbent/nCells_sorbent),
    redeclare final model MassTransfer_portB =
        TransHeat.WillBeRemoved.C_old.MassTransfers.MassTransferPhenomena.dx_GlueckaufArrhenius
        (
        r_sorbent=r_sorbent,
        final D=D,
        final m_sorbent=m_sorbent/nCells_sorbent),
    redeclare final model TubeSideHeatTransferModel =
        TransHeat.WillBeRemoved.C_old.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Liquid.SiederTate
        (final SiederTateConstant=0.027),
    redeclare final model WorkingPair = Media_RS.H2O_AQSOAZ02_Goldsworthy (
          type_isotherm=TransHeat.Internals.Types.Isotherm.Inverse),
    redeclare final model WorkingPair_diffusion =
        Media_RS.H2O_AQSOAZ02_Goldsworthy (type_isotherm=TransHeat.Internals.Types.Isotherm.Classical))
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

  C_old.Boundaries.VLEBoundary
                    evaporator(
    final boundaryType=TransHeat.Internals.Types.BoundaryPotentialFlow.Pressure,
    final h=h_evaporator_v,
    final p=p_evaporator) "Boundary for evaporator fluid properties"
    annotation (Placement(transformation(
        extent={{-4,-10},{4,10}},
        rotation=90,
        origin={0,-60})));
  C_old.Boundaries.VLEBoundary
                    condenser(
    final boundaryType=TransHeat.Internals.Types.BoundaryPotentialFlow.Pressure,
    final h=h_condenser,
    final p=p_condenser) "Boundary for condenser fluid properties" annotation (
      Placement(transformation(
        extent={{-4,-10},{4,10}},
        rotation=90,
        origin={0,60})));

  C_old.Boundaries.LiquidBoundary
                       adsorberHeatExchanger_inlet(
    final boundaryType=TransHeat.Internals.Types.BoundaryPotentialFlow.MassFlow,
    final use_TInput=true,
    final use_mFlowInput=true,
    use_h=false) "Fluid properties at inlet of adsorber heat exchanger"
    annotation (Placement(transformation(extent={{44,-20},{36,0}})));
  C_old.Boundaries.LiquidBoundary
                       adsorberHeatExchanger_outlet(final boundaryType=
        TransHeat.Internals.Types.BoundaryPotentialFlow.Pressure, final p=1000000)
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
end IdealAdsorptionHeatTransformer_MUSCOD1;
