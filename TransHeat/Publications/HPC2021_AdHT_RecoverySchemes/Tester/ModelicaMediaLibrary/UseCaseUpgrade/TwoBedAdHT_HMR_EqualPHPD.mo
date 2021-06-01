within TransHeat.Publications.HPC2021_AdHT_RecoverySchemes.Tester.ModelicaMediaLibrary.UseCaseUpgrade;
model TwoBedAdHT_HMR_EqualPHPD
  "Test model for a two-bed adsorption heat transformer with heat and mass recovery"
  extends TransHeat.Publications.HPC2021_AdHT_RecoverySchemes.BaseClasses.PartialModelicaTester(redeclare
      MUSCOD.ModelicaMediaLibrary.TwoBedAdHT_HMR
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
      V_flow_ads(displayUnit="l/min") = 8.3333333333333e-06,
      massRecovery=cycleController.openRecoveryValves));

  //
  // Definition of models
  //
  TwoBedlAdsorptionHeatTransformer_Recovery_6Phases__CycleCount
    cycleController(
    t_ph_pc=50,
    t_use_des=75,
    t_pc_ph=50,
    t_des_use=75)
    "Model of the phase time controller"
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
end TwoBedAdHT_HMR_EqualPHPD;
