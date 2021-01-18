within TransHeat.Applications.HPC2021_AdHT_RecoverySchemes;
package Geometry
  "Package containing records describing geometry of different components"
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
    extends
      Components.HeatExchangers.EvaporatorCondenser.Geometry.EvpConGeometry(
      final d_inner = 0.01467,
      final d_outer = 0.01772,
      length = 2.31,
      final nParallelTubes = 1);

  end PhDThesis_Lanzerath_evp;

  record PhDThesis_Lanzerath_cond
    "Geometry of condenser used by Lanzerath in his PhD thesis"
    extends
      Components.HeatExchangers.EvaporatorCondenser.Geometry.EvpConGeometry(
      final d_inner = 0.008,
      final d_outer = 0.01,
      length = 4.55,
      final nParallelTubes = 1);

  end PhDThesis_Lanzerath_cond;

  record PhDThesis_Lanzerath_ads
    "Geometry of adsorber used by Lanzerath in his PhD thesis"
    extends Components.ClosedAdsorbers.Geometry.AdsorberGeometry(
      final d_inner_hx = 0.01285,
      final d_outer_hx = 0.02086,
      length_hx = 7.355,
      final nParallelTubes_hx = 1);

  end PhDThesis_Lanzerath_ads;
end Geometry;
