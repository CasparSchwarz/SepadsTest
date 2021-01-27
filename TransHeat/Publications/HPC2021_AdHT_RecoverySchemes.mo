within TransHeat.Publications;
package HPC2021_AdHT_RecoverySchemes
  "Package containing two-bed AdHT with different recovery schemes"
extends Internals.ClassTypes.ApplicationPackage;
  package Geometry "Package containing records describing geometry of different components"
  extends Internals.ClassTypes.RecordPackage;
    model CalcGeometry_FinnedTubedHeatExchanger
      "Parameter model to calculate geometry of a finned-tube heat exchanger"

      //
      // Definition of design parameters
      //
      parameter Integer n_tube = 10
        "Numer of heat exchanger tubes"
        annotation (Dialog(tab="General", group="Geometry - Core tubes"));
      parameter Modelica.SIunits.Diameter d_inner = 0.010
        "Inner diameter of heat exchanger tube"
        annotation (Dialog(tab="General", group="Geometry - Core tubes"));
      parameter Modelica.SIunits.Length t_wall = 0.001
        "Thickness of heat exchanger wall"
        annotation (Dialog(tab="General", group="Geometry - Core tubes"));
      parameter Modelica.SIunits.Length l_tube = 0.5
        "Length of heat exchanger tube"
        annotation (Dialog(tab="General", group="Geometry - Core tubes"));
      parameter Modelica.SIunits.Length l_tube_wFins = 0.475
        "Length of heat exchang containing outer fins"
        annotation (Dialog(tab="General", group="Geometry - Core tubes"));

      parameter Real n_fin_outer=400
        "Number of fins"
        annotation (Dialog(tab="General", group="Geometry - Design parameters"));
      parameter Modelica.SIunits.Length t_fin_outer=0.12/1000
        "Thickness of fins: Production possible down to 0.12 mm"
        annotation (Dialog(tab="General", group="Geometry - Design parameters"));
      parameter Modelica.SIunits.Length h_fin_outer=5/1000
        "Length of fins: Pitch between two core tubes is d_outer * h_fin_outer"
        annotation (Dialog(tab="General", group="Geometry - Design parameters"));

      parameter Modelica.SIunits.Density rho_hx = 2700
        "Density of heat exchanger material"
        annotation (Dialog(tab="General", group="Heat exchanger materials"));
      parameter Modelica.SIunits.SpecificHeatCapacity c_hx = 920
        "Specific heat capacity of heat exchanger material"
        annotation (Dialog(tab="General", group="Heat exchanger materials"));
      parameter Modelica.SIunits.ThermalConductivity lambda_hx = 215
        "Thermal conductivity of heat exchanger material"
        annotation (Dialog(tab="General", group="Heat exchanger materials"));

      parameter Modelica.SIunits.Density rho_hx_fluid = 1000
        "Density of heat transfer fluid"
        annotation (Dialog(tab="General", group="Heat exchanger materials"));
      parameter Modelica.SIunits.SpecificHeatCapacity c_hx_fluid = 4200
        "Specific heat capacity of heat transfer fluid"
        annotation (Dialog(tab="General", group="Heat exchanger materials"));

      parameter Modelica.SIunits.Density rho_bulk = 761
        "Bulk density of sorbent"
        annotation (Dialog(tab="General", group="Working Pair"));
      parameter Modelica.SIunits.Diameter d_sorbent=0.9/1000
        "Diameter of sorbent"
        annotation (Dialog(tab="General", group="Working Pair"));
      final parameter Modelica.SIunits.Radius r_sorbent=d_sorbent/2
        "Radius of sorbent";

      parameter Modelica.SIunits.CoefficientOfHeatTransfer alpha=153
        "Constant coefficient of heat transfer between heat exchanger wall and sorbent"
        annotation (Dialog(tab="General", group="Working Pair"));

      //
      // Definition of parameters describing heat exchanger geometry
      //
      final constant Real pi=
        Modelica.Constants.pi
        "Pi";

      final parameter Integer n_diversions=
        n_tube-1
        "Numer of diversions";
      final parameter Modelica.SIunits.Diameter d_diversion_inner=
        d_inner
        "Inner diameter of diversions";
      final parameter Modelica.SIunits.Length t_diversion=
        t_wall
        "Thickness of diversions";
      final parameter Modelica.SIunits.Length l_diversion=
        pi*(2*h_fin_outer+d_outer)/2
        "Length of diversion: Center line of the core tube connections";

      final parameter Modelica.SIunits.Diameter d_feed_inner = d_inner
        "Inner diameter of feed tube";
      final parameter Modelica.SIunits.Length t_feed = t_wall
        "Thickness of feed tube";
      final parameter Modelica.SIunits.Length l_feed=
        if rem(n_tube,2) > 0 then l_tube else 0
        "Length of feed tube";

      //
      // Calculation of output parameters - Geometry
      //
      final parameter Modelica.SIunits.Diameter d_outer=
        d_inner + 2*t_wall
        "Outer diameter of heat exchanger tube";
      final parameter Modelica.SIunits.Diameter d_mash=
        sqrt(4/pi)*(2*h_fin_outer+d_outer)
        "Mash to keep sorbent at heat exchanger: Outer diameter of heat exchanger tube including outer fins";

      final parameter Modelica.SIunits.Length l_hx=
        n_tube*l_tube + n_diversions*l_diversion + l_feed
        "Total heat exchanger length";

      final parameter Modelica.SIunits.Volume V_wall=
        l_tube*(pi/4*(d_outer^2-d_inner^2))
        "Wall volume of ONE heat exchanger tube";
      final parameter Modelica.SIunits.Volume V_fins=
        n_fin_outer*t_fin_outer*((2*h_fin_outer+d_outer)^2-pi/4*d_outer^2)
        "Total fin volume of ONE heat exchanger tube";
      final parameter Modelica.SIunits.Volume V_sor=
        ((2*h_fin_outer+d_outer)^2-pi/4*d_outer^2)*l_tube_wFins - V_fins
        "Sorbens volume of ONE heat exchanger tube";

      //
      // Calculation of output parameters - Masses
      //
      final parameter Modelica.SIunits.Mass m_hx_feed=
        l_feed*pi/4*((d_feed_inner+2*t_feed)^2 - d_feed_inner^2)*rho_hx
        "Mass of feed tube";
      final parameter Modelica.SIunits.Mass m_hx_diversion=
        n_diversions*l_diversion*pi/4*((d_diversion_inner+2*t_diversion)^2-d_diversion_inner^2)*rho_hx
        "Mass of diversions";
      final parameter Modelica.SIunits.Mass m_hx_tube=
        n_tube*(V_wall+V_fins)*rho_hx
        "Mass of heat exchanger tubes including fins";
      final parameter Modelica.SIunits.Mass m_hx=
        m_hx_tube + m_hx_diversion + m_hx_feed
        "Total mass of heat exchanger";

      final parameter Modelica.SIunits.Mass m_hx_fluid_feed=
        l_feed*(pi/4*d_feed_inner^2)*rho_hx_fluid
        "Mass of heat transfer fluid of feed tube";
      final parameter Modelica.SIunits.Mass m_hx_fluid_diversion=
        n_diversions*l_diversion*pi/4*(d_diversion_inner^2)*rho_hx_fluid
        "Mass of heat transfer fluid of diversions";
      final parameter Modelica.SIunits.Mass m_hx_fluid_tube=
        n_tube*l_tube*(pi/4*d_inner^2)*rho_hx_fluid
        "Mass of heat transfer fluid of feed tube";
      final parameter Modelica.SIunits.Mass m_hx_fluid=
        m_hx_fluid_tube +m_hx_fluid_diversion + m_hx_fluid_feed
        "Total mass of heat transfer fluid";

      final parameter Modelica.SIunits.Mass m_sor=
        n_tube*V_sor*rho_bulk
        "Mass of sorbens";

      //
      // Calculation of output parameters - Heat Transfer
      //
      final parameter Modelica.SIunits.Area A_hxOuter=
        n_tube*pi*d_outer*(l_tube_wFins-n_fin_outer*t_fin_outer)
        "Outer heat transfer area of heat exchanger tubes";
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
        phi*(d_outer/2)*sqrt(noEvent(max(((2*alpha)/(lambda_hx*t_fin_outer)),0)))
        "First factor of fin efficiency";
      final parameter Real eta_fin(unit="1")=
        Modelica.Math.tanh(X)/X
        "Fin efficiency";

      final parameter Modelica.SIunits.ThermalConductance k_outer=
        A_hxOuter*alpha
        "Thermal conductance due to heat transfer between tube and sorbent";
      final parameter Modelica.SIunits.ThermalConductance k_fin=
        A_fin*alpha*eta_fin
        "Thermal conductance due to heat transfer between fin and sorbent";
      final parameter Modelica.SIunits.ThermalConductance alphaA=
        k_outer + k_fin
        "Overall thermal conductance";

      //
      // Calculation of output parameters - Error indications
      //
      final parameter Modelica.SIunits.Diameter d_sor_max=
        (l_tube_wFins-n_fin_outer*t_fin_outer)/(n_fin_outer-1)
        "Theoretical maximum diameter of sorbent that would fit between fins";
      final parameter Boolean error=
        if d_sorbent > d_sor_max then true else false
        "= true, if sorbent does not fit between fins anymore";

      annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
            Rectangle(
              extent={{-100,100},{100,-100}},
              lineColor={0,0,0},
              lineThickness=1,
              fillColor={255,255,255},
              fillPattern=FillPattern.Solid,
              radius=25),
            Polygon(
              points={{-90,-80},{-50,-40},{90,-40},{50,-80},{-90,-80}},
              lineColor={0,0,0},
              fillColor={175,175,175},
              fillPattern=FillPattern.Solid,
              lineThickness=1),
            Polygon(
              points={{-90,-60},{-50,-20},{90,-20},{50,-60},{-90,-60}},
              lineColor={0,0,0},
              fillColor={175,175,175},
              fillPattern=FillPattern.Solid,
              lineThickness=1),
            Polygon(
              points={{-90,-40},{-50,0},{90,0},{50,-40},{-90,-40}},
              lineColor={0,0,0},
              fillColor={175,175,175},
              fillPattern=FillPattern.Solid,
              lineThickness=1),
            Polygon(
              points={{-90,-20},{-50,20},{90,20},{50,-20},{-90,-20}},
              lineColor={0,0,0},
              fillColor={175,175,175},
              fillPattern=FillPattern.Solid,
              lineThickness=1),
            Polygon(
              points={{-90,0},{-50,40},{90,40},{50,0},{-90,0}},
              lineColor={0,0,0},
              fillColor={175,175,175},
              fillPattern=FillPattern.Solid,
              lineThickness=1),
            Polygon(
              points={{-90,20},{-50,60},{90,60},{50,20},{-90,20}},
              lineColor={0,0,0},
              fillColor={175,175,175},
              fillPattern=FillPattern.Solid,
              lineThickness=1),
            Polygon(
              points={{-92,40},{-52,80},{88,80},{48,40},{-92,40}},
              lineColor={0,0,0},
              fillColor={175,175,175},
              fillPattern=FillPattern.Solid,
              lineThickness=1),
            Text(
              extent={{-100,100},{100,80}},
              lineColor={0,0,0},
              lineThickness=1,
              fillColor={255,255,255},
              fillPattern=FillPattern.Solid,
              textString="Calculate Geometry"),
            Text(
              extent={{-100,-80},{100,-100}},
              lineColor={0,0,0},
              lineThickness=1,
              fillColor={255,255,255},
              fillPattern=FillPattern.Solid,
              textString="of finned-tube HX")}),                     Diagram(coordinateSystem(preserveAspectRatio=false)));
    end CalcGeometry_FinnedTubedHeatExchanger;

    record PhDThesis_Lanzerath_evp
      "Geometry of evaporator used by Lanzerath in his PhD thesis"
      extends Components.HeatExchangers.Geometry.EvaporatorCondenser(
        final d_inner = 0.01467,
        final d_outer = 0.01772,
        length = 2.31,
        final nParallelTubes = 1);

    end PhDThesis_Lanzerath_evp;

    record PhDThesis_Lanzerath_cond
      "Geometry of condenser used by Lanzerath in his PhD thesis"
      extends Components.HeatExchangers.Geometry.EvaporatorCondenser(
        final d_inner = 0.008,
        final d_outer = 0.01,
        length = 4.55,
        final nParallelTubes = 1);

    end PhDThesis_Lanzerath_cond;

    record PhDThesis_Lanzerath_ads
      "Geometry of adsorber used by Lanzerath in his PhD thesis"
      extends Components.ClosedAdsorbers.Geometry.ClosedAdsorber(
        final d_inner_hx = 0.01285,
        final d_outer_hx = 0.02086,
        length_hx = 7.355,
        final nParallelTubes_hx = 1);

    end PhDThesis_Lanzerath_ads;
  end Geometry;

  package MUSCOD "Package containing AdHT models required by MUSCOD"
  extends Internals.ClassTypes.ComponentPackage;
    model OneBedAdHT_2Phases_SG_Water_MUSCOD
      "One-bed adsorption heat transformer with 4 phases using working pair silica gel / water for MUSCOD"

      //
      // Definition of inputs
      //
      input Real openEvaporator(start=1)
        "Status of valve between evaporator and adsorber";
      input Real openCondenser(start=0)
        "Status of valve between adsorber and condenser";
      input Modelica.SIunits.Temperature T_input_ads(start=383.15)
        "Input temperature of adsorber";

      //
      // Definition of parameters
      //
      parameter Boolean use_LanzerathAdsorber = true
        "= true, if adsorber is used from Lanzerath; otherwise, use finned-tube adsorber heat exchanger";

      parameter Real COP_min(unit="J/J") = 0.1
        "Minimum coefficient of performance";

      parameter Modelica.SIunits.Temperature T_amb=T_low
        "Start value for ambient temperature required for exergy calculations";
      parameter Modelica.SIunits.Temperature T_low=298.15
        "Start value for low-temperature level";
      parameter Modelica.SIunits.Temperature T_med=358.15
        "Start value for medium-temperature level";
      parameter Modelica.SIunits.Temperature T_hot=388.15
        "Start value for hot-temperature level";
      parameter Modelica.SIunits.TemperatureDifference DT_SHC=2.5
        "Superheating or -cooling determining adsorber mass flow rate";

      parameter Modelica.SIunits.VolumeFlowRate V_flow_evp = 11.5/60/1000
        "Volume flow rate of evaporator";
      parameter Modelica.SIunits.VolumeFlowRate V_flow_ads = 10/60/1000
        "Volume flow rate of adsorbers";
      parameter Modelica.SIunits.VolumeFlowRate V_flow_cond = 6.7/60/1000
        "Volume flow rate of condenser";

      parameter Real scale_cond = 1
        "Factor to scale condenser";
      parameter Real scale_evap = 1
        "Factor to scale evaporator";

      parameter Modelica.SIunits.Length l_tube_wFins = 0.475
        "Length of heat exchang containing outer fins";
      parameter Real n_fin_outer=400
        "Number of fins";
      parameter Modelica.SIunits.Length t_fin_outer=0.12/1000
        "Thickness of fins: Production possible down to 0.12 mm";
      parameter Modelica.SIunits.Length h_fin_outer=5/1000
        "Length of fins: Pitch between two core tubes is d_outer * h_fin_outer";

      final parameter Geometry.PhDThesis_Lanzerath_ads adsorberGeometryLanzerath
        "Adsorber geometry";

      final parameter Modelica.SIunits.Mass m_sorbent=
        if use_LanzerathAdsorber then 2.236 else geometry_finnedTubeAdsorberHeatExchanger.m_sor
        "Mass of dry sorbent per adsorber";
      replaceable model WorkingPair =
          WillBeRemoved.Media_RS.H2O_Silicagel123_Schawe
          constrainedby WillBeRemoved.Media_RS.partialWorkingPair
        annotation(choicesAllMatching = true);

      parameter Modelica.SIunits.Density rho_bulk = 761
        "Bulk density of sorbent";
      parameter Modelica.SIunits.Diameter d_sorbent=0.9/1000
        "Diameter of sorbent";
      parameter Modelica.SIunits.CoefficientOfHeatTransfer alpha=153
        "Constant coefficient of heat transfer between heat exchanger wall and sorbent";

      parameter Modelica.SIunits.ThermalConductance alphaA_evp=176
        "Constant value for alphaA at VLE-side in evaporator";
      final parameter Modelica.SIunits.ThermalConductance alphaA_adsorber=
        if use_LanzerathAdsorber then 331 else geometry_finnedTubeAdsorberHeatExchanger.alphaA
        "Constant value for alphaA at sorbent-side in adsorbers";
      parameter Modelica.SIunits.ThermalConductance alphaA_cond=3174
        "Constant value for alphaA at VLE-side in condenser";

      parameter Real D_des=1.8e-10
        "Diffusion coefficient during desorption";
      parameter Real D_ads=1.8e-10
        "Diffusion coefficient during adsorption";

      parameter Modelica.SIunits.Temperature T_low_start=T_low
        "Start value for low-temperature level";
      parameter Modelica.SIunits.Temperature T_med_start=T_med
        "Start value for low-temperature level";

      parameter Boolean simulate_with_Dymola = true
        " = true, if simulated with Dymola; otherwise, simulated with MUSCOD";

      final parameter Modelica.SIunits.Density d_evap=
        TILMedia.LiquidFunctions.density_Txi(sim.liquidType1, T_med)
        "Fixed value for desnity of evaporator's heat transfer fluid at medium temperature";
      final parameter Modelica.SIunits.Density d_ads_med=
        TILMedia.LiquidFunctions.density_Txi(sim.liquidType2, T_med)
        "Fixed value for desnity of adsorber's heat transfer fluid at medium temperature";
      final parameter Modelica.SIunits.Density d_ads_hot=
        TILMedia.LiquidFunctions.density_Txi(sim.liquidType2, T_hot)
        "Fixed value for desnity of adsorber's heat transfer fluid at medium temperature";
      final parameter Modelica.SIunits.Density d_cond=
        TILMedia.LiquidFunctions.density_Txi(sim.liquidType3, T_low)
        "Fixed value for desnity of condenser's heat transfer fluid at low temperature";

      //
      // Definition of system information manager
      //
      inner TIL.SystemInformationManager sim(
        redeclare TILMedia.LiquidTypes.TILMedia_Water liquidType1,
        redeclare TILMedia.VLEFluidTypes.TILMedia_Water vleFluidType1,
        redeclare TILMedia.LiquidTypes.TILMedia_Water liquidType2,
        redeclare TILMedia.LiquidTypes.TILMedia_Water liquidType3)
        "System Information Manager"
        annotation (Placement(transformation(extent={{80,80},{100,100}})));

      //
      // Definition of model
      //
      Geometry.CalcGeometry_FinnedTubedHeatExchanger
        geometry_finnedTubeAdsorberHeatExchanger(
        final n_tube=10,
        final d_inner=0.010,
        final t_wall=0.001,
        final l_tube=0.5,
        final l_tube_wFins=l_tube_wFins,
        final n_fin_outer=n_fin_outer,
        final t_fin_outer=t_fin_outer,
        final h_fin_outer=h_fin_outer,
        final rho_hx=2700,
        final c_hx=920,
        final lambda_hx=215,
        final rho_hx_fluid=1000,
        final c_hx_fluid=4200,
        final rho_bulk=rho_bulk,
        final d_sorbent=d_sorbent,
        final alpha=alpha)
        "Parameter model that calculates all parameters of a finned-tube adsorber heat exchanger"
        annotation (Placement(transformation(extent={{-100,60},{-60,100}})));

      Applications.AdsorptionHeatTransformer.OneBedAdsorptionHeatTransformer oneBedAdHT(
        final vleType=sim.vleFluidType1,
        final liquidType_adsorber=sim.liquidType2,
        redeclare final model WallMaterial_adsorber =
            TILMedia.SolidTypes.TILMedia_Aluminum,
        final liquidType_evap=sim.liquidType1,
        redeclare final model WallMaterial_evap =
            TILMedia.SolidTypes.TILMedia_Copper,
        final liquidType_cond=sim.liquidType3,
        redeclare final model WallMaterial_cond =
            TILMedia.SolidTypes.TILMedia_Copper,
        final nCells_wall_evap=oneBedAdHT.nCells_liquid_evap,
        final nCells_liquid_evap=10,
        final volumeVLE_evap(displayUnit="l") = 0.003,
        final areaVLE_evap=0.051,
        redeclare final Geometry.PhDThesis_Lanzerath_evp evpGeometry(final
            length=2.31*scale_evap),
        redeclare final model VLESideHeatTransferModel_evap =
            Components.HeatTransfers.HeatTransferPhenomena.ConstantAlphaA (
              final constantAlphaA=alphaA_evp),
        final balancingWallElement_evap=TransHeat.Internals.Types.BalancingWallElement.NS,

        redeclare final model HeatTransferModel_NS_evap =
            WillBeRemoved.Gas.Wall.LambdaCircular_GeometryBased,
        redeclare final model HeatTransferModel_WE_evap =
            WillBeRemoved.Gas.Wall.ConstantR (final constantR=1e12),
        redeclare final model TubeSideHeatTransferModel_evap =
            Components.HeatExchangers.TransportPhenomena.HeatTransfer.Liquid.SiederTate
            (final SiederTateConstant=0.05),
        redeclare final model PressureDropModel_evap =
            Components.HeatExchangers.TransportPhenomena.PressureDrop.Liquid.ZeroPressureDrop,

        final nCells_sorbent_adsorber=1,
        final nCells_wall_adsorber=20,
        final nCells_liquid_adsorber=20,
        final adsorberGeometry(
          final d_inner_hx=if use_LanzerathAdsorber then
              adsorberGeometryLanzerath.d_inner_hx else
              geometry_finnedTubeAdsorberHeatExchanger.d_inner,
          final d_outer_hx=if use_LanzerathAdsorber then
              adsorberGeometryLanzerath.d_outer_hx else
              geometry_finnedTubeAdsorberHeatExchanger.d_outer,
          final length_hx=if use_LanzerathAdsorber then
              adsorberGeometryLanzerath.length_hx else
              geometry_finnedTubeAdsorberHeatExchanger.l_hx,
          final length_heatTransfer_hx=if use_LanzerathAdsorber then
              adsorberGeometryLanzerath.length_heatTransfer_hx else
              geometry_finnedTubeAdsorberHeatExchanger.n_tube*
              geometry_finnedTubeAdsorberHeatExchanger.l_tube_wFins,
          final nParallelTubes_hx=1,
          final wallVolume_hx=if use_LanzerathAdsorber then
              adsorberGeometryLanzerath.wallVolume_hx else
              geometry_finnedTubeAdsorberHeatExchanger.m_hx/
              geometry_finnedTubeAdsorberHeatExchanger.rho_hx),
        final m_sorbent=m_sorbent,
        final c_sorbent=1000,
        redeclare final model WorkingPair = WorkingPair (final
              use_CharCurveLimiter=true, final A_min=0),
        redeclare final model MassTransfer_portA_adsorber =
            Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_Glueckauf
            (
            final m_sorbent=m_sorbent/oneBedAdHT.nCells_sorbent_adsorber,
            final r_sorbent=if use_LanzerathAdsorber then 0.00045 else
                d_sorbent/2,
            final D=D_des),
        redeclare final model MassTransfer_portB_adsorber =
            Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_Glueckauf
            (
            final m_sorbent=m_sorbent/oneBedAdHT.nCells_sorbent_adsorber,
            final r_sorbent=if use_LanzerathAdsorber then 0.00045 else
                d_sorbent/2,
            final D=D_ads),
        final balancingWallElement_adsorber=TransHeat.Internals.Types.BalancingWallElement.NS,

        redeclare final model WorkingPairHeatTransfer_adsorber =
            Components.HeatTransfers.HeatTransferPhenomena.ConstantAlphaA (
              final constantAlphaA=alphaA_adsorber),
        redeclare final model WallHeatTransferModel_NS_adsorber =
            WillBeRemoved.Gas.Wall.LambdaCircular_GeometryBased,
        redeclare final model WallHeatTransferModel_WE_adsorber =
            WillBeRemoved.Gas.Wall.ConstantR (final constantR=1e12),
        redeclare final model TubeSideHeatTransferModel_adsorber =
            Components.HeatExchangers.TransportPhenomena.HeatTransfer.Liquid.SiederTate
            (final SiederTateConstant=0.033885),
        redeclare final model PressureDropModel_adsorber =
            Components.HeatExchangers.TransportPhenomena.PressureDrop.Liquid.ZeroPressureDrop,

        TInitial_adsorber=T_med_start,
        xInitial=0.05,
        TInitial_wallCell1_adsorber=T_med_start,
        TInitial_wallCellN_adsorber=T_med_start,
        TInitial_liquidCell1_adsorber=T_med_start,
        TInitial_liquidCellN_adsorber=T_med_start,
        final nCells_wall_cond=oneBedAdHT.nCells_liquid_cond,
        final nCells_liquid_cond=10,
        final volumeVLE_cond(displayUnit="l") = 0.003373677811,
        final areaVLE_cond=9.503317777e-3,
        redeclare final Geometry.PhDThesis_Lanzerath_cond condGeometry(final
            length=4.55*scale_cond),
        redeclare final model VLESideHeatTransferModel_cond =
            Components.HeatTransfers.HeatTransferPhenomena.ConstantAlphaA (
              final constantAlphaA=alphaA_cond),
        final balancingWallElement_cond=TransHeat.Internals.Types.BalancingWallElement.NS,

        redeclare final model HeatTransferModel_NS_cond =
            WillBeRemoved.Gas.Wall.LambdaCircular_GeometryBased,
        redeclare final model HeatTransferModel_WE_cond =
            WillBeRemoved.Gas.Wall.ConstantR (final constantR=1e12),
        redeclare final model TubeSideHeatTransferModel_cond =
            Components.HeatExchangers.TransportPhenomena.HeatTransfer.Liquid.Schmidt
            (final coilDiameter=0.05),
        redeclare final model PressureDropModel_cond =
            Components.HeatExchangers.TransportPhenomena.PressureDrop.Liquid.ZeroPressureDrop,

        TInitial_VLE_evap=T_med_start,
        TInitial_wallCell1_evap=T_med_start,
        TInitial_wallCellN_evap=T_med_start,
        TInitial_liquidCell1_evap=T_med_start,
        TInitial_liquidCellN_evap=T_med_start,
        TInitial_VLE_cond=T_low_start,
        TInitial_wallCell1_cond=T_low_start,
        TInitial_wallCellN_cond=T_low_start,
        TInitial_liquidCell1_cond=T_low_start,
        TInitial_liquidCellN_cond=T_low_start)
        "Model of the one-bed adsorption heat transformer"
        annotation (Placement(transformation(extent={{-20,-20},{20,20}})));

      //
      // Definition of boundaries
      //
    protected
      Modelica.Blocks.Sources.RealExpression indicator_valveEvap(y=openEvaporator)
        "Input for status of evaporator-adsorber valve"
        annotation (Placement(
            transformation(
            extent={{-10,-10},{10,10}},
            rotation=90,
            origin={-10,-50})));
      Modelica.Blocks.Sources.RealExpression indicator_valveCond(y=openCondenser)
        "Input for status of adsorber-condenser valve"
        annotation (Placement(
            transformation(
            extent={{-10,10},{10,-10}},
            rotation=90,
            origin={10,-50})));
      Modelica.Blocks.Sources.RealExpression indicator_T_ads(y=T_input_ads)
        "Input for inlet temperature of adsorber"
        annotation (Placement(transformation(extent={{-100,-6},{-80,-26}})));
      Modelica.Blocks.Sources.RealExpression indicator_m_flow_ads(y=
        if noEvent(openEvaporator >= 0.5) then
        -V_flow_ads_input*d_ads_hot else -V_flow_ads_input*d_ads_med)
        "Input for inlet mass flow rate of adsorber"
        annotation (Placement(transformation(extent={{-100,-14},{-80,6}})));

      WillBeRemoved.LiquidBoundary liquidBoundaryOutlet_evap(
        boundaryType=TransHeat.Internals.Types.Boundary.Pressure,
        use_h=false,
        T=T_med,
        liquidType=sim.liquidType1) "Fluid properties at outlet port of evaporator"
        annotation (Placement(transformation(extent={{44,-30},{36,-10}})));
      WillBeRemoved.LiquidBoundary liquidBoundaryInlet_evap(
        boundaryType=TransHeat.Internals.Types.Boundary.MassFlow,
        use_h=false,
        m_flow=-d_evap*V_flow_evp*scale_evap,
        T=T_med,
        liquidType=sim.liquidType1) "Fluid properties at inlet port of evaporator"
        annotation (Placement(transformation(extent={{-44,-30},{-36,-10}})));

      WillBeRemoved.LiquidBoundary liquidBoundaryInlet_cond(
        boundaryType=TransHeat.Internals.Types.Boundary.MassFlow,
        use_h=false,
        m_flow=-d_cond*V_flow_cond*scale_cond,
        T=T_low,
        liquidType=sim.liquidType3) "Fluid properties at inlet port of condenser"
        annotation (Placement(transformation(extent={{-44,30},{-36,10}})));
      WillBeRemoved.LiquidBoundary liquidBoundaryOutlet_cond(
        boundaryType=TransHeat.Internals.Types.Boundary.Pressure,
        use_h=false,
        T=T_low,
        liquidType=sim.liquidType3) "Fluid properties at outlet port of condenser"
        annotation (Placement(transformation(extent={{44,30},{36,10}})));

      WillBeRemoved.LiquidBoundary liquidBoundaryInlet_ads(
        boundaryType=TransHeat.Internals.Types.Boundary.MassFlow,
        use_h=false,
        use_mFlowInput=true,
        use_TInput=true,
        liquidType=sim.liquidType2) "Fluid properties at inlet port of adsorber"
        annotation (Placement(transformation(extent={{-64,-20},{-56,0}})));
      WillBeRemoved.LiquidBoundary liquidBoundaryOutlet_ads(
        boundaryType=TransHeat.Internals.Types.Boundary.Pressure,
        use_h=false,
        p=1000000,
        use_TInput=false,
        T=T_med,
        liquidType=sim.liquidType2) "Fluid properties at outlet port of adsorber"
        annotation (Placement(transformation(extent={{-64,20},{-56,0}})));

      //
      // Definition of variables
      //
      Modelica.SIunits.VolumeFlowRate V_flow_ads_input(start=Modelica.Constants.small)
        "Volume flow rate of adsorbers";

      Real zflag_ads_der
        "Internal value required to check volume flow of adsorber during adsorption";
      Real zflag_ads(start=0, fixed=true)
        "Internal value required to check volume flow of adsorber during adsorption";
      Real zflag_des_der
        "Internal value required to check volume flow of adsorber during desorption";
      Real zflag_des(start=0, fixed=true)
        "Internal value required to check volume flow of adsorber during desorption";

    public
      Real aux = Q_flow_E * COP_min * T_amb * T_low * T_med * T_hot * DT_SHC * l_tube_wFins
        "Auxillary variable to see COP_min and fin_pich in MoBA MUSCOD";

      Modelica.SIunits.Energy Q_E(start=0)
        "Integrated heat flow of evaporator";
      Modelica.SIunits.Energy Q_A(start=0)
        "Integrated heat flow of adsorber";
      Modelica.SIunits.Energy Q_C(start=0)
        "Integrated heat flow of condenser";

      Modelica.SIunits.Energy Q_A_input(start=0)
        "Provided energy to adsorber for desorption";
      Modelica.SIunits.Energy Q_A_use(start=0)
        "Useful energy provided by adsorber during adsorption";

      Real Q_A_SHP_sor(unit="J/kg", start=0)
        "Integrated useful heat flow of adsorber for SHP_sor";
      Real Q_A_SHP_sor_ads(unit="J/kg", start=0)
        "Integrated useful heat flow of adsorber for SHP_sor_ads";
      Real Q_A_SHP_sor_ads_evp_cond(unit="J/kg", start=0)
        "Integrated useful heat flow of adsorber for SHP_sor_ads_evp_cond";

      Modelica.SIunits.Energy E_E(start=0)
        "Integrated exergy flow of evaporator";
      Modelica.SIunits.Energy E_A(start=0)
        "Integrated exergy flow of adsorber";
      Modelica.SIunits.Energy E_C(start=0)
        "Integrated exergy flow of condenser";

      Modelica.SIunits.Energy E_A_input(start=0)
        "Provided exergy to adsorber for desorption";
      Modelica.SIunits.Energy E_A_use(start=0)
        "Useful exergy provided by adsorber during adsorption";

      Real COP(unit="J/J") = Q_A_use /
        (Q_A_input+Q_E+Modelica.Constants.small)
        "Coefficient of performance";

      Real SHP_sor(unit="W/kg") = Q_A_use /
        ((Modelica.Constants.small + time) * (m_sorbent))
        "Specific heating power";
      Real SHP_sor_ads(unit="W/kg") = Q_A_use/
        ((Modelica.Constants.small + time)*(m_sorbent +
        sum(oneBedAdHT.adsorberBed.heatExchanger.wallCell.mass)))
        "Specific heating power";
      Real SHP_sor_ads_evp_cond(unit="W/kg") = Q_A_use/
        ((Modelica.Constants.small + time)*(m_sorbent +
        sum(oneBedAdHT.adsorberBed.heatExchanger.wallCell.mass) +
        sum(oneBedAdHT.evaporator.tube.wallCell.mass) +
        sum(oneBedAdHT.condenser.tube.wallCell.mass)))
        "Specific heating power";

      Real SHP_sor_state(unit="W/kg") = Q_A_SHP_sor /
        (Modelica.Constants.small + time)
        "Specific cooling power";
      Real SHP_sor_ads_state(unit="W/kg") = Q_A_SHP_sor_ads/
        (Modelica.Constants.small + time)
        "Specific heating power";
      Real SHP_sor_ads_evp_cond_state(unit="W/kg") = Q_A_SHP_sor_ads_evp_cond/
        (Modelica.Constants.small + time)
        "Specific heating power";

      Real COP_ex(unit="J/J") = E_A_use /
        (E_A_input+E_E+Modelica.Constants.small)
        "Exergy coefficient of performance";

      //
      // Definition of outputs
      //
      output Modelica.SIunits.HeatFlowRate Q_flow_E=
        oneBedAdHT.evaporator.tube.portA.m_flow*(
        oneBedAdHT.evaporator.tube.liquidA.h -
        oneBedAdHT.evaporator.tube.liquidB.h)
        "Evaporator heat flow rate: Positive value = From liquid into wall"
        annotation (Dialog(
          tab="General",
          group="Outputs",
          enable=false));

      output Modelica.SIunits.HeatFlowRate Q_flow_A=
        oneBedAdHT.adsorberBed.heatExchanger.portA.m_flow*(
        oneBedAdHT.adsorberBed.heatExchanger.liquidA.h -
        oneBedAdHT.adsorberBed.heatExchanger.liquidB.h)
        "Heat flow rate of adsorber: Positive value = From liquid into wall"
        annotation (Dialog(
          tab="General",
          group="Outputs",
          enable=false));

      output Modelica.SIunits.HeatFlowRate Q_flow_C=
        oneBedAdHT.condenser.tube.portA.m_flow*(
        oneBedAdHT.condenser.tube.liquidB.h -
        oneBedAdHT.condenser.tube.liquidA.h)
        "Condenser heat flow rate: Positive value = From wall into liquid"
        annotation (Dialog(
          tab="General",
          group="Outputs",
          enable=false));

      output Modelica.SIunits.HeatFlowRate Q_flow_A_input=
        if noEvent((oneBedAdHT.adsorberBed.heatExchanger.liquidB.h
         < oneBedAdHT.adsorberBed.heatExchanger.liquidA.h) and
         (openCondenser >= 0.5))
         then Q_flow_A else 0
        "Heat flow rate of adsorber: Positive value = From liquid into wall"
        annotation (Dialog(
          tab="General",
          group="Outputs",
          enable=false));

      output Modelica.SIunits.HeatFlowRate Q_flow_A_use=
        if noEvent((oneBedAdHT.adsorberBed.heatExchanger.liquidB.h
         > oneBedAdHT.adsorberBed.heatExchanger.liquidA.h) and
         (openEvaporator >= 0.5))
         then -Q_flow_A else 0
        "Heat flow rate of adsorber: Positive value = From wall into liquid"
        annotation (Dialog(
          tab="General",
          group="Outputs",
          enable=false));

      output Modelica.SIunits.HeatFlowRate E_flow_E=
        oneBedAdHT.evaporator.tube.portA.m_flow*(
        oneBedAdHT.evaporator.tube.liquidA.h -
        oneBedAdHT.evaporator.tube.liquidB.h - T_amb*(
        oneBedAdHT.evaporator.tube.liquidA.s -
        oneBedAdHT.evaporator.tube.liquidB.s))
        "Evaporator exergy flow rate: Positive value = From liquid into wall"
        annotation (Dialog(
          tab="General",
          group="Outputs",
          enable=false));

      output Modelica.SIunits.HeatFlowRate E_flow_A=
        oneBedAdHT.adsorberBed.heatExchanger.portA.m_flow*(
        oneBedAdHT.adsorberBed.heatExchanger.liquidA.h -
        oneBedAdHT.adsorberBed.heatExchanger.liquidB.h - T_amb*(
        oneBedAdHT.adsorberBed.heatExchanger.liquidA.s -
        oneBedAdHT.adsorberBed.heatExchanger.liquidB.s))
        "Exergy flow rate of adsorber: Positive value = From liquid into wall"
        annotation (Dialog(
          tab="General",
          group="Outputs",
          enable=false));

      output Modelica.SIunits.HeatFlowRate E_flow_C=
        oneBedAdHT.condenser.tube.portA.m_flow*(
        oneBedAdHT.condenser.tube.liquidB.h -
        oneBedAdHT.condenser.tube.liquidA.h - T_amb*(
        oneBedAdHT.condenser.tube.liquidA.s -
        oneBedAdHT.condenser.tube.liquidB.s))
        "Condenser exergy flow rate: Positive value = From wall into liquid"
        annotation (Dialog(
          tab="General",
          group="Outputs",
          enable=false));

      output Modelica.SIunits.HeatFlowRate E_flow_A_input=
        if noEvent((oneBedAdHT.adsorberBed.heatExchanger.liquidB.h
         < oneBedAdHT.adsorberBed.heatExchanger.liquidA.h) and
         (openCondenser >= 0.5))
         then E_flow_A else 0
        "Exergy flow rate of adsorber: Positive value = From liquid into wall"
        annotation (Dialog(
          tab="General",
          group="Outputs",
          enable=false));

      output Modelica.SIunits.HeatFlowRate E_flow_A_use=
        if noEvent((oneBedAdHT.adsorberBed.heatExchanger.liquidB.h
         > oneBedAdHT.adsorberBed.heatExchanger.liquidA.h) and
         (openEvaporator >= 0.5))
         then -E_flow_A else 0
        "Exergy flow rate of adsorber: Positive value = From wall into liquid"
        annotation (Dialog(
          tab="General",
          group="Outputs",
          enable=false));

    equation
      //
      // Calculate inlet volume flow of adsorber
      //
      der(zflag_ads) = zflag_ads_der;
      der(zflag_des) = zflag_des_der;

      if noEvent((sum(oneBedAdHT.adsorberBed.workingPairCell.T) /
                   oneBedAdHT.nCells_sorbent_adsorber > T_hot + DT_SHC and
                 sum(oneBedAdHT.adsorberBed.heatExchanger.wallCell.T) /
                   oneBedAdHT.nCells_wall_adsorber > T_hot + DT_SHC)) then
        zflag_ads_der = 1;

      else
        zflag_ads_der = 0;

      end if;

      if noEvent((sum(oneBedAdHT.adsorberBed.workingPairCell.T) /
                   oneBedAdHT.nCells_sorbent_adsorber < T_med - DT_SHC and
                 sum(oneBedAdHT.adsorberBed.heatExchanger.wallCell.T) /
                   oneBedAdHT.nCells_wall_adsorber < T_med - DT_SHC)) then
        zflag_des_der = 1;

      else
        zflag_des_der = 0;

      end if;

      if simulate_with_Dymola then
        //
        // Without noEvent()-operator --> No system of nonlinear equations!
        //
        if openEvaporator >= 0.5 then
          //
          // Adsorption phases: Adsorption-based heating and use phases
          //
          if (sum(oneBedAdHT.adsorberBed.workingPairCell.T) /
               oneBedAdHT.nCells_sorbent_adsorber > T_hot + DT_SHC and
             sum(oneBedAdHT.adsorberBed.heatExchanger.wallCell.T) /
               oneBedAdHT.nCells_wall_adsorber > T_hot + DT_SHC) or
             (sum(oneBedAdHT.adsorberBed.workingPairCell.T) /
               oneBedAdHT.nCells_sorbent_adsorber > T_hot and
             oneBedAdHT.adsorberBed.heatExchanger.portA.m_flow > 0) then
            //
            // Activate volume flow through adsorber once temperatures of sorbent and
            // heat exchanger wall are higher than hot temperature level plus pinch
            // temperature.
            //
            // For avoiding chattering, keep volume flow through adsorber activated as
            // long as volume flow is already activated and sorbent temperature is
            // higher than hot temperature level.
            //
            V_flow_ads_input = V_flow_ads;

          else
            V_flow_ads_input = 0;

          end if;

        else
          //
          // Desorption phases: Pre-desorption and desorption phases
          //
          if (sum(oneBedAdHT.adsorberBed.workingPairCell.T) /
               oneBedAdHT.nCells_sorbent_adsorber < T_med - DT_SHC and
             sum(oneBedAdHT.adsorberBed.heatExchanger.wallCell.T) /
               oneBedAdHT.nCells_wall_adsorber < T_med - DT_SHC) or
             (sum(oneBedAdHT.adsorberBed.workingPairCell.T) /
               oneBedAdHT.nCells_sorbent_adsorber < T_med and
             oneBedAdHT.adsorberBed.heatExchanger.portA.m_flow > 0) then
            //
            // Activate volume flow through adsorber once temperatures of sorbent and
            // heat exchanger wall are lower than medium temperature level minus pinch
            // temperature.
            //
            // For avoiding chattering, keep volume flow through adsorber activated as
            // long as volume flow is already activated and sorbent temperature is
            // lower than medium temperature level.
            //
            V_flow_ads_input = V_flow_ads;

          else
            V_flow_ads_input = Modelica.Constants.small;

          end if;

        end if;

      else
        //
        // With noEvent()-operator --> One volume flow flows through adsorber, it
        // stays activated for that phase --> Not working due to strange numerics!
        //
        // Activate volume flow through adsorber once temperatures of sorbent and
        // heat exchanger wall are higher than hot temperature level plus pinch
        // temperature.
        // Activate volume flow through adsorber once temperatures of sorbent and
        // heat exchanger wall are lower than medium temperature level minus pinch
        // temperature.
        //
        // For avoiding chattering, keep volume flow through adsorber activated as
        // long as volume flow is already activated and sorbent temperature is
        // higher than hot temperature level.
        // For avoiding chattering, keep volume flow through adsorber activated as
        // long as volume flow is already activated and sorbent temperature is
        // lower than medium temperature level.
        //
        V_flow_ads_input = if noEvent((openEvaporator >= 0.5 and zflag_ads > 0) or
                                      (openCondenser >= 0.5 and zflag_des > 0)) then
          V_flow_ads else 0;

      end if;

      //
      // Calculation of energies
      //
      der(Q_E) = Q_flow_E;
      der(Q_A) = Q_flow_A;
      der(Q_C) = Q_flow_C;

      der(Q_A_input) = Q_flow_A_input;
      der(Q_A_use) = Q_flow_A_use;

      der(E_E) = E_flow_E;
      der(E_A) = E_flow_A;
      der(E_C) = E_flow_C;

      der(E_A_input) = E_flow_A_input;
      der(E_A_use) = E_flow_A_use;

      der(Q_A_SHP_sor) = Q_flow_A_use/m_sorbent;
      der(Q_A_SHP_sor_ads) =Q_flow_A_use/(m_sorbent +
        sum(oneBedAdHT.adsorberBed.heatExchanger.wallCell.mass));
      der(Q_A_SHP_sor_ads_evp_cond) =Q_flow_A_use/(m_sorbent +
        sum(oneBedAdHT.adsorberBed.heatExchanger.wallCell.mass) +
        sum(oneBedAdHT.evaporator.tube.wallCell.mass) +
        sum(oneBedAdHT.condenser.tube.wallCell.mass));

      //
      // Connections
      //
      connect(liquidBoundaryInlet_evap.port, oneBedAdHT.portA_evap) annotation (
          Line(
          points={{-40,-20},{-30,-20},{-30,-14},{-17.6,-14}},
          color={0,170,238},
          thickness=0.5));
      connect(oneBedAdHT.portB_evap, liquidBoundaryOutlet_evap.port) annotation (
          Line(
          points={{17.6,-14},{30,-14},{30,-20},{40,-20}},
          color={0,170,238},
          thickness=0.5));
      connect(liquidBoundaryInlet_cond.port, oneBedAdHT.portA_cond) annotation (
          Line(
          points={{-40,20},{-30,20},{-30,14},{-17.6,14}},
          color={0,170,238},
          thickness=0.5));
      connect(oneBedAdHT.portB_cond, liquidBoundaryOutlet_cond.port) annotation (
          Line(
          points={{17.6,14},{30,14},{30,20},{40,20}},
          color={0,170,238},
          thickness=0.5));
      connect(liquidBoundaryInlet_ads.port, oneBedAdHT.portA_bed1) annotation (Line(
          points={{-60,-10},{-40,-10},{-40,-2},{-18,-2}},
          color={0,170,238},
          thickness=0.5));
      connect(oneBedAdHT.portB_bed1, liquidBoundaryOutlet_ads.port) annotation (
          Line(
          points={{-18,2},{-40,2},{-40,10},{-60,10}},
          color={0,170,238},
          thickness=0.5));

      connect(indicator_T_ads.y, liquidBoundaryInlet_ads.T_input) annotation (Line(
            points={{-79,-16},{-72,-16},{-72,-10},{-60.48,-10}},
                                                              color={0,0,127}));
      connect(indicator_m_flow_ads.y, liquidBoundaryInlet_ads.m_flow_input)
        annotation (Line(points={{-79,-4},{-72,-4},{-72,-6},{-60.48,-6}},
                                                                       color={0,0,127}));
      connect(indicator_valveEvap.y, oneBedAdHT.adsorber_evap) annotation (Line(
            points={{-10,-39},{-10,-34},{-4,-34},{-4,-22}}, color={0,0,127}));
      connect(indicator_valveCond.y, oneBedAdHT.adsorber_cond) annotation (Line(
            points={{10,-39},{10,-34},{4,-34},{4,-22}}, color={0,0,127}));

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
Transforner"),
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
    end OneBedAdHT_2Phases_SG_Water_MUSCOD;

    model OneBedAdHT_4Phases_SG_Water_MUSCOD
      "One-bed adsorption heat transformer with 4 phases using working pair silica gel / water for MUSCOD"

      //
      // Definition of inputs
      //
      input Real openEvaporator(start=1)
        "Status of valve between evaporator and adsorber";
      input Real openCondenser(start=0)
        "Status of valve between adsorber and condenser";
      input Modelica.SIunits.Temperature T_input_ads(start=303.15)
        "Input temperature of adsorber";
      input Real V_input_ads(start=0)
        "Status of input volume flow rate of adsorber";

      //
      // Definition of parameters
      //
      parameter Boolean use_LanzerathAdsorber = true
        "= true, if adsorber is used from Lanzerath; otherwise, use finned-tube adsorber heat exchanger";

      parameter Real COP_min(unit="J/J") = 0.1
        "Minimum coefficient of performance";

      parameter Modelica.SIunits.Temperature T_amb=T_low
        "Start value for ambient temperature required for exergy calculations";
      parameter Modelica.SIunits.Temperature T_low=298.15
        "Start value for low-temperature level";
      parameter Modelica.SIunits.Temperature T_med=363.15
        "Start value for medium-temperature level";
      parameter Modelica.SIunits.Temperature T_hot=383.15
        "Start value for hot-temperature level";

      parameter Modelica.SIunits.VolumeFlowRate V_flow_evp = 11.5/60/1000
        "Volume flow rate of evaporator";
      parameter Modelica.SIunits.VolumeFlowRate V_flow_ads = 10/60/1000
        "Volume flow rate of adsorbers";
      parameter Modelica.SIunits.VolumeFlowRate V_flow_cond = 6.7/60/1000
        "Volume flow rate of condenser";

      parameter Real scale_cond = 1
        "Factor to scale condenser";
      parameter Real scale_evap = 1
        "Factor to scale evaporator";

      parameter Modelica.SIunits.Length l_tube_wFins = 0.475
        "Length of heat exchang containing outer fins";
      parameter Real n_fin_outer=400
        "Number of fins";
      parameter Modelica.SIunits.Length t_fin_outer=0.12/1000
        "Thickness of fins: Production possible down to 0.12 mm";
      parameter Modelica.SIunits.Length h_fin_outer=5/1000
        "Length of fins: Pitch between two core tubes is d_outer * h_fin_outer";

      final parameter Geometry.PhDThesis_Lanzerath_ads adsorberGeometryLanzerath
        "Adsorber geometry";

      final parameter Modelica.SIunits.Mass m_sorbent=
        if use_LanzerathAdsorber then 2.236 else geometry_finnedTubeAdsorberHeatExchanger.m_sor
        "Mass of dry sorbent per adsorber";
      replaceable model WorkingPair =
          WillBeRemoved.Media_RS.H2O_Silicagel123_Schawe
          constrainedby WillBeRemoved.Media_RS.partialWorkingPair
        annotation(choicesAllMatching = true);

      parameter Modelica.SIunits.Density rho_bulk = 761
        "Bulk density of sorbent";
      parameter Modelica.SIunits.Diameter d_sorbent=0.9/1000
        "Diameter of sorbent";
      parameter Modelica.SIunits.CoefficientOfHeatTransfer alpha=153
        "Constant coefficient of heat transfer between heat exchanger wall and sorbent";

      parameter Modelica.SIunits.ThermalConductance alphaA_evp=176
        "Constant value for alphaA at VLE-side in evaporator";
      final parameter Modelica.SIunits.ThermalConductance alphaA_adsorber=
        if use_LanzerathAdsorber then 331 else geometry_finnedTubeAdsorberHeatExchanger.alphaA
        "Constant value for alphaA at sorbent-side in adsorbers";
      parameter Modelica.SIunits.ThermalConductance alphaA_cond=3174
        "Constant value for alphaA at VLE-side in condenser";

      parameter Real D_des=1.8e-10
        "Diffusion coefficient during desorption";
      parameter Real D_ads=1.8e-10
        "Diffusion coefficient during adsorption";

      parameter Modelica.SIunits.Temperature T_low_start=T_low
        "Start value for low-temperature level";
      parameter Modelica.SIunits.Temperature T_med_start=T_med
        "Start value for low-temperature level";

      final parameter Modelica.SIunits.Density d_evap=
        TILMedia.LiquidFunctions.density_Txi(sim.liquidType1, T_med)
        "Fixed value for desnity of evaporator's heat transfer fluid at medium temperature";
      final parameter Modelica.SIunits.Density d_ads_med=
        TILMedia.LiquidFunctions.density_Txi(sim.liquidType2, T_med)
        "Fixed value for desnity of adsorber's heat transfer fluid at medium temperature";
      final parameter Modelica.SIunits.Density d_ads_hot=
        TILMedia.LiquidFunctions.density_Txi(sim.liquidType2, T_hot)
        "Fixed value for desnity of adsorber's heat transfer fluid at medium temperature";
      final parameter Modelica.SIunits.Density d_cond=
        TILMedia.LiquidFunctions.density_Txi(sim.liquidType3, T_low)
        "Fixed value for desnity of condenser's heat transfer fluid at low temperature";

      //
      // Definition of system information manager
      //
      inner TIL.SystemInformationManager sim(
        redeclare TILMedia.LiquidTypes.TILMedia_Water liquidType1,
        redeclare TILMedia.VLEFluidTypes.TILMedia_Water vleFluidType1,
        redeclare TILMedia.LiquidTypes.TILMedia_Water liquidType2,
        redeclare TILMedia.LiquidTypes.TILMedia_Water liquidType3)
        "System Information Manager"
        annotation (Placement(transformation(extent={{80,80},{100,100}})));

      //
      // Definition of model
      //
      Geometry.CalcGeometry_FinnedTubedHeatExchanger
        geometry_finnedTubeAdsorberHeatExchanger(
        final n_tube=10,
        final d_inner=0.010,
        final t_wall=0.001,
        final l_tube=0.5,
        final l_tube_wFins=l_tube_wFins,
        final n_fin_outer=n_fin_outer,
        final t_fin_outer=t_fin_outer,
        final h_fin_outer=h_fin_outer,
        final rho_hx=2700,
        final c_hx=920,
        final lambda_hx=215,
        final rho_hx_fluid=1000,
        final c_hx_fluid=4200,
        final rho_bulk=rho_bulk,
        final d_sorbent=d_sorbent,
        final alpha=alpha)
        "Parameter model that calculates all parameters of a finned-tube adsorber heat exchanger"
        annotation (Placement(transformation(extent={{-100,60},{-60,100}})));

      Applications.AdsorptionHeatTransformer.OneBedAdsorptionHeatTransformer oneBedAdHT(
        final vleType=sim.vleFluidType1,
        liquidType_adsorber=sim.liquidType2,
        redeclare final model WallMaterial_adsorber =
            TILMedia.SolidTypes.TILMedia_Aluminum,
        final liquidType_evap=sim.liquidType1,
        redeclare final model WallMaterial_evap =
            TILMedia.SolidTypes.TILMedia_Copper,
        final liquidType_cond=sim.liquidType3,
        redeclare final model WallMaterial_cond =
            TILMedia.SolidTypes.TILMedia_Copper,
        final nCells_wall_evap=oneBedAdHT.nCells_liquid_evap,
        final nCells_liquid_evap=10,
        final volumeVLE_evap(displayUnit="l") = 0.003,
        final areaVLE_evap=0.051,
        redeclare final Geometry.PhDThesis_Lanzerath_evp evpGeometry(final
            length=2.31*scale_evap),
        redeclare final model VLESideHeatTransferModel_evap =
            Components.HeatTransfers.HeatTransferPhenomena.ConstantAlphaA (
              final constantAlphaA=alphaA_evp),
        final balancingWallElement_evap=TransHeat.Internals.Types.BalancingWallElement.NS,

        redeclare final model HeatTransferModel_NS_evap =
            WillBeRemoved.Gas.Wall.LambdaCircular_GeometryBased,
        redeclare final model HeatTransferModel_WE_evap =
            WillBeRemoved.Gas.Wall.ConstantR (final constantR=1e12),
        redeclare final model TubeSideHeatTransferModel_evap =
            Components.HeatExchangers.TransportPhenomena.HeatTransfer.Liquid.SiederTate
            (final SiederTateConstant=0.05),
        redeclare final model PressureDropModel_evap =
            Components.HeatExchangers.TransportPhenomena.PressureDrop.Liquid.ZeroPressureDrop,

        final nCells_sorbent_adsorber=1,
        final nCells_wall_adsorber=20,
        final nCells_liquid_adsorber=20,
        final adsorberGeometry(
          final d_inner_hx=if use_LanzerathAdsorber then
              adsorberGeometryLanzerath.d_inner_hx else
              geometry_finnedTubeAdsorberHeatExchanger.d_inner,
          final d_outer_hx=if use_LanzerathAdsorber then
              adsorberGeometryLanzerath.d_outer_hx else
              geometry_finnedTubeAdsorberHeatExchanger.d_outer,
          final length_hx=if use_LanzerathAdsorber then
              adsorberGeometryLanzerath.length_hx else
              geometry_finnedTubeAdsorberHeatExchanger.l_hx,
          final length_heatTransfer_hx=if use_LanzerathAdsorber then
              adsorberGeometryLanzerath.length_heatTransfer_hx else
              geometry_finnedTubeAdsorberHeatExchanger.n_tube*
              geometry_finnedTubeAdsorberHeatExchanger.l_tube_wFins,
          final nParallelTubes_hx=1,
          final wallVolume_hx=if use_LanzerathAdsorber then
              adsorberGeometryLanzerath.wallVolume_hx else
              geometry_finnedTubeAdsorberHeatExchanger.m_hx/
              geometry_finnedTubeAdsorberHeatExchanger.rho_hx),
        final m_sorbent=m_sorbent,
        final c_sorbent=1000,
        redeclare final model WorkingPair = WorkingPair (final
              use_CharCurveLimiter=true, final A_min=0),
        redeclare final model MassTransfer_portA_adsorber =
            Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_Glueckauf
            (
            final m_sorbent=m_sorbent/oneBedAdHT.nCells_sorbent_adsorber,
            final r_sorbent=if use_LanzerathAdsorber then 0.00045 else
                d_sorbent/2,
            final D=D_des),
        redeclare final model MassTransfer_portB_adsorber =
            Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_Glueckauf
            (
            final m_sorbent=m_sorbent/oneBedAdHT.nCells_sorbent_adsorber,
            final r_sorbent=if use_LanzerathAdsorber then 0.00045 else
                d_sorbent/2,
            final D=D_ads),
        final balancingWallElement_adsorber=TransHeat.Internals.Types.BalancingWallElement.NS,

        redeclare final model WorkingPairHeatTransfer_adsorber =
            Components.HeatTransfers.HeatTransferPhenomena.ConstantAlphaA (
              final constantAlphaA=alphaA_adsorber),
        redeclare final model WallHeatTransferModel_NS_adsorber =
            WillBeRemoved.Gas.Wall.LambdaCircular_GeometryBased,
        redeclare final model WallHeatTransferModel_WE_adsorber =
            WillBeRemoved.Gas.Wall.ConstantR (final constantR=1e12),
        redeclare final model TubeSideHeatTransferModel_adsorber =
            Components.HeatExchangers.TransportPhenomena.HeatTransfer.Liquid.SiederTate
            (final SiederTateConstant=0.033885),
        redeclare final model PressureDropModel_adsorber =
            Components.HeatExchangers.TransportPhenomena.PressureDrop.Liquid.ZeroPressureDrop,

        TInitial_adsorber=T_med_start,
        xInitial=0.1,
        TInitial_wallCell1_adsorber=T_med_start,
        TInitial_wallCellN_adsorber=T_med_start,
        TInitial_liquidCell1_adsorber=T_med_start,
        TInitial_liquidCellN_adsorber=T_med_start,
        final nCells_wall_cond=oneBedAdHT.nCells_liquid_cond,
        final nCells_liquid_cond=10,
        final volumeVLE_cond(displayUnit="l") = 0.003373677811,
        final areaVLE_cond=9.503317777e-3,
        redeclare final Geometry.PhDThesis_Lanzerath_cond condGeometry(final
            length=4.55*scale_cond),
        redeclare final model VLESideHeatTransferModel_cond =
            Components.HeatTransfers.HeatTransferPhenomena.ConstantAlphaA (
              final constantAlphaA=alphaA_cond),
        final balancingWallElement_cond=TransHeat.Internals.Types.BalancingWallElement.NS,

        redeclare final model HeatTransferModel_NS_cond =
            WillBeRemoved.Gas.Wall.LambdaCircular_GeometryBased,
        redeclare final model HeatTransferModel_WE_cond =
            WillBeRemoved.Gas.Wall.ConstantR (final constantR=1e12),
        redeclare final model TubeSideHeatTransferModel_cond =
            Components.HeatExchangers.TransportPhenomena.HeatTransfer.Liquid.Schmidt
            (final coilDiameter=0.05),
        redeclare final model PressureDropModel_cond =
            Components.HeatExchangers.TransportPhenomena.PressureDrop.Liquid.ZeroPressureDrop,

        TInitial_VLE_evap=T_med_start,
        TInitial_wallCell1_evap=T_med_start,
        TInitial_wallCellN_evap=T_med_start,
        TInitial_liquidCell1_evap=T_med_start,
        TInitial_liquidCellN_evap=T_med_start,
        TInitial_VLE_cond=T_low_start,
        TInitial_wallCell1_cond=T_low_start,
        TInitial_wallCellN_cond=T_low_start,
        TInitial_liquidCell1_cond=T_low_start,
        TInitial_liquidCellN_cond=T_low_start)
        "Model of the one-bed adsorption heat transformer"
        annotation (Placement(transformation(extent={{-20,-20},{20,20}})));

      //
      // Definition of boundaries
      //
    protected
      Modelica.Blocks.Sources.RealExpression indicator_valveEvap(y=openEvaporator)
        "Input for status of evaporator-adsorber valve" annotation (Placement(
            transformation(
            extent={{-10,-10},{10,10}},
            rotation=90,
            origin={-10,-50})));
      Modelica.Blocks.Sources.RealExpression indicator_valveCond(y=openCondenser)
        "Input for status of adsorber-condenser valve" annotation (Placement(
            transformation(
            extent={{-10,10},{10,-10}},
            rotation=90,
            origin={10,-50})));
      Modelica.Blocks.Sources.RealExpression indicator_T_ads(y=T_input_ads)
        "Input for inlet temperature of adsorber"
        annotation (Placement(transformation(extent={{-100,-6},{-80,-26}})));
      Modelica.Blocks.Sources.RealExpression indicator_m_flow_ads(y=if noEvent(
            openEvaporator >= 0.5) then -V_input_ads*d_ads_hot*V_flow_ads else
            -V_input_ads*d_ads_med*V_flow_ads)
        "Input for inlet mass flow rate of adsorber"
        annotation (Placement(transformation(extent={{-100,-14},{-80,6}})));

      WillBeRemoved.LiquidBoundary liquidBoundaryOutlet_evap(
        boundaryType=TransHeat.Internals.Types.Boundary.Pressure,
        use_h=false,
        T=T_med,
        liquidType=sim.liquidType1) "Fluid properties at outlet port of evaporator"
        annotation (Placement(transformation(extent={{44,-30},{36,-10}})));
      WillBeRemoved.LiquidBoundary liquidBoundaryInlet_evap(
        boundaryType=TransHeat.Internals.Types.Boundary.MassFlow,
        use_h=false,
        m_flow=-d_evap*V_flow_evp*scale_evap,
        T=T_med,
        liquidType=sim.liquidType1) "Fluid properties at inlet port of evaporator"
        annotation (Placement(transformation(extent={{-44,-30},{-36,-10}})));

      WillBeRemoved.LiquidBoundary liquidBoundaryInlet_cond(
        boundaryType=TransHeat.Internals.Types.Boundary.MassFlow,
        use_h=false,
        m_flow=-d_cond*V_flow_cond*scale_cond,
        T=T_low,
        liquidType=sim.liquidType3) "Fluid properties at inlet port of condenser"
        annotation (Placement(transformation(extent={{-44,30},{-36,10}})));
      WillBeRemoved.LiquidBoundary liquidBoundaryOutlet_cond(
        boundaryType=TransHeat.Internals.Types.Boundary.Pressure,
        use_h=false,
        T=T_low,
        liquidType=sim.liquidType3) "Fluid properties at outlet port of condenser"
        annotation (Placement(transformation(extent={{44,30},{36,10}})));

      WillBeRemoved.LiquidBoundary liquidBoundaryInlet_ads(
        boundaryType=TransHeat.Internals.Types.Boundary.MassFlow,
        use_h=false,
        use_mFlowInput=true,
        use_TInput=true,
        liquidType=sim.liquidType2) "Fluid properties at inlet port of adsorber"
        annotation (Placement(transformation(extent={{-64,-20},{-56,0}})));
      WillBeRemoved.LiquidBoundary liquidBoundaryOutlet_ads(
        boundaryType=TransHeat.Internals.Types.Boundary.Pressure,
        use_h=false,
        p=1000000,
        use_TInput=false,
        T=T_med,
        liquidType=sim.liquidType2) "Fluid properties at outlet port of adsorber"
        annotation (Placement(transformation(extent={{-64,20},{-56,0}})));

      //
      // Definition of variables
      //
    public
      Real aux = Q_flow_E * COP_min * T_amb * T_low * T_med * T_hot * l_tube_wFins
        "Auxillary variable to see COP_min and fin_pich in MoBA MUSCOD";

      Modelica.SIunits.Energy Q_E(start=0)
        "Integrated heat flow of evaporator";
      Modelica.SIunits.Energy Q_A(start=0)
        "Integrated heat flow of adsorber";
      Modelica.SIunits.Energy Q_C(start=0)
        "Integrated heat flow of condenser";

      Modelica.SIunits.Energy Q_A_input(start=0)
        "Provided energy to adsorber for desorption";
      Modelica.SIunits.Energy Q_A_use(start=0)
        "Useful energy provided by adsorber during adsorption";

      Real Q_A_SHP_sor(unit="J/kg", start=0)
        "Integrated useful heat flow of adsorber for SHP_sor";
      Real Q_A_SHP_sor_ads(unit="J/kg", start=0)
        "Integrated useful heat flow of adsorber for SHP_sor_ads";
      Real Q_A_SHP_sor_ads_evp_cond(unit="J/kg", start=0)
        "Integrated useful heat flow of adsorber for SHP_sor_ads_evp_cond";

      Modelica.SIunits.Energy E_E(start=0)
        "Integrated exergy flow of evaporator";
      Modelica.SIunits.Energy E_A(start=0)
        "Integrated exergy flow of adsorber";
      Modelica.SIunits.Energy E_C(start=0)
        "Integrated exergy flow of condenser";

      Modelica.SIunits.Energy E_A_input(start=0)
        "Provided exergy to adsorber for desorption";
      Modelica.SIunits.Energy E_A_use(start=0)
        "Useful exergy provided by adsorber during adsorption";

      Real COP(unit="J/J") = Q_A_use /
        (Q_A_input+Q_E+Modelica.Constants.small)
        "Coefficient of performance";

      Real SHP_sor(unit="W/kg") = Q_A_use /
        ((Modelica.Constants.small + time) * (m_sorbent))
        "Specific heating power";
      Real SHP_sor_ads(unit="W/kg") = Q_A_use/
        ((Modelica.Constants.small + time)*(m_sorbent +
        sum(oneBedAdHT.adsorberBed.heatExchanger.wallCell.mass)))
        "Specific heating power";
      Real SHP_sor_ads_evp_cond(unit="W/kg") = Q_A_use/
        ((Modelica.Constants.small + time)*(m_sorbent +
        sum(oneBedAdHT.adsorberBed.heatExchanger.wallCell.mass) +
        sum(oneBedAdHT.evaporator.tube.wallCell.mass) +
        sum(oneBedAdHT.condenser.tube.wallCell.mass)))
        "Specific heating power";

      Real SHP_sor_state(unit="W/kg") = Q_A_SHP_sor /
        (Modelica.Constants.small + time)
        "Specific cooling power";
      Real SHP_sor_ads_state(unit="W/kg") = Q_A_SHP_sor_ads/
        (Modelica.Constants.small + time)
        "Specific heating power";
      Real SHP_sor_ads_evp_cond_state(unit="W/kg") = Q_A_SHP_sor_ads_evp_cond/
        (Modelica.Constants.small + time)
        "Specific heating power";

      Real COP_ex(unit="J/J") = E_A_use /
        (E_A_input+E_E+Modelica.Constants.small)
        "Exergy coefficient of performance";

      //
      // Definition of outputs
      //
      output Modelica.SIunits.HeatFlowRate Q_flow_E=
        oneBedAdHT.evaporator.tube.portA.m_flow*(
        oneBedAdHT.evaporator.tube.liquidA.h -
        oneBedAdHT.evaporator.tube.liquidB.h)
        "Evaporator heat flow rate: Positive value = From liquid into wall"
        annotation (Dialog(
          tab="General",
          group="Outputs",
          enable=false));

      output Modelica.SIunits.HeatFlowRate Q_flow_A=
        oneBedAdHT.adsorberBed.heatExchanger.portA.m_flow*(
        oneBedAdHT.adsorberBed.heatExchanger.liquidA.h -
        oneBedAdHT.adsorberBed.heatExchanger.liquidB.h)
        "Heat flow rate of adsorber: Positive value = From liquid into wall"
        annotation (Dialog(
          tab="General",
          group="Outputs",
          enable=false));

      output Modelica.SIunits.HeatFlowRate Q_flow_C=
        oneBedAdHT.condenser.tube.portA.m_flow*(
        oneBedAdHT.condenser.tube.liquidB.h -
        oneBedAdHT.condenser.tube.liquidA.h)
        "Condenser heat flow rate: Positive value = From wall into liquid"
        annotation (Dialog(
          tab="General",
          group="Outputs",
          enable=false));

      output Modelica.SIunits.HeatFlowRate Q_flow_A_input=
        if noEvent((oneBedAdHT.adsorberBed.heatExchanger.liquidB.h
         < oneBedAdHT.adsorberBed.heatExchanger.liquidA.h) and
         (openCondenser >= 0.5))
         then Q_flow_A else 0
        "Heat flow rate of adsorber: Positive value = From liquid into wall"
        annotation (Dialog(
          tab="General",
          group="Outputs",
          enable=false));

      output Modelica.SIunits.HeatFlowRate Q_flow_A_use=
        if noEvent((oneBedAdHT.adsorberBed.heatExchanger.liquidB.h
         > oneBedAdHT.adsorberBed.heatExchanger.liquidA.h) and
         (openEvaporator >= 0.5))
         then -Q_flow_A else 0
        "Heat flow rate of adsorber: Positive value = From wall into liquid"
        annotation (Dialog(
          tab="General",
          group="Outputs",
          enable=false));

      output Modelica.SIunits.HeatFlowRate E_flow_E=
        oneBedAdHT.evaporator.tube.portA.m_flow*(
        oneBedAdHT.evaporator.tube.liquidA.h -
        oneBedAdHT.evaporator.tube.liquidB.h - T_amb*(
        oneBedAdHT.evaporator.tube.liquidA.s -
        oneBedAdHT.evaporator.tube.liquidB.s))
        "Evaporator exergy flow rate: Positive value = From liquid into wall"
        annotation (Dialog(
          tab="General",
          group="Outputs",
          enable=false));

      output Modelica.SIunits.HeatFlowRate E_flow_A=
        oneBedAdHT.adsorberBed.heatExchanger.portA.m_flow*(
        oneBedAdHT.adsorberBed.heatExchanger.liquidA.h -
        oneBedAdHT.adsorberBed.heatExchanger.liquidB.h - T_amb*(
        oneBedAdHT.adsorberBed.heatExchanger.liquidA.s -
        oneBedAdHT.adsorberBed.heatExchanger.liquidB.s))
        "Exergy flow rate of adsorber: Positive value = From liquid into wall"
        annotation (Dialog(
          tab="General",
          group="Outputs",
          enable=false));

      output Modelica.SIunits.HeatFlowRate E_flow_C=
        oneBedAdHT.condenser.tube.portA.m_flow*(
        oneBedAdHT.condenser.tube.liquidB.h -
        oneBedAdHT.condenser.tube.liquidA.h - T_amb*(
        oneBedAdHT.condenser.tube.liquidA.s -
        oneBedAdHT.condenser.tube.liquidB.s))
        "Condenser exergy flow rate: Positive value = From wall into liquid"
        annotation (Dialog(
          tab="General",
          group="Outputs",
          enable=false));

      output Modelica.SIunits.HeatFlowRate E_flow_A_input=
        if noEvent((oneBedAdHT.adsorberBed.heatExchanger.liquidB.h
         < oneBedAdHT.adsorberBed.heatExchanger.liquidA.h) and
         (openCondenser >= 0.5))
         then E_flow_A else 0
        "Exergy flow rate of adsorber: Positive value = From liquid into wall"
        annotation (Dialog(
          tab="General",
          group="Outputs",
          enable=false));

      output Modelica.SIunits.HeatFlowRate E_flow_A_use=
        if noEvent((oneBedAdHT.adsorberBed.heatExchanger.liquidB.h
         > oneBedAdHT.adsorberBed.heatExchanger.liquidA.h) and
         (openEvaporator >= 0.5))
         then -E_flow_A else 0
        "Exergy flow rate of adsorber: Positive value = From wall into liquid"
        annotation (Dialog(
          tab="General",
          group="Outputs",
          enable=false));

    equation
      //
      // Calculation of energies
      //
      der(Q_E) = Q_flow_E;
      der(Q_A) = Q_flow_A;
      der(Q_C) = Q_flow_C;

      der(Q_A_input) = Q_flow_A_input;
      der(Q_A_use) = Q_flow_A_use;

      der(E_E) = E_flow_E;
      der(E_A) = E_flow_A;
      der(E_C) = E_flow_C;

      der(E_A_input) = E_flow_A_input;
      der(E_A_use) = E_flow_A_use;

      der(Q_A_SHP_sor) = Q_flow_A_use/m_sorbent;
      der(Q_A_SHP_sor_ads) =Q_flow_A_use/(m_sorbent +
        sum(oneBedAdHT.adsorberBed.heatExchanger.wallCell.mass));
      der(Q_A_SHP_sor_ads_evp_cond) =Q_flow_A_use/(m_sorbent +
        sum(oneBedAdHT.adsorberBed.heatExchanger.wallCell.mass) +
        sum(oneBedAdHT.evaporator.tube.wallCell.mass) +
        sum(oneBedAdHT.condenser.tube.wallCell.mass));

      //
      // Connections
      //
      connect(liquidBoundaryInlet_evap.port, oneBedAdHT.portA_evap) annotation (
          Line(
          points={{-40,-20},{-30,-20},{-30,-14},{-17.6,-14}},
          color={0,170,238},
          thickness=0.5));
      connect(oneBedAdHT.portB_evap, liquidBoundaryOutlet_evap.port) annotation (
          Line(
          points={{17.6,-14},{30,-14},{30,-20},{40,-20}},
          color={0,170,238},
          thickness=0.5));
      connect(liquidBoundaryInlet_cond.port, oneBedAdHT.portA_cond) annotation (
          Line(
          points={{-40,20},{-30,20},{-30,14},{-17.6,14}},
          color={0,170,238},
          thickness=0.5));
      connect(oneBedAdHT.portB_cond, liquidBoundaryOutlet_cond.port) annotation (
          Line(
          points={{17.6,14},{30,14},{30,20},{40,20}},
          color={0,170,238},
          thickness=0.5));
      connect(liquidBoundaryInlet_ads.port, oneBedAdHT.portA_bed1) annotation (Line(
          points={{-60,-10},{-40,-10},{-40,-2},{-18,-2}},
          color={0,170,238},
          thickness=0.5));
      connect(oneBedAdHT.portB_bed1, liquidBoundaryOutlet_ads.port) annotation (
          Line(
          points={{-18,2},{-40,2},{-40,10},{-60,10}},
          color={0,170,238},
          thickness=0.5));

      connect(indicator_T_ads.y, liquidBoundaryInlet_ads.T_input) annotation (Line(
            points={{-79,-16},{-72,-16},{-72,-10},{-60.48,-10}},
                                                              color={0,0,127}));
      connect(indicator_m_flow_ads.y, liquidBoundaryInlet_ads.m_flow_input)
        annotation (Line(points={{-79,-4},{-72,-4},{-72,-7},{-60.48,-7}},
                                                                       color={0,0,127}));
      connect(indicator_valveEvap.y, oneBedAdHT.adsorber_evap) annotation (Line(
            points={{-10,-39},{-10,-34},{-4,-34},{-4,-22}}, color={0,0,127}));
      connect(indicator_valveCond.y, oneBedAdHT.adsorber_cond) annotation (Line(
            points={{10,-39},{10,-34},{4,-34},{4,-22}}, color={0,0,127}));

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
Transforner"),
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
    end OneBedAdHT_4Phases_SG_Water_MUSCOD;

    model TwoBedAdHT_6Phases_SG_Water_MUSCOD
      "Two-bed adsorption heat transformer with 6 phases using working pair silica gel / water for MUSCOD"

      //
      // Definition of inputs
      //
      input Real openEvaporator_ads1(start=1)
        "Status of valve between evaporator and adsorber 1"
        annotation(Dialog(tab="General",group="Inputs"));
      input Real openCondenser_ads1(start=0)
        "Status of valve between adsorber 1 and condenser"
        annotation(Dialog(tab="General",group="Inputs"));
      input Modelica.SIunits.Temperature T_input_ads1(start=388.15)
        "Input temperature of adsorber 1"
        annotation(Dialog(tab="General",group="Inputs"));
      input Real V_input_ads1(start=0)
        "Status of input volume flow rate of adsorber 1"
        annotation(Dialog(tab="General",group="Inputs"));

      input Real openEvaporator_ads2(start=0)
        "Status of valve between evaporator and adsorber 2"
        annotation(Dialog(tab="General",group="Inputs"));
      input Real openCondenser_ads2(start=1)
        "Status of valve between adsorber 2 and condenser"
        annotation(Dialog(tab="General",group="Inputs"));
      input Modelica.SIunits.Temperature T_input_ads2(start=358.15)
        "Input temperature of adsorber 2"
        annotation(Dialog(tab="General",group="Inputs"));
      input Real V_input_ads2(start=0)
        "Status of input volume flow rate of adsorber 2"
        annotation(Dialog(tab="General",group="Inputs"));

      //
      // Definition of parameters
      //
      parameter Boolean use_LanzerathAdsorber = true
        "= true, if adsorber is used from Lanzerath; otherwise, use finned-tube adsorber heat exchanger";

      parameter Real COP_min(unit="J/J") = 0.1
        "Minimum coefficient of performance";

      parameter Modelica.SIunits.Temperature T_amb=T_low
        "Start value for ambient temperature required for exergy calculations";
      parameter Modelica.SIunits.Temperature T_low=298.15
        "Start value for low-temperature level";
      parameter Modelica.SIunits.Temperature T_med=363.15
        "Start value for medium-temperature level";
      parameter Modelica.SIunits.Temperature T_hot=388.15
        "Start value for hot-temperature level";

      parameter Modelica.SIunits.VolumeFlowRate V_flow_evp = 11.5/60/1000
        "Volume flow rate of evaporator";
      parameter Modelica.SIunits.VolumeFlowRate V_flow_ads = 10/60/1000
        "Volume flow rate of adsorbers";
      parameter Modelica.SIunits.VolumeFlowRate V_flow_cond = 6.7/60/1000
        "Volume flow rate of condenser";

      parameter Real scale_cond = 1
        "Factor to scale condenser";
      parameter Real scale_evap = 1
        "Factor to scale evaporator";

      parameter Modelica.SIunits.Length l_tube_wFins = 0.475
        "Length of heat exchang containing outer fins";
      parameter Real n_fin_outer=400
        "Number of fins";
      parameter Modelica.SIunits.Length t_fin_outer=0.12/1000
        "Thickness of fins: Production possible down to 0.12 mm";
      parameter Modelica.SIunits.Length h_fin_outer=5/1000
        "Length of fins: Pitch between two core tubes is d_outer * h_fin_outer";

      final parameter Geometry.PhDThesis_Lanzerath_ads adsorberGeometryLanzerath
        "Adsorber geometry";

      final parameter Modelica.SIunits.Mass m_sorbent=
        if use_LanzerathAdsorber then 2.236 else geometry_finnedTubeAdsorberHeatExchanger.m_sor
        "Mass of dry sorbent per adsorber";
      replaceable model WorkingPair =
          WillBeRemoved.Media_RS.H2O_Silicagel123_Schawe
          constrainedby WillBeRemoved.Media_RS.partialWorkingPair
        annotation(choicesAllMatching = true);

      parameter Modelica.SIunits.Density rho_bulk = 761
        "Bulk density of sorbent";
      parameter Modelica.SIunits.Diameter d_sorbent=0.9/1000
        "Diameter of sorbent";
      parameter Modelica.SIunits.CoefficientOfHeatTransfer alpha=153
        "Constant coefficient of heat transfer between heat exchanger wall and sorbent";

      parameter Modelica.SIunits.ThermalConductance alphaA_evp=176
        "Constant value for alphaA at VLE-side in evaporator";
      final parameter Modelica.SIunits.ThermalConductance alphaA_adsorber=
        if use_LanzerathAdsorber then 331 else geometry_finnedTubeAdsorberHeatExchanger.alphaA
        "Constant value for alphaA at sorbent-side in adsorbers";
      parameter Modelica.SIunits.ThermalConductance alphaA_cond=3174
        "Constant value for alphaA at VLE-side in condenser";

      parameter Real D_des=1.8e-10
        "Diffusion coefficient during desorption";
      parameter Real D_ads=1.8e-10
        "Diffusion coefficient during adsorption";

      parameter Modelica.SIunits.Temperature T_low_start=T_low
        "Start value for low-temperature level";
      parameter Modelica.SIunits.Temperature T_med_start=T_med
        "Start value for low-temperature level";

      final parameter Modelica.SIunits.Density d_evap=
        TILMedia.LiquidFunctions.density_Txi(sim.liquidType1, T_med)
        "Fixed value for desnity of evaporator's heat transfer fluid at medium temperature";
      final parameter Modelica.SIunits.Density d_ads_med=
        TILMedia.LiquidFunctions.density_Txi(sim.liquidType2, T_med)
        "Fixed value for desnity of adsorber's heat transfer fluid at medium temperature";
      final parameter Modelica.SIunits.Density d_ads_hot=
        TILMedia.LiquidFunctions.density_Txi(sim.liquidType2, T_hot)
        "Fixed value for desnity of adsorber's heat transfer fluid at medium temperature";
      final parameter Modelica.SIunits.Density d_cond=
        TILMedia.LiquidFunctions.density_Txi(sim.liquidType3, T_low)
        "Fixed value for desnity of condenser's heat transfer fluid at low temperature";

      //
      // Definition of system information manager
      //
      inner TIL.SystemInformationManager sim(
        redeclare TILMedia.LiquidTypes.TILMedia_Water liquidType1,
        redeclare TILMedia.VLEFluidTypes.TILMedia_Water vleFluidType1,
        redeclare TILMedia.LiquidTypes.TILMedia_Water liquidType2,
        redeclare TILMedia.LiquidTypes.TILMedia_Water liquidType3)
        "System Information Manager"
        annotation (Placement(transformation(extent={{80,80},{100,100}})));

      //
      // Definition of model
      //
      Geometry.CalcGeometry_FinnedTubedHeatExchanger
        geometry_finnedTubeAdsorberHeatExchanger(
        final n_tube=10,
        final d_inner=0.010,
        final t_wall=0.001,
        final l_tube=0.5,
        final l_tube_wFins=l_tube_wFins,
        final n_fin_outer=n_fin_outer,
        final t_fin_outer=t_fin_outer,
        final h_fin_outer=h_fin_outer,
        final rho_hx=2700,
        final c_hx=920,
        final lambda_hx=215,
        final rho_hx_fluid=1000,
        final c_hx_fluid=4200,
        final rho_bulk=rho_bulk,
        final d_sorbent=d_sorbent,
        final alpha=alpha)
        "Parameter model that calculates all parameters of a finned-tube adsorber heat exchanger"
        annotation (Placement(transformation(extent={{-100,60},{-60,100}})));

      Applications.AdsorptionHeatTransformer.TwoBedAdsorptionHeatTransformer twoBedAdHT(
        final vleType=sim.vleFluidType1,
        liquidType_adsorber=sim.liquidType2,
        redeclare final model WallMaterial_adsorber =
            TILMedia.SolidTypes.TILMedia_Aluminum,
        final liquidType_evap=sim.liquidType1,
        redeclare final model WallMaterial_evap =
            TILMedia.SolidTypes.TILMedia_Copper,
        final liquidType_cond=sim.liquidType3,
        redeclare final model WallMaterial_cond =
            TILMedia.SolidTypes.TILMedia_Copper,
        final nCells_wall_evap=twoBedAdHT.nCells_liquid_evap,
        final nCells_liquid_evap=10,
        final volumeVLE_evap(displayUnit="l") = 0.003,
        final areaVLE_evap=0.051,
        redeclare final Geometry.PhDThesis_Lanzerath_evp evpGeometry(final
            length=2.31*scale_evap),
        redeclare final model VLESideHeatTransferModel_evap =
            Components.HeatTransfers.HeatTransferPhenomena.ConstantAlphaA (
              final constantAlphaA=alphaA_evp),
        final balancingWallElement_evap=TransHeat.Internals.Types.BalancingWallElement.NS,

        redeclare final model HeatTransferModel_NS_evap =
            WillBeRemoved.Gas.Wall.LambdaCircular_GeometryBased,
        redeclare final model HeatTransferModel_WE_evap =
            WillBeRemoved.Gas.Wall.ConstantR (final constantR=1e12),
        redeclare final model TubeSideHeatTransferModel_evap =
            Components.HeatExchangers.TransportPhenomena.HeatTransfer.Liquid.SiederTate
            (final SiederTateConstant=0.05),
        redeclare final model PressureDropModel_evap =
            Components.HeatExchangers.TransportPhenomena.PressureDrop.Liquid.ZeroPressureDrop,

        final nCells_sorbent_adsorber=1,
        final nCells_wall_adsorber=20,
        final nCells_liquid_adsorber=20,
        final adsorberGeometry(
          final d_inner_hx=if use_LanzerathAdsorber then
              adsorberGeometryLanzerath.d_inner_hx else
              geometry_finnedTubeAdsorberHeatExchanger.d_inner,
          final d_outer_hx=if use_LanzerathAdsorber then
              adsorberGeometryLanzerath.d_outer_hx else
              geometry_finnedTubeAdsorberHeatExchanger.d_outer,
          final length_hx=if use_LanzerathAdsorber then
              adsorberGeometryLanzerath.length_hx else
              geometry_finnedTubeAdsorberHeatExchanger.l_hx,
          final length_heatTransfer_hx=if use_LanzerathAdsorber then
              adsorberGeometryLanzerath.length_heatTransfer_hx else
              geometry_finnedTubeAdsorberHeatExchanger.n_tube*
              geometry_finnedTubeAdsorberHeatExchanger.l_tube_wFins,
          final nParallelTubes_hx=1,
          final wallVolume_hx=if use_LanzerathAdsorber then
              adsorberGeometryLanzerath.wallVolume_hx else
              geometry_finnedTubeAdsorberHeatExchanger.m_hx/
              geometry_finnedTubeAdsorberHeatExchanger.rho_hx),
        final m_sorbent=m_sorbent,
        final c_sorbent=1000,
        redeclare final model WorkingPair = WorkingPair (final
              use_CharCurveLimiter=true, final A_min=0),
        redeclare final model MassTransfer_portA_adsorber =
            Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_Glueckauf
            (
            final m_sorbent=m_sorbent/twoBedAdHT.nCells_sorbent_adsorber,
            final r_sorbent=if use_LanzerathAdsorber then 0.00045 else
                d_sorbent/2,
            final D=D_des),
        redeclare final model MassTransfer_portB_adsorber =
            Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_Glueckauf
            (
            final m_sorbent=m_sorbent/twoBedAdHT.nCells_sorbent_adsorber,
            final r_sorbent=if use_LanzerathAdsorber then 0.00045 else
                d_sorbent/2,
            final D=D_ads),
        final balancingWallElement_adsorber=TransHeat.Internals.Types.BalancingWallElement.NS,

        redeclare final model WorkingPairHeatTransfer_adsorber =
            Components.HeatTransfers.HeatTransferPhenomena.ConstantAlphaA (
              final constantAlphaA=alphaA_adsorber),
        redeclare final model WallHeatTransferModel_NS_adsorber =
            WillBeRemoved.Gas.Wall.LambdaCircular_GeometryBased,
        redeclare final model WallHeatTransferModel_WE_adsorber =
            WillBeRemoved.Gas.Wall.ConstantR (final constantR=1e12),
        redeclare final model TubeSideHeatTransferModel_adsorber =
            Components.HeatExchangers.TransportPhenomena.HeatTransfer.Liquid.SiederTate
            (final SiederTateConstant=0.033885),
        redeclare final model PressureDropModel_adsorber =
            Components.HeatExchangers.TransportPhenomena.PressureDrop.Liquid.ZeroPressureDrop,

        TInitial_adsorber=T_med_start,
        xInitial=0.1,
        TInitial_wallCell1_adsorber=T_med_start,
        TInitial_wallCellN_adsorber=T_med_start,
        TInitial_liquidCell1_adsorber=T_med_start,
        TInitial_liquidCellN_adsorber=T_med_start,
        final nCells_wall_cond=twoBedAdHT.nCells_liquid_cond,
        final nCells_liquid_cond=10,
        final volumeVLE_cond(displayUnit="l") = 0.003373677811,
        final areaVLE_cond=9.503317777e-3,
        redeclare final Geometry.PhDThesis_Lanzerath_cond condGeometry(final
            length=4.55*scale_cond),
        redeclare final model VLESideHeatTransferModel_cond =
            Components.HeatTransfers.HeatTransferPhenomena.ConstantAlphaA (
              final constantAlphaA=alphaA_cond),
        final balancingWallElement_cond=TransHeat.Internals.Types.BalancingWallElement.NS,

        redeclare final model HeatTransferModel_NS_cond =
            WillBeRemoved.Gas.Wall.LambdaCircular_GeometryBased,
        redeclare final model HeatTransferModel_WE_cond =
            WillBeRemoved.Gas.Wall.ConstantR (final constantR=1e12),
        redeclare final model TubeSideHeatTransferModel_cond =
            Components.HeatExchangers.TransportPhenomena.HeatTransfer.Liquid.Schmidt
            (final coilDiameter=0.05),
        redeclare final model PressureDropModel_cond =
            Components.HeatExchangers.TransportPhenomena.PressureDrop.Liquid.ZeroPressureDrop,

        TInitial_VLE_evap=T_med_start,
        TInitial_wallCell1_evap=T_med_start,
        TInitial_wallCellN_evap=T_med_start,
        TInitial_liquidCell1_evap=T_med_start,
        TInitial_liquidCellN_evap=T_med_start,
        TInitial_VLE_cond=T_low_start,
        TInitial_wallCell1_cond=T_low_start,
        TInitial_wallCellN_cond=T_low_start,
        TInitial_liquidCell1_cond=T_low_start,
        TInitial_liquidCellN_cond=T_low_start)
        "Model of the two-bed adsorption heat transformer"
        annotation (Placement(transformation(extent={{-20,-20},{20,20}})));

      //
      // Definition of boundaries
      //
    protected
      Modelica.Blocks.Sources.RealExpression indicator_valveEvap_ads1(y=
            openEvaporator_ads1) "Input for status of evaporator-adsorber1 valve"
        annotation (Placement(transformation(
            extent={{-10,-10},{10,10}},
            rotation=90,
            origin={-24,-50})));
      Modelica.Blocks.Sources.RealExpression indicator_valveCond_ads1(y=
            openCondenser_ads1) "Input for status of adsorber1-condenser valve"
        annotation (Placement(transformation(
            extent={{-10,10},{10,-10}},
            rotation=90,
            origin={-16,-50})));
      Modelica.Blocks.Sources.RealExpression indicator_T_ads1(y=T_input_ads1)
        "Input for inlet temperature of adsorber 1"
        annotation (Placement(transformation(extent={{-100,-6},{-80,-26}})));
      Modelica.Blocks.Sources.RealExpression indicator_m_flow_ads1(y=if noEvent(
            openEvaporator_ads1 >= 0.5) then -V_input_ads1*d_ads_hot*V_flow_ads else -
            V_input_ads1*d_ads_med*V_flow_ads) "Input for inlet mass flow rate of adsorber 1"
        annotation (Placement(transformation(extent={{-100,-14},{-80,6}})));

      Modelica.Blocks.Sources.RealExpression indicator_valveEvap_ads2(y=
            openEvaporator_ads2) "Input for status of evaporator-adsorber2 valve"
        annotation (Placement(transformation(
            extent={{-10,10},{10,-10}},
            rotation=90,
            origin={24,-50})));
      Modelica.Blocks.Sources.RealExpression indicator_valveCond_ads2(y=
            openCondenser_ads2) "Input for status of adsorber2-condenser valve"
        annotation (Placement(transformation(
            extent={{-10,-10},{10,10}},
            rotation=90,
            origin={16,-50})));
      Modelica.Blocks.Sources.RealExpression indicator_T_ads2(y=T_input_ads2)
        "Input for inlet temperature of adsorber 2"
        annotation (Placement(transformation(extent={{100,-6},{80,-26}})));
      Modelica.Blocks.Sources.RealExpression indicator_m_flow_ads2(y=if noEvent(
            openEvaporator_ads2 >= 0.5) then -V_input_ads2*d_ads_hot*V_flow_ads else -
            V_input_ads2*d_ads_med*V_flow_ads) "Input for inlet mass flow rate of adsorber 2"
        annotation (Placement(transformation(extent={{100,-14},{80,6}})));

      WillBeRemoved.LiquidBoundary liquidBoundaryOutlet_evap(
        boundaryType=TransHeat.Internals.Types.Boundary.Pressure,
        use_h=false,
        T=T_med,
        liquidType=sim.liquidType1) "Fluid properties at outlet port of evaporator"
        annotation (Placement(transformation(extent={{44,-30},{36,-10}})));
      WillBeRemoved.LiquidBoundary liquidBoundaryInlet_evap(
        boundaryType=TransHeat.Internals.Types.Boundary.MassFlow,
        use_h=false,
        m_flow=-d_evap*V_flow_evp*scale_evap,
        T=T_med,
        liquidType=sim.liquidType1) "Fluid properties at inlet port of evaporator"
        annotation (Placement(transformation(extent={{-44,-30},{-36,-10}})));

      WillBeRemoved.LiquidBoundary liquidBoundaryInlet_cond(
        boundaryType=TransHeat.Internals.Types.Boundary.MassFlow,
        use_h=false,
        m_flow=-d_cond*V_flow_cond*scale_cond,
        T=T_low,
        liquidType=sim.liquidType3) "Fluid properties at inlet port of condenser"
        annotation (Placement(transformation(extent={{-44,30},{-36,10}})));
      WillBeRemoved.LiquidBoundary liquidBoundaryOutlet_cond(
        boundaryType=TransHeat.Internals.Types.Boundary.Pressure,
        use_h=false,
        T=T_low,
        liquidType=sim.liquidType3) "Fluid properties at outlet port of condenser"
        annotation (Placement(transformation(extent={{44,30},{36,10}})));

      WillBeRemoved.LiquidBoundary liquidBoundaryInlet_ads1(
        boundaryType=TransHeat.Internals.Types.Boundary.MassFlow,
        use_h=false,
        use_mFlowInput=true,
        use_TInput=true,
        liquidType=sim.liquidType2) "Fluid properties at inlet port of adsorber 1"
        annotation (Placement(transformation(extent={{-64,-20},{-56,0}})));
      WillBeRemoved.LiquidBoundary liquidBoundaryOutlet_ads1(
        boundaryType=TransHeat.Internals.Types.Boundary.Pressure,
        use_h=false,
        p=1000000,
        use_TInput=false,
        T=T_med,
        liquidType=sim.liquidType2) "Fluid properties at outlet port of adsorber 1"
        annotation (Placement(transformation(extent={{-64,20},{-56,0}})));

      WillBeRemoved.LiquidBoundary liquidBoundaryInlet_ads2(
        boundaryType=TransHeat.Internals.Types.Boundary.MassFlow,
        use_h=false,
        use_mFlowInput=true,
        use_TInput=true,
        liquidType=sim.liquidType2) "Fluid properties at inlet port of adsorber 2"
        annotation (Placement(transformation(extent={{64,-20},{56,0}})));
      WillBeRemoved.LiquidBoundary liquidBoundaryOutlet_ads2(
        boundaryType=TransHeat.Internals.Types.Boundary.Pressure,
        use_h=false,
        p=1000000,
        use_TInput=false,
        T=T_med,
        liquidType=sim.liquidType2) "Fluid properties at outlet port of adsorber 2"
        annotation (Placement(transformation(extent={{64,20},{56,0}})));

      //
      // Definition of variables
      //
    public
      Real aux = Q_flow_E * COP_min * T_amb * T_low * T_med * T_hot * l_tube_wFins
        "Auxillary variable to see COP_min and fin_pich in MoBA MUSCOD";

      Modelica.SIunits.Energy Q_E(start=0)
        "Integrated heat flow of evaporator";
      Modelica.SIunits.Energy Q_A1(start=0)
        "Integrated heat flow of adsorber 1";
      Modelica.SIunits.Energy Q_A2(start=0)
        "Integrated heat flow of adsorber 2";
      Modelica.SIunits.Energy Q_C(start=0)
        "Integrated heat flow of condenser";

      Modelica.SIunits.Energy Q_A1_input(start=0)
        "Provided energy to adsorber 1 for desorption";
      Modelica.SIunits.Energy Q_A2_input(start=0)
        "Provided energy to adsorber 2 for desorption";
      Modelica.SIunits.Energy Q_A1_use(start=0)
        "Useful energy provided by adsorber 1 during adsorption";
      Modelica.SIunits.Energy Q_A2_use(start=0)
        "Useful energy provided by adsorber 2 during adsorption";

      Real Q_A_SHP_sor(unit="J/kg", start=0)
        "Integrated useful heat flow of adsorber for SHP_sor";
      Real Q_A_SHP_sor_ads(unit="J/kg", start=0)
        "Integrated useful heat flow of adsorber for SHP_sor_ads";
      Real Q_A_SHP_sor_ads_evp_cond(unit="J/kg", start=0)
        "Integrated useful heat flow of adsorber for SHP_sor_ads_evp_cond";

      Modelica.SIunits.Energy E_E(start=0)
        "Integrated exergy flow of evaporator";
      Modelica.SIunits.Energy E_A1(start=0)
        "Integrated exergy flow of adsorber 1";
      Modelica.SIunits.Energy E_A2(start=0)
        "Integrated exergy flow of adsorber 2";
      Modelica.SIunits.Energy E_C(start=0)
        "Integrated exergy flow of condenser";

      Modelica.SIunits.Energy E_A1_input(start=0)
        "Provided exergy to adsorber 1 for desorption";
      Modelica.SIunits.Energy E_A2_input(start=0)
        "Provided exergy to adsorber 2 for desorption";
      Modelica.SIunits.Energy E_A1_use(start=0)
        "Useful exergy provided by adsorber 1 during adsorption";
      Modelica.SIunits.Energy E_A2_use(start=0)
        "Useful exergy provided by adsorber 2 during adsorption";

      Real COP(unit="J/J") = (Q_A1_use + Q_A2_use) /
        (Q_A1_input+Q_A2_input+Q_E+Modelica.Constants.small)
        "Coefficient of performance";

      Real SHP_sor(unit="W/kg") = (Q_A1_use + Q_A2_use) /
        ((Modelica.Constants.small + time) * (2*m_sorbent))
        "Specific heating power";
      Real SHP_sor_ads(unit="W/kg") = (Q_A1_use + Q_A2_use)/
        ((Modelica.Constants.small + time)*(2*m_sorbent +
        sum(twoBedAdHT.adsorberBed1.heatExchanger.wallCell.mass) +
        sum(twoBedAdHT.adsorberBed2.heatExchanger.wallCell.mass)))
        "Specific heating power";
      Real SHP_sor_ads_evp_cond(unit="W/kg") = (Q_A1_use + Q_A2_use)/
        ((Modelica.Constants.small + time)*(2*m_sorbent +
        sum(twoBedAdHT.adsorberBed1.heatExchanger.wallCell.mass) +
        sum(twoBedAdHT.adsorberBed2.heatExchanger.wallCell.mass) +
        sum(twoBedAdHT.evaporator.tube.wallCell.mass) +
        sum(twoBedAdHT.condenser.tube.wallCell.mass)))
        "Specific heating power";

      Real SHP_sor_state(unit="W/kg") = Q_A_SHP_sor /
        (Modelica.Constants.small + time)
        "Specific cooling power";
      Real SHP_sor_ads_state(unit="W/kg") = Q_A_SHP_sor_ads/
        (Modelica.Constants.small + time)
        "Specific heating power";
      Real SHP_sor_ads_evp_cond_state(unit="W/kg") = Q_A_SHP_sor_ads_evp_cond/
        (Modelica.Constants.small + time)
        "Specific heating power";

      Real COP_ex(unit="J/J") = (E_A1_use+E_A1_use) /
        (E_A1_input+E_A2_input+E_E+Modelica.Constants.small)
        "Exergy coefficient of performance";

      //
      // Definition of outputs
      //
      output Modelica.SIunits.HeatFlowRate Q_flow_E=
        twoBedAdHT.evaporator.tube.portA.m_flow*(
        twoBedAdHT.evaporator.tube.liquidA.h-twoBedAdHT.evaporator.tube.liquidB.h)
        "Evaporator heat flow rate: Positive value = From liquid into wall"
        annotation (Dialog(
          tab="General",
          group="Outputs",
          enable=false));

      output Modelica.SIunits.HeatFlowRate Q_flow_A1=
        twoBedAdHT.adsorberBed1.heatExchanger.portA.m_flow*(
        twoBedAdHT.adsorberBed1.heatExchanger.liquidA.h-
        twoBedAdHT.adsorberBed1.heatExchanger.liquidB.h)
        "Heat flow rate of adsorber 1: Positive value = From liquid into wall"
        annotation (Dialog(
          tab="General",
          group="Outputs",
          enable=false));

      output Modelica.SIunits.HeatFlowRate Q_flow_A2=
        twoBedAdHT.adsorberBed2.heatExchanger.portA.m_flow*(
        twoBedAdHT.adsorberBed2.heatExchanger.liquidA.h-
        twoBedAdHT.adsorberBed2.heatExchanger.liquidB.h)
        "Heat flow rate of adsorber 2: Positive value = From liquid into wall"
        annotation (Dialog(
          tab="General",
          group="Outputs",
          enable=false));

      output Modelica.SIunits.HeatFlowRate Q_flow_C=
        twoBedAdHT.condenser.tube.portA.m_flow*(
        twoBedAdHT.condenser.tube.liquidB.h-twoBedAdHT.condenser.tube.liquidA.h)
        "Condenser heat flow rate: Positive value = From wall into liquid"
        annotation (Dialog(
          tab="General",
          group="Outputs",
          enable=false));

      output Modelica.SIunits.HeatFlowRate Q_flow_A1_input=
        if noEvent((twoBedAdHT.adsorberBed1.heatExchanger.liquidB.h
         <twoBedAdHT.adsorberBed1.heatExchanger.liquidA.h)  and
         (openCondenser_ads1 >= 0.5))
         then Q_flow_A1 else 0
        "Heat flow rate of adsorber 1: Positive value = From liquid into wall"
        annotation (Dialog(
          tab="General",
          group="Outputs",
          enable=false));

      output Modelica.SIunits.HeatFlowRate Q_flow_A2_input=
        if noEvent((twoBedAdHT.adsorberBed2.heatExchanger.liquidB.h
         <twoBedAdHT.adsorberBed2.heatExchanger.liquidA.h)  and
         (openCondenser_ads2 >= 0.5))
         then Q_flow_A2 else 0
        "Heat flow rate of adsorber 2: Positive value = From liquid into wall"
        annotation (Dialog(
          tab="General",
          group="Outputs",
          enable=false));

      output Modelica.SIunits.HeatFlowRate Q_flow_A1_use=
        if noEvent((twoBedAdHT.adsorberBed1.heatExchanger.liquidB.h
         >twoBedAdHT.adsorberBed1.heatExchanger.liquidA.h)  and
         (openEvaporator_ads1 >= 0.5))
         then -Q_flow_A1 else 0
        "Heat flow rate of adsorber 1: Positive value = From wall into liquid"
        annotation (Dialog(
          tab="General",
          group="Outputs",
          enable=false));

      output Modelica.SIunits.HeatFlowRate Q_flow_A2_use=
        if noEvent((twoBedAdHT.adsorberBed2.heatExchanger.liquidB.h
         >twoBedAdHT.adsorberBed2.heatExchanger.liquidA.h)  and
         (openEvaporator_ads2 >= 0.5))
         then -Q_flow_A2 else 0
        "Heat flow rate of adsorber 2: Positive value = From wall into liquid"
        annotation (Dialog(
          tab="General",
          group="Outputs",
          enable=false));

      output Modelica.SIunits.HeatFlowRate E_flow_E=
        twoBedAdHT.evaporator.tube.portA.m_flow*(
        twoBedAdHT.evaporator.tube.liquidA.h -
        twoBedAdHT.evaporator.tube.liquidB.h - T_amb*(
        twoBedAdHT.evaporator.tube.liquidA.s -
        twoBedAdHT.evaporator.tube.liquidB.s))
        "Evaporator exergy flow rate: Positive value = From liquid into wall"
        annotation (Dialog(
          tab="General",
          group="Outputs",
          enable=false));

      output Modelica.SIunits.HeatFlowRate E_flow_A1=
        twoBedAdHT.adsorberBed1.heatExchanger.portA.m_flow*(
        twoBedAdHT.adsorberBed1.heatExchanger.liquidA.h -
        twoBedAdHT.adsorberBed1.heatExchanger.liquidB.h - T_amb*(
        twoBedAdHT.adsorberBed1.heatExchanger.liquidA.s -
        twoBedAdHT.adsorberBed1.heatExchanger.liquidB.s))
        "Exergy flow rate of adsorber 1: Positive value = From liquid into wall"
        annotation (Dialog(
          tab="General",
          group="Outputs",
          enable=false));

      output Modelica.SIunits.HeatFlowRate E_flow_A2=
        twoBedAdHT.adsorberBed2.heatExchanger.portA.m_flow*(
        twoBedAdHT.adsorberBed2.heatExchanger.liquidA.h -
        twoBedAdHT.adsorberBed2.heatExchanger.liquidB.h - T_amb*(
        twoBedAdHT.adsorberBed2.heatExchanger.liquidA.s -
        twoBedAdHT.adsorberBed2.heatExchanger.liquidB.s))
        "Exergy flow rate of adsorber 2: Positive value = From liquid into wall"
        annotation (Dialog(
          tab="General",
          group="Outputs",
          enable=false));

      output Modelica.SIunits.HeatFlowRate E_flow_C=
        twoBedAdHT.condenser.tube.portA.m_flow*(
        twoBedAdHT.condenser.tube.liquidB.h -
        twoBedAdHT.condenser.tube.liquidA.h - T_amb*(
        twoBedAdHT.condenser.tube.liquidA.s -
        twoBedAdHT.condenser.tube.liquidB.s))
        "Condenser exergy flow rate: Positive value = From wall into liquid"
        annotation (Dialog(
          tab="General",
          group="Outputs",
          enable=false));

      output Modelica.SIunits.HeatFlowRate E_flow_A1_input=
        if noEvent((twoBedAdHT.adsorberBed1.heatExchanger.liquidB.h
         < twoBedAdHT.adsorberBed1.heatExchanger.liquidA.h) and
         (openCondenser_ads1 >= 0.5))
         then E_flow_A1 else 0
        "Exergy flow rate of adsorber 1: Positive value = From liquid into wall"
        annotation (Dialog(
          tab="General",
          group="Outputs",
          enable=false));

      output Modelica.SIunits.HeatFlowRate E_flow_A2_input=
        if noEvent((twoBedAdHT.adsorberBed2.heatExchanger.liquidB.h
         < twoBedAdHT.adsorberBed2.heatExchanger.liquidA.h) and
         (openCondenser_ads2 >= 0.5))
         then E_flow_A2 else 0
        "Exergy flow rate of adsorber 2: Positive value = From liquid into wall"
        annotation (Dialog(
          tab="General",
          group="Outputs",
          enable=false));

      output Modelica.SIunits.HeatFlowRate E_flow_A1_use=
        if noEvent((twoBedAdHT.adsorberBed1.heatExchanger.liquidB.h
         > twoBedAdHT.adsorberBed1.heatExchanger.liquidA.h) and
         (openEvaporator_ads1 >= 0.5))
         then -E_flow_A1 else 0
        "Exergy flow rate of adsorber 1: Positive value = From wall into liquid"
        annotation (Dialog(
          tab="General",
          group="Outputs",
          enable=false));

      output Modelica.SIunits.HeatFlowRate E_flow_A2_use=
        if noEvent((twoBedAdHT.adsorberBed2.heatExchanger.liquidB.h
         > twoBedAdHT.adsorberBed2.heatExchanger.liquidA.h) and
         (openEvaporator_ads2 >= 0.5))
         then -E_flow_A2 else 0
        "Exergy flow rate of adsorber 2: Positive value = From wall into liquid"
        annotation (Dialog(
          tab="General",
          group="Outputs",
          enable=false));

    equation
      //
      // Calculation of energies
      //
      der(Q_E) = Q_flow_E;
      der(Q_A1) = Q_flow_A1;
      der(Q_A2) = Q_flow_A2;
      der(Q_C) = Q_flow_C;

      der(Q_A1_input) = Q_flow_A1_input;
      der(Q_A2_input) = Q_flow_A2_input;
      der(Q_A1_use) = Q_flow_A1_use;
      der(Q_A2_use) = Q_flow_A2_use;

      der(E_E) = E_flow_E;
      der(E_A1) = E_flow_A1;
      der(E_A2) = E_flow_A2;
      der(E_C) = E_flow_C;

      der(E_A1_input) = E_flow_A1_input;
      der(E_A2_input) = E_flow_A2_input;
      der(E_A1_use) = E_flow_A1_use;
      der(E_A2_use) = E_flow_A2_use;

      der(Q_A_SHP_sor) = (Q_flow_A1_use+Q_flow_A2_use)/(2*m_sorbent);
      der(Q_A_SHP_sor_ads) =(Q_flow_A1_use+Q_flow_A2_use)/(2*m_sorbent +
        sum(twoBedAdHT.adsorberBed1.heatExchanger.wallCell.mass) +
        sum(twoBedAdHT.adsorberBed2.heatExchanger.wallCell.mass));
      der(Q_A_SHP_sor_ads_evp_cond) =(Q_flow_A1_use+Q_flow_A2_use)/(2*m_sorbent +
        sum(twoBedAdHT.adsorberBed1.heatExchanger.wallCell.mass) +
        sum(twoBedAdHT.adsorberBed2.heatExchanger.wallCell.mass) +
        sum(twoBedAdHT.evaporator.tube.wallCell.mass) +
        sum(twoBedAdHT.condenser.tube.wallCell.mass));

      //
      // Connections
      //
      connect(liquidBoundaryInlet_evap.port,twoBedAdHT. portA_evap) annotation (
          Line(
          points={{-40,-20},{-30,-20},{-30,-14},{-17.6,-14}},
          color={0,170,238},
          thickness=0.5));
      connect(twoBedAdHT.portB_evap, liquidBoundaryOutlet_evap.port) annotation (
          Line(
          points={{17.6,-14},{30,-14},{30,-20},{40,-20}},
          color={0,170,238},
          thickness=0.5));
      connect(liquidBoundaryInlet_cond.port,twoBedAdHT. portA_cond) annotation (
          Line(
          points={{-40,20},{-30,20},{-30,14},{-17.6,14}},
          color={0,170,238},
          thickness=0.5));
      connect(twoBedAdHT.portB_cond, liquidBoundaryOutlet_cond.port) annotation (
          Line(
          points={{17.6,14},{30,14},{30,20},{40,20}},
          color={0,170,238},
          thickness=0.5));
      connect(liquidBoundaryInlet_ads1.port, twoBedAdHT.portA_bed1) annotation (
          Line(
          points={{-60,-10},{-40,-10},{-40,-2},{-18,-2}},
          color={0,170,238},
          thickness=0.5));
      connect(twoBedAdHT.portB_bed1, liquidBoundaryOutlet_ads1.port) annotation (
          Line(
          points={{-18,2},{-40,2},{-40,10},{-60,10}},
          color={0,170,238},
          thickness=0.5));
      connect(liquidBoundaryInlet_ads2.port, twoBedAdHT.portA_bed2) annotation (
          Line(
          points={{60,-10},{40,-10},{40,-2},{18,-2}},
          color={0,170,238},
          thickness=0.5));
      connect(twoBedAdHT.portB_bed2, liquidBoundaryOutlet_ads2.port) annotation (
          Line(
          points={{18,2},{40,2},{40,10},{60,10}},
          color={0,170,238},
          thickness=0.5));

      connect(indicator_T_ads1.y, liquidBoundaryInlet_ads1.T_input) annotation (Line(
            points={{-79,-16},{-72,-16},{-72,-10},{-60.48,-10}},
                                                              color={0,0,127}));
      connect(indicator_m_flow_ads1.y, liquidBoundaryInlet_ads1.m_flow_input)
        annotation (Line(points={{-79,-4},{-72,-4},{-72,-7},{-60.48,-7}},
                                                                       color={0,0,127}));
      connect(indicator_valveEvap_ads1.y, twoBedAdHT.adsorber1_evap) annotation (
          Line(points={{-24,-39},{-24,-28},{-8,-28},{-8,-22}}, color={0,0,127}));
      connect(indicator_valveCond_ads1.y, twoBedAdHT.adsorber1_cond) annotation (
          Line(points={{-16,-39},{-16,-30},{-4,-30},{-4,-22}},
                                                           color={0,0,127}));
      connect(twoBedAdHT.adsorber2_cond, indicator_valveCond_ads2.y) annotation (
          Line(points={{4,-22},{4,-30},{16,-30},{16,-39}}, color={0,0,127}));
      connect(twoBedAdHT.adsorber2_evap, indicator_valveEvap_ads2.y) annotation (
          Line(points={{8,-22},{8,-28},{24,-28},{24,-39}}, color={0,0,127}));
      connect(indicator_m_flow_ads2.y, liquidBoundaryInlet_ads2.m_flow_input)
        annotation (Line(points={{79,-4},{72,-4},{72,-7},{60.48,-7}},
                                                                   color={0,0,127}));
      connect(indicator_T_ads2.y, liquidBoundaryInlet_ads2.T_input) annotation (Line(
            points={{79,-16},{72,-16},{72,-10},{60.48,-10}},
                                                          color={0,0,127}));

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
Transforner"),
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
    end TwoBedAdHT_6Phases_SG_Water_MUSCOD;

    model TwoBedAdHT_PHR_8Phases_SG_Water_MUSCOD
      "Two-bed adsorption heat transformer with passive heat recovery with 8 phases using working pair silica gel / water for MUSCOD"
      extends TwoBedAdHT_AHR_8Phases_SG_Water_MUSCOD;

    end TwoBedAdHT_PHR_8Phases_SG_Water_MUSCOD;

    model TwoBedAdHT_AHR_8Phases_SG_Water_MUSCOD
      "Two-bed adsorption heat transformer with active heat recovery with 8 phases using working pair silica gel / water for MUSCOD"

      //
      // Definition of inputs
      //
      input Real openEvaporator_ads1(start=1)
        "Status of valve between evaporator and adsorber 1"
        annotation(Dialog(tab="General",group="Inputs"));
      input Real openCondenser_ads1(start=0)
        "Status of valve between adsorber 1 and condenser"
        annotation(Dialog(tab="General",group="Inputs"));
      input Modelica.SIunits.Temperature T_input_ads1(start=388.15)
        "Input temperature of adsorber 1"
        annotation(Dialog(tab="General",group="Inputs"));
      input Real V_input_ads1(start=0)
        "Status of input volume flow rate of adsorber 1"
        annotation(Dialog(tab="General",group="Inputs"));

      input Real openEvaporator_ads2(start=0)
        "Status of valve between evaporator and adsorber 2"
        annotation(Dialog(tab="General",group="Inputs"));
      input Real openCondenser_ads2(start=1)
        "Status of valve between adsorber 2 and condenser"
        annotation(Dialog(tab="General",group="Inputs"));
      input Modelica.SIunits.Temperature T_input_ads2(start=358.15)
        "Input temperature of adsorber 2"
        annotation(Dialog(tab="General",group="Inputs"));
      input Real V_input_ads2(start=0)
        "Status of input volume flow rate of adsorber 2"
        annotation(Dialog(tab="General",group="Inputs"));

      //
      // Definition of parameters
      //
      parameter Boolean use_LanzerathAdsorber = true
        "= true, if adsorber is used from Lanzerath; otherwise, use finned-tube adsorber heat exchanger";

      parameter Real COP_min(unit="J/J") = 0.1
        "Minimum coefficient of performance";

      parameter Modelica.SIunits.Temperature T_amb=T_low
        "Start value for ambient temperature required for exergy calculations";
      parameter Modelica.SIunits.Temperature T_low=298.15
        "Start value for low-temperature level";
      parameter Modelica.SIunits.Temperature T_med=363.15
        "Start value for medium-temperature level";
      parameter Modelica.SIunits.Temperature T_hot=388.15
        "Start value for hot-temperature level";

      parameter Modelica.SIunits.VolumeFlowRate V_flow_evp = 11.5/60/1000
        "Volume flow rate of evaporator";
      parameter Modelica.SIunits.VolumeFlowRate V_flow_ads = 10/60/1000
        "Volume flow rate of adsorbers";
      parameter Modelica.SIunits.VolumeFlowRate V_flow_cond = 6.7/60/1000
        "Volume flow rate of condenser";

      parameter Real scale_cond = 1
        "Factor to scale condenser";
      parameter Real scale_evap = 1
        "Factor to scale evaporator";

      parameter Modelica.SIunits.Length l_tube_wFins = 0.475
        "Length of heat exchang containing outer fins";
      parameter Real n_fin_outer=400
        "Number of fins";
      parameter Modelica.SIunits.Length t_fin_outer=0.12/1000
        "Thickness of fins: Production possible down to 0.12 mm";
      parameter Modelica.SIunits.Length h_fin_outer=5/1000
        "Length of fins: Pitch between two core tubes is d_outer * h_fin_outer";

      final parameter Geometry.PhDThesis_Lanzerath_ads adsorberGeometryLanzerath
        "Adsorber geometry";

      final parameter Modelica.SIunits.Mass m_sorbent=
        if use_LanzerathAdsorber then 2.236 else geometry_finnedTubeAdsorberHeatExchanger.m_sor
        "Mass of dry sorbent per adsorber";
      replaceable model WorkingPair =
          WillBeRemoved.Media_RS.H2O_Silicagel123_Schawe
          constrainedby WillBeRemoved.Media_RS.partialWorkingPair
        annotation(choicesAllMatching = true);

      parameter Modelica.SIunits.Density rho_bulk = 761
        "Bulk density of sorbent";
      parameter Modelica.SIunits.Diameter d_sorbent=0.9/1000
        "Diameter of sorbent";
      parameter Modelica.SIunits.CoefficientOfHeatTransfer alpha=153
        "Constant coefficient of heat transfer between heat exchanger wall and sorbent";

      parameter Modelica.SIunits.ThermalConductance alphaA_evp=176
        "Constant value for alphaA at VLE-side in evaporator";
      final parameter Modelica.SIunits.ThermalConductance alphaA_adsorber=
        if use_LanzerathAdsorber then 331 else geometry_finnedTubeAdsorberHeatExchanger.alphaA
        "Constant value for alphaA at sorbent-side in adsorbers";
      parameter Modelica.SIunits.ThermalConductance alphaA_cond=3174
        "Constant value for alphaA at VLE-side in condenser";

      parameter Real D_des=1.8e-10
        "Diffusion coefficient during desorption";
      parameter Real D_ads=1.8e-10
        "Diffusion coefficient during adsorption";

      parameter Modelica.SIunits.Temperature T_low_start=T_low
        "Start value for low-temperature level";
      parameter Modelica.SIunits.Temperature T_med_start=T_med
        "Start value for low-temperature level";

      final parameter Modelica.SIunits.Density d_evap=
        TILMedia.LiquidFunctions.density_Txi(sim.liquidType1, T_med)
        "Fixed value for desnity of evaporator's heat transfer fluid at medium temperature";
      final parameter Modelica.SIunits.Density d_ads_med=
        TILMedia.LiquidFunctions.density_Txi(sim.liquidType2, T_med)
        "Fixed value for desnity of adsorber's heat transfer fluid at medium temperature";
      final parameter Modelica.SIunits.Density d_ads_hot=
        TILMedia.LiquidFunctions.density_Txi(sim.liquidType2, T_hot)
        "Fixed value for desnity of adsorber's heat transfer fluid at medium temperature";
      final parameter Modelica.SIunits.Density d_cond=
        TILMedia.LiquidFunctions.density_Txi(sim.liquidType3, T_low)
        "Fixed value for desnity of condenser's heat transfer fluid at low temperature";

      //
      // Definition of system information manager
      //
      inner TIL.SystemInformationManager sim(
        redeclare TILMedia.LiquidTypes.TILMedia_Water liquidType1,
        redeclare TILMedia.VLEFluidTypes.TILMedia_Water vleFluidType1,
        redeclare TILMedia.LiquidTypes.TILMedia_Water liquidType2,
        redeclare TILMedia.LiquidTypes.TILMedia_Water liquidType3)
        "System Information Manager"
        annotation (Placement(transformation(extent={{80,80},{100,100}})));

      //
      // Definition of model
      //
      Geometry.CalcGeometry_FinnedTubedHeatExchanger
        geometry_finnedTubeAdsorberHeatExchanger(
        final n_tube=10,
        final d_inner=0.010,
        final t_wall=0.001,
        final l_tube=0.5,
        final l_tube_wFins=l_tube_wFins,
        final n_fin_outer=n_fin_outer,
        final t_fin_outer=t_fin_outer,
        final h_fin_outer=h_fin_outer,
        final rho_hx=2700,
        final c_hx=920,
        final lambda_hx=215,
        final rho_hx_fluid=1000,
        final c_hx_fluid=4200,
        final rho_bulk=rho_bulk,
        final d_sorbent=d_sorbent,
        final alpha=alpha)
        "Parameter model that calculates all parameters of a finned-tube adsorber heat exchanger"
        annotation (Placement(transformation(extent={{-100,60},{-60,100}})));

      Applications.AdsorptionHeatTransformer.TwoBedAdsorptionHeatTransformer twoBedAdHT(
        final vleType=sim.vleFluidType1,
        liquidType_adsorber=sim.liquidType2,
        redeclare final model WallMaterial_adsorber =
            TILMedia.SolidTypes.TILMedia_Aluminum,
        final liquidType_evap=sim.liquidType1,
        redeclare final model WallMaterial_evap =
            TILMedia.SolidTypes.TILMedia_Copper,
        final liquidType_cond=sim.liquidType3,
        redeclare final model WallMaterial_cond =
            TILMedia.SolidTypes.TILMedia_Copper,
        final nCells_wall_evap=twoBedAdHT.nCells_liquid_evap,
        final nCells_liquid_evap=10,
        final volumeVLE_evap(displayUnit="l") = 0.003,
        final areaVLE_evap=0.051,
        redeclare final Geometry.PhDThesis_Lanzerath_evp evpGeometry(final
            length=2.31*scale_evap),
        redeclare final model VLESideHeatTransferModel_evap =
            Components.HeatTransfers.HeatTransferPhenomena.ConstantAlphaA (
              final constantAlphaA=alphaA_evp),
        final balancingWallElement_evap=TransHeat.Internals.Types.BalancingWallElement.NS,

        redeclare final model HeatTransferModel_NS_evap =
            WillBeRemoved.Gas.Wall.LambdaCircular_GeometryBased,
        redeclare final model HeatTransferModel_WE_evap =
            WillBeRemoved.Gas.Wall.ConstantR (final constantR=1e12),
        redeclare final model TubeSideHeatTransferModel_evap =
            Components.HeatExchangers.TransportPhenomena.HeatTransfer.Liquid.SiederTate
            (final SiederTateConstant=0.05),
        redeclare final model PressureDropModel_evap =
            Components.HeatExchangers.TransportPhenomena.PressureDrop.Liquid.ZeroPressureDrop,

        final nCells_sorbent_adsorber=1,
        final nCells_wall_adsorber=20,
        final nCells_liquid_adsorber=20,
        final adsorberGeometry(
          final d_inner_hx=if use_LanzerathAdsorber then
              adsorberGeometryLanzerath.d_inner_hx else
              geometry_finnedTubeAdsorberHeatExchanger.d_inner,
          final d_outer_hx=if use_LanzerathAdsorber then
              adsorberGeometryLanzerath.d_outer_hx else
              geometry_finnedTubeAdsorberHeatExchanger.d_outer,
          final length_hx=if use_LanzerathAdsorber then
              adsorberGeometryLanzerath.length_hx else
              geometry_finnedTubeAdsorberHeatExchanger.l_hx,
          final length_heatTransfer_hx=if use_LanzerathAdsorber then
              adsorberGeometryLanzerath.length_heatTransfer_hx else
              geometry_finnedTubeAdsorberHeatExchanger.n_tube*
              geometry_finnedTubeAdsorberHeatExchanger.l_tube_wFins,
          final nParallelTubes_hx=1,
          final wallVolume_hx=if use_LanzerathAdsorber then
              adsorberGeometryLanzerath.wallVolume_hx else
              geometry_finnedTubeAdsorberHeatExchanger.m_hx/
              geometry_finnedTubeAdsorberHeatExchanger.rho_hx),
        final m_sorbent=m_sorbent,
        final c_sorbent=1000,
        redeclare final model WorkingPair = WorkingPair (final
              use_CharCurveLimiter=true, final A_min=0),
        redeclare final model MassTransfer_portA_adsorber =
            Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_Glueckauf
            (
            final m_sorbent=m_sorbent/twoBedAdHT.nCells_sorbent_adsorber,
            final r_sorbent=if use_LanzerathAdsorber then 0.00045 else
                d_sorbent/2,
            final D=D_des),
        redeclare final model MassTransfer_portB_adsorber =
            Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_Glueckauf
            (
            final m_sorbent=m_sorbent/twoBedAdHT.nCells_sorbent_adsorber,
            final r_sorbent=if use_LanzerathAdsorber then 0.00045 else
                d_sorbent/2,
            final D=D_ads),
        final balancingWallElement_adsorber=TransHeat.Internals.Types.BalancingWallElement.NS,

        redeclare final model WorkingPairHeatTransfer_adsorber =
            Components.HeatTransfers.HeatTransferPhenomena.ConstantAlphaA (
              final constantAlphaA=alphaA_adsorber),
        redeclare final model WallHeatTransferModel_NS_adsorber =
            WillBeRemoved.Gas.Wall.LambdaCircular_GeometryBased,
        redeclare final model WallHeatTransferModel_WE_adsorber =
            WillBeRemoved.Gas.Wall.ConstantR (final constantR=1e12),
        redeclare final model TubeSideHeatTransferModel_adsorber =
            Components.HeatExchangers.TransportPhenomena.HeatTransfer.Liquid.SiederTate
            (final SiederTateConstant=0.033885),
        redeclare final model PressureDropModel_adsorber =
            Components.HeatExchangers.TransportPhenomena.PressureDrop.Liquid.ZeroPressureDrop,

        TInitial_adsorber=T_med_start,
        xInitial=0.1,
        TInitial_wallCell1_adsorber=T_med_start,
        TInitial_wallCellN_adsorber=T_med_start,
        TInitial_liquidCell1_adsorber=T_med_start,
        TInitial_liquidCellN_adsorber=T_med_start,
        final nCells_wall_cond=twoBedAdHT.nCells_liquid_cond,
        final nCells_liquid_cond=10,
        final volumeVLE_cond(displayUnit="l") = 0.003373677811,
        final areaVLE_cond=9.503317777e-3,
        redeclare final Geometry.PhDThesis_Lanzerath_cond condGeometry(final
            length=4.55*scale_cond),
        redeclare final model VLESideHeatTransferModel_cond =
            Components.HeatTransfers.HeatTransferPhenomena.ConstantAlphaA (
              final constantAlphaA=alphaA_cond),
        final balancingWallElement_cond=TransHeat.Internals.Types.BalancingWallElement.NS,

        redeclare final model HeatTransferModel_NS_cond =
            WillBeRemoved.Gas.Wall.LambdaCircular_GeometryBased,
        redeclare final model HeatTransferModel_WE_cond =
            WillBeRemoved.Gas.Wall.ConstantR (final constantR=1e12),
        redeclare final model TubeSideHeatTransferModel_cond =
            Components.HeatExchangers.TransportPhenomena.HeatTransfer.Liquid.Schmidt
            (final coilDiameter=0.05),
        redeclare final model PressureDropModel_cond =
            Components.HeatExchangers.TransportPhenomena.PressureDrop.Liquid.ZeroPressureDrop,

        TInitial_VLE_evap=T_med_start,
        TInitial_wallCell1_evap=T_med_start,
        TInitial_wallCellN_evap=T_med_start,
        TInitial_liquidCell1_evap=T_med_start,
        TInitial_liquidCellN_evap=T_med_start,
        TInitial_VLE_cond=T_low_start,
        TInitial_wallCell1_cond=T_low_start,
        TInitial_wallCellN_cond=T_low_start,
        TInitial_liquidCell1_cond=T_low_start,
        TInitial_liquidCellN_cond=T_low_start)
        "Model of the two-bed adsorption heat transformer"
        annotation (Placement(transformation(extent={{-20,-20},{20,20}})));

      //
      // Definition of boundaries
      //
    protected
      TILMedia.Liquid_pT liquid_ads1_in(
        liquidType=sim.liquidType2,
        p=1000000,
        T=T_input_ads1)
        "Media object to calculate specific enthalpy at inlet of adsorber 1"
        annotation (Placement(transformation(extent={{-80,-60},{-60,-40}})));
      TILMedia.Liquid_pT liquid_ads2_in(
        liquidType=sim.liquidType2,
        p=1000000,
        T=T_input_ads2)
        "Media object to calculate specific enthalpy at inlet of adsorber 2"
        annotation (Placement(transformation(extent={{60,-60},{80,-40}})));

      Modelica.Blocks.Sources.RealExpression indicator_valveEvap_ads1(y=
            openEvaporator_ads1) "Input for status of evaporator-adsorber1 valve"
        annotation (Placement(transformation(
            extent={{-10,-10},{10,10}},
            rotation=90,
            origin={-24,-50})));
      Modelica.Blocks.Sources.RealExpression indicator_valveCond_ads1(y=
            openCondenser_ads1) "Input for status of adsorber1-condenser valve"
        annotation (Placement(transformation(
            extent={{-10,10},{10,-10}},
            rotation=90,
            origin={-16,-50})));
      Modelica.Blocks.Sources.RealExpression indicator_h_ads1(y=if noEvent((
            openEvaporator_ads1 < 0.5) and (openCondenser_ads1 < 0.5)) then noEvent(
            actualStream(liquidBoundaryOutlet_ads2.port.h_outflow)) else
            liquid_ads1_in.h)
        "Input for inlet speific enthalpy of adsorber 1"
        annotation (Placement(transformation(extent={{-100,-6},{-80,-26}})));
      Modelica.Blocks.Sources.RealExpression indicator_m_flow_ads1(y=if noEvent((
            openEvaporator_ads1 < 0.5) and (openCondenser_ads1 < 0.5)) then -
            V_input_ads1*(d_ads_hot + d_ads_med)/2*V_flow_ads else (if noEvent(
            openEvaporator_ads1 >= 0.5) then -V_input_ads1*d_ads_hot*V_flow_ads else -
            V_input_ads1*d_ads_med*V_flow_ads))
                                    "Input for inlet mass flow rate of adsorber 1"
        annotation (Placement(transformation(extent={{-100,-14},{-80,6}})));

      Modelica.Blocks.Sources.RealExpression indicator_valveEvap_ads2(y=
            openEvaporator_ads2) "Input for status of evaporator-adsorber2 valve"
        annotation (Placement(transformation(
            extent={{-10,10},{10,-10}},
            rotation=90,
            origin={24,-50})));
      Modelica.Blocks.Sources.RealExpression indicator_valveCond_ads2(y=
            openCondenser_ads2) "Input for status of adsorber2-condenser valve"
        annotation (Placement(transformation(
            extent={{-10,-10},{10,10}},
            rotation=90,
            origin={16,-50})));
      Modelica.Blocks.Sources.RealExpression indicator_h_ads2(y=if noEvent((
            openEvaporator_ads2 < 0.5) and (openCondenser_ads2 < 0.5)) then noEvent(
            actualStream(liquidBoundaryOutlet_ads1.port.h_outflow)) else
            liquid_ads2_in.h)
        "Input for inlet specific enthalpy of adsorber 2"
        annotation (Placement(transformation(extent={{100,-6},{80,-26}})));
      Modelica.Blocks.Sources.RealExpression indicator_m_flow_ads2(y=if noEvent((
            openEvaporator_ads2 < 0.5) and (openCondenser_ads2 < 0.5)) then -
            V_input_ads2*(d_ads_hot + d_ads_med)/2*V_flow_ads else (if noEvent(
            openEvaporator_ads2 >= 0.5) then -V_input_ads2*d_ads_hot*V_flow_ads else -
            V_input_ads2*d_ads_med*V_flow_ads))
                                    "Input for inlet mass flow rate of adsorber 2"
        annotation (Placement(transformation(extent={{100,-14},{80,6}})));

      WillBeRemoved.LiquidBoundary liquidBoundaryOutlet_evap(
        boundaryType=TransHeat.Internals.Types.Boundary.Pressure,
        use_h=false,
        T=T_med,
        liquidType=sim.liquidType1) "Fluid properties at outlet port of evaporator"
        annotation (Placement(transformation(extent={{44,-30},{36,-10}})));
      WillBeRemoved.LiquidBoundary liquidBoundaryInlet_evap(
        boundaryType=TransHeat.Internals.Types.Boundary.MassFlow,
        use_h=false,
        m_flow=-d_evap*V_flow_evp*scale_evap,
        T=T_med,
        liquidType=sim.liquidType1) "Fluid properties at inlet port of evaporator"
        annotation (Placement(transformation(extent={{-44,-30},{-36,-10}})));

      WillBeRemoved.LiquidBoundary liquidBoundaryInlet_cond(
        boundaryType=TransHeat.Internals.Types.Boundary.MassFlow,
        use_h=false,
        m_flow=-d_cond*V_flow_cond*scale_cond,
        T=T_low,
        liquidType=sim.liquidType3) "Fluid properties at inlet port of condenser"
        annotation (Placement(transformation(extent={{-44,30},{-36,10}})));
      WillBeRemoved.LiquidBoundary liquidBoundaryOutlet_cond(
        boundaryType=TransHeat.Internals.Types.Boundary.Pressure,
        use_h=false,
        T=T_low,
        liquidType=sim.liquidType3) "Fluid properties at outlet port of condenser"
        annotation (Placement(transformation(extent={{44,30},{36,10}})));

      WillBeRemoved.LiquidBoundary liquidBoundaryInlet_ads1(
        boundaryType=TransHeat.Internals.Types.Boundary.MassFlow,
        use_h=true,
        use_mFlowInput=true,
        use_hInput=true,
        use_TInput=false,
        liquidType=sim.liquidType2) "Fluid properties at inlet port of adsorber 1"
        annotation (Placement(transformation(extent={{-64,-20},{-56,0}})));
      WillBeRemoved.LiquidBoundary liquidBoundaryOutlet_ads1(
        boundaryType=TransHeat.Internals.Types.Boundary.Pressure,
        use_h=false,
        p=1000000,
        use_TInput=false,
        T=T_med,
        liquidType=sim.liquidType2) "Fluid properties at outlet port of adsorber 1"
        annotation (Placement(transformation(extent={{-64,20},{-56,0}})));

      WillBeRemoved.LiquidBoundary liquidBoundaryInlet_ads2(
        boundaryType=TransHeat.Internals.Types.Boundary.MassFlow,
        use_h=true,
        use_mFlowInput=true,
        use_hInput=true,
        use_TInput=false,
        liquidType=sim.liquidType2) "Fluid properties at inlet port of adsorber 2"
        annotation (Placement(transformation(extent={{64,-20},{56,0}})));
      WillBeRemoved.LiquidBoundary liquidBoundaryOutlet_ads2(
        boundaryType=TransHeat.Internals.Types.Boundary.Pressure,
        use_h=false,
        p=1000000,
        use_TInput=false,
        T=T_med,
        liquidType=sim.liquidType2) "Fluid properties at outlet port of adsorber 2"
        annotation (Placement(transformation(extent={{64,20},{56,0}})));

      //
      // Definition of variables
      //
    public
      Real aux = Q_flow_E * COP_min * T_amb * T_low * T_med * T_hot * l_tube_wFins
        "Auxillary variable to see COP_min and fin_pich in MoBA MUSCOD";

      Modelica.SIunits.Energy Q_E(start=0)
        "Integrated heat flow of evaporator";
      Modelica.SIunits.Energy Q_A1(start=0)
        "Integrated heat flow of adsorber 1";
      Modelica.SIunits.Energy Q_A2(start=0)
        "Integrated heat flow of adsorber 2";
      Modelica.SIunits.Energy Q_C(start=0)
        "Integrated heat flow of condenser";

      Modelica.SIunits.Energy Q_A1_input(start=0)
        "Provided energy to adsorber 1 for desorption";
      Modelica.SIunits.Energy Q_A2_input(start=0)
        "Provided energy to adsorber 2 for desorption";
      Modelica.SIunits.Energy Q_A1_use(start=0)
        "Useful energy provided by adsorber 1 during adsorption";
      Modelica.SIunits.Energy Q_A2_use(start=0)
        "Useful energy provided by adsorber 2 during adsorption";

      Real Q_A_SHP_sor(unit="J/kg", start=0)
        "Integrated useful heat flow of adsorber for SHP_sor";
      Real Q_A_SHP_sor_ads(unit="J/kg", start=0)
        "Integrated useful heat flow of adsorber for SHP_sor_ads";
      Real Q_A_SHP_sor_ads_evp_cond(unit="J/kg", start=0)
        "Integrated useful heat flow of adsorber for SHP_sor_ads_evp_cond";

      Modelica.SIunits.Energy E_E(start=0)
        "Integrated exergy flow of evaporator";
      Modelica.SIunits.Energy E_A1(start=0)
        "Integrated exergy flow of adsorber 1";
      Modelica.SIunits.Energy E_A2(start=0)
        "Integrated exergy flow of adsorber 2";
      Modelica.SIunits.Energy E_C(start=0)
        "Integrated exergy flow of condenser";

      Modelica.SIunits.Energy E_A1_input(start=0)
        "Provided exergy to adsorber 1 for desorption";
      Modelica.SIunits.Energy E_A2_input(start=0)
        "Provided exergy to adsorber 2 for desorption";
      Modelica.SIunits.Energy E_A1_use(start=0)
        "Useful exergy provided by adsorber 1 during adsorption";
      Modelica.SIunits.Energy E_A2_use(start=0)
        "Useful exergy provided by adsorber 2 during adsorption";

      Real COP(unit="J/J") = (Q_A1_use + Q_A2_use) /
        (Q_A1_input+Q_A2_input+Q_E+Modelica.Constants.small)
        "Coefficient of performance";

      Real SHP_sor(unit="W/kg") = (Q_A1_use + Q_A2_use) /
        ((Modelica.Constants.small + time) * (2*m_sorbent))
        "Specific heating power";
      Real SHP_sor_ads(unit="W/kg") = (Q_A1_use + Q_A2_use)/
        ((Modelica.Constants.small + time)*(2*m_sorbent +
        sum(twoBedAdHT.adsorberBed1.heatExchanger.wallCell.mass) +
        sum(twoBedAdHT.adsorberBed2.heatExchanger.wallCell.mass)))
        "Specific heating power";
      Real SHP_sor_ads_evp_cond(unit="W/kg") = (Q_A1_use + Q_A2_use)/
        ((Modelica.Constants.small + time)*(2*m_sorbent +
        sum(twoBedAdHT.adsorberBed1.heatExchanger.wallCell.mass) +
        sum(twoBedAdHT.adsorberBed2.heatExchanger.wallCell.mass) +
        sum(twoBedAdHT.evaporator.tube.wallCell.mass) +
        sum(twoBedAdHT.condenser.tube.wallCell.mass)))
        "Specific heating power";

      Real SHP_sor_state(unit="W/kg") = Q_A_SHP_sor /
        (Modelica.Constants.small + time)
        "Specific cooling power";
      Real SHP_sor_ads_state(unit="W/kg") = Q_A_SHP_sor_ads/
        (Modelica.Constants.small + time)
        "Specific heating power";
      Real SHP_sor_ads_evp_cond_state(unit="W/kg") = Q_A_SHP_sor_ads_evp_cond/
        (Modelica.Constants.small + time)
        "Specific heating power";

      Real COP_ex(unit="J/J") = (E_A1_use+E_A1_use) /
        (E_A1_input+E_A2_input+E_E+Modelica.Constants.small)
        "Exergy coefficient of performance";

      //
      // Definition of outputs
      //
      output Modelica.SIunits.HeatFlowRate Q_flow_E=
        twoBedAdHT.evaporator.tube.portA.m_flow*(
        twoBedAdHT.evaporator.tube.liquidA.h-twoBedAdHT.evaporator.tube.liquidB.h)
        "Evaporator heat flow rate: Positive value = From liquid into wall"
        annotation (Dialog(
          tab="General",
          group="Outputs",
          enable=false));

      output Modelica.SIunits.HeatFlowRate Q_flow_A1=
        twoBedAdHT.adsorberBed1.heatExchanger.portA.m_flow*(
        twoBedAdHT.adsorberBed1.heatExchanger.liquidA.h-
        twoBedAdHT.adsorberBed1.heatExchanger.liquidB.h)
        "Heat flow rate of adsorber 1: Positive value = From liquid into wall"
        annotation (Dialog(
          tab="General",
          group="Outputs",
          enable=false));

      output Modelica.SIunits.HeatFlowRate Q_flow_A2=
        twoBedAdHT.adsorberBed2.heatExchanger.portA.m_flow*(
        twoBedAdHT.adsorberBed2.heatExchanger.liquidA.h-
        twoBedAdHT.adsorberBed2.heatExchanger.liquidB.h)
        "Heat flow rate of adsorber 2: Positive value = From liquid into wall"
        annotation (Dialog(
          tab="General",
          group="Outputs",
          enable=false));

      output Modelica.SIunits.HeatFlowRate Q_flow_C=
        twoBedAdHT.condenser.tube.portA.m_flow*(
        twoBedAdHT.condenser.tube.liquidB.h-twoBedAdHT.condenser.tube.liquidA.h)
        "Condenser heat flow rate: Positive value = From wall into liquid"
        annotation (Dialog(
          tab="General",
          group="Outputs",
          enable=false));

      output Modelica.SIunits.HeatFlowRate Q_flow_A1_input=
        if noEvent((twoBedAdHT.adsorberBed1.heatExchanger.liquidB.h
         <twoBedAdHT.adsorberBed1.heatExchanger.liquidA.h)  and
         (openCondenser_ads1 >= 0.5))
         then Q_flow_A1 else 0
        "Heat flow rate of adsorber 1: Positive value = From liquid into wall"
        annotation (Dialog(
          tab="General",
          group="Outputs",
          enable=false));

      output Modelica.SIunits.HeatFlowRate Q_flow_A2_input=
        if noEvent((twoBedAdHT.adsorberBed2.heatExchanger.liquidB.h
         <twoBedAdHT.adsorberBed2.heatExchanger.liquidA.h)  and
         (openCondenser_ads2 >= 0.5))
         then Q_flow_A2 else 0
        "Heat flow rate of adsorber 2: Positive value = From liquid into wall"
        annotation (Dialog(
          tab="General",
          group="Outputs",
          enable=false));

      output Modelica.SIunits.HeatFlowRate Q_flow_A1_use=
        if noEvent((twoBedAdHT.adsorberBed1.heatExchanger.liquidB.h
         >twoBedAdHT.adsorberBed1.heatExchanger.liquidA.h)  and
         (openEvaporator_ads1 >= 0.5))
         then -Q_flow_A1 else 0
        "Heat flow rate of adsorber 1: Positive value = From wall into liquid"
        annotation (Dialog(
          tab="General",
          group="Outputs",
          enable=false));

      output Modelica.SIunits.HeatFlowRate Q_flow_A2_use=
        if noEvent((twoBedAdHT.adsorberBed2.heatExchanger.liquidB.h
         >twoBedAdHT.adsorberBed2.heatExchanger.liquidA.h)  and
         (openEvaporator_ads2 >= 0.5))
         then -Q_flow_A2 else 0
        "Heat flow rate of adsorber 2: Positive value = From wall into liquid"
        annotation (Dialog(
          tab="General",
          group="Outputs",
          enable=false));

      output Modelica.SIunits.HeatFlowRate E_flow_E=
        twoBedAdHT.evaporator.tube.portA.m_flow*(
        twoBedAdHT.evaporator.tube.liquidA.h -
        twoBedAdHT.evaporator.tube.liquidB.h - T_amb*(
        twoBedAdHT.evaporator.tube.liquidA.s -
        twoBedAdHT.evaporator.tube.liquidB.s))
        "Evaporator exergy flow rate: Positive value = From liquid into wall"
        annotation (Dialog(
          tab="General",
          group="Outputs",
          enable=false));

      output Modelica.SIunits.HeatFlowRate E_flow_A1=
        twoBedAdHT.adsorberBed1.heatExchanger.portA.m_flow*(
        twoBedAdHT.adsorberBed1.heatExchanger.liquidA.h -
        twoBedAdHT.adsorberBed1.heatExchanger.liquidB.h - T_amb*(
        twoBedAdHT.adsorberBed1.heatExchanger.liquidA.s -
        twoBedAdHT.adsorberBed1.heatExchanger.liquidB.s))
        "Exergy flow rate of adsorber 1: Positive value = From liquid into wall"
        annotation (Dialog(
          tab="General",
          group="Outputs",
          enable=false));

      output Modelica.SIunits.HeatFlowRate E_flow_A2=
        twoBedAdHT.adsorberBed2.heatExchanger.portA.m_flow*(
        twoBedAdHT.adsorberBed2.heatExchanger.liquidA.h -
        twoBedAdHT.adsorberBed2.heatExchanger.liquidB.h - T_amb*(
        twoBedAdHT.adsorberBed2.heatExchanger.liquidA.s -
        twoBedAdHT.adsorberBed2.heatExchanger.liquidB.s))
        "Exergy flow rate of adsorber 2: Positive value = From liquid into wall"
        annotation (Dialog(
          tab="General",
          group="Outputs",
          enable=false));

      output Modelica.SIunits.HeatFlowRate E_flow_C=
        twoBedAdHT.condenser.tube.portA.m_flow*(
        twoBedAdHT.condenser.tube.liquidB.h -
        twoBedAdHT.condenser.tube.liquidA.h - T_amb*(
        twoBedAdHT.condenser.tube.liquidA.s -
        twoBedAdHT.condenser.tube.liquidB.s))
        "Condenser exergy flow rate: Positive value = From wall into liquid"
        annotation (Dialog(
          tab="General",
          group="Outputs",
          enable=false));

      output Modelica.SIunits.HeatFlowRate E_flow_A1_input=
        if noEvent((twoBedAdHT.adsorberBed1.heatExchanger.liquidB.h
         < twoBedAdHT.adsorberBed1.heatExchanger.liquidA.h) and
         (openCondenser_ads1 >= 0.5))
         then E_flow_A1 else 0
        "Exergy flow rate of adsorber 1: Positive value = From liquid into wall"
        annotation (Dialog(
          tab="General",
          group="Outputs",
          enable=false));

      output Modelica.SIunits.HeatFlowRate E_flow_A2_input=
        if noEvent((twoBedAdHT.adsorberBed2.heatExchanger.liquidB.h
         < twoBedAdHT.adsorberBed2.heatExchanger.liquidA.h) and
         (openCondenser_ads2 >= 0.5))
         then E_flow_A2 else 0
        "Exergy flow rate of adsorber 2: Positive value = From liquid into wall"
        annotation (Dialog(
          tab="General",
          group="Outputs",
          enable=false));

      output Modelica.SIunits.HeatFlowRate E_flow_A1_use=
        if noEvent((twoBedAdHT.adsorberBed1.heatExchanger.liquidB.h
         > twoBedAdHT.adsorberBed1.heatExchanger.liquidA.h) and
         (openEvaporator_ads1 >= 0.5))
         then -E_flow_A1 else 0
        "Exergy flow rate of adsorber 1: Positive value = From wall into liquid"
        annotation (Dialog(
          tab="General",
          group="Outputs",
          enable=false));

      output Modelica.SIunits.HeatFlowRate E_flow_A2_use=
        if noEvent((twoBedAdHT.adsorberBed2.heatExchanger.liquidB.h
         > twoBedAdHT.adsorberBed2.heatExchanger.liquidA.h) and
         (openEvaporator_ads2 >= 0.5))
         then -E_flow_A2 else 0
        "Exergy flow rate of adsorber 2: Positive value = From wall into liquid"
        annotation (Dialog(
          tab="General",
          group="Outputs",
          enable=false));

    equation
      //
      // Calculation of energies
      //
      der(Q_E) = Q_flow_E;
      der(Q_A1) = Q_flow_A1;
      der(Q_A2) = Q_flow_A2;
      der(Q_C) = Q_flow_C;

      der(Q_A1_input) = Q_flow_A1_input;
      der(Q_A2_input) = Q_flow_A2_input;
      der(Q_A1_use) = Q_flow_A1_use;
      der(Q_A2_use) = Q_flow_A2_use;

      der(E_E) = E_flow_E;
      der(E_A1) = E_flow_A1;
      der(E_A2) = E_flow_A2;
      der(E_C) = E_flow_C;

      der(E_A1_input) = E_flow_A1_input;
      der(E_A2_input) = E_flow_A2_input;
      der(E_A1_use) = E_flow_A1_use;
      der(E_A2_use) = E_flow_A2_use;

      der(Q_A_SHP_sor) = (Q_flow_A1_use+Q_flow_A2_use)/(2*m_sorbent);
      der(Q_A_SHP_sor_ads) =(Q_flow_A1_use+Q_flow_A2_use)/(2*m_sorbent +
        sum(twoBedAdHT.adsorberBed1.heatExchanger.wallCell.mass) +
        sum(twoBedAdHT.adsorberBed2.heatExchanger.wallCell.mass));
      der(Q_A_SHP_sor_ads_evp_cond) =(Q_flow_A1_use+Q_flow_A2_use)/(2*m_sorbent +
        sum(twoBedAdHT.adsorberBed1.heatExchanger.wallCell.mass) +
        sum(twoBedAdHT.adsorberBed2.heatExchanger.wallCell.mass) +
        sum(twoBedAdHT.evaporator.tube.wallCell.mass) +
        sum(twoBedAdHT.condenser.tube.wallCell.mass));

      //
      // Connections
      //
      connect(liquidBoundaryInlet_evap.port,twoBedAdHT. portA_evap) annotation (
          Line(
          points={{-40,-20},{-30,-20},{-30,-14},{-17.6,-14}},
          color={0,170,238},
          thickness=0.5));
      connect(twoBedAdHT.portB_evap, liquidBoundaryOutlet_evap.port) annotation (
          Line(
          points={{17.6,-14},{30,-14},{30,-20},{40,-20}},
          color={0,170,238},
          thickness=0.5));
      connect(liquidBoundaryInlet_cond.port,twoBedAdHT. portA_cond) annotation (
          Line(
          points={{-40,20},{-30,20},{-30,14},{-17.6,14}},
          color={0,170,238},
          thickness=0.5));
      connect(twoBedAdHT.portB_cond, liquidBoundaryOutlet_cond.port) annotation (
          Line(
          points={{17.6,14},{30,14},{30,20},{40,20}},
          color={0,170,238},
          thickness=0.5));
      connect(liquidBoundaryInlet_ads1.port, twoBedAdHT.portA_bed1) annotation (
          Line(
          points={{-60,-10},{-40,-10},{-40,-2},{-18,-2}},
          color={0,170,238},
          thickness=0.5));
      connect(twoBedAdHT.portB_bed1, liquidBoundaryOutlet_ads1.port) annotation (
          Line(
          points={{-18,2},{-40,2},{-40,10},{-60,10}},
          color={0,170,238},
          thickness=0.5));
      connect(liquidBoundaryInlet_ads2.port, twoBedAdHT.portA_bed2) annotation (
          Line(
          points={{60,-10},{40,-10},{40,-2},{18,-2}},
          color={0,170,238},
          thickness=0.5));
      connect(twoBedAdHT.portB_bed2, liquidBoundaryOutlet_ads2.port) annotation (
          Line(
          points={{18,2},{40,2},{40,10},{60,10}},
          color={0,170,238},
          thickness=0.5));

      connect(indicator_h_ads1.y, liquidBoundaryInlet_ads1.h_input) annotation (Line(
            points={{-79,-16},{-72,-16},{-72,-13},{-60.48,-13}},
                                                              color={0,0,127}));
      connect(indicator_m_flow_ads1.y, liquidBoundaryInlet_ads1.m_flow_input)
        annotation (Line(points={{-79,-4},{-72,-4},{-72,-7},{-60.48,-7}},
                                                                       color={0,0,127}));
      connect(indicator_valveEvap_ads1.y, twoBedAdHT.adsorber1_evap) annotation (
          Line(points={{-24,-39},{-24,-28},{-8,-28},{-8,-22}}, color={0,0,127}));
      connect(indicator_valveCond_ads1.y, twoBedAdHT.adsorber1_cond) annotation (
          Line(points={{-16,-39},{-16,-30},{-4,-30},{-4,-22}},
                                                           color={0,0,127}));
      connect(twoBedAdHT.adsorber2_cond, indicator_valveCond_ads2.y) annotation (
          Line(points={{4,-22},{4,-30},{16,-30},{16,-39}}, color={0,0,127}));
      connect(twoBedAdHT.adsorber2_evap, indicator_valveEvap_ads2.y) annotation (
          Line(points={{8,-22},{8,-28},{24,-28},{24,-39}}, color={0,0,127}));
      connect(indicator_m_flow_ads2.y, liquidBoundaryInlet_ads2.m_flow_input)
        annotation (Line(points={{79,-4},{72,-4},{72,-7},{60.48,-7}},
                                                                   color={0,0,127}));
      connect(indicator_h_ads2.y, liquidBoundaryInlet_ads2.h_input) annotation (Line(
            points={{79,-16},{72,-16},{72,-13},{60.48,-13}},
                                                          color={0,0,127}));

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
Transforner"),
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
    end TwoBedAdHT_AHR_8Phases_SG_Water_MUSCOD;

    model TwoBedAdHT_MR_8Phases_SG_Water_MUSCOD
      "Two-bed adsorption heat transformer with mass recovery with 8 phases using working pair silica gel / water for MUSCOD"

      //
      // Definition of inputs
      //
      input Real openEvaporator_ads1(start=1)
        "Status of valve between evaporator and adsorber 1"
        annotation(Dialog(tab="General",group="Inputs"));
      input Real openCondenser_ads1(start=0)
        "Status of valve between adsorber 1 and condenser"
        annotation(Dialog(tab="General",group="Inputs"));
      input Modelica.SIunits.Temperature T_input_ads1(start=388.15)
        "Input temperature of adsorber 1"
        annotation(Dialog(tab="General",group="Inputs"));
      input Real V_input_ads1(start=0)
        "Status of input volume flow rate of adsorber 1"
        annotation(Dialog(tab="General",group="Inputs"));

      input Real openEvaporator_ads2(start=0)
        "Status of valve between evaporator and adsorber 2"
        annotation(Dialog(tab="General",group="Inputs"));
      input Real openCondenser_ads2(start=1)
        "Status of valve between adsorber 2 and condenser"
        annotation(Dialog(tab="General",group="Inputs"));
      input Modelica.SIunits.Temperature T_input_ads2(start=358.15)
        "Input temperature of adsorber 2"
        annotation(Dialog(tab="General",group="Inputs"));
      input Real V_input_ads2(start=0)
        "Status of input volume flow rate of adsorber 2"
        annotation(Dialog(tab="General",group="Inputs"));

      input Real openMassRecoveryValves(start=0)
        "Status of valves between adsorber 1 and adsorber 2"
        annotation(Dialog(tab="General",group="Inputs"));

      //
      // Definition of parameters
      //
      parameter Boolean use_LanzerathAdsorber = true
        "= true, if adsorber is used from Lanzerath; otherwise, use finned-tube adsorber heat exchanger";

      parameter Real COP_min(unit="J/J") = 0.1
        "Minimum coefficient of performance";

      parameter Modelica.SIunits.Temperature T_amb=T_low
        "Start value for ambient temperature required for exergy calculations";
      parameter Modelica.SIunits.Temperature T_low=298.15
        "Start value for low-temperature level";
      parameter Modelica.SIunits.Temperature T_med=363.15
        "Start value for medium-temperature level";
      parameter Modelica.SIunits.Temperature T_hot=388.15
        "Start value for hot-temperature level";

      parameter Modelica.SIunits.VolumeFlowRate V_flow_evp = 11.5/60/1000
        "Volume flow rate of evaporator";
      parameter Modelica.SIunits.VolumeFlowRate V_flow_ads = 10/60/1000
        "Volume flow rate of adsorbers";
      parameter Modelica.SIunits.VolumeFlowRate V_flow_cond = 6.7/60/1000
        "Volume flow rate of condenser";

      parameter Real scale_cond = 1
        "Factor to scale condenser";
      parameter Real scale_evap = 1
        "Factor to scale evaporator";

      parameter Modelica.SIunits.Length l_tube_wFins = 0.475
        "Length of heat exchang containing outer fins";
      parameter Real n_fin_outer=400
        "Number of fins";
      parameter Modelica.SIunits.Length t_fin_outer=0.12/1000
        "Thickness of fins: Production possible down to 0.12 mm";
      parameter Modelica.SIunits.Length h_fin_outer=5/1000
        "Length of fins: Pitch between two core tubes is d_outer * h_fin_outer";

      final parameter Geometry.PhDThesis_Lanzerath_ads adsorberGeometryLanzerath
        "Adsorber geometry";

      final parameter Modelica.SIunits.Mass m_sorbent=
        if use_LanzerathAdsorber then 2.236 else geometry_finnedTubeAdsorberHeatExchanger.m_sor
        "Mass of dry sorbent per adsorber";
      replaceable model WorkingPair =
          WillBeRemoved.Media_RS.H2O_Silicagel123_Schawe
          constrainedby WillBeRemoved.Media_RS.partialWorkingPair
        annotation(choicesAllMatching = true);

      parameter Modelica.SIunits.Density rho_bulk = 761
        "Bulk density of sorbent";
      parameter Modelica.SIunits.Diameter d_sorbent=0.9/1000
        "Diameter of sorbent";
      parameter Modelica.SIunits.CoefficientOfHeatTransfer alpha=153
        "Constant coefficient of heat transfer between heat exchanger wall and sorbent";

      parameter Modelica.SIunits.ThermalConductance alphaA_evp=176
        "Constant value for alphaA at VLE-side in evaporator";
      final parameter Modelica.SIunits.ThermalConductance alphaA_adsorber=
        if use_LanzerathAdsorber then 331 else geometry_finnedTubeAdsorberHeatExchanger.alphaA
        "Constant value for alphaA at sorbent-side in adsorbers";
      parameter Modelica.SIunits.ThermalConductance alphaA_cond=3174
        "Constant value for alphaA at VLE-side in condenser";

      parameter Real D_des=1.8e-10
        "Diffusion coefficient during desorption";
      parameter Real D_ads=1.8e-10
        "Diffusion coefficient during adsorption";
      parameter Real D_MR=1.8e-10
        "Diffusion coefficient during adsorption";

      parameter Modelica.SIunits.Temperature T_low_start=T_low
        "Start value for low-temperature level";
      parameter Modelica.SIunits.Temperature T_med_start=T_med
        "Start value for low-temperature level";

      final parameter Modelica.SIunits.Density d_evap=
        TILMedia.LiquidFunctions.density_Txi(sim.liquidType1, T_med)
        "Fixed value for desnity of evaporator's heat transfer fluid at medium temperature";
      final parameter Modelica.SIunits.Density d_ads_med=
        TILMedia.LiquidFunctions.density_Txi(sim.liquidType2, T_med)
        "Fixed value for desnity of adsorber's heat transfer fluid at medium temperature";
      final parameter Modelica.SIunits.Density d_ads_hot=
        TILMedia.LiquidFunctions.density_Txi(sim.liquidType2, T_hot)
        "Fixed value for desnity of adsorber's heat transfer fluid at medium temperature";
      final parameter Modelica.SIunits.Density d_cond=
        TILMedia.LiquidFunctions.density_Txi(sim.liquidType3, T_low)
        "Fixed value for desnity of condenser's heat transfer fluid at low temperature";

      //
      // Definition of system information manager
      //
      inner TIL.SystemInformationManager sim(
        redeclare TILMedia.LiquidTypes.TILMedia_Water liquidType1,
        redeclare TILMedia.VLEFluidTypes.TILMedia_Water vleFluidType1,
        redeclare TILMedia.LiquidTypes.TILMedia_Water liquidType2,
        redeclare TILMedia.LiquidTypes.TILMedia_Water liquidType3)
        "System Information Manager"
        annotation (Placement(transformation(extent={{80,80},{100,100}})));

      //
      // Definition of model
      //
      Geometry.CalcGeometry_FinnedTubedHeatExchanger
        geometry_finnedTubeAdsorberHeatExchanger(
        final n_tube=10,
        final d_inner=0.010,
        final t_wall=0.001,
        final l_tube=0.5,
        final l_tube_wFins=l_tube_wFins,
        final n_fin_outer=n_fin_outer,
        final t_fin_outer=t_fin_outer,
        final h_fin_outer=h_fin_outer,
        final rho_hx=2700,
        final c_hx=920,
        final lambda_hx=215,
        final rho_hx_fluid=1000,
        final c_hx_fluid=4200,
        final rho_bulk=rho_bulk,
        final d_sorbent=d_sorbent,
        final alpha=alpha)
        "Parameter model that calculates all parameters of a finned-tube adsorber heat exchanger"
        annotation (Placement(transformation(extent={{-100,60},{-60,100}})));

      Applications.AdsorptionHeatTransformer.TwoBedAdsorptionHeatTransformer_MR
        twoBedAdHT(
        final vleType=sim.vleFluidType1,
        liquidType_adsorber=sim.liquidType2,
        redeclare final model WallMaterial_adsorber =
            TILMedia.SolidTypes.TILMedia_Aluminum,
        final liquidType_evap=sim.liquidType1,
        redeclare final model WallMaterial_evap =
            TILMedia.SolidTypes.TILMedia_Copper,
        final liquidType_cond=sim.liquidType3,
        redeclare final model WallMaterial_cond =
            TILMedia.SolidTypes.TILMedia_Copper,
        final nCells_wall_evap=twoBedAdHT.nCells_liquid_evap,
        final nCells_liquid_evap=10,
        final volumeVLE_evap(displayUnit="l") = 0.003,
        final areaVLE_evap=0.051,
        redeclare final Geometry.PhDThesis_Lanzerath_evp evpGeometry(final
            length=2.31*scale_evap),
        redeclare final model VLESideHeatTransferModel_evap =
            Components.HeatTransfers.HeatTransferPhenomena.ConstantAlphaA (
              final constantAlphaA=alphaA_evp),
        final balancingWallElement_evap=TransHeat.Internals.Types.BalancingWallElement.NS,

        redeclare final model HeatTransferModel_NS_evap =
            WillBeRemoved.Gas.Wall.LambdaCircular_GeometryBased,
        redeclare final model HeatTransferModel_WE_evap =
            WillBeRemoved.Gas.Wall.ConstantR (final constantR=1e12),
        redeclare final model TubeSideHeatTransferModel_evap =
            Components.HeatExchangers.TransportPhenomena.HeatTransfer.Liquid.SiederTate
            (final SiederTateConstant=0.05),
        redeclare final model PressureDropModel_evap =
            Components.HeatExchangers.TransportPhenomena.PressureDrop.Liquid.ZeroPressureDrop,

        final nCells_sorbent_adsorber=1,
        final nCells_wall_adsorber=20,
        final nCells_liquid_adsorber=20,
        final adsorberGeometry(
          final d_inner_hx=if use_LanzerathAdsorber then
              adsorberGeometryLanzerath.d_inner_hx else
              geometry_finnedTubeAdsorberHeatExchanger.d_inner,
          final d_outer_hx=if use_LanzerathAdsorber then
              adsorberGeometryLanzerath.d_outer_hx else
              geometry_finnedTubeAdsorberHeatExchanger.d_outer,
          final length_hx=if use_LanzerathAdsorber then
              adsorberGeometryLanzerath.length_hx else
              geometry_finnedTubeAdsorberHeatExchanger.l_hx,
          final length_heatTransfer_hx=if use_LanzerathAdsorber then
              adsorberGeometryLanzerath.length_heatTransfer_hx else
              geometry_finnedTubeAdsorberHeatExchanger.n_tube*
              geometry_finnedTubeAdsorberHeatExchanger.l_tube_wFins,
          final nParallelTubes_hx=1,
          final wallVolume_hx=if use_LanzerathAdsorber then
              adsorberGeometryLanzerath.wallVolume_hx else
              geometry_finnedTubeAdsorberHeatExchanger.m_hx/
              geometry_finnedTubeAdsorberHeatExchanger.rho_hx),
        final m_sorbent=m_sorbent,
        final c_sorbent=1000,
        redeclare final model WorkingPair = WorkingPair (final
              use_CharCurveLimiter=true, final A_min=0),
        redeclare final model MassTransfer_portA_adsorber =
            Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_Glueckauf
            (
            final m_sorbent=m_sorbent/twoBedAdHT.nCells_sorbent_adsorber,
            final r_sorbent=if use_LanzerathAdsorber then 0.00045 else
                d_sorbent/2,
            final D=D_des),
        redeclare final model MassTransfer_portB_adsorber =
            Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_Glueckauf
            (
            final m_sorbent=m_sorbent/twoBedAdHT.nCells_sorbent_adsorber,
            final r_sorbent=if use_LanzerathAdsorber then 0.00045 else
                d_sorbent/2,
            final D=D_ads),
        redeclare final model MassTransfer_portMR_adsorber =
            Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_Glueckauf
            (
            final m_sorbent=m_sorbent/twoBedAdHT.nCells_sorbent_adsorber,
            final r_sorbent=if use_LanzerathAdsorber then 0.00045 else
                d_sorbent/2,
            final D=D_MR),
        final balancingWallElement_adsorber=TransHeat.Internals.Types.BalancingWallElement.NS,

        redeclare final model WorkingPairHeatTransfer_adsorber =
            Components.HeatTransfers.HeatTransferPhenomena.ConstantAlphaA (
              final constantAlphaA=alphaA_adsorber),
        redeclare final model WallHeatTransferModel_NS_adsorber =
            WillBeRemoved.Gas.Wall.LambdaCircular_GeometryBased,
        redeclare final model WallHeatTransferModel_WE_adsorber =
            WillBeRemoved.Gas.Wall.ConstantR (final constantR=1e12),
        redeclare final model TubeSideHeatTransferModel_adsorber =
            Components.HeatExchangers.TransportPhenomena.HeatTransfer.Liquid.SiederTate
            (final SiederTateConstant=0.033885),
        redeclare final model PressureDropModel_adsorber =
            Components.HeatExchangers.TransportPhenomena.PressureDrop.Liquid.ZeroPressureDrop,

        TInitial_adsorber=T_med_start,
        xInitial=0.1,
        TInitial_wallCell1_adsorber=T_med_start,
        TInitial_wallCellN_adsorber=T_med_start,
        TInitial_liquidCell1_adsorber=T_med_start,
        TInitial_liquidCellN_adsorber=T_med_start,
        final nCells_wall_cond=twoBedAdHT.nCells_liquid_cond,
        final nCells_liquid_cond=10,
        final volumeVLE_cond(displayUnit="l") = 0.003373677811,
        final areaVLE_cond=9.503317777e-3,
        redeclare final Geometry.PhDThesis_Lanzerath_cond condGeometry(final
            length=4.55*scale_cond),
        redeclare final model VLESideHeatTransferModel_cond =
            Components.HeatTransfers.HeatTransferPhenomena.ConstantAlphaA (
              final constantAlphaA=alphaA_cond),
        final balancingWallElement_cond=TransHeat.Internals.Types.BalancingWallElement.NS,

        redeclare final model HeatTransferModel_NS_cond =
            WillBeRemoved.Gas.Wall.LambdaCircular_GeometryBased,
        redeclare final model HeatTransferModel_WE_cond =
            WillBeRemoved.Gas.Wall.ConstantR (final constantR=1e12),
        redeclare final model TubeSideHeatTransferModel_cond =
            Components.HeatExchangers.TransportPhenomena.HeatTransfer.Liquid.Schmidt
            (final coilDiameter=0.05),
        redeclare final model PressureDropModel_cond =
            Components.HeatExchangers.TransportPhenomena.PressureDrop.Liquid.ZeroPressureDrop,

        TInitial_VLE_evap=T_med_start,
        TInitial_wallCell1_evap=T_med_start,
        TInitial_wallCellN_evap=T_med_start,
        TInitial_liquidCell1_evap=T_med_start,
        TInitial_liquidCellN_evap=T_med_start,
        TInitial_VLE_cond=T_low_start,
        TInitial_wallCell1_cond=T_low_start,
        TInitial_wallCellN_cond=T_low_start,
        TInitial_liquidCell1_cond=T_low_start,
        TInitial_liquidCellN_cond=T_low_start)
        "Model of the two-bed adsorption heat transformer"
        annotation (Placement(transformation(extent={{-20,-20},{20,20}})));

      //
      // Definition of boundaries
      //
    protected
      Modelica.Blocks.Sources.RealExpression indicator_valveEvap_ads1(y=
            openEvaporator_ads1) "Input for status of evaporator-adsorber1 valve"
        annotation (Placement(transformation(
            extent={{-10,-10},{10,10}},
            rotation=90,
            origin={-24,-50})));
      Modelica.Blocks.Sources.RealExpression indicator_valveCond_ads1(y=
            openCondenser_ads1) "Input for status of adsorber1-condenser valve"
        annotation (Placement(transformation(
            extent={{-10,10},{10,-10}},
            rotation=90,
            origin={-16,-50})));
      Modelica.Blocks.Sources.RealExpression indicator_T_ads1(y=T_input_ads1)
        "Input for inlet temperature of adsorber 1"
        annotation (Placement(transformation(extent={{-100,-6},{-80,-26}})));
      Modelica.Blocks.Sources.RealExpression indicator_m_flow_ads1(y=if noEvent(
            openEvaporator_ads1 >= 0.5) then -V_input_ads1*d_ads_hot*V_flow_ads else -
            V_input_ads1*d_ads_med*V_flow_ads) "Input for inlet mass flow rate of adsorber 1"
        annotation (Placement(transformation(extent={{-100,-14},{-80,6}})));

      Modelica.Blocks.Sources.RealExpression indicator_valveEvap_ads2(y=
            openEvaporator_ads2) "Input for status of evaporator-adsorber2 valve"
        annotation (Placement(transformation(
            extent={{-10,10},{10,-10}},
            rotation=90,
            origin={24,-50})));
      Modelica.Blocks.Sources.RealExpression indicator_valveCond_ads2(y=
            openCondenser_ads2) "Input for status of adsorber2-condenser valve"
        annotation (Placement(transformation(
            extent={{-10,-10},{10,10}},
            rotation=90,
            origin={16,-50})));
      Modelica.Blocks.Sources.RealExpression indicator_T_ads2(y=T_input_ads2)
        "Input for inlet temperature of adsorber 2"
        annotation (Placement(transformation(extent={{100,-6},{80,-26}})));
      Modelica.Blocks.Sources.RealExpression indicator_m_flow_ads2(y=if noEvent(
            openEvaporator_ads2 >= 0.5) then -V_input_ads2*d_ads_hot*V_flow_ads else -
            V_input_ads2*d_ads_med*V_flow_ads) "Input for inlet mass flow rate of adsorber 2"
        annotation (Placement(transformation(extent={{100,-14},{80,6}})));

      Modelica.Blocks.Sources.RealExpression indicator_valveMR(y=
            openMassRecoveryValves)
            "Input for status of adsorber1-adsorber2 valve"
        annotation (Placement(transformation(
            extent={{-10,-10},{10,10}},
            rotation=90,
            origin={0,-84})));

      WillBeRemoved.LiquidBoundary liquidBoundaryOutlet_evap(
        boundaryType=TransHeat.Internals.Types.Boundary.Pressure,
        use_h=false,
        T=T_med,
        liquidType=sim.liquidType1) "Fluid properties at outlet port of evaporator"
        annotation (Placement(transformation(extent={{44,-30},{36,-10}})));
      WillBeRemoved.LiquidBoundary liquidBoundaryInlet_evap(
        boundaryType=TransHeat.Internals.Types.Boundary.MassFlow,
        use_h=false,
        m_flow=-d_evap*V_flow_evp*scale_evap,
        T=T_med,
        liquidType=sim.liquidType1) "Fluid properties at inlet port of evaporator"
        annotation (Placement(transformation(extent={{-44,-30},{-36,-10}})));

      WillBeRemoved.LiquidBoundary liquidBoundaryInlet_cond(
        boundaryType=TransHeat.Internals.Types.Boundary.MassFlow,
        use_h=false,
        m_flow=-d_cond*V_flow_cond*scale_cond,
        T=T_low,
        liquidType=sim.liquidType3) "Fluid properties at inlet port of condenser"
        annotation (Placement(transformation(extent={{-44,30},{-36,10}})));
      WillBeRemoved.LiquidBoundary liquidBoundaryOutlet_cond(
        boundaryType=TransHeat.Internals.Types.Boundary.Pressure,
        use_h=false,
        T=T_low,
        liquidType=sim.liquidType3) "Fluid properties at outlet port of condenser"
        annotation (Placement(transformation(extent={{44,30},{36,10}})));

      WillBeRemoved.LiquidBoundary liquidBoundaryInlet_ads1(
        boundaryType=TransHeat.Internals.Types.Boundary.MassFlow,
        use_h=false,
        use_mFlowInput=true,
        use_TInput=true,
        liquidType=sim.liquidType2) "Fluid properties at inlet port of adsorber 1"
        annotation (Placement(transformation(extent={{-64,-20},{-56,0}})));
      WillBeRemoved.LiquidBoundary liquidBoundaryOutlet_ads1(
        boundaryType=TransHeat.Internals.Types.Boundary.Pressure,
        use_h=false,
        p=1000000,
        use_TInput=false,
        T=T_med,
        liquidType=sim.liquidType2) "Fluid properties at outlet port of adsorber 1"
        annotation (Placement(transformation(extent={{-64,20},{-56,0}})));

      WillBeRemoved.LiquidBoundary liquidBoundaryInlet_ads2(
        boundaryType=TransHeat.Internals.Types.Boundary.MassFlow,
        use_h=false,
        use_mFlowInput=true,
        use_TInput=true,
        liquidType=sim.liquidType2) "Fluid properties at inlet port of adsorber 2"
        annotation (Placement(transformation(extent={{64,-20},{56,0}})));
      WillBeRemoved.LiquidBoundary liquidBoundaryOutlet_ads2(
        boundaryType=TransHeat.Internals.Types.Boundary.Pressure,
        use_h=false,
        p=1000000,
        use_TInput=false,
        T=T_med,
        liquidType=sim.liquidType2) "Fluid properties at outlet port of adsorber 2"
        annotation (Placement(transformation(extent={{64,20},{56,0}})));

      //
      // Definition of variables
      //
    public
      Real aux = Q_flow_E * COP_min * T_amb * T_low * T_med * T_hot * l_tube_wFins
        "Auxillary variable to see COP_min and fin_pich in MoBA MUSCOD";

      Modelica.SIunits.Energy Q_E(start=0)
        "Integrated heat flow of evaporator";
      Modelica.SIunits.Energy Q_A1(start=0)
        "Integrated heat flow of adsorber 1";
      Modelica.SIunits.Energy Q_A2(start=0)
        "Integrated heat flow of adsorber 2";
      Modelica.SIunits.Energy Q_C(start=0)
        "Integrated heat flow of condenser";

      Modelica.SIunits.Energy Q_A1_input(start=0)
        "Provided energy to adsorber 1 for desorption";
      Modelica.SIunits.Energy Q_A2_input(start=0)
        "Provided energy to adsorber 2 for desorption";
      Modelica.SIunits.Energy Q_A1_use(start=0)
        "Useful energy provided by adsorber 1 during adsorption";
      Modelica.SIunits.Energy Q_A2_use(start=0)
        "Useful energy provided by adsorber 2 during adsorption";

      Real Q_A_SHP_sor(unit="J/kg", start=0)
        "Integrated useful heat flow of adsorber for SHP_sor";
      Real Q_A_SHP_sor_ads(unit="J/kg", start=0)
        "Integrated useful heat flow of adsorber for SHP_sor_ads";
      Real Q_A_SHP_sor_ads_evp_cond(unit="J/kg", start=0)
        "Integrated useful heat flow of adsorber for SHP_sor_ads_evp_cond";

      Modelica.SIunits.Energy E_E(start=0)
        "Integrated exergy flow of evaporator";
      Modelica.SIunits.Energy E_A1(start=0)
        "Integrated exergy flow of adsorber 1";
      Modelica.SIunits.Energy E_A2(start=0)
        "Integrated exergy flow of adsorber 2";
      Modelica.SIunits.Energy E_C(start=0)
        "Integrated exergy flow of condenser";

      Modelica.SIunits.Energy E_A1_input(start=0)
        "Provided exergy to adsorber 1 for desorption";
      Modelica.SIunits.Energy E_A2_input(start=0)
        "Provided exergy to adsorber 2 for desorption";
      Modelica.SIunits.Energy E_A1_use(start=0)
        "Useful exergy provided by adsorber 1 during adsorption";
      Modelica.SIunits.Energy E_A2_use(start=0)
        "Useful exergy provided by adsorber 2 during adsorption";

      Real COP(unit="J/J") = (Q_A1_use + Q_A2_use) /
        (Q_A1_input+Q_A2_input+Q_E+Modelica.Constants.small)
        "Coefficient of performance";

      Real SHP_sor(unit="W/kg") = (Q_A1_use + Q_A2_use) /
        ((Modelica.Constants.small + time) * (2*m_sorbent))
        "Specific heating power";
      Real SHP_sor_ads(unit="W/kg") = (Q_A1_use + Q_A2_use)/
        ((Modelica.Constants.small + time)*(2*m_sorbent +
        sum(twoBedAdHT.adsorberBed1.heatExchanger.wallCell.mass) +
        sum(twoBedAdHT.adsorberBed2.heatExchanger.wallCell.mass)))
        "Specific heating power";
      Real SHP_sor_ads_evp_cond(unit="W/kg") = (Q_A1_use + Q_A2_use)/
        ((Modelica.Constants.small + time)*(2*m_sorbent +
        sum(twoBedAdHT.adsorberBed1.heatExchanger.wallCell.mass) +
        sum(twoBedAdHT.adsorberBed2.heatExchanger.wallCell.mass) +
        sum(twoBedAdHT.evaporator.tube.wallCell.mass) +
        sum(twoBedAdHT.condenser.tube.wallCell.mass)))
        "Specific heating power";

      Real SHP_sor_state(unit="W/kg") = Q_A_SHP_sor /
        (Modelica.Constants.small + time)
        "Specific cooling power";
      Real SHP_sor_ads_state(unit="W/kg") = Q_A_SHP_sor_ads/
        (Modelica.Constants.small + time)
        "Specific heating power";
      Real SHP_sor_ads_evp_cond_state(unit="W/kg") = Q_A_SHP_sor_ads_evp_cond/
        (Modelica.Constants.small + time)
        "Specific heating power";

      Real COP_ex(unit="J/J") = (E_A1_use+E_A1_use) /
        (E_A1_input+E_A2_input+E_E+Modelica.Constants.small)
        "Exergy coefficient of performance";

      //
      // Definition of outputs
      //
      output Modelica.SIunits.HeatFlowRate Q_flow_E=
        twoBedAdHT.evaporator.tube.portA.m_flow*(
        twoBedAdHT.evaporator.tube.liquidA.h-twoBedAdHT.evaporator.tube.liquidB.h)
        "Evaporator heat flow rate: Positive value = From liquid into wall"
        annotation (Dialog(
          tab="General",
          group="Outputs",
          enable=false));

      output Modelica.SIunits.HeatFlowRate Q_flow_A1=
        twoBedAdHT.adsorberBed1.heatExchanger.portA.m_flow*(
        twoBedAdHT.adsorberBed1.heatExchanger.liquidA.h-
        twoBedAdHT.adsorberBed1.heatExchanger.liquidB.h)
        "Heat flow rate of adsorber 1: Positive value = From liquid into wall"
        annotation (Dialog(
          tab="General",
          group="Outputs",
          enable=false));

      output Modelica.SIunits.HeatFlowRate Q_flow_A2=
        twoBedAdHT.adsorberBed2.heatExchanger.portA.m_flow*(
        twoBedAdHT.adsorberBed2.heatExchanger.liquidA.h-
        twoBedAdHT.adsorberBed2.heatExchanger.liquidB.h)
        "Heat flow rate of adsorber 2: Positive value = From liquid into wall"
        annotation (Dialog(
          tab="General",
          group="Outputs",
          enable=false));

      output Modelica.SIunits.HeatFlowRate Q_flow_C=
        twoBedAdHT.condenser.tube.portA.m_flow*(
        twoBedAdHT.condenser.tube.liquidB.h-twoBedAdHT.condenser.tube.liquidA.h)
        "Condenser heat flow rate: Positive value = From wall into liquid"
        annotation (Dialog(
          tab="General",
          group="Outputs",
          enable=false));

      output Modelica.SIunits.HeatFlowRate Q_flow_A1_input=
        if noEvent((twoBedAdHT.adsorberBed1.heatExchanger.liquidB.h
         <twoBedAdHT.adsorberBed1.heatExchanger.liquidA.h)  and
         (openCondenser_ads1 >= 0.5))
         then Q_flow_A1 else 0
        "Heat flow rate of adsorber 1: Positive value = From liquid into wall"
        annotation (Dialog(
          tab="General",
          group="Outputs",
          enable=false));

      output Modelica.SIunits.HeatFlowRate Q_flow_A2_input=
        if noEvent((twoBedAdHT.adsorberBed2.heatExchanger.liquidB.h
         <twoBedAdHT.adsorberBed2.heatExchanger.liquidA.h)  and
         (openCondenser_ads2 >= 0.5))
         then Q_flow_A2 else 0
        "Heat flow rate of adsorber 2: Positive value = From liquid into wall"
        annotation (Dialog(
          tab="General",
          group="Outputs",
          enable=false));

      output Modelica.SIunits.HeatFlowRate Q_flow_A1_use=
        if noEvent((twoBedAdHT.adsorberBed1.heatExchanger.liquidB.h
         >twoBedAdHT.adsorberBed1.heatExchanger.liquidA.h)  and
         (openEvaporator_ads1 >= 0.5))
         then -Q_flow_A1 else 0
        "Heat flow rate of adsorber 1: Positive value = From wall into liquid"
        annotation (Dialog(
          tab="General",
          group="Outputs",
          enable=false));

      output Modelica.SIunits.HeatFlowRate Q_flow_A2_use=
        if noEvent((twoBedAdHT.adsorberBed2.heatExchanger.liquidB.h
         >twoBedAdHT.adsorberBed2.heatExchanger.liquidA.h)  and
         (openEvaporator_ads2 >= 0.5))
         then -Q_flow_A2 else 0
        "Heat flow rate of adsorber 2: Positive value = From wall into liquid"
        annotation (Dialog(
          tab="General",
          group="Outputs",
          enable=false));

      output Modelica.SIunits.HeatFlowRate E_flow_E=
        twoBedAdHT.evaporator.tube.portA.m_flow*(
        twoBedAdHT.evaporator.tube.liquidA.h -
        twoBedAdHT.evaporator.tube.liquidB.h - T_amb*(
        twoBedAdHT.evaporator.tube.liquidA.s -
        twoBedAdHT.evaporator.tube.liquidB.s))
        "Evaporator exergy flow rate: Positive value = From liquid into wall"
        annotation (Dialog(
          tab="General",
          group="Outputs",
          enable=false));

      output Modelica.SIunits.HeatFlowRate E_flow_A1=
        twoBedAdHT.adsorberBed1.heatExchanger.portA.m_flow*(
        twoBedAdHT.adsorberBed1.heatExchanger.liquidA.h -
        twoBedAdHT.adsorberBed1.heatExchanger.liquidB.h - T_amb*(
        twoBedAdHT.adsorberBed1.heatExchanger.liquidA.s -
        twoBedAdHT.adsorberBed1.heatExchanger.liquidB.s))
        "Exergy flow rate of adsorber 1: Positive value = From liquid into wall"
        annotation (Dialog(
          tab="General",
          group="Outputs",
          enable=false));

      output Modelica.SIunits.HeatFlowRate E_flow_A2=
        twoBedAdHT.adsorberBed2.heatExchanger.portA.m_flow*(
        twoBedAdHT.adsorberBed2.heatExchanger.liquidA.h -
        twoBedAdHT.adsorberBed2.heatExchanger.liquidB.h - T_amb*(
        twoBedAdHT.adsorberBed2.heatExchanger.liquidA.s -
        twoBedAdHT.adsorberBed2.heatExchanger.liquidB.s))
        "Exergy flow rate of adsorber 2: Positive value = From liquid into wall"
        annotation (Dialog(
          tab="General",
          group="Outputs",
          enable=false));

      output Modelica.SIunits.HeatFlowRate E_flow_C=
        twoBedAdHT.condenser.tube.portA.m_flow*(
        twoBedAdHT.condenser.tube.liquidB.h -
        twoBedAdHT.condenser.tube.liquidA.h - T_amb*(
        twoBedAdHT.condenser.tube.liquidA.s -
        twoBedAdHT.condenser.tube.liquidB.s))
        "Condenser exergy flow rate: Positive value = From wall into liquid"
        annotation (Dialog(
          tab="General",
          group="Outputs",
          enable=false));

      output Modelica.SIunits.HeatFlowRate E_flow_A1_input=
        if noEvent((twoBedAdHT.adsorberBed1.heatExchanger.liquidB.h
         < twoBedAdHT.adsorberBed1.heatExchanger.liquidA.h) and
         (openCondenser_ads1 >= 0.5))
         then E_flow_A1 else 0
        "Exergy flow rate of adsorber 1: Positive value = From liquid into wall"
        annotation (Dialog(
          tab="General",
          group="Outputs",
          enable=false));

      output Modelica.SIunits.HeatFlowRate E_flow_A2_input=
        if noEvent((twoBedAdHT.adsorberBed2.heatExchanger.liquidB.h
         < twoBedAdHT.adsorberBed2.heatExchanger.liquidA.h) and
         (openCondenser_ads2 >= 0.5))
         then E_flow_A2 else 0
        "Exergy flow rate of adsorber 2: Positive value = From liquid into wall"
        annotation (Dialog(
          tab="General",
          group="Outputs",
          enable=false));

      output Modelica.SIunits.HeatFlowRate E_flow_A1_use=
        if noEvent((twoBedAdHT.adsorberBed1.heatExchanger.liquidB.h
         > twoBedAdHT.adsorberBed1.heatExchanger.liquidA.h) and
         (openEvaporator_ads1 >= 0.5))
         then -E_flow_A1 else 0
        "Exergy flow rate of adsorber 1: Positive value = From wall into liquid"
        annotation (Dialog(
          tab="General",
          group="Outputs",
          enable=false));

      output Modelica.SIunits.HeatFlowRate E_flow_A2_use=
        if noEvent((twoBedAdHT.adsorberBed2.heatExchanger.liquidB.h
         > twoBedAdHT.adsorberBed2.heatExchanger.liquidA.h) and
         (openEvaporator_ads2 >= 0.5))
         then -E_flow_A2 else 0
        "Exergy flow rate of adsorber 2: Positive value = From wall into liquid"
        annotation (Dialog(
          tab="General",
          group="Outputs",
          enable=false));

    equation
      //
      // Calculation of energies
      //
      der(Q_E) = Q_flow_E;
      der(Q_A1) = Q_flow_A1;
      der(Q_A2) = Q_flow_A2;
      der(Q_C) = Q_flow_C;

      der(Q_A1_input) = Q_flow_A1_input;
      der(Q_A2_input) = Q_flow_A2_input;
      der(Q_A1_use) = Q_flow_A1_use;
      der(Q_A2_use) = Q_flow_A2_use;

      der(E_E) = E_flow_E;
      der(E_A1) = E_flow_A1;
      der(E_A2) = E_flow_A2;
      der(E_C) = E_flow_C;

      der(E_A1_input) = E_flow_A1_input;
      der(E_A2_input) = E_flow_A2_input;
      der(E_A1_use) = E_flow_A1_use;
      der(E_A2_use) = E_flow_A2_use;

      der(Q_A_SHP_sor) = (Q_flow_A1_use+Q_flow_A2_use)/(2*m_sorbent);
      der(Q_A_SHP_sor_ads) =(Q_flow_A1_use+Q_flow_A2_use)/(2*m_sorbent +
        sum(twoBedAdHT.adsorberBed1.heatExchanger.wallCell.mass) +
        sum(twoBedAdHT.adsorberBed2.heatExchanger.wallCell.mass));
      der(Q_A_SHP_sor_ads_evp_cond) =(Q_flow_A1_use+Q_flow_A2_use)/(2*m_sorbent +
        sum(twoBedAdHT.adsorberBed1.heatExchanger.wallCell.mass) +
        sum(twoBedAdHT.adsorberBed2.heatExchanger.wallCell.mass) +
        sum(twoBedAdHT.evaporator.tube.wallCell.mass) +
        sum(twoBedAdHT.condenser.tube.wallCell.mass));

      //
      // Connections
      //
      connect(liquidBoundaryInlet_evap.port,twoBedAdHT. portA_evap) annotation (
          Line(
          points={{-40,-20},{-30,-20},{-30,-14},{-17.6,-14}},
          color={0,170,238},
          thickness=0.5));
      connect(twoBedAdHT.portB_evap, liquidBoundaryOutlet_evap.port) annotation (
          Line(
          points={{17.6,-14},{30,-14},{30,-20},{40,-20}},
          color={0,170,238},
          thickness=0.5));
      connect(liquidBoundaryInlet_cond.port,twoBedAdHT. portA_cond) annotation (
          Line(
          points={{-40,20},{-30,20},{-30,14},{-17.6,14}},
          color={0,170,238},
          thickness=0.5));
      connect(twoBedAdHT.portB_cond, liquidBoundaryOutlet_cond.port) annotation (
          Line(
          points={{17.6,14},{30,14},{30,20},{40,20}},
          color={0,170,238},
          thickness=0.5));
      connect(liquidBoundaryInlet_ads1.port, twoBedAdHT.portA_bed1) annotation (
          Line(
          points={{-60,-10},{-40,-10},{-40,-2},{-18,-2}},
          color={0,170,238},
          thickness=0.5));
      connect(twoBedAdHT.portB_bed1, liquidBoundaryOutlet_ads1.port) annotation (
          Line(
          points={{-18,2},{-40,2},{-40,10},{-60,10}},
          color={0,170,238},
          thickness=0.5));
      connect(liquidBoundaryInlet_ads2.port, twoBedAdHT.portA_bed2) annotation (
          Line(
          points={{60,-10},{40,-10},{40,-2},{18,-2}},
          color={0,170,238},
          thickness=0.5));
      connect(twoBedAdHT.portB_bed2, liquidBoundaryOutlet_ads2.port) annotation (
          Line(
          points={{18,2},{40,2},{40,10},{60,10}},
          color={0,170,238},
          thickness=0.5));

      connect(indicator_T_ads1.y, liquidBoundaryInlet_ads1.T_input) annotation (Line(
            points={{-79,-16},{-72,-16},{-72,-10},{-60.48,-10}},
                                                              color={0,0,127}));
      connect(indicator_m_flow_ads1.y, liquidBoundaryInlet_ads1.m_flow_input)
        annotation (Line(points={{-79,-4},{-72,-4},{-72,-7},{-60.48,-7}},
                                                                       color={0,0,127}));
      connect(indicator_valveEvap_ads1.y, twoBedAdHT.adsorber1_evap) annotation (
          Line(points={{-24,-39},{-24,-28},{-8,-28},{-8,-22}}, color={0,0,127}));
      connect(indicator_valveCond_ads1.y, twoBedAdHT.adsorber1_cond) annotation (
          Line(points={{-16,-39},{-16,-30},{-4,-30},{-4,-22}},
                                                           color={0,0,127}));
      connect(twoBedAdHT.adsorber2_cond, indicator_valveCond_ads2.y) annotation (
          Line(points={{4,-22},{4,-30},{16,-30},{16,-39}}, color={0,0,127}));
      connect(twoBedAdHT.adsorber2_evap, indicator_valveEvap_ads2.y) annotation (
          Line(points={{8,-22},{8,-28},{24,-28},{24,-39}}, color={0,0,127}));
      connect(indicator_m_flow_ads2.y, liquidBoundaryInlet_ads2.m_flow_input)
        annotation (Line(points={{79,-4},{72,-4},{72,-7},{60.48,-7}},
                                                                   color={0,0,127}));
      connect(indicator_T_ads2.y, liquidBoundaryInlet_ads2.T_input) annotation (Line(
            points={{79,-16},{72,-16},{72,-10},{60.48,-10}},
                                                          color={0,0,127}));
      connect(indicator_valveMR.y, twoBedAdHT.adsorbers_MR)
        annotation (Line(points={{0,-73},{0,-22}}, color={0,0,127}));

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
Transforner"),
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
    end TwoBedAdHT_MR_8Phases_SG_Water_MUSCOD;
  end MUSCOD;

  model OneBedAdHT_2Phases_SG_Water
    "One-bed adsorption heat transformer using working pair silica gel / water"

    //
    // Definition of parameters
    //
    parameter Boolean use_LanzerathAdsorber = true
      "= true, if adsorber is used from Lanzerath; otherwise, use finned-tube adsorber heat exchanger";

    parameter Real n_fin_outer=400
      "Number of fins";
    parameter Modelica.SIunits.Length t_fin_outer=0.12/1000
      "Thickness of fins: Production possible down to 0.12 mm";
    parameter Modelica.SIunits.Length h_fin_outer=5/1000
      "Length of fins: Pitch between two core tubes is d_outer * h_fin_outer";

    parameter Real scale_cond = 1
      "Factor to scale condenser";
    parameter Real scale_evap = 1
      "Factor to scale evaporator";

    parameter Modelica.SIunits.Temperature T_amb=298.15
      "Start value for low-temperature level";
    parameter Modelica.SIunits.Temperature T_low=298.15
      "Start value for low-temperature level";
    parameter Modelica.SIunits.Temperature T_med=358.15
      "Start value for medium-temperature level";
    parameter Modelica.SIunits.Temperature T_hot=388.15
      "Start value for hot-temperature level";

    parameter Modelica.SIunits.Time t_ads = 500
      "Overall adsorption time";
    parameter Modelica.SIunits.Time t_des = 500
      "Overall desorption time";
    final parameter Modelica.SIunits.Time t_cycle = t_ads + t_des
      "Cycle time";

    //
    // Definition of models
    //
    MUSCOD.OneBedAdHT_2Phases_SG_Water_MUSCOD AdHT(
      use_LanzerathAdsorber=use_LanzerathAdsorber,
      T_amb=T_amb,
      T_low=T_low,
      T_med=T_med,
      T_hot=T_hot,
      T_input_ads=cycleController.T_A,
      openEvaporator=cycleController.openEvaporator,
      openCondenser=cycleController.openCondenser,
      scale_cond=scale_cond,
      scale_evap=scale_evap,
      n_fin_outer=n_fin_outer,
      t_fin_outer=t_fin_outer,
      h_fin_outer=h_fin_outer,
      simulate_with_Dymola=true,
      Q_E(fixed=true),
      Q_C(fixed=true),
      Q_A(fixed=true),
      Q_A_input(fixed=true),
      Q_A_use(fixed=true),
      Q_A_SHP_sor(fixed=true),
      Q_A_SHP_sor_ads(fixed=true),
      Q_A_SHP_sor_ads_evp_cond(fixed=true),
      E_E(fixed=true),
      E_C(fixed=true),
      E_A(fixed=true),
      E_A_input(fixed=true),
      E_A_use(fixed=true))
      "Model of the one-bed adsorption heat transformer"
      annotation (Placement(transformation(extent={{20,-20},{60,20}})));

    Components.Controller.PhaseTimeController.AdsorptionHeatTransformer.OneBedlAdsorptionHeatTransformer_2Phases_CycleCount
      cycleController(
      T_low=T_low,
      T_medium=T_med,
      T_hot=T_hot,
      t_ads=t_ads,
      t_des=t_des) "Model of the cycle controller"
      annotation (Placement(transformation(extent={{-60,-20},{-20,20}})));

    //
    // For dymola optimization
    //
    Integer integrate(start=0)
      " = 1, if ready for integration";

    Modelica.SIunits.Energy Q_E(start=0, fixed=true)
      "Integrated heat flow of evaporator";
    Modelica.SIunits.Energy Q_A_input(start=0, fixed=true)
      "Provided energy to adsorber for desorption";
    Modelica.SIunits.Energy Q_A_use(start=0, fixed=true)
      "Provided usful energy of adsorber during adsorption";

    Modelica.SIunits.Energy E_E(start=0, fixed=true)
      "Integrated exergy flow of evaporator";
    Modelica.SIunits.Energy E_A_input(start=0, fixed=true)
      "Provided exergy to adsorber for desorption";
    Modelica.SIunits.Energy E_A_use(start=0, fixed=true)
      "Provided usful exergy of adsorber during adsorption";

    Real COP(unit="J/J") = -Q_A_use /
      (Q_A_input+Q_E+Modelica.Constants.small)
      "Coefficient of performance";
    Real COP_ex(unit="J/J") = -E_A_use /
      (E_A_input+E_E+Modelica.Constants.small)
      "Exergy coefficient of performance";
    Real SHP_sor(unit="W/kg") = -Q_A_use/
      ((t_cycle)*(AdHT.m_sorbent))
      "Specific heating power";
    Real SHP_sor_ads(unit="W/kg") = -Q_A_use/
      ((t_cycle)*(AdHT.m_sorbent +
      sum(AdHT.oneBedAdHT.adsorberBed.heatExchanger.wallCell.mass)))
      "Specific heating power";
    Real SHP_sor_ads_evp_cond(unit="W/kg") = -Q_A_use/
      ((t_cycle)*(AdHT.m_sorbent +
      sum(AdHT.oneBedAdHT.adsorberBed.heatExchanger.wallCell.mass) +
      sum(AdHT.oneBedAdHT.evaporator.tube.wallCell.mass) +
      sum(AdHT.oneBedAdHT.condenser.tube.wallCell.mass)))
      "Specific heating power";

  algorithm
    when (cycleController.cou==50) then
      integrate :=1;
    end when;
    when not (cycleController.cou==50) then
      integrate :=0;
    end when;
  equation
    if (integrate==1) then
      der(Q_E) =AdHT.Q_flow_E;
      der(Q_A_input) =AdHT.Q_flow_A_input;
      der(Q_A_use) = AdHT.Q_flow_A_use;
      der(E_E) =AdHT.E_flow_E;
      der(E_A_input) =AdHT.E_flow_A_input;
      der(E_A_use) = AdHT.E_flow_A_use;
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
Chiller"),Line(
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
      experiment(
        StopTime=10000,
        Interval=1,
        Tolerance=1e-05,
        __Dymola_Algorithm="Dassl"));
  end OneBedAdHT_2Phases_SG_Water;

  model OneBedAdHT_4Phases_SG_Water
    "One-bed adsorption heat transformer using working pair silica gel / water"

    //
    // Definition of parameters
    //
    parameter Boolean use_LanzerathAdsorber = true
      "= true, if adsorber is used from Lanzerath; otherwise, use finned-tube adsorber heat exchanger";

    parameter Real n_fin_outer=400
      "Number of fins";
    parameter Modelica.SIunits.Length t_fin_outer=0.12/1000
      "Thickness of fins: Production possible down to 0.12 mm";
    parameter Modelica.SIunits.Length h_fin_outer=5/1000
      "Length of fins: Pitch between two core tubes is d_outer * h_fin_outer";

    parameter Real scale_cond = 1
      "Factor to scale condenser";
    parameter Real scale_evap = 1
      "Factor to scale evaporator";

    parameter Modelica.SIunits.Temperature T_amb=273.15 + 25
      "Start value for ambient level";
    parameter Modelica.SIunits.Temperature T_low=273.15 + 25
      "Start value for low-temperature level";
    parameter Modelica.SIunits.Temperature T_med=273.15 + 85
      "Start value for medium-temperature level";
    parameter Modelica.SIunits.Temperature T_hot=273.15 + 115
      "Start value for hot-temperature level";

    parameter Modelica.SIunits.Time t_ph = 25
      "Adsorption-based pre-heating time";
    parameter Modelica.SIunits.Time t_use = 475
      "Use time";
    parameter Modelica.SIunits.Time t_pc = 25
      "Pre-cooling time for desorption without heat supply";
    parameter Modelica.SIunits.Time t_des = 475
      "Desorption";
    final parameter Modelica.SIunits.Time t_cycle = t_ph+t_use+t_pc+t_des
      "Cycle time";

    //
    // Definition of models
    //
    MUSCOD.OneBedAdHT_4Phases_SG_Water_MUSCOD AdHT(
      use_LanzerathAdsorber=use_LanzerathAdsorber,
      T_amb=T_amb,
      T_low=T_low,
      T_med=T_med,
      T_hot=T_hot,
      T_input_ads=cycleController.T_A,
      V_input_ads=cycleController.V_flow_A,
      openEvaporator=cycleController.openEvaporator,
      openCondenser=cycleController.openCondenser,
      scale_cond=scale_cond,
      scale_evap=scale_evap,
      n_fin_outer=n_fin_outer,
      t_fin_outer=t_fin_outer,
      h_fin_outer=h_fin_outer,
      Q_E(fixed=true),
      Q_C(fixed=true),
      Q_A(fixed=true),
      Q_A_input(fixed=true),
      Q_A_use(fixed=true),
      Q_A_SHP_sor(fixed=true),
      Q_A_SHP_sor_ads(fixed=true),
      Q_A_SHP_sor_ads_evp_cond(fixed=true),
      E_E(fixed=true),
      E_C(fixed=true),
      E_A(fixed=true),
      E_A_input(fixed=true),
      E_A_use(fixed=true))
      "Model of the one-bed adsorption heat transformer"
      annotation (Placement(transformation(extent={{20,-20},{60,20}})));

    Components.Controller.PhaseTimeController.AdsorptionHeatTransformer.OneBedlAdsorptionHeatTransformer_4Phases_CycleCount
      cycleController(
      T_low=T_low,
      T_medium=T_med,
      T_hot=T_hot,
      t_ph=t_ph,
      t_use=t_use,
      t_des=t_des,
      t_pc=t_pc) "Model of the cycle controller"
      annotation (Placement(transformation(extent={{-60,-20},{-20,20}})));

    //
    // For dymola optimization
    //
    Integer integrate(start=0)
      " = 1, if ready for integration";

    Modelica.SIunits.Energy Q_E(start=0, fixed=true)
      "Integrated heat flow of evaporator";
    Modelica.SIunits.Energy Q_A_input(start=0, fixed=true)
      "Provided energy to adsorber for desorption";
    Modelica.SIunits.Energy Q_A_use(start=0, fixed=true)
      "Provided usful energy of adsorber during adsorption";

    Modelica.SIunits.Energy E_E(start=0, fixed=true)
      "Integrated exergy flow of evaporator";
    Modelica.SIunits.Energy E_A_input(start=0, fixed=true)
      "Provided exergy to adsorber for desorption";
    Modelica.SIunits.Energy E_A_use(start=0, fixed=true)
      "Provided usful exergy of adsorber during adsorption";

    Real COP(unit="J/J") = -Q_A_use /
      (Q_A_input+Q_E+Modelica.Constants.small)
      "Coefficient of performance";
    Real COP_ex(unit="J/J") = -E_A_use /
      (E_A_input+E_E+Modelica.Constants.small)
      "Exergy coefficient of performance";
    Real SHP_sor(unit="W/kg") = -Q_A_use/
      ((t_cycle)*(AdHT.m_sorbent))
      "Specific heating power";
    Real SHP_sor_ads(unit="W/kg") = -Q_A_use/
      ((t_cycle)*(AdHT.m_sorbent +
      sum(AdHT.oneBedAdHT.adsorberBed.heatExchanger.wallCell.mass)))
      "Specific heating power";
    Real SHP_sor_ads_evp_cond(unit="W/kg") = -Q_A_use/
      ((t_cycle)*(AdHT.m_sorbent +
      sum(AdHT.oneBedAdHT.adsorberBed.heatExchanger.wallCell.mass) +
      sum(AdHT.oneBedAdHT.evaporator.tube.wallCell.mass) +
      sum(AdHT.oneBedAdHT.condenser.tube.wallCell.mass)))
      "Specific heating power";

  algorithm
    when (cycleController.cou==50) then
      integrate :=1;
    end when;
    when not (cycleController.cou==50) then
      integrate :=0;
    end when;
  equation
    if (integrate==1) then
      der(Q_E) =AdHT.Q_flow_E;
      der(Q_A_input) =AdHT.Q_flow_A_input;
      der(Q_A_use) = AdHT.Q_flow_A_use;
      der(E_E) =AdHT.E_flow_E;
      der(E_A_input) =AdHT.E_flow_A_input;
      der(E_A_use) = AdHT.E_flow_A_use;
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
Chiller"),Line(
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
      experiment(StopTime=10000, __Dymola_Algorithm="Dassl"));
  end OneBedAdHT_4Phases_SG_Water;

  model TwoBedAdHT_6Phases_PHgPD_SG_Water
    "Two-bed adsorption heat transformer using working pair silica gel / water | Pre-heating >= Pre-desorption"

    //
    // Definition of parameters
    //
    parameter Boolean use_LanzerathAdsorber = true
      "= true, if adsorber is used from Lanzerath; otherwise, use finned-tube adsorber heat exchanger";

    parameter Real n_fin_outer=400
      "Number of fins";
    parameter Modelica.SIunits.Length t_fin_outer=0.12/1000
      "Thickness of fins: Production possible down to 0.12 mm";
    parameter Modelica.SIunits.Length h_fin_outer=5/1000
      "Length of fins: Pitch between two core tubes is d_outer * h_fin_outer";

    parameter Real scale_cond = 1
      "Factor to scale condenser";
    parameter Real scale_evap = 1
      "Factor to scale evaporator";

    parameter Modelica.SIunits.Temperature T_amb=273.15 + 25
      "Start value for ambient level";
    parameter Modelica.SIunits.Temperature T_low=273.15 + 25
      "Start value for low-temperature level";
    parameter Modelica.SIunits.Temperature T_med=273.15 + 85
      "Start value for medium-temperature level";
    parameter Modelica.SIunits.Temperature T_hot=273.15 + 115
      "Start value for hot-temperature level";

    parameter Modelica.SIunits.Time t_ph_pc = 25
      "Time for adsorption-based pre-heating (ADS1) and pre-desorption (ADS2)";
    parameter Modelica.SIunits.Time t_ph_des = 25
      "Time for adsorption-based pre-heating (ADS1) and desorption (ADS2)";
    parameter Modelica.SIunits.Time t_use_des = 450
      "Time for heat generation (ADS1) and desorption (ADS2)";

    parameter Modelica.SIunits.Time t_pc_ph = 25
      "Time for pre-desorption (ADS1) and adsorption-based pre-heating (ADS2)";
    parameter Modelica.SIunits.Time t_des_ph = 25
      "Time for desorption (ADS1) and adsorption-based pre-heating (ADS2)";
    parameter Modelica.SIunits.Time t_des_use = 450
      "Time for desorption (ADS1) and heat generation (ADS2)";

    final parameter Modelica.SIunits.Time t_cycle = t_ph_pc+t_ph_des+t_use_des+
      t_pc_ph+t_des_ph+t_des_use
      "Cycle time";

    //
    // Definition of models
    //
    MUSCOD.TwoBedAdHT_6Phases_SG_Water_MUSCOD AdHT(
      use_LanzerathAdsorber=use_LanzerathAdsorber,
      T_amb=T_amb,
      T_low=T_low,
      T_med=T_med,
      T_hot=T_hot,
      T_input_ads1=cycleController.T_A1,
      V_input_ads1=cycleController.V_flow_A1,
      openEvaporator_ads1=cycleController.openEvaporator_ads1,
      openCondenser_ads1=cycleController.openCondenser_ads1,
      T_input_ads2=cycleController.T_A2,
      V_input_ads2=cycleController.V_flow_A2,
      openEvaporator_ads2=cycleController.openEvaporator_ads2,
      openCondenser_ads2=cycleController.openCondenser_ads2,
      scale_cond=scale_cond,
      scale_evap=scale_evap,
      n_fin_outer=n_fin_outer,
      t_fin_outer=t_fin_outer,
      h_fin_outer=h_fin_outer,
      Q_E(fixed=true),
      Q_C(fixed=true),
      Q_A1(fixed=true),
      Q_A2(fixed=true),
      Q_A1_input(fixed=true),
      Q_A2_input(fixed=true),
      Q_A1_use(fixed=true),
      Q_A2_use(fixed=true),
      Q_A_SHP_sor(fixed=true),
      Q_A_SHP_sor_ads(fixed=true),
      Q_A_SHP_sor_ads_evp_cond(fixed=true),
      E_E(fixed=true),
      E_C(fixed=true),
      E_A1(fixed=true),
      E_A2(fixed=true),
      E_A1_input(fixed=true),
      E_A2_input(fixed=true),
      E_A1_use(fixed=true),
      E_A2_use(fixed=true))
      "Model of the two-bed adsorption heat transformer"
      annotation (Placement(transformation(extent={{20,-20},{60,20}})));

    Components.Controller.PhaseTimeController.AdsorptionHeatTransformer.TwoBedlAdsorptionHeatTransformer_6Phases_PHgPD_CycleCount
      cycleController(
      T_low=T_low,
      T_medium=T_med,
      T_hot=T_hot,
      t_ph_pc=t_ph_pc,
      t_ph_des=t_ph_des,
      t_use_des=t_use_des,
      t_pc_ph=t_pc_ph,
      t_des_ph=t_des_ph,
      t_des_use=t_des_use) "Model of the cycle controller"
      annotation (Placement(transformation(extent={{-60,-20},{-20,20}})));

    //
    // For dymola optimization
    //
    Integer integrate(start=0)
      " = 1, if ready for integration";

    Modelica.SIunits.Energy Q_E(start=0, fixed=true)
      "Integrated heat flow of evaporator";
    Modelica.SIunits.Energy Q_A1_input(start=0, fixed=true)
      "Provided energy to adsorber 1 for desorption";
    Modelica.SIunits.Energy Q_A2_input(start=0, fixed=true)
      "Provided energy to adsorber 2 for desorption";
    Modelica.SIunits.Energy Q_A1_use(start=0, fixed=true)
      "Provided usful energy of adsorber 1 during adsorption";
    Modelica.SIunits.Energy Q_A2_use(start=0, fixed=true)
      "Provided usful energy of adsorber 2 during adsorption";

    Modelica.SIunits.Energy E_E(start=0, fixed=true)
      "Integrated exergy flow of evaporator";
    Modelica.SIunits.Energy E_A1_input(start=0, fixed=true)
      "Provided exergy to adsorber 1 for desorption";
    Modelica.SIunits.Energy E_A2_input(start=0, fixed=true)
      "Provided exergy to adsorber 2 for desorption";
    Modelica.SIunits.Energy E_A1_use(start=0, fixed=true)
      "Provided usful exergy of adsorber 1 during adsorption";
    Modelica.SIunits.Energy E_A2_use(start=0, fixed=true)
      "Provided usful exergy of adsorber 2 during adsorption";

    Real COP(unit="J/J") = -(Q_A1_use+Q_A2_use) /
      (Q_A1_input+Q_A2_input+Q_E+Modelica.Constants.small)
      "Coefficient of performance";
    Real COP_ex(unit="J/J") = -(E_A1_use+E_A2_use) /
      (E_A1_input+E_A2_input+E_E+Modelica.Constants.small)
      "Exergy coefficient of performance";
    Real SHP_sor(unit="W/kg") = -(Q_A1_use+Q_A2_use)/
      ((t_cycle)*(2*AdHT.m_sorbent))
      "Specific heating power";
    Real SHP_sor_ads(unit="W/kg") = -(Q_A1_use+Q_A2_use)/
      ((t_cycle)*(2*AdHT.m_sorbent +
      sum(AdHT.twoBedAdHT.adsorberBed1.heatExchanger.wallCell.mass) +
      sum(AdHT.twoBedAdHT.adsorberBed2.heatExchanger.wallCell.mass)))
      "Specific heating power";
    Real SHP_sor_ads_evp_cond(unit="W/kg") = -(Q_A1_use+Q_A2_use)/
      ((t_cycle)*(2*AdHT.m_sorbent +
      sum(AdHT.twoBedAdHT.adsorberBed1.heatExchanger.wallCell.mass) +
      sum(AdHT.twoBedAdHT.adsorberBed2.heatExchanger.wallCell.mass) +
      sum(AdHT.twoBedAdHT.evaporator.tube.wallCell.mass) +
      sum(AdHT.twoBedAdHT.condenser.tube.wallCell.mass)))
      "Specific heating power";

  algorithm
    when (cycleController.cou==50) then
      integrate :=1;
    end when;
    when not (cycleController.cou==50) then
      integrate :=0;
    end when;
  equation
    if (integrate==1) then
      der(Q_E) =AdHT.Q_flow_E;
      der(Q_A1_input) =AdHT.Q_flow_A1_input;
      der(Q_A2_input) =AdHT.Q_flow_A2_input;
      der(Q_A1_use) = AdHT.Q_flow_A1_use;
      der(Q_A2_use) = AdHT.Q_flow_A2_use;
      der(E_E) =AdHT.E_flow_E;
      der(E_A1_input) =AdHT.E_flow_A1_input;
      der(E_A2_input) =AdHT.E_flow_A2_input;
      der(E_A1_use) = AdHT.E_flow_A1_use;
      der(E_A2_use) = AdHT.E_flow_A2_use;
    else
      der(Q_E) = 0;
      der(Q_A1_input) = 0;
      der(Q_A2_input) = 0;
      der(Q_A1_use) = 0;
      der(Q_A2_use) = 0;
      der(E_E) =0;
      der(E_A1_input) =0;
      der(E_A2_input) =0;
      der(E_A1_use) = 0;
      der(E_A2_use) = 0;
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
            textString="Adsorption
