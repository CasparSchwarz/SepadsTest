within TransHeat.Applications.Paper2021_AC_BinaryMixture;
model TwoBedChiller_SG_Water
  "Two-bed adsorption chiller using working pair silica gel / water"

  //
  // Definition of parameters
  //
  parameter Modelica.SIunits.Temperature T_low=288.15
    "Start value for low-temperature level";
  parameter Modelica.SIunits.Temperature T_med=303.15
    "Start value for medium-temperature level";
  parameter Modelica.SIunits.Temperature T_hot=363.15
    "Start value for hot-temperature level";

  parameter Modelica.SIunits.Time t_firstHalfe=189.526752264889
    "Cycle time of first half cycle";
  parameter Modelica.SIunits.Time t_secondHalfe=189.968109467329
    "Cycle time of second half cycle";

  //
  // Definition of models
  //
  MUSCOD.TwoBedChiller_SG_Water_MUSCOD chiller(
    T_input_ads1=cycleController.T_input_ads1,
    T_input_ads2=cycleController.T_input_ads2,
    T_low=T_low,
    T_med=T_med,
    T_hot=T_hot,
    V_flow_evp=0.000191666666666667,
    V_flow_ads=0.000166666666666667,
    V_flow_cond=0.00067,
    COP_min=0.1,
    twoBedAdsorptionChiller(dInitial_VLE_cond=660.300830291391,
                            dInitial_VLE_evap = 250.837992687029,
                            xInitial = 0.07289732233))
                 "Model of the two-bed adsorption chiller"
    annotation (Placement(transformation(extent={{20,-20},{60,20}})));

  Components.Controller.PhaseTimeController.TwoBedAdsorptionChiller_CycleCount
    cycleController(
    T_low=T_low,
    T_med=T_med,
    T_hot=T_hot,
    t_firstHalfe=t_firstHalfe,
    t_secondHalfe=t_secondHalfe) "Model of the cycle controller"
    annotation (Placement(transformation(extent={{-60,-20},{-20,20}})));

  //
  // For dymola optimization
  //
  Integer integrate(start=0)
    " = 1, if ready for integration";

  Modelica.SIunits.Energy Q_E(start=0)
    "Integrated heat flow of evaporator";
  Modelica.SIunits.Energy Q_A1_input(start=0)
    "Provided energy to adsorber 1 for isosteric heating and desorption";
  Modelica.SIunits.Energy Q_A2_input(start=0)
    "Provided energy to adsorber 2 for isosteric heating and desorption";

  Real COP(unit="J/J", start=0) = -Q_E /
    (Q_A1_input+Q_A2_input+Modelica.Constants.small)
    "Coefficient of performance";
  Real SCP_sor(unit="W/kg", start=0) = -Q_E /
    ((Modelica.Constants.small + t_firstHalfe + t_secondHalfe) * (chiller.m_sorbent))
    "Specific cooling power";
  Real SCP_sor_ads(unit="W/kg", start=0) = -Q_E /
    ((Modelica.Constants.small + t_firstHalfe + t_secondHalfe) * (chiller.m_sorbent +
    sum(chiller.twoBedAdsorptionChiller.adsorberBed1.heatExchanger.wallCell.mass) +
    sum(chiller.twoBedAdsorptionChiller.adsorberBed2.heatExchanger.wallCell.mass)))
    "Specific cooling power";
  Real SCP_sor_ads_evp_cond(unit="W/kg", start=0) = -Q_E /
    ((Modelica.Constants.small + t_firstHalfe + t_secondHalfe) * (chiller.m_sorbent +
    sum(chiller.twoBedAdsorptionChiller.adsorberBed1.heatExchanger.wallCell.mass) +
    sum(chiller.twoBedAdsorptionChiller.adsorberBed2.heatExchanger.wallCell.mass) +
    sum(chiller.twoBedAdsorptionChiller.evaporator.tube.wallCell.mass) +
    sum(chiller.twoBedAdsorptionChiller.condenser.tube.wallCell.mass)))
    "Specific cooling power";

algorithm
  when (cycleController.cou==50) then
    integrate :=1;
  end when;
  when not
          (cycleController.cou==50) then
    integrate :=0;
  end when;
equation
  if (integrate==1) then
    der(Q_E) = chiller.Q_flow_E;
    der(Q_A1_input) = chiller.Q_flow_A1_input;
    der(Q_A2_input) = chiller.Q_flow_A2_input;
  else
    der(Q_E) = 0;
    der(Q_A1_input) = 0;
    der(Q_A2_input) = 0;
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
    experiment(StopTime=20000, Interval=1));
end TwoBedChiller_SG_Water;
