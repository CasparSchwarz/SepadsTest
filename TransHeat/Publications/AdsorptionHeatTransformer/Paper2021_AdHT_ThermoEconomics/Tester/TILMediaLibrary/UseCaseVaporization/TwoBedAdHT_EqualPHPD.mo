within TransHeat.Publications.AdsorptionHeatTransformer.Paper2021_AdHT_ThermoEconomics.Tester.TILMediaLibrary.UseCaseVaporization;
model TwoBedAdHT_EqualPHPD
  "Test model for a two-bed adsorption heat transformer"
  extends BaseClasses.PartialModelicaTester(
     redeclare MUSCOD.TILMediaLibrary.TwoBedAdHT
      twoBedAdHT(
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
      final eta_pump=0.81,
      final eta_pump_drive=0.88));

  //
  // Definition of models
  //
  PhaseTimeController.TwoBedlAdsorptionHeatTransformer_4Phases__CycleCount
    cycleController(
    T_ads_inlet=cycleController.T_hot,
    t_ph_pc=25,
    t_use_des=200,
    t_pc_ph=25,
    t_des_use=200)
    "Model of the phase time controller"
    annotation (Placement(transformation(extent={{-80,-30},{-20,30}})));

  //
  // For dymola evaluation: General setup
  //
  parameter Integer cyclicSteadyState= 25
    "Cycle at which cyclic-steady-state condition is assmued";

  Integer integrate_completeCycle(start=0)
    " = 1, if ready for integration";
  Integer integrate_halfCycle(start=0)
    " = 1, if ready for integration";

  //
  // For dymola evaluation: Thermodynamic key performance indicators
  //
  Modelica.SIunits.Energy Q_C_completeCycle(start=0, fixed=true)
    "Integrated heat flow of condenser";
  Modelica.SIunits.Energy Q_E_completeCycle(start=0, fixed=true)
    "Integrated heat flow of evaporator";
  Modelica.SIunits.Energy Q_A_input_completeCycle(start=0, fixed=true)
    "Provided energy to adsorber";
  Modelica.SIunits.Energy Q_A_use_completeCycle(start=0, fixed=true)
    "Useful energy of adsorber";
  Modelica.SIunits.Energy Q_C_halfCycle(start=0, fixed=true)
    "Integrated heat flow of condenser";
  Modelica.SIunits.Energy Q_E_halfCycle(start=0, fixed=true)
    "Integrated heat flow of evaporator";
  Modelica.SIunits.Energy Q_A_input_halfCycle(start=0, fixed=true)
    "Provided energy to adsorber";
  Modelica.SIunits.Energy Q_A_use_halfCycle(start=0, fixed=true)
    "Useful energy of adsorber";

  Modelica.SIunits.Energy E_E_completeCycle(start=0, fixed=true)
    "Integrated exergy flow of evaporator";
  Modelica.SIunits.Energy E_A_input_completeCycle(start=0, fixed=true)
    "Provided exergy to adsorber";
  Modelica.SIunits.Energy E_A_use_completeCycle(start=0, fixed=true)
    "Useful exergy of adsorber";
  Modelica.SIunits.Energy E_E_halfCycle(start=0, fixed=true)
    "Integrated exergy flow of evaporator";
  Modelica.SIunits.Energy E_A_input_halfCycle(start=0, fixed=true)
    "Provided exergy to adsorber";
  Modelica.SIunits.Energy E_A_use_halfCycle(start=0, fixed=true)
    "Useful exergy of adsorber";

  Modelica.SIunits.Energy W_el_pumpEvap_completeCycle(start=0, fixed=true)
    "Electrical work required by evaporator pump";
  Modelica.SIunits.Energy W_el_pumpCond_completeCycle(start=0, fixed=true)
    "Electrical work required by condenser pump";
  Modelica.SIunits.Energy W_el_pumpAds1_completeCycle(start=0, fixed=true)
    "Electrical work required by first adsorber pump";
  Modelica.SIunits.Energy W_el_pumpAds2_completeCycle(start=0, fixed=true)
    "Electrical work required by second adsorber pump";
  Modelica.SIunits.Energy W_el_pumpCooler_completeCycle(start=0, fixed=true)
    "Electrical work required by recooler pump";
  Modelica.SIunits.Energy W_el_cooler_completeCycle(start=0, fixed=true)
    "Electrical work required by condenser's dry cooler";
  Modelica.SIunits.Energy W_el_pumpEvap_halfCycle(start=0, fixed=true)
    "Electrical work required by evaporator pump";
  Modelica.SIunits.Energy W_el_pumpCond_halfCycle(start=0, fixed=true)
    "Electrical work required by condenser pump";
  Modelica.SIunits.Energy W_el_pumpAds1_halfCycle(start=0, fixed=true)
    "Electrical work required by first adsorber pump";
  Modelica.SIunits.Energy W_el_pumpAds2_halfCycle(start=0, fixed=true)
    "Electrical work required by second adsorber pump";
  Modelica.SIunits.Energy W_el_pumpCooler_halfCycle(start=0, fixed=true)
    "Electrical work required by recooler pump";
  Modelica.SIunits.Energy W_el_cooler_halfCycle(start=0, fixed=true)
    "Electrical work required by condenser's dry cooler";

  Real eta_ex_completeCycle(unit="J/J") = -E_A_use_completeCycle /
    (E_A_input_completeCycle+E_E_completeCycle+W_el_pumpEvap_completeCycle+
     W_el_pumpCond_completeCycle+W_el_pumpAds1_completeCycle+
     W_el_pumpAds2_completeCycle+W_el_pumpCooler_completeCycle+
     W_el_cooler_completeCycle+Modelica.Constants.small)
    "Exergy efficiency";
  Real eta_ex_halfCycle(unit="J/J") = -E_A_use_halfCycle /
    (E_A_input_halfCycle+E_E_halfCycle+W_el_pumpEvap_halfCycle+
     W_el_pumpCond_halfCycle+W_el_pumpAds1_halfCycle+
     W_el_pumpAds2_halfCycle+W_el_pumpCooler_halfCycle+
     W_el_cooler_halfCycle+Modelica.Constants.small)
    "Exergy efficiency";

  Real COP_completeCycle(unit="J/J") = -Q_A_use_completeCycle /
    (Q_A_input_completeCycle+Q_E_completeCycle+Modelica.Constants.small)
    "Coefficient of performance";
  Real COP_halfCycle(unit="J/J") = -Q_A_use_halfCycle /
    (Q_A_input_halfCycle+Q_E_halfCycle+Modelica.Constants.small)
    "Coefficient of performance";

  Real COP_ex_completeCycle(unit="J/J") = -E_A_use_completeCycle /
    (E_A_input_completeCycle+E_E_completeCycle+Modelica.Constants.small)
    "Exergetic coefficient of performance";
  Real COP_ex_halfCycle(unit="J/J") = -E_A_use_halfCycle /
    (E_A_input_halfCycle+E_E_halfCycle+Modelica.Constants.small)
    "Exergetic coefficient of performance";

  Real EER_completeCycle(unit="J/J") = -Q_A_use_completeCycle /
    (W_el_pumpEvap_completeCycle+
     W_el_pumpCond_completeCycle+W_el_pumpAds1_completeCycle+
     W_el_pumpAds2_completeCycle+W_el_pumpCooler_completeCycle+
     W_el_cooler_completeCycle+Modelica.Constants.small)
    "Energy efficiency ration";
  Real EER_halfCycle(unit="J/J") = -Q_A_use_halfCycle /
    (W_el_pumpEvap_halfCycle+
     W_el_pumpCond_halfCycle+W_el_pumpAds1_halfCycle+
     W_el_pumpAds2_halfCycle+W_el_pumpCooler_halfCycle+
     W_el_cooler_halfCycle+Modelica.Constants.small)
    "Energy efficiency ration";

  Real SHP_sor_completeCycle(unit="W/kg") = -Q_A_use_completeCycle /
    ((cycleController.t_cycle) * (twoBedAdHT.AdHT.summary.mass_sorbent))
    "Specific heating power";
  Real SHP_sor_ads_evp_cond_completeCycle(unit="W/kg") = -Q_A_use_completeCycle /
    ((cycleController.t_cycle) * (twoBedAdHT.AdHT.summary.mass_sorbent +
    twoBedAdHT.AdHT.summary.mass_hx_ads +
    twoBedAdHT.AdHT.summary.mass_hx_evap +
    twoBedAdHT.AdHT.summary.mass_hx_cond))
    "Specific heating power";
  Real SHP_sor_halfCycle(unit="W/kg") = -Q_A_use_halfCycle /
    ((0.5*cycleController.t_cycle) * (twoBedAdHT.AdHT.summary.mass_sorbent))
    "Specific heating power";
  Real SHP_sor_ads_evp_cond_halfCycle(unit="W/kg") = -Q_A_use_halfCycle /
    ((0.5*cycleController.t_cycle) * (twoBedAdHT.AdHT.summary.mass_sorbent +
    twoBedAdHT.AdHT.summary.mass_hx_ads +
    twoBedAdHT.AdHT.summary.mass_hx_evap +
    twoBedAdHT.AdHT.summary.mass_hx_cond))
    "Specific heating power";

  //
  // For dymola evaluation: Economic key performance indicators
  //
  Modelica.SIunits.HeatFlowRate Q_use_avg = -Q_A_use_completeCycle / cycleController.t_cycle
    "Average useful heat flow rate over one cycle";

  final parameter Real I0_hx_ads = 1.5 * 2 * 350 *
    ((twoBedAdHT.geometryModel.A_hxOuter+twoBedAdHT.geometryModel.A_fin)/3.43) ^ 0.6
    "Investment costs of adsorbers incl. vacuum vessel in Euro";
  final parameter Real I0_hx_evp = 1.5 * 350 *
    ((twoBedAdHT.scale_evap*twoBedAdHT.AdHT.evaporatorGeometry.outerHeatTransferArea)/3.43) ^ 0.6
    "Investment costs of adsorbers incl. vacuum vessel in Euro";
  final parameter Real I0_hx_con = 1.5 * 350 *
    ((twoBedAdHT.scale_cond*twoBedAdHT.AdHT.condenserGeometry.outerHeatTransferArea)/3.43) ^ 0.6
    "Investment costs of adsorbers incl. vacuum vessel in Euro";

  Real I0_hx_reCool = 1 * (2638 + 46.8 * (-Q_C_completeCycle) / (cycleController.t_cycle * 1000))
    "Investment costs of adsorbers incl. vacuum vessel in Euro";

  Real I0_pump_ads1 = 508 * ((W_el_pumpAds1_completeCycle/(cycleController.t_cycle/2)) / 370) ^ 0.3
    "Investment costs of adsorber pump 1 in Euro";
  Real I0_pump_ads2 = 508 * ((W_el_pumpAds2_completeCycle/(cycleController.t_cycle/2)) / 370) ^ 0.3
    "Investment costs of adsorber pump 2 in Euro";
  Real I0_pump_evap = 305 * ((W_el_pumpEvap_completeCycle/(cycleController.t_cycle)) / 370) ^ 0.3
    "Investment costs of evaporator pump in Euro";
  Real I0_pump_cond = 305 * (((W_el_pumpCond_completeCycle+W_el_pumpCooler_completeCycle)/(2*cycleController.t_cycle)) / 370) ^ 0.3
    "Investment costs of condenser pump in Euro";

  Real I0 = 1.3 * (I0_hx_ads + I0_hx_evp + I0_hx_con +
    I0_hx_reCool + I0_pump_ads1 + I0_pump_ads2 + I0_pump_evap + I0_pump_cond)
    "Overall investment costs including design, maintaince, etc.";

  Real Iop_reCool = 0.0852 * W_el_cooler_completeCycle / (3600 * 1000)
    "Costs for power consumptiopn of recooler in Euro";
  Real Iop_pumps = 0.0852 * (W_el_pumpAds1_completeCycle+
    W_el_pumpAds2_completeCycle+W_el_pumpEvap_completeCycle+
    W_el_pumpCond_completeCycle+W_el_pumpCooler_completeCycle) / (3600 * 1000)
    "Costs for power consumptiopn of pumps in Euro";
  final parameter Real Iop_valves = 0.0852 * 2 * (4 * 20*1 + 4 * 10*cycleController.t_cycle) / (3600 * 1000)
    "Costs for power consumptiopn of vacuum valves in Euro";
  Real Iop_maint = 0.015*I0
    "Costs for maintace in Euro";

  Real Iop = Iop_reCool + Iop_pumps + Iop_valves + Iop_maint
    "Operation costs in Euro";

  Real I_total = I0 + Iop
    "Total costs";