Chiller"),Line(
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
      experiment(StopTime=10000, __Dymola_Algorithm="Dassl"));
  end TwoBedAdHT_6Phases_PHgPD_SG_Water;

  model TwoBedAdHT_6Phases_PDgPH_SG_Water
    "Two-bed adsorption heat transformer using working pair silica gel / water | Pre-heating <= Pre-desorption"

    //
    // Definition of parameters
    //
    parameter Boolean use_LanzerathAdsorber = true
      "= true, if adsorber is used from Lanzerath; otherwise, use finned-tube adsorber heat exchanger";

    parameter Real n_fin_outer=400
      "Number of fins";
    parameter Modelica.SIunits.Length t_fin_outer=0.12/1000
      "Thickness of fins: Production possible down to 0.12 mm";
    parameter Modelica.SIunits.Length h_fin_outer=5/1000
      "Length of fins: Pitch between two core tubes is d_outer * h_fin_outer";

    parameter Real scale_cond = 1
      "Factor to scale condenser";
    parameter Real scale_evap = 1
      "Factor to scale evaporator";

    parameter Modelica.SIunits.Temperature T_amb=273.15 + 25
      "Start value for ambient level";
    parameter Modelica.SIunits.Temperature T_low=273.15 + 25
      "Start value for low-temperature level";
    parameter Modelica.SIunits.Temperature T_med=273.15 + 85
      "Start value for medium-temperature level";
    parameter Modelica.SIunits.Temperature T_hot=273.15 + 115
      "Start value for hot-temperature level";

    parameter Modelica.SIunits.Time t_ph_pc = 25
      "Time for adsorption-based pre-heating (ADS1) and pre-desorption (ADS2)";
    parameter Modelica.SIunits.Time t_use_pc = 25
      "Time for aheat generation (ADS1) and pre-desorption (ADS2)";
    parameter Modelica.SIunits.Time t_use_des = 450
      "Time for heat generation (ADS1) and desorption (ADS2)";

    parameter Modelica.SIunits.Time t_pc_ph = 25
      "Time for pre-desorption (ADS1) and adsorption-based pre-heating (ADS2)";
    parameter Modelica.SIunits.Time t_pc_use = 25
      "Time for pre-desorption (ADS1) and heat generation (ADS2)";
    parameter Modelica.SIunits.Time t_des_use = 450
      "Time for desorption (ADS1) and heat generation (ADS2)";

    final parameter Modelica.SIunits.Time t_cycle = t_ph_pc+t_use_pc+t_use_des+
      t_pc_ph+t_pc_use+t_des_use
      "Cycle time";

    //
    // Definition of models
    //
    MUSCOD.TwoBedAdHT_6Phases_SG_Water_MUSCOD AdHT(
      use_LanzerathAdsorber=use_LanzerathAdsorber,
      T_amb=T_amb,
      T_low=T_low,
      T_med=T_med,
      T_hot=T_hot,
      T_input_ads1=cycleController.T_A1,
      V_input_ads1=cycleController.V_flow_A1,
      openEvaporator_ads1=cycleController.openEvaporator_ads1,
      openCondenser_ads1=cycleController.openCondenser_ads1,
      T_input_ads2=cycleController.T_A2,
      V_input_ads2=cycleController.V_flow_A2,
      openEvaporator_ads2=cycleController.openEvaporator_ads2,
      openCondenser_ads2=cycleController.openCondenser_ads2,
      scale_cond=scale_cond,
      scale_evap=scale_evap,
      n_fin_outer=n_fin_outer,
      t_fin_outer=t_fin_outer,
      h_fin_outer=h_fin_outer,
      Q_E(fixed=true),
      Q_C(fixed=true),
      Q_A1(fixed=true),
      Q_A2(fixed=true),
      Q_A1_input(fixed=true),
      Q_A2_input(fixed=true),
      Q_A1_use(fixed=true),
      Q_A2_use(fixed=true),
      Q_A_SHP_sor(fixed=true),
      Q_A_SHP_sor_ads(fixed=true),
      Q_A_SHP_sor_ads_evp_cond(fixed=true),
      E_E(fixed=true),
      E_C(fixed=true),
      E_A1(fixed=true),
      E_A2(fixed=true),
      E_A1_input(fixed=true),
      E_A2_input(fixed=true),
      E_A1_use(fixed=true),
      E_A2_use(fixed=true))
      "Model of the two-bed adsorption heat transformer"
      annotation (Placement(transformation(extent={{20,-20},{60,20}})));

    Components.Controller.PhaseTimeController.AdsorptionHeatTransformer.TwoBedlAdsorptionHeatTransformer_6Phases_PDgPH_CycleCount
      cycleController(
      T_low=T_low,
      T_medium=T_med,
      T_hot=T_hot,
      t_ph_pc=t_ph_pc,
      t_use_pc=t_use_pc,
      t_use_des=t_use_des,
      t_pc_ph=t_pc_ph,
      t_pc_use=t_pc_use,
      t_des_use=t_des_use) "Model of the cycle controller"
      annotation (Placement(transformation(extent={{-60,-20},{-20,20}})));

    //
    // For dymola optimization
    //
    Integer integrate(start=0)
      " = 1, if ready for integration";

    Modelica.SIunits.Energy Q_E(start=0, fixed=true)
      "Integrated heat flow of evaporator";
    Modelica.SIunits.Energy Q_A1_input(start=0, fixed=true)
      "Provided energy to adsorber 1 for desorption";
    Modelica.SIunits.Energy Q_A2_input(start=0, fixed=true)
      "Provided energy to adsorber 2 for desorption";
    Modelica.SIunits.Energy Q_A1_use(start=0, fixed=true)
      "Provided usful energy of adsorber 1 during adsorption";
    Modelica.SIunits.Energy Q_A2_use(start=0, fixed=true)
      "Provided usful energy of adsorber 2 during adsorption";

    Modelica.SIunits.Energy E_E(start=0, fixed=true)
      "Integrated exergy flow of evaporator";
    Modelica.SIunits.Energy E_A1_input(start=0, fixed=true)
      "Provided exergy to adsorber 1 for desorption";
    Modelica.SIunits.Energy E_A2_input(start=0, fixed=true)
      "Provided exergy to adsorber 2 for desorption";
    Modelica.SIunits.Energy E_A1_use(start=0, fixed=true)
      "Provided usful exergy of adsorber 1 during adsorption";
    Modelica.SIunits.Energy E_A2_use(start=0, fixed=true)
      "Provided usful exergy of adsorber 2 during adsorption";

    Real COP(unit="J/J") = -(Q_A1_use+Q_A2_use) /
      (Q_A1_input+Q_A2_input+Q_E+Modelica.Constants.small)
      "Coefficient of performance";
    Real COP_ex(unit="J/J") = -(E_A1_use+E_A2_use) /
      (E_A1_input+E_A2_input+E_E+Modelica.Constants.small)
      "Exergy coefficient of performance";
    Real SHP_sor(unit="W/kg") = -(Q_A1_use+Q_A2_use)/
      ((t_cycle)*(2*AdHT.m_sorbent))
      "Specific heating power";
    Real SHP_sor_ads(unit="W/kg") = -(Q_A1_use+Q_A2_use)/
      ((t_cycle)*(2*AdHT.m_sorbent +
      sum(AdHT.twoBedAdHT.adsorberBed1.heatExchanger.wallCell.mass) +
      sum(AdHT.twoBedAdHT.adsorberBed2.heatExchanger.wallCell.mass)))
      "Specific heating power";
    Real SHP_sor_ads_evp_cond(unit="W/kg") = -(Q_A1_use+Q_A2_use)/
      ((t_cycle)*(2*AdHT.m_sorbent +
      sum(AdHT.twoBedAdHT.adsorberBed1.heatExchanger.wallCell.mass) +
      sum(AdHT.twoBedAdHT.adsorberBed2.heatExchanger.wallCell.mass) +
      sum(AdHT.twoBedAdHT.evaporator.tube.wallCell.mass) +
      sum(AdHT.twoBedAdHT.condenser.tube.wallCell.mass)))
      "Specific heating power";

  algorithm
    when (cycleController.cou==50) then
      integrate :=1;
    end when;
    when not (cycleController.cou==50) then
      integrate :=0;
    end when;
  equation
    if (integrate==1) then
      der(Q_E) =AdHT.Q_flow_E;
      der(Q_A1_input) =AdHT.Q_flow_A1_input;
      der(Q_A2_input) =AdHT.Q_flow_A2_input;
      der(Q_A1_use) = AdHT.Q_flow_A1_use;
      der(Q_A2_use) = AdHT.Q_flow_A2_use;
      der(E_E) =AdHT.E_flow_E;
      der(E_A1_input) =AdHT.E_flow_A1_input;
      der(E_A2_input) =AdHT.E_flow_A2_input;
      der(E_A1_use) = AdHT.E_flow_A1_use;
      der(E_A2_use) = AdHT.E_flow_A2_use;
    else
      der(Q_E) = 0;
      der(Q_A1_input) = 0;
      der(Q_A2_input) = 0;
      der(Q_A1_use) = 0;
      der(Q_A2_use) = 0;
      der(E_E) =0;
      der(E_A1_input) =0;
      der(E_A2_input) =0;
      der(E_A1_use) = 0;
      der(E_A2_use) = 0;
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
            textString="Adsorption
