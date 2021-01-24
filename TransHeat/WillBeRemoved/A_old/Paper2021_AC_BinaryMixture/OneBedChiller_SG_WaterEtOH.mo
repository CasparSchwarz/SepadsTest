within TransHeat.WillBeRemoved.A_old.Paper2021_AC_BinaryMixture;
model OneBedChiller_SG_WaterEtOH
  "One-bed adsorption chiller using working pair silica gel / water & ethanol"

  //
  // Definition of parameters
  //
  parameter Modelica.SIunits.Temperature T_low=283.15
    "Start value for low-temperature level";
  parameter Modelica.SIunits.Temperature T_med=298.15
    "Start value for medium-temperature level";
  parameter Modelica.SIunits.Temperature T_hot=358.15
    "Start value for hot-temperature level";

  parameter Modelica.SIunits.Time t_firstHalfe=150
    "Cycle time of first half cycle";
  parameter Modelica.SIunits.Time t_secondHalfe=150
    "Cycle time of second half cycle";

  //
  // Definition of models
  //
  MUSCOD.OneBedChiller_SG_WaterEtOH_MUSCOD chiller(
    T_low=T_low,
    T_med=T_med,
    T_hot=T_hot,
    V_flow_evp=0.000191666666666667,
    V_flow_ads=0.000166666666666667,
    V_flow_cond=0.00067,
    T_input_ads=cycleController.T_input_ads1)
    "Model of the onr-bed adsorption chiller"
    annotation (Placement(transformation(extent={{20,-20},{60,20}})));

  Components.Controller.PhaseTimeController.AdsorptionChiller.TwoBedAdsorptionChiller_CycleCount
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

  Modelica.SIunits.Energy Q_E(start=0, fixed=true)
    "Integrated heat flow of evaporator";
  Modelica.SIunits.Energy Q_A_input(start=0, fixed=true)
    "Provided energy to adsorber for isosteric heating and desorption";

  Real COP(unit="J/J") = -Q_E /
    (Q_A_input+Modelica.Constants.small)
    "Coefficient of performance";
  Real SCP_sor(unit="W/kg") = -Q_E /
    ((t_firstHalfe + t_secondHalfe) * (chiller.m_sorbent))
    "Specific cooling power";
  Real SCP_sor_ads(unit="W/kg") = -Q_E /
    ((t_firstHalfe + t_secondHalfe) * (chiller.m_sorbent +
    sum(chiller.oneBedAdsorptionChiller.adsorberBed.heatExchanger.wallCell.mass)))
    "Specific cooling power";
  Real SCP_sor_ads_evp_cond(unit="W/kg") = -Q_E /
    ((t_firstHalfe + t_secondHalfe) * (chiller.m_sorbent +
    sum(chiller.oneBedAdsorptionChiller.adsorberBed.heatExchanger.wallCell.mass) +
    sum(chiller.oneBedAdsorptionChiller.evaporator.tube.wallCell.mass) +
    sum(chiller.oneBedAdsorptionChiller.condenser.tube.wallCell.mass)))
    "Specific cooling power";

algorithm
  when (cycleController.cou==50) then
    integrate :=1;
  end when;
  when not (cycleController.cou==50) then
    integrate :=0;
  end when;
equation
  if (integrate==1) then
    der(Q_E) = chiller.Q_flow_E;
    der(Q_A_input) = chiller.Q_flow_A_input;
  else
    der(Q_E) = 0;
    der(Q_A_input) = 0;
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
    experiment(StopTime=10000));
end OneBedChiller_SG_WaterEtOH;
