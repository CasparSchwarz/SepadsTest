within TransHeat.Media.VLE.GibbsExcess.FlashCalculation.TIL_VLE.Tester;
model test_WatherEthanol_NRTLAspen "Test model for all flash models using activities calculated according to 
   NRTL approach using Aspen approach for temperature dependancy"
  extends test_WaterEthanol_IdealActivities(
    redeclare final model ActivityModel =
      ActivityCoefficient.NRTL.ParametrizedModels.AspenApproach_WaterEthanol,
        Flash_pTz(
          K_start={1,10},
          q_start=5,
          v_avg_m_start=10,
          u_avg_m_start=130000),
        Flash_phz(
          K_start={1,10},
          q_start=5,
          T_start=T + 10,
          v_avg_m_start=10,
          u_avg_m_start=130000),
        Flash_uvz(
          K_start={1,10},
          q_start=5,
          p_start=min(p_sat),
          T_start=T + 10));

  //
  // Annotations
  //
  annotation (experiment(StopTime=100), Documentation(revisions="<html>
<ul>
  <li>
  December 21, 2020, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>", info="<html>
<p>
A short introduction.
</p>
<h4>Main equations</h4>
<p>
Most important equations (e.g., mass and energy balances).
</p>
<h4>Assumptions and limitations</h4>
<p>
Main assumptions and limitations (e.g., ideal mixture).
</p>
<h4>Typical use</h4>
<p>
Typical use of model (e.g., to calculate mass transfer within sorbent).
</p>
<h4>Important parameters and options</h4>
<p>
Main parameters and options of the model (e.g., description of most important flags).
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
<h4>References</h4>
<p>
xxx
</p>
</html>"));
end test_WatherEthanol_NRTLAspen;