Chiller"),Line(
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
      experiment(StopTime=10000, __Dymola_Algorithm="Dassl"));
  end TwoBedAdHT_6Phases_PDgPH_SG_Water;

  model TwoBedAdHT_PHR_8Phases_PHgPD_SG_Water
    "Two-bed adsorption heat transformer with passive heat recovery using working pair silica gel / water | Pre-heating >= Pre-desorption"

    //
    // Definition of parameters
    //
    parameter Boolean use_LanzerathAdsorber = true
      "= true, if adsorber is used from Lanzerath; otherwise, use finned-tube adsorber heat exchanger";

    parameter Real n_fin_outer=400
      "Number of fins";
    parameter Modelica.SIunits.Length t_fin_outer=0.12/1000
      "Thickness of fins: Production possible down to 0.12 mm";
    parameter Modelica.SIunits.Length h_fin_outer=5/1000
      "Length of fins: Pitch between two core tubes is d_outer * h_fin_outer";

    parameter Real scale_cond = 1
      "Factor to scale condenser";
    parameter Real scale_evap = 1
      "Factor to scale evaporator";

    parameter Modelica.SIunits.Temperature T_amb=273.15 + 25
      "Start value for ambient level";
    parameter Modelica.SIunits.Temperature T_low=273.15 + 25
      "Start value for low-temperature level";
    parameter Modelica.SIunits.Temperature T_med=273.15 + 85
      "Start value for medium-temperature level";
    parameter Modelica.SIunits.Temperature T_hot=273.15 + 115
      "Start value for hot-temperature level";

    parameter Modelica.SIunits.Time t_ph_pc = 25
      "Time for adsorption-based pre-heating (ADS1) and pre-desorption (ADS2)";
    parameter Modelica.SIunits.Time t_ph_des = 25
      "Time for adsorption-based pre-heating (ADS1) and desorption (ADS2)";
    parameter Modelica.SIunits.Time t_use_des = 450
      "Time for heat generation (ADS1) and desorption (ADS2)";
    final parameter Modelica.SIunits.Time t_HR_A1tA2 = 5.72308326
      "Time for passive heat recovery from adsorber 1 to adsorber 2";

    parameter Modelica.SIunits.Time t_pc_ph = 25
      "Time for pre-desorption (ADS1) and adsorption-based pre-heating (ADS2)";
    parameter Modelica.SIunits.Time t_des_ph = 25
      "Time for desorption (ADS1) and adsorption-based pre-heating (ADS2)";
    parameter Modelica.SIunits.Time t_des_use = 450
      "Time for desorption (ADS1) and heat generation (ADS2)";
    final parameter Modelica.SIunits.Time t_HR_A2tA1 = 5.72308326
      "Time for passive heat recovery from adsorber 2 to adsorber 1";

    final parameter Modelica.SIunits.Time t_cycle = t_ph_pc+t_ph_des+t_use_des+
      t_HR_A1tA2+t_pc_ph+t_des_ph+t_des_use+t_HR_A2tA1
      "Cycle time";

    //
    // Definition of models
    //
    MUSCOD.TwoBedAdHT_PHR_8Phases_SG_Water_MUSCOD AdHT(
      use_LanzerathAdsorber=use_LanzerathAdsorber,
      T_amb=T_amb,
      T_low=T_low,
      T_med=T_med,
      T_hot=T_hot,
      T_input_ads1=cycleController.T_A1,
      V_input_ads1=cycleController.V_flow_A1,
      openEvaporator_ads1=cycleController.openEvaporator_ads1,
      openCondenser_ads1=cycleController.openCondenser_ads1,
      T_input_ads2=cycleController.T_A2,
      V_input_ads2=cycleController.V_flow_A2,
      openEvaporator_ads2=cycleController.openEvaporator_ads2,
      openCondenser_ads2=cycleController.openCondenser_ads2,
      scale_cond=scale_cond,
      scale_evap=scale_evap,
      n_fin_outer=n_fin_outer,
      t_fin_outer=t_fin_outer,
      h_fin_outer=h_fin_outer,
      Q_E(fixed=true),
      Q_C(fixed=true),
      Q_A1(fixed=true),
      Q_A2(fixed=true),
      Q_A1_input(fixed=true),
      Q_A2_input(fixed=true),
      Q_A1_use(fixed=true),
      Q_A2_use(fixed=true),
      Q_A_SHP_sor(fixed=true),
      Q_A_SHP_sor_ads(fixed=true),
      Q_A_SHP_sor_ads_evp_cond(fixed=true),
      E_E(fixed=true),
      E_C(fixed=true),
      E_A1(fixed=true),
      E_A2(fixed=true),
      E_A1_input(fixed=true),
      E_A2_input(fixed=true),
      E_A1_use(fixed=true),
      E_A2_use(fixed=true))
      "Model of the two-bed adsorption heat transformer"
      annotation (Placement(transformation(extent={{20,-20},{60,20}})));

    Components.Controller.PhaseTimeController.AdsorptionHeatTransformer.TwoBedlAdsorptionHeatTransformer_HR_8Phases_PHgPD_CycleCount
      cycleController(
      T_low=T_low,
      T_medium=T_med,
      T_hot=T_hot,
      t_ph_pc=t_ph_pc,
      t_ph_des=t_ph_des,
      t_use_des=t_use_des,
      t_HR_A1tA2=t_HR_A1tA2,
      t_pc_ph=t_pc_ph,
      t_des_ph=t_des_ph,
      t_des_use=t_des_use,
      t_HR_A2tA1=t_HR_A2tA1) "Model of the cycle controller"
      annotation (Placement(transformation(extent={{-60,-20},{-20,20}})));

    //
    // For dymola optimization
    //
    Integer integrate(start=0)
      " = 1, if ready for integration";

    Modelica.SIunits.Energy Q_E(start=0, fixed=true)
      "Integrated heat flow of evaporator";
    Modelica.SIunits.Energy Q_A1_input(start=0, fixed=true)
      "Provided energy to adsorber 1 for desorption";
    Modelica.SIunits.Energy Q_A2_input(start=0, fixed=true)
      "Provided energy to adsorber 2 for desorption";
    Modelica.SIunits.Energy Q_A1_use(start=0, fixed=true)
      "Provided usful energy of adsorber 1 during adsorption";
    Modelica.SIunits.Energy Q_A2_use(start=0, fixed=true)
      "Provided usful energy of adsorber 2 during adsorption";

    Modelica.SIunits.Energy E_E(start=0, fixed=true)
      "Integrated exergy flow of evaporator";
    Modelica.SIunits.Energy E_A1_input(start=0, fixed=true)
      "Provided exergy to adsorber 1 for desorption";
    Modelica.SIunits.Energy E_A2_input(start=0, fixed=true)
      "Provided exergy to adsorber 2 for desorption";
    Modelica.SIunits.Energy E_A1_use(start=0, fixed=true)
      "Provided usful exergy of adsorber 1 during adsorption";
    Modelica.SIunits.Energy E_A2_use(start=0, fixed=true)
      "Provided usful exergy of adsorber 2 during adsorption";

    Real COP(unit="J/J") = -(Q_A1_use+Q_A2_use) /
      (Q_A1_input+Q_A2_input+Q_E+Modelica.Constants.small)
      "Coefficient of performance";
    Real COP_ex(unit="J/J") = -(E_A1_use+E_A2_use) /
      (E_A1_input+E_A2_input+E_E+Modelica.Constants.small)
      "Exergy coefficient of performance";
    Real SHP_sor(unit="W/kg") = -(Q_A1_use+Q_A2_use)/
      ((t_cycle)*(2*AdHT.m_sorbent))
      "Specific heating power";
    Real SHP_sor_ads(unit="W/kg") = -(Q_A1_use+Q_A2_use)/
      ((t_cycle)*(2*AdHT.m_sorbent +
      sum(AdHT.twoBedAdHT.adsorberBed1.heatExchanger.wallCell.mass) +
      sum(AdHT.twoBedAdHT.adsorberBed2.heatExchanger.wallCell.mass)))
      "Specific heating power";
    Real SHP_sor_ads_evp_cond(unit="W/kg") = -(Q_A1_use+Q_A2_use)/
      ((t_cycle)*(2*AdHT.m_sorbent +
      sum(AdHT.twoBedAdHT.adsorberBed1.heatExchanger.wallCell.mass) +
      sum(AdHT.twoBedAdHT.adsorberBed2.heatExchanger.wallCell.mass) +
      sum(AdHT.twoBedAdHT.evaporator.tube.wallCell.mass) +
      sum(AdHT.twoBedAdHT.condenser.tube.wallCell.mass)))
      "Specific heating power";

  algorithm
    when (cycleController.cou==50) then
      integrate :=1;
    end when;
    when not (cycleController.cou==50) then
      integrate :=0;
    end when;
  equation
    if (integrate==1) then
      der(Q_E) =AdHT.Q_flow_E;
      der(Q_A1_input) =AdHT.Q_flow_A1_input;
      der(Q_A2_input) =AdHT.Q_flow_A2_input;
      der(Q_A1_use) = AdHT.Q_flow_A1_use;
      der(Q_A2_use) = AdHT.Q_flow_A2_use;
      der(E_E) =AdHT.E_flow_E;
      der(E_A1_input) =AdHT.E_flow_A1_input;
      der(E_A2_input) =AdHT.E_flow_A2_input;
      der(E_A1_use) = AdHT.E_flow_A1_use;
      der(E_A2_use) = AdHT.E_flow_A2_use;
    else
      der(Q_E) = 0;
      der(Q_A1_input) = 0;
      der(Q_A2_input) = 0;
      der(Q_A1_use) = 0;
      der(Q_A2_use) = 0;
      der(E_E) =0;
      der(E_A1_input) =0;
      der(E_A2_input) =0;
      der(E_A1_use) = 0;
      der(E_A2_use) = 0;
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
            textString="Adsorption
