within TransHeat.Publications.HPC2021_AdHT_RecoverySchemes.Tester.TILMediaLibrary.UseCaseVaporization;
model TwoBedAdHT_MR_EqualPHPD
  "Test model for a two-bed adsorption heat transformer with mass recovery"
  extends TransHeat.Publications.HPC2021_AdHT_RecoverySchemes.BaseClasses.PartialModelicaTester(redeclare
      MUSCOD.TILMediaLibrary.TwoBedAdHT_MR   twoBedAdHT(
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
  TwoBedlAdsorptionHeatTransformer_Recovery_6Phases__CycleCount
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
end TwoBedAdHT_MR_EqualPHPD;