algorithm
  when (cycleController.cycle==cyclicSteadyState) then
    integrate_completeCycle :=1;
    integrate_halfCycle := 1;
  end when;

  when not (cycleController.cycle==cyclicSteadyState) then
    integrate_completeCycle :=0;
  end when;

  when not (cycleController.cycle==cyclicSteadyState and cycleController.phase < 2) then
    integrate_halfCycle :=0;
  end when;

equation
  if (integrate_completeCycle==1) then
    der(Q_C_completeCycle) = der(twoBedAdHT.AdHT.summary.Q_C);
    der(Q_E_completeCycle) = der(twoBedAdHT.AdHT.summary.Q_E);
    der(Q_A_input_completeCycle) = der(twoBedAdHT.AdHT.summary.Q_A_ads1_input) +
      der(twoBedAdHT.AdHT.summary.Q_A_ads2_input);
    der(Q_A_use_completeCycle) = der(twoBedAdHT.Q_A_use1) +
      der(twoBedAdHT.Q_A_use2);

    der(E_E_completeCycle) = der(twoBedAdHT.E_E);
    der(E_A_input_completeCycle) = der(twoBedAdHT.E_A_input1) +
      der(twoBedAdHT.E_A_input2);
    der(E_A_use_completeCycle) = der(twoBedAdHT.E_A_use1) +
      der(twoBedAdHT.E_A_use2);

    der(W_el_pumpEvap_completeCycle) = twoBedAdHT.evaporatorPump.P_drive;
    der(W_el_pumpCond_completeCycle) = twoBedAdHT.condenserPump.P_drive;
    der(W_el_pumpAds1_completeCycle) = twoBedAdHT.adsorberPump1.P_drive;
    der(W_el_pumpAds2_completeCycle) = twoBedAdHT.adsorberPump2.P_drive;
    der(W_el_pumpCooler_completeCycle) = twoBedAdHT.recoolerPump.P_drive;
    der(W_el_cooler_completeCycle) = twoBedAdHT.condenserCooler.P_el_fans;

  else
    der(Q_C_completeCycle) = 0;
    der(Q_E_completeCycle) = 0;
    der(Q_A_input_completeCycle) = 0;
    der(Q_A_use_completeCycle) = 0;

    der(E_E_completeCycle) = 0;
    der(E_A_input_completeCycle) = 0;
    der(E_A_use_completeCycle) = 0;

    der(W_el_pumpEvap_completeCycle) = 0;
    der(W_el_pumpCond_completeCycle) = 0;
    der(W_el_pumpAds1_completeCycle) = 0;
    der(W_el_pumpAds2_completeCycle) = 0;
    der(W_el_pumpCooler_completeCycle) = 0;
    der(W_el_cooler_completeCycle) = 0;

  end if;

  if (integrate_halfCycle==1) then
    der(Q_C_halfCycle) = der(twoBedAdHT.AdHT.summary.Q_C);
    der(Q_E_halfCycle) = der(twoBedAdHT.AdHT.summary.Q_E);
    der(Q_A_input_halfCycle) = der(twoBedAdHT.AdHT.summary.Q_A_ads1_input) +
      der(twoBedAdHT.AdHT.summary.Q_A_ads2_input);
    der(Q_A_use_halfCycle) = der(twoBedAdHT.Q_A_use1) +
      der(twoBedAdHT.Q_A_use2);

    der(E_E_halfCycle) = der(twoBedAdHT.E_E);
    der(E_A_input_halfCycle) = der(twoBedAdHT.E_A_input1) +
      der(twoBedAdHT.E_A_input2);
    der(E_A_use_halfCycle) = der(twoBedAdHT.E_A_use1) +
      der(twoBedAdHT.E_A_use2);

    der(W_el_pumpEvap_halfCycle) = twoBedAdHT.evaporatorPump.P_drive;
    der(W_el_pumpCond_halfCycle) = twoBedAdHT.condenserPump.P_drive;
    der(W_el_pumpAds1_halfCycle) = twoBedAdHT.adsorberPump1.P_drive;
    der(W_el_pumpAds2_halfCycle) = twoBedAdHT.adsorberPump2.P_drive;
    der(W_el_pumpCooler_halfCycle) = twoBedAdHT.recoolerPump.P_drive;
    der(W_el_cooler_halfCycle) = twoBedAdHT.condenserCooler.P_el_fans;

  else
    der(Q_C_halfCycle) = 0;
    der(Q_E_halfCycle) = 0;
    der(Q_A_input_halfCycle) = 0;
    der(Q_A_use_halfCycle) = 0;

    der(E_E_halfCycle) = 0;
    der(E_A_input_halfCycle) = 0;
    der(E_A_use_halfCycle) = 0;

    der(W_el_pumpEvap_halfCycle) = 0;
    der(W_el_pumpCond_halfCycle) = 0;
    der(W_el_pumpAds1_halfCycle) = 0;
    der(W_el_pumpAds2_halfCycle) = 0;
    der(W_el_pumpCooler_halfCycle) = 0;
    der(W_el_cooler_halfCycle) = 0;

  end if;

  //
  // Annotations
  //
  annotation (experiment(StopTime=25000), Documentation(revisions="<html>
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
end TwoBedAdHT_EqualPHPD;