Chiller"),Line(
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
      experiment(StopTime=10000, __Dymola_Algorithm="Dassl"));
  end TwoBedAdHT_PHR_8Phases_PHgPD_SG_Water;

  model TwoBedAdHT_PHR_8Phases_PDgPH_SG_Water
    "Two-bed adsorption heat transformer with passive heat recovery using working pair silica gel / water | Pre-desorption >= Pre-heating"

    //
    // Definition of parameters
    //
    parameter Boolean use_LanzerathAdsorber = true
      "= true, if adsorber is used from Lanzerath; otherwise, use finned-tube adsorber heat exchanger";

    parameter Real n_fin_outer=400
      "Number of fins";
    parameter Modelica.SIunits.Length t_fin_outer=0.12/1000
      "Thickness of fins: Production possible down to 0.12 mm";
    parameter Modelica.SIunits.Length h_fin_outer=5/1000
      "Length of fins: Pitch between two core tubes is d_outer * h_fin_outer";

    parameter Real scale_cond = 1
      "Factor to scale condenser";
    parameter Real scale_evap = 1
      "Factor to scale evaporator";

    parameter Modelica.SIunits.Temperature T_amb=273.15 + 25
      "Start value for ambient level";
    parameter Modelica.SIunits.Temperature T_low=273.15 + 25
      "Start value for low-temperature level";
    parameter Modelica.SIunits.Temperature T_med=273.15 + 85
      "Start value for medium-temperature level";
    parameter Modelica.SIunits.Temperature T_hot=273.15 + 115
      "Start value for hot-temperature level";

    parameter Modelica.SIunits.Time t_ph_pc = 25
      "Time for adsorption-based pre-heating (ADS1) and pre-desorption (ADS2)";
    parameter Modelica.SIunits.Time t_use_pc = 25
      "Time for aheat generation (ADS1) and pre-desorption (ADS2)";
    parameter Modelica.SIunits.Time t_use_des = 450
      "Time for heat generation (ADS1) and desorption (ADS2)";
    final parameter Modelica.SIunits.Time t_HR_A1tA2 = 5.72308326
      "Time for passive heat recovery from adsorber 1 to adsorber 2";

    parameter Modelica.SIunits.Time t_pc_ph = 25
      "Time for pre-desorption (ADS1) and adsorption-based pre-heating (ADS2)";
    parameter Modelica.SIunits.Time t_pc_use = 25
      "Time for pre-desorption (ADS1) and heat generation (ADS2)";
    parameter Modelica.SIunits.Time t_des_use = 450
      "Time for desorption (ADS1) and heat generation (ADS2)";
    final parameter Modelica.SIunits.Time t_HR_A2tA1 = 5.72308326
      "Time for passive heat recovery from adsorber 2 to adsorber 1";

    final parameter Modelica.SIunits.Time t_cycle = t_ph_pc+t_use_pc+t_use_des+
      t_HR_A1tA2+t_pc_ph+t_pc_use+t_des_use+t_HR_A2tA1
      "Cycle time";

    //
    // Definition of models
    //
    MUSCOD.TwoBedAdHT_PHR_8Phases_SG_Water_MUSCOD AdHT(
      use_LanzerathAdsorber=use_LanzerathAdsorber,
      T_amb=T_amb,
      T_low=T_low,
      T_med=T_med,
      T_hot=T_hot,
      T_input_ads1=cycleController.T_A1,
      V_input_ads1=cycleController.V_flow_A1,
      openEvaporator_ads1=cycleController.openEvaporator_ads1,
      openCondenser_ads1=cycleController.openCondenser_ads1,
      T_input_ads2=cycleController.T_A2,
      V_input_ads2=cycleController.V_flow_A2,
      openEvaporator_ads2=cycleController.openEvaporator_ads2,
      openCondenser_ads2=cycleController.openCondenser_ads2,
      scale_cond=scale_cond,
      scale_evap=scale_evap,
      n_fin_outer=n_fin_outer,
      t_fin_outer=t_fin_outer,
      h_fin_outer=h_fin_outer,
      Q_E(fixed=true),
      Q_C(fixed=true),
      Q_A1(fixed=true),
      Q_A2(fixed=true),
      Q_A1_input(fixed=true),
      Q_A2_input(fixed=true),
      Q_A1_use(fixed=true),
      Q_A2_use(fixed=true),
      Q_A_SHP_sor(fixed=true),
      Q_A_SHP_sor_ads(fixed=true),
      Q_A_SHP_sor_ads_evp_cond(fixed=true),
      E_E(fixed=true),
      E_C(fixed=true),
      E_A1(fixed=true),
      E_A2(fixed=true),
      E_A1_input(fixed=true),
      E_A2_input(fixed=true),
      E_A1_use(fixed=true),
      E_A2_use(fixed=true)) "Model of the two-bed adsorption heat transformer"
      annotation (Placement(transformation(extent={{20,-20},{60,20}})));

    Components.Controller.PhaseTimeController.AdsorptionHeatTransformer.TwoBedlAdsorptionHeatTransformer_HR_8Phases_PDgPH_CycleCount
      cycleController(
      T_low=T_low,
      T_medium=T_med,
      T_hot=T_hot,
      t_ph_pc=t_ph_pc,
      t_use_pc=t_use_pc,
      t_use_des=t_use_des,
      t_HR_A1tA2=t_HR_A1tA2,
      t_pc_ph=t_pc_ph,
      t_pc_use=t_pc_use,
      t_des_use=t_des_use,
      t_HR_A2tA1=t_HR_A2tA1) "Model of the cycle controller"
      annotation (Placement(transformation(extent={{-60,-20},{-20,20}})));

    //
    // For dymola optimization
    //
    Integer integrate(start=0)
      " = 1, if ready for integration";

    Modelica.SIunits.Energy Q_E(start=0, fixed=true)
      "Integrated heat flow of evaporator";
    Modelica.SIunits.Energy Q_A1_input(start=0, fixed=true)
      "Provided energy to adsorber 1 for desorption";
    Modelica.SIunits.Energy Q_A2_input(start=0, fixed=true)
      "Provided energy to adsorber 2 for desorption";
    Modelica.SIunits.Energy Q_A1_use(start=0, fixed=true)
      "Provided usful energy of adsorber 1 during adsorption";
    Modelica.SIunits.Energy Q_A2_use(start=0, fixed=true)
      "Provided usful energy of adsorber 2 during adsorption";

    Modelica.SIunits.Energy E_E(start=0, fixed=true)
      "Integrated exergy flow of evaporator";
    Modelica.SIunits.Energy E_A1_input(start=0, fixed=true)
      "Provided exergy to adsorber 1 for desorption";
    Modelica.SIunits.Energy E_A2_input(start=0, fixed=true)
      "Provided exergy to adsorber 2 for desorption";
    Modelica.SIunits.Energy E_A1_use(start=0, fixed=true)
      "Provided usful exergy of adsorber 1 during adsorption";
    Modelica.SIunits.Energy E_A2_use(start=0, fixed=true)
      "Provided usful exergy of adsorber 2 during adsorption";

    Real COP(unit="J/J") = -(Q_A1_use+Q_A2_use) /
      (Q_A1_input+Q_A2_input+Q_E+Modelica.Constants.small)
      "Coefficient of performance";
    Real COP_ex(unit="J/J") = -(E_A1_use+E_A2_use) /
      (E_A1_input+E_A2_input+E_E+Modelica.Constants.small)
      "Exergy coefficient of performance";
    Real SHP_sor(unit="W/kg") = -(Q_A1_use+Q_A2_use)/
      ((t_cycle)*(2*AdHT.m_sorbent))
      "Specific heating power";
    Real SHP_sor_ads(unit="W/kg") = -(Q_A1_use+Q_A2_use)/
      ((t_cycle)*(2*AdHT.m_sorbent +
      sum(AdHT.twoBedAdHT.adsorberBed1.heatExchanger.wallCell.mass) +
      sum(AdHT.twoBedAdHT.adsorberBed2.heatExchanger.wallCell.mass)))
      "Specific heating power";
    Real SHP_sor_ads_evp_cond(unit="W/kg") = -(Q_A1_use+Q_A2_use)/
      ((t_cycle)*(2*AdHT.m_sorbent +
      sum(AdHT.twoBedAdHT.adsorberBed1.heatExchanger.wallCell.mass) +
      sum(AdHT.twoBedAdHT.adsorberBed2.heatExchanger.wallCell.mass) +
      sum(AdHT.twoBedAdHT.evaporator.tube.wallCell.mass) +
      sum(AdHT.twoBedAdHT.condenser.tube.wallCell.mass)))
      "Specific heating power";

  algorithm
    when (cycleController.cou==50) then
      integrate :=1;
    end when;
    when not (cycleController.cou==50) then
      integrate :=0;
    end when;
  equation
    if (integrate==1) then
      der(Q_E) =AdHT.Q_flow_E;
      der(Q_A1_input) =AdHT.Q_flow_A1_input;
      der(Q_A2_input) =AdHT.Q_flow_A2_input;
      der(Q_A1_use) = AdHT.Q_flow_A1_use;
      der(Q_A2_use) = AdHT.Q_flow_A2_use;
      der(E_E) =AdHT.E_flow_E;
      der(E_A1_input) =AdHT.E_flow_A1_input;
      der(E_A2_input) =AdHT.E_flow_A2_input;
      der(E_A1_use) = AdHT.E_flow_A1_use;
      der(E_A2_use) = AdHT.E_flow_A2_use;
    else
      der(Q_E) = 0;
      der(Q_A1_input) = 0;
      der(Q_A2_input) = 0;
      der(Q_A1_use) = 0;
      der(Q_A2_use) = 0;
      der(E_E) =0;
      der(E_A1_input) =0;
      der(E_A2_input) =0;
      der(E_A1_use) = 0;
      der(E_A2_use) = 0;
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
            textString="Adsorption
Chiller"),Line(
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
      experiment(StopTime=10000, __Dymola_Algorithm="Dassl"));
  end TwoBedAdHT_PHR_8Phases_PDgPH_SG_Water;

  model TwoBedAdHT_AHR_8Phases_PHgPD_SG_Water
    "Two-bed adsorption heat transformer with active heat recovery using working pair silica gel / water | Pre-heating >= Pre-desorption"

    //
    // Definition of parameters
    //
    parameter Boolean use_LanzerathAdsorber = true
      "= true, if adsorber is used from Lanzerath; otherwise, use finned-tube adsorber heat exchanger";

    parameter Real n_fin_outer=400
      "Number of fins";
    parameter Modelica.SIunits.Length t_fin_outer=0.12/1000
      "Thickness of fins: Production possible down to 0.12 mm";
    parameter Modelica.SIunits.Length h_fin_outer=5/1000
      "Length of fins: Pitch between two core tubes is d_outer * h_fin_outer";

    parameter Real scale_cond = 1
      "Factor to scale condenser";
    parameter Real scale_evap = 1
      "Factor to scale evaporator";

    parameter Modelica.SIunits.Temperature T_amb=273.15 + 25
      "Start value for ambient level";
    parameter Modelica.SIunits.Temperature T_low=273.15 + 25
      "Start value for low-temperature level";
    parameter Modelica.SIunits.Temperature T_med=273.15 + 85
      "Start value for medium-temperature level";
    parameter Modelica.SIunits.Temperature T_hot=273.15 + 115
      "Start value for hot-temperature level";

    parameter Modelica.SIunits.Time t_ph_pc = 25
      "Time for adsorption-based pre-heating (ADS1) and pre-desorption (ADS2)";
    parameter Modelica.SIunits.Time t_ph_des = 25
      "Time for adsorption-based pre-heating (ADS1) and desorption (ADS2)";
    parameter Modelica.SIunits.Time t_use_des = 450
      "Time for heat generation (ADS1) and desorption (ADS2)";
    parameter Modelica.SIunits.Time t_HR_A1tA2 = 5.72308326
      "Time for passive heat recovery from adsorber 1 to adsorber 2";

    parameter Modelica.SIunits.Time t_pc_ph = 25
      "Time for pre-desorption (ADS1) and adsorption-based pre-heating (ADS2)";
    parameter Modelica.SIunits.Time t_des_ph = 25
      "Time for desorption (ADS1) and adsorption-based pre-heating (ADS2)";
    parameter Modelica.SIunits.Time t_des_use = 450
      "Time for desorption (ADS1) and heat generation (ADS2)";
    parameter Modelica.SIunits.Time t_HR_A2tA1 = 5.72308326
      "Time for passive heat recovery from adsorber 2 to adsorber 1";

    final parameter Modelica.SIunits.Time t_cycle = t_ph_pc+t_ph_des+t_use_des+
      t_HR_A1tA2+t_pc_ph+t_des_ph+t_des_use+t_HR_A2tA1
      "Cycle time";

    //
    // Definition of models
    //
    MUSCOD.TwoBedAdHT_PHR_8Phases_SG_Water_MUSCOD AdHT(
      use_LanzerathAdsorber=use_LanzerathAdsorber,
      T_amb=T_amb,
      T_low=T_low,
      T_med=T_med,
      T_hot=T_hot,
      T_input_ads1=cycleController.T_A1,
      V_input_ads1=cycleController.V_flow_A1,
      openEvaporator_ads1=cycleController.openEvaporator_ads1,
      openCondenser_ads1=cycleController.openCondenser_ads1,
      T_input_ads2=cycleController.T_A2,
      V_input_ads2=cycleController.V_flow_A2,
      openEvaporator_ads2=cycleController.openEvaporator_ads2,
      openCondenser_ads2=cycleController.openCondenser_ads2,
      scale_cond=scale_cond,
      scale_evap=scale_evap,
      n_fin_outer=n_fin_outer,
      t_fin_outer=t_fin_outer,
      h_fin_outer=h_fin_outer,
      Q_E(fixed=true),
      Q_C(fixed=true),
      Q_A1(fixed=true),
      Q_A2(fixed=true),
      Q_A1_input(fixed=true),
      Q_A2_input(fixed=true),
      Q_A1_use(fixed=true),
      Q_A2_use(fixed=true),
      Q_A_SHP_sor(fixed=true),
      Q_A_SHP_sor_ads(fixed=true),
      Q_A_SHP_sor_ads_evp_cond(fixed=true),
      E_E(fixed=true),
      E_C(fixed=true),
      E_A1(fixed=true),
      E_A2(fixed=true),
      E_A1_input(fixed=true),
      E_A2_input(fixed=true),
      E_A1_use(fixed=true),
      E_A2_use(fixed=true))
      "Model of the two-bed adsorption heat transformer"
      annotation (Placement(transformation(extent={{20,-20},{60,20}})));

    Components.Controller.PhaseTimeController.AdsorptionHeatTransformer.TwoBedlAdsorptionHeatTransformer_HR_8Phases_PHgPD_CycleCount
      cycleController(
      T_low=T_low,
      T_medium=T_med,
      T_hot=T_hot,
      t_ph_pc=t_ph_pc,
      t_ph_des=t_ph_des,
      t_use_des=t_use_des,
      t_HR_A1tA2=t_HR_A1tA2,
      t_pc_ph=t_pc_ph,
      t_des_ph=t_des_ph,
      t_des_use=t_des_use,
      t_HR_A2tA1=t_HR_A2tA1) "Model of the cycle controller"
      annotation (Placement(transformation(extent={{-60,-20},{-20,20}})));

    //
    // For dymola optimization
    //
    Integer integrate(start=0)
      " = 1, if ready for integration";

    Modelica.SIunits.Energy Q_E(start=0, fixed=true)
      "Integrated heat flow of evaporator";
    Modelica.SIunits.Energy Q_A1_input(start=0, fixed=true)
      "Provided energy to adsorber 1 for desorption";
    Modelica.SIunits.Energy Q_A2_input(start=0, fixed=true)
      "Provided energy to adsorber 2 for desorption";
    Modelica.SIunits.Energy Q_A1_use(start=0, fixed=true)
      "Provided usful energy of adsorber 1 during adsorption";
    Modelica.SIunits.Energy Q_A2_use(start=0, fixed=true)
      "Provided usful energy of adsorber 2 during adsorption";

    Modelica.SIunits.Energy E_E(start=0, fixed=true)
      "Integrated exergy flow of evaporator";
    Modelica.SIunits.Energy E_A1_input(start=0, fixed=true)
      "Provided exergy to adsorber 1 for desorption";
    Modelica.SIunits.Energy E_A2_input(start=0, fixed=true)
      "Provided exergy to adsorber 2 for desorption";
    Modelica.SIunits.Energy E_A1_use(start=0, fixed=true)
      "Provided usful exergy of adsorber 1 during adsorption";
    Modelica.SIunits.Energy E_A2_use(start=0, fixed=true)
      "Provided usful exergy of adsorber 2 during adsorption";

    Real COP(unit="J/J") = -(Q_A1_use+Q_A2_use) /
      (Q_A1_input+Q_A2_input+Q_E+Modelica.Constants.small)
      "Coefficient of performance";
    Real COP_ex(unit="J/J") = -(E_A1_use+E_A2_use) /
      (E_A1_input+E_A2_input+E_E+Modelica.Constants.small)
      "Exergy coefficient of performance";
    Real SHP_sor(unit="W/kg") = -(Q_A1_use+Q_A2_use)/
      ((t_cycle)*(2*AdHT.m_sorbent))
      "Specific heating power";
    Real SHP_sor_ads(unit="W/kg") = -(Q_A1_use+Q_A2_use)/
      ((t_cycle)*(2*AdHT.m_sorbent +
      sum(AdHT.twoBedAdHT.adsorberBed1.heatExchanger.wallCell.mass) +
      sum(AdHT.twoBedAdHT.adsorberBed2.heatExchanger.wallCell.mass)))
      "Specific heating power";
    Real SHP_sor_ads_evp_cond(unit="W/kg") = -(Q_A1_use+Q_A2_use)/
      ((t_cycle)*(2*AdHT.m_sorbent +
      sum(AdHT.twoBedAdHT.adsorberBed1.heatExchanger.wallCell.mass) +
      sum(AdHT.twoBedAdHT.adsorberBed2.heatExchanger.wallCell.mass) +
      sum(AdHT.twoBedAdHT.evaporator.tube.wallCell.mass) +
      sum(AdHT.twoBedAdHT.condenser.tube.wallCell.mass)))
      "Specific heating power";

  algorithm
    when (cycleController.cou==50) then
      integrate :=1;
    end when;
    when not (cycleController.cou==50) then
      integrate :=0;
    end when;
  equation
    if (integrate==1) then
      der(Q_E) =AdHT.Q_flow_E;
      der(Q_A1_input) =AdHT.Q_flow_A1_input;
      der(Q_A2_input) =AdHT.Q_flow_A2_input;
      der(Q_A1_use) = AdHT.Q_flow_A1_use;
      der(Q_A2_use) = AdHT.Q_flow_A2_use;
      der(E_E) =AdHT.E_flow_E;
      der(E_A1_input) =AdHT.E_flow_A1_input;
      der(E_A2_input) =AdHT.E_flow_A2_input;
      der(E_A1_use) = AdHT.E_flow_A1_use;
      der(E_A2_use) = AdHT.E_flow_A2_use;
    else
      der(Q_E) = 0;
      der(Q_A1_input) = 0;
      der(Q_A2_input) = 0;
      der(Q_A1_use) = 0;
      der(Q_A2_use) = 0;
      der(E_E) =0;
      der(E_A1_input) =0;
      der(E_A2_input) =0;
      der(E_A1_use) = 0;
      der(E_A2_use) = 0;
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
            textString="Adsorption
Chiller"),Line(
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
      experiment(StopTime=10000, __Dymola_Algorithm="Dassl"));
  end TwoBedAdHT_AHR_8Phases_PHgPD_SG_Water;

  model TwoBedAdHT_AHR_8Phases_PDgPH_SG_Water
    "Two-bed adsorption heat transformer with active heat recovery using working pair silica gel / water | Pre-desorption >= Pre-heating"

    //
    // Definition of parameters
    //
    parameter Boolean use_LanzerathAdsorber = true
      "= true, if adsorber is used from Lanzerath; otherwise, use finned-tube adsorber heat exchanger";

    parameter Real n_fin_outer=400
      "Number of fins";
    parameter Modelica.SIunits.Length t_fin_outer=0.12/1000
      "Thickness of fins: Production possible down to 0.12 mm";
    parameter Modelica.SIunits.Length h_fin_outer=5/1000
      "Length of fins: Pitch between two core tubes is d_outer * h_fin_outer";

    parameter Real scale_cond = 1
      "Factor to scale condenser";
    parameter Real scale_evap = 1
      "Factor to scale evaporator";

    parameter Modelica.SIunits.Temperature T_amb=273.15 + 25
      "Start value for ambient level";
    parameter Modelica.SIunits.Temperature T_low=273.15 + 25
      "Start value for low-temperature level";
    parameter Modelica.SIunits.Temperature T_med=273.15 + 85
      "Start value for medium-temperature level";
    parameter Modelica.SIunits.Temperature T_hot=273.15 + 115
      "Start value for hot-temperature level";

    parameter Modelica.SIunits.Time t_ph_pc = 25
      "Time for adsorption-based pre-heating (ADS1) and pre-desorption (ADS2)";
    parameter Modelica.SIunits.Time t_use_pc = 25
      "Time for aheat generation (ADS1) and pre-desorption (ADS2)";
    parameter Modelica.SIunits.Time t_use_des = 450
      "Time for heat generation (ADS1) and desorption (ADS2)";
    parameter Modelica.SIunits.Time t_HR_A1tA2 = 5.72308326
      "Time for passive heat recovery from adsorber 1 to adsorber 2";

    parameter Modelica.SIunits.Time t_pc_ph = 25
      "Time for pre-desorption (ADS1) and adsorption-based pre-heating (ADS2)";
    parameter Modelica.SIunits.Time t_pc_use = 25
      "Time for pre-desorption (ADS1) and heat generation (ADS2)";
    parameter Modelica.SIunits.Time t_des_use = 450
      "Time for desorption (ADS1) and heat generation (ADS2)";
    parameter Modelica.SIunits.Time t_HR_A2tA1 = 5.72308326
      "Time for passive heat recovery from adsorber 2 to adsorber 1";

    final parameter Modelica.SIunits.Time t_cycle = t_ph_pc+t_use_pc+t_use_des+
      t_HR_A1tA2+t_pc_ph+t_pc_use+t_des_use+t_HR_A2tA1
      "Cycle time";

    //
    // Definition of models
    //
    MUSCOD.TwoBedAdHT_PHR_8Phases_SG_Water_MUSCOD AdHT(
      use_LanzerathAdsorber=use_LanzerathAdsorber,
      T_amb=T_amb,
      T_low=T_low,
      T_med=T_med,
      T_hot=T_hot,
      T_input_ads1=cycleController.T_A1,
      V_input_ads1=cycleController.V_flow_A1,
      openEvaporator_ads1=cycleController.openEvaporator_ads1,
      openCondenser_ads1=cycleController.openCondenser_ads1,
      T_input_ads2=cycleController.T_A2,
      V_input_ads2=cycleController.V_flow_A2,
      openEvaporator_ads2=cycleController.openEvaporator_ads2,
      openCondenser_ads2=cycleController.openCondenser_ads2,
      scale_cond=scale_cond,
      scale_evap=scale_evap,
      n_fin_outer=n_fin_outer,
      t_fin_outer=t_fin_outer,
      h_fin_outer=h_fin_outer,
      Q_E(fixed=true),
      Q_C(fixed=true),
      Q_A1(fixed=true),
      Q_A2(fixed=true),
      Q_A1_input(fixed=true),
      Q_A2_input(fixed=true),
      Q_A1_use(fixed=true),
      Q_A2_use(fixed=true),
      Q_A_SHP_sor(fixed=true),
      Q_A_SHP_sor_ads(fixed=true),
      Q_A_SHP_sor_ads_evp_cond(fixed=true),
      E_E(fixed=true),
      E_C(fixed=true),
      E_A1(fixed=true),
      E_A2(fixed=true),
      E_A1_input(fixed=true),
      E_A2_input(fixed=true),
      E_A1_use(fixed=true),
      E_A2_use(fixed=true)) "Model of the two-bed adsorption heat transformer"
      annotation (Placement(transformation(extent={{20,-20},{60,20}})));

    Components.Controller.PhaseTimeController.AdsorptionHeatTransformer.TwoBedlAdsorptionHeatTransformer_HR_8Phases_PDgPH_CycleCount
      cycleController(
      T_low=T_low,
      T_medium=T_med,
      T_hot=T_hot,
      t_ph_pc=t_ph_pc,
      t_use_pc=t_use_pc,
      t_use_des=t_use_des,
      t_HR_A1tA2=t_HR_A1tA2,
      t_pc_ph=t_pc_ph,
      t_pc_use=t_pc_use,
      t_des_use=t_des_use,
      t_HR_A2tA1=t_HR_A2tA1) "Model of the cycle controller"
      annotation (Placement(transformation(extent={{-60,-20},{-20,20}})));

    //
    // For dymola optimization
    //
    Integer integrate(start=0)
      " = 1, if ready for integration";

    Modelica.SIunits.Energy Q_E(start=0, fixed=true)
      "Integrated heat flow of evaporator";
    Modelica.SIunits.Energy Q_A1_input(start=0, fixed=true)
      "Provided energy to adsorber 1 for desorption";
    Modelica.SIunits.Energy Q_A2_input(start=0, fixed=true)
      "Provided energy to adsorber 2 for desorption";
    Modelica.SIunits.Energy Q_A1_use(start=0, fixed=true)
      "Provided usful energy of adsorber 1 during adsorption";
    Modelica.SIunits.Energy Q_A2_use(start=0, fixed=true)
      "Provided usful energy of adsorber 2 during adsorption";

    Modelica.SIunits.Energy E_E(start=0, fixed=true)
      "Integrated exergy flow of evaporator";
    Modelica.SIunits.Energy E_A1_input(start=0, fixed=true)
      "Provided exergy to adsorber 1 for desorption";
    Modelica.SIunits.Energy E_A2_input(start=0, fixed=true)
      "Provided exergy to adsorber 2 for desorption";
    Modelica.SIunits.Energy E_A1_use(start=0, fixed=true)
      "Provided usful exergy of adsorber 1 during adsorption";
    Modelica.SIunits.Energy E_A2_use(start=0, fixed=true)
      "Provided usful exergy of adsorber 2 during adsorption";

    Real COP(unit="J/J") = -(Q_A1_use+Q_A2_use) /
      (Q_A1_input+Q_A2_input+Q_E+Modelica.Constants.small)
      "Coefficient of performance";
    Real COP_ex(unit="J/J") = -(E_A1_use+E_A2_use) /
      (E_A1_input+E_A2_input+E_E+Modelica.Constants.small)
      "Exergy coefficient of performance";
    Real SHP_sor(unit="W/kg") = -(Q_A1_use+Q_A2_use)/
      ((t_cycle)*(2*AdHT.m_sorbent))
      "Specific heating power";
    Real SHP_sor_ads(unit="W/kg") = -(Q_A1_use+Q_A2_use)/
      ((t_cycle)*(2*AdHT.m_sorbent +
      sum(AdHT.twoBedAdHT.adsorberBed1.heatExchanger.wallCell.mass) +
      sum(AdHT.twoBedAdHT.adsorberBed2.heatExchanger.wallCell.mass)))
      "Specific heating power";
    Real SHP_sor_ads_evp_cond(unit="W/kg") = -(Q_A1_use+Q_A2_use)/
      ((t_cycle)*(2*AdHT.m_sorbent +
      sum(AdHT.twoBedAdHT.adsorberBed1.heatExchanger.wallCell.mass) +
      sum(AdHT.twoBedAdHT.adsorberBed2.heatExchanger.wallCell.mass) +
      sum(AdHT.twoBedAdHT.evaporator.tube.wallCell.mass) +
      sum(AdHT.twoBedAdHT.condenser.tube.wallCell.mass)))
      "Specific heating power";

  algorithm
    when (cycleController.cou==50) then
      integrate :=1;
    end when;
    when not (cycleController.cou==50) then
      integrate :=0;
    end when;
  equation
    if (integrate==1) then
      der(Q_E) =AdHT.Q_flow_E;
      der(Q_A1_input) =AdHT.Q_flow_A1_input;
      der(Q_A2_input) =AdHT.Q_flow_A2_input;
      der(Q_A1_use) = AdHT.Q_flow_A1_use;
      der(Q_A2_use) = AdHT.Q_flow_A2_use;
      der(E_E) =AdHT.E_flow_E;
      der(E_A1_input) =AdHT.E_flow_A1_input;
      der(E_A2_input) =AdHT.E_flow_A2_input;
      der(E_A1_use) = AdHT.E_flow_A1_use;
      der(E_A2_use) = AdHT.E_flow_A2_use;
    else
      der(Q_E) = 0;
      der(Q_A1_input) = 0;
      der(Q_A2_input) = 0;
      der(Q_A1_use) = 0;
      der(Q_A2_use) = 0;
      der(E_E) =0;
      der(E_A1_input) =0;
      der(E_A2_input) =0;
      der(E_A1_use) = 0;
      der(E_A2_use) = 0;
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
            textString="Adsorption
Chiller"),Line(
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
      experiment(StopTime=10000, __Dymola_Algorithm="Dassl"));
  end TwoBedAdHT_AHR_8Phases_PDgPH_SG_Water;

  model TwoBedAdHT_MR_8Phases_PHgPD_SG_Water
    "Two-bed adsorption heat transformer with mass recovery using working pair silica gel / water | Pre-heating >= Pre-desorption"

    //
    // Definition of parameters
    //
    parameter Boolean use_LanzerathAdsorber = true
      "= true, if adsorber is used from Lanzerath; otherwise, use finned-tube adsorber heat exchanger";

    parameter Real n_fin_outer=400
      "Number of fins";
    parameter Modelica.SIunits.Length t_fin_outer=0.12/1000
      "Thickness of fins: Production possible down to 0.12 mm";
    parameter Modelica.SIunits.Length h_fin_outer=5/1000
      "Length of fins: Pitch between two core tubes is d_outer * h_fin_outer";

    parameter Real scale_cond = 1
      "Factor to scale condenser";
    parameter Real scale_evap = 1
      "Factor to scale evaporator";

    parameter Modelica.SIunits.Temperature T_amb=273.15 + 25
      "Start value for ambient level";
    parameter Modelica.SIunits.Temperature T_low=273.15 + 25
      "Start value for low-temperature level";
    parameter Modelica.SIunits.Temperature T_med=273.15 + 85
      "Start value for medium-temperature level";
    parameter Modelica.SIunits.Temperature T_hot=273.15 + 115
      "Start value for hot-temperature level";

    parameter Modelica.SIunits.Time t_ph_pc = 25
      "Time for adsorption-based pre-heating (ADS1) and pre-desorption (ADS2)";
    parameter Modelica.SIunits.Time t_ph_des = 25
      "Time for adsorption-based pre-heating (ADS1) and desorption (ADS2)";
    parameter Modelica.SIunits.Time t_use_des = 450
      "Time for heat generation (ADS1) and desorption (ADS2)";
    parameter Modelica.SIunits.Time t_MR_A1tA2 = 25
      "Time for mass recovery from adsorber 1 to adsorber 2";

    parameter Modelica.SIunits.Time t_pc_ph = 25
      "Time for pre-desorption (ADS1) and adsorption-based pre-heating (ADS2)";
    parameter Modelica.SIunits.Time t_des_ph = 25
      "Time for desorption (ADS1) and adsorption-based pre-heating (ADS2)";
    parameter Modelica.SIunits.Time t_des_use = 450
      "Time for desorption (ADS1) and heat generation (ADS2)";
    parameter Modelica.SIunits.Time t_MR_A2tA1= 25
      "Time for mass recovery from adsorber 2 to adsorber 1";

    final parameter Modelica.SIunits.Time t_cycle = t_ph_pc+t_ph_des+t_use_des+
      t_MR_A1tA2+t_pc_ph+t_des_ph+t_des_use+t_MR_A2tA1
      "Cycle time";

    //
    // Definition of models
    //
    MUSCOD.TwoBedAdHT_MR_8Phases_SG_Water_MUSCOD AdHT(
      use_LanzerathAdsorber=use_LanzerathAdsorber,
      T_amb=T_amb,
      T_low=T_low,
      T_med=T_med,
      T_hot=T_hot,
      T_input_ads1=cycleController.T_A1,
      V_input_ads1=cycleController.V_flow_A1,
      openEvaporator_ads1=cycleController.openEvaporator_ads1,
      openCondenser_ads1=cycleController.openCondenser_ads1,
      T_input_ads2=cycleController.T_A2,
      V_input_ads2=cycleController.V_flow_A2,
      openEvaporator_ads2=cycleController.openEvaporator_ads2,
      openCondenser_ads2=cycleController.openCondenser_ads2,
      openMassRecoveryValves=cycleController.openMassRecoveryValves,
      scale_cond=scale_cond,
      scale_evap=scale_evap,
      n_fin_outer=n_fin_outer,
      t_fin_outer=t_fin_outer,
      h_fin_outer=h_fin_outer,
      Q_E(fixed=true),
      Q_C(fixed=true),
      Q_A1(fixed=true),
      Q_A2(fixed=true),
      Q_A1_input(fixed=true),
      Q_A2_input(fixed=true),
      Q_A1_use(fixed=true),
      Q_A2_use(fixed=true),
      Q_A_SHP_sor(fixed=true),
      Q_A_SHP_sor_ads(fixed=true),
      Q_A_SHP_sor_ads_evp_cond(fixed=true),
      E_E(fixed=true),
      E_C(fixed=true),
      E_A1(fixed=true),
      E_A2(fixed=true),
      E_A1_input(fixed=true),
      E_A2_input(fixed=true),
      E_A1_use(fixed=true),
      E_A2_use(fixed=true))
      "Model of the two-bed adsorption heat transformer"
      annotation (Placement(transformation(extent={{20,-20},{60,20}})));

    Components.Controller.PhaseTimeController.AdsorptionHeatTransformer.TwoBedlAdsorptionHeatTransformer_MR_8Phases_PHgPD_CycleCount
      cycleController(
      T_low=T_low,
      T_medium=T_med,
      T_hot=T_hot,
      t_ph_pc=t_ph_pc,
      t_ph_des=t_ph_des,
      t_use_des=t_use_des,
      t_MR_A1tA2=t_MR_A1tA2,
      t_pc_ph=t_pc_ph,
      t_des_ph=t_des_ph,
      t_des_use=t_des_use,
      t_MR_A2tA1=t_MR_A2tA1) "Model of the cycle controller"
      annotation (Placement(transformation(extent={{-60,-20},{-20,20}})));

    //
    // For dymola optimization
    //
    Integer integrate(start=0)
      " = 1, if ready for integration";

    Modelica.SIunits.Energy Q_E(start=0, fixed=true)
      "Integrated heat flow of evaporator";
    Modelica.SIunits.Energy Q_A1_input(start=0, fixed=true)
      "Provided energy to adsorber 1 for desorption";
    Modelica.SIunits.Energy Q_A2_input(start=0, fixed=true)
      "Provided energy to adsorber 2 for desorption";
    Modelica.SIunits.Energy Q_A1_use(start=0, fixed=true)
      "Provided usful energy of adsorber 1 during adsorption";
    Modelica.SIunits.Energy Q_A2_use(start=0, fixed=true)
      "Provided usful energy of adsorber 2 during adsorption";

    Modelica.SIunits.Energy E_E(start=0, fixed=true)
      "Integrated exergy flow of evaporator";
    Modelica.SIunits.Energy E_A1_input(start=0, fixed=true)
      "Provided exergy to adsorber 1 for desorption";
    Modelica.SIunits.Energy E_A2_input(start=0, fixed=true)
      "Provided exergy to adsorber 2 for desorption";
    Modelica.SIunits.Energy E_A1_use(start=0, fixed=true)
      "Provided usful exergy of adsorber 1 during adsorption";
    Modelica.SIunits.Energy E_A2_use(start=0, fixed=true)
      "Provided usful exergy of adsorber 2 during adsorption";

    Real COP(unit="J/J") = -(Q_A1_use+Q_A2_use) /
      (Q_A1_input+Q_A2_input+Q_E+Modelica.Constants.small)
      "Coefficient of performance";
    Real COP_ex(unit="J/J") = -(E_A1_use+E_A2_use) /
      (E_A1_input+E_A2_input+E_E+Modelica.Constants.small)
      "Exergy coefficient of performance";
    Real SHP_sor(unit="W/kg") = -(Q_A1_use+Q_A2_use)/
      ((t_cycle)*(2*AdHT.m_sorbent))
      "Specific heating power";
    Real SHP_sor_ads(unit="W/kg") = -(Q_A1_use+Q_A2_use)/
      ((t_cycle)*(2*AdHT.m_sorbent +
      sum(AdHT.twoBedAdHT.adsorberBed1.heatExchanger.wallCell.mass) +
      sum(AdHT.twoBedAdHT.adsorberBed2.heatExchanger.wallCell.mass)))
      "Specific heating power";
    Real SHP_sor_ads_evp_cond(unit="W/kg") = -(Q_A1_use+Q_A2_use)/
      ((t_cycle)*(2*AdHT.m_sorbent +
      sum(AdHT.twoBedAdHT.adsorberBed1.heatExchanger.wallCell.mass) +
      sum(AdHT.twoBedAdHT.adsorberBed2.heatExchanger.wallCell.mass) +
      sum(AdHT.twoBedAdHT.evaporator.tube.wallCell.mass) +
      sum(AdHT.twoBedAdHT.condenser.tube.wallCell.mass)))
      "Specific heating power";

  algorithm
    when (cycleController.cou==50) then
      integrate :=1;
    end when;
    when not (cycleController.cou==50) then
      integrate :=0;
    end when;
  equation
    if (integrate==1) then
      der(Q_E) =AdHT.Q_flow_E;
      der(Q_A1_input) =AdHT.Q_flow_A1_input;
      der(Q_A2_input) =AdHT.Q_flow_A2_input;
      der(Q_A1_use) = AdHT.Q_flow_A1_use;
      der(Q_A2_use) = AdHT.Q_flow_A2_use;
      der(E_E) =AdHT.E_flow_E;
      der(E_A1_input) =AdHT.E_flow_A1_input;
      der(E_A2_input) =AdHT.E_flow_A2_input;
      der(E_A1_use) = AdHT.E_flow_A1_use;
      der(E_A2_use) = AdHT.E_flow_A2_use;
    else
      der(Q_E) = 0;
      der(Q_A1_input) = 0;
      der(Q_A2_input) = 0;
      der(Q_A1_use) = 0;
      der(Q_A2_use) = 0;
      der(E_E) =0;
      der(E_A1_input) =0;
      der(E_A2_input) =0;
      der(E_A1_use) = 0;
      der(E_A2_use) = 0;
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
            textString="Adsorption
Chiller"),Line(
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
      experiment(StopTime=10000, __Dymola_Algorithm="Dassl"));
  end TwoBedAdHT_MR_8Phases_PHgPD_SG_Water;

  model TwoBedAdHT_MR_8Phases_PDgPH_SG_Water
    "Two-bed adsorption heat transformer with mass recovery using working pair silica gel / water | Pre-desorption >= Pre-heating"

    //
    // Definition of parameters
    //
    parameter Boolean use_LanzerathAdsorber = true
      "= true, if adsorber is used from Lanzerath; otherwise, use finned-tube adsorber heat exchanger";

    parameter Real n_fin_outer=400
      "Number of fins";
    parameter Modelica.SIunits.Length t_fin_outer=0.12/1000
      "Thickness of fins: Production possible down to 0.12 mm";
    parameter Modelica.SIunits.Length h_fin_outer=5/1000
      "Length of fins: Pitch between two core tubes is d_outer * h_fin_outer";

    parameter Real scale_cond = 1
      "Factor to scale condenser";
    parameter Real scale_evap = 1
      "Factor to scale evaporator";

    parameter Modelica.SIunits.Temperature T_amb=273.15 + 25
      "Start value for ambient level";
    parameter Modelica.SIunits.Temperature T_low=273.15 + 25
      "Start value for low-temperature level";
    parameter Modelica.SIunits.Temperature T_med=273.15 + 85
      "Start value for medium-temperature level";
    parameter Modelica.SIunits.Temperature T_hot=273.15 + 115
      "Start value for hot-temperature level";

    parameter Modelica.SIunits.Time t_ph_pc = 25
      "Time for adsorption-based pre-heating (ADS1) and pre-desorption (ADS2)";
    parameter Modelica.SIunits.Time t_use_pc = 25
      "Time for aheat generation (ADS1) and pre-desorption (ADS2)";
    parameter Modelica.SIunits.Time t_use_des = 450
      "Time for heat generation (ADS1) and desorption (ADS2)";
    parameter Modelica.SIunits.Time t_MR_A1tA2 = 25
      "Time for mass recovery from adsorber 1 to adsorber 2";

    parameter Modelica.SIunits.Time t_pc_ph = 25
      "Time for pre-desorption (ADS1) and adsorption-based pre-heating (ADS2)";
    parameter Modelica.SIunits.Time t_pc_use = 25
      "Time for pre-desorption (ADS1) and heat generation (ADS2)";
    parameter Modelica.SIunits.Time t_des_use = 450
      "Time for desorption (ADS1) and heat generation (ADS2)";
    parameter Modelica.SIunits.Time t_MR_A2tA1 = 25
      "Time for mass recovery from adsorber 2 to adsorber 1";

    final parameter Modelica.SIunits.Time t_cycle = t_ph_pc+t_use_pc+t_use_des+
      t_MR_A1tA2+t_pc_ph+t_pc_use+t_des_use+t_MR_A2tA1
      "Cycle time";

    //
    // Definition of models
    //
    MUSCOD.TwoBedAdHT_MR_8Phases_SG_Water_MUSCOD AdHT(
      use_LanzerathAdsorber=use_LanzerathAdsorber,
      T_amb=T_amb,
      T_low=T_low,
      T_med=T_med,
      T_hot=T_hot,
      T_input_ads1=cycleController.T_A1,
      V_input_ads1=cycleController.V_flow_A1,
      openEvaporator_ads1=cycleController.openEvaporator_ads1,
      openCondenser_ads1=cycleController.openCondenser_ads1,
      T_input_ads2=cycleController.T_A2,
      V_input_ads2=cycleController.V_flow_A2,
      openEvaporator_ads2=cycleController.openEvaporator_ads2,
      openCondenser_ads2=cycleController.openCondenser_ads2,
      openMassRecoveryValves=cycleController.openMassRecoveryValves,
      scale_cond=scale_cond,
      scale_evap=scale_evap,
      n_fin_outer=n_fin_outer,
      t_fin_outer=t_fin_outer,
      h_fin_outer=h_fin_outer,
      Q_E(fixed=true),
      Q_C(fixed=true),
      Q_A1(fixed=true),
      Q_A2(fixed=true),
      Q_A1_input(fixed=true),
      Q_A2_input(fixed=true),
      Q_A1_use(fixed=true),
      Q_A2_use(fixed=true),
      Q_A_SHP_sor(fixed=true),
      Q_A_SHP_sor_ads(fixed=true),
      Q_A_SHP_sor_ads_evp_cond(fixed=true),
      E_E(fixed=true),
      E_C(fixed=true),
      E_A1(fixed=true),
      E_A2(fixed=true),
      E_A1_input(fixed=true),
      E_A2_input(fixed=true),
      E_A1_use(fixed=true),
      E_A2_use(fixed=true)) "Model of the two-bed adsorption heat transformer"
      annotation (Placement(transformation(extent={{20,-20},{60,20}})));

    Components.Controller.PhaseTimeController.AdsorptionHeatTransformer.TwoBedlAdsorptionHeatTransformer_MR_8Phases_PDgPH_CycleCount
      cycleController(
      T_low=T_low,
      T_medium=T_med,
      T_hot=T_hot,
      t_ph_pc=t_ph_pc,
      t_use_pc=t_use_pc,
      t_use_des=t_use_des,
      t_MR_A1tA2=t_MR_A1tA2,
      t_pc_ph=t_pc_ph,
      t_pc_use=t_pc_use,
      t_des_use=t_des_use,
      t_MR_A2tA1=t_MR_A2tA1) "Model of the cycle controller"
      annotation (Placement(transformation(extent={{-60,-20},{-20,20}})));

    //
    // For dymola optimization
    //
    Integer integrate(start=0)
      " = 1, if ready for integration";

    Modelica.SIunits.Energy Q_E(start=0, fixed=true)
      "Integrated heat flow of evaporator";
    Modelica.SIunits.Energy Q_A1_input(start=0, fixed=true)
      "Provided energy to adsorber 1 for desorption";
    Modelica.SIunits.Energy Q_A2_input(start=0, fixed=true)
      "Provided energy to adsorber 2 for desorption";
    Modelica.SIunits.Energy Q_A1_use(start=0, fixed=true)
      "Provided usful energy of adsorber 1 during adsorption";
    Modelica.SIunits.Energy Q_A2_use(start=0, fixed=true)
      "Provided usful energy of adsorber 2 during adsorption";

    Modelica.SIunits.Energy E_E(start=0, fixed=true)
      "Integrated exergy flow of evaporator";
    Modelica.SIunits.Energy E_A1_input(start=0, fixed=true)
      "Provided exergy to adsorber 1 for desorption";
    Modelica.SIunits.Energy E_A2_input(start=0, fixed=true)
      "Provided exergy to adsorber 2 for desorption";
    Modelica.SIunits.Energy E_A1_use(start=0, fixed=true)
      "Provided usful exergy of adsorber 1 during adsorption";
    Modelica.SIunits.Energy E_A2_use(start=0, fixed=true)
      "Provided usful exergy of adsorber 2 during adsorption";

    Real COP(unit="J/J") = -(Q_A1_use+Q_A2_use) /
      (Q_A1_input+Q_A2_input+Q_E+Modelica.Constants.small)
      "Coefficient of performance";
    Real COP_ex(unit="J/J") = -(E_A1_use+E_A2_use) /
      (E_A1_input+E_A2_input+E_E+Modelica.Constants.small)
      "Exergy coefficient of performance";
    Real SHP_sor(unit="W/kg") = -(Q_A1_use+Q_A2_use)/
      ((t_cycle)*(2*AdHT.m_sorbent))
      "Specific heating power";
    Real SHP_sor_ads(unit="W/kg") = -(Q_A1_use+Q_A2_use)/
      ((t_cycle)*(2*AdHT.m_sorbent +
      sum(AdHT.twoBedAdHT.adsorberBed1.heatExchanger.wallCell.mass) +
      sum(AdHT.twoBedAdHT.adsorberBed2.heatExchanger.wallCell.mass)))
      "Specific heating power";
    Real SHP_sor_ads_evp_cond(unit="W/kg") = -(Q_A1_use+Q_A2_use)/
      ((t_cycle)*(2*AdHT.m_sorbent +
      sum(AdHT.twoBedAdHT.adsorberBed1.heatExchanger.wallCell.mass) +
      sum(AdHT.twoBedAdHT.adsorberBed2.heatExchanger.wallCell.mass) +
      sum(AdHT.twoBedAdHT.evaporator.tube.wallCell.mass) +
      sum(AdHT.twoBedAdHT.condenser.tube.wallCell.mass)))
      "Specific heating power";

  algorithm
    when (cycleController.cou==50) then
      integrate :=1;
    end when;
    when not (cycleController.cou==50) then
      integrate :=0;
    end when;
  equation
    if (integrate==1) then
      der(Q_E) =AdHT.Q_flow_E;
      der(Q_A1_input) =AdHT.Q_flow_A1_input;
      der(Q_A2_input) =AdHT.Q_flow_A2_input;
      der(Q_A1_use) = AdHT.Q_flow_A1_use;
      der(Q_A2_use) = AdHT.Q_flow_A2_use;
      der(E_E) =AdHT.E_flow_E;
      der(E_A1_input) =AdHT.E_flow_A1_input;
      der(E_A2_input) =AdHT.E_flow_A2_input;
      der(E_A1_use) = AdHT.E_flow_A1_use;
      der(E_A2_use) = AdHT.E_flow_A2_use;
    else
      der(Q_E) = 0;
      der(Q_A1_input) = 0;
      der(Q_A2_input) = 0;
      der(Q_A1_use) = 0;
      der(Q_A2_use) = 0;
      der(E_E) =0;
      der(E_A1_input) =0;
      der(E_A2_input) =0;
      der(E_A1_use) = 0;
      der(E_A2_use) = 0;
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
            textString="Adsorption
Chiller"),Line(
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
      experiment(StopTime=10000, __Dymola_Algorithm="Dassl"));
  end TwoBedAdHT_MR_8Phases_PDgPH_SG_Water;
end HPC2021_AdHT_RecoverySchemes;
