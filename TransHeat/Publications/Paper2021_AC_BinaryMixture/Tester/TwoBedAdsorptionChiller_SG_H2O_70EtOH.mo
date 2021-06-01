within TransHeat.Publications.Paper2021_AC_BinaryMixture.Tester;
model TwoBedAdsorptionChiller_SG_H2O_70EtOH
  "Test model for two-bed adsorption chiller with silicagel / water + ethanol as working pair / 70-mol% ethanol"
  extends BasesClasses.PartialModelicaTester(redeclare
      MUSCOD.TwoBedAdsorptionChiller_SG_H2O_70EtOH twoBedAdsorptionChiller);

  //
  // For dymola optimization
  //
  Integer integrate(start=0)
    " = 1, if ready for integration";

  Modelica.SIunits.Energy Q_E(start=0, fixed=true)
    "Integrated heat flow of evaporator";
  Modelica.SIunits.Energy Q_A_input(start=0, fixed=true)
    "Provided energy to adsorber for isosteric heating and desorption";

  Real COP(unit="J/J") = Q_E /
    (Q_A_input+Modelica.Constants.small)
    "Coefficient of performance";

  Real SCP_sor(unit="W/kg") = Q_E /
    ((2*cycleController.t_firstHalfe) * (2 * twoBedAdsorptionChiller.m_sorbent))
    "Specific cooling power";
  Real SCP_sor_ads(unit="W/kg") = Q_E /
    ((2*cycleController.t_firstHalfe) * (2 * twoBedAdsorptionChiller.m_sorbent +
    twoBedAdsorptionChiller.adsorptionChiller.summary.mass_hx_ads))
    "Specific cooling power";
  Real SCP_sor_ads_evp_cond(unit="W/kg") = Q_E /
    ((2*cycleController.t_firstHalfe) * (2 * twoBedAdsorptionChiller.m_sorbent +
    twoBedAdsorptionChiller.adsorptionChiller.summary.mass_hx_ads +
    twoBedAdsorptionChiller.adsorptionChiller.summary.mass_hx_evap +
    twoBedAdsorptionChiller.adsorptionChiller.summary.mass_hx_cond))
    "Specific cooling power";

algorithm
  when (cycleController.cycle==cyclicSteadyState) then
    integrate :=1;
  end when;
  when not (cycleController.cycle==cyclicSteadyState) then
    integrate :=0;
  end when;
equation
  if (integrate==1) then
    der(Q_E) =
      twoBedAdsorptionChiller.adsorptionChiller.summary.evaporator.DH_liquid;
    der(Q_A_input) =
      twoBedAdsorptionChiller.adsorptionChiller.summary.Q_flow_ads1_input +
      twoBedAdsorptionChiller.adsorptionChiller.summary.Q_flow_ads2_input;
  else
    der(Q_E) = 0;
    der(Q_A_input) = 0;
  end if;

  //
  // Annotations
  //
  annotation (experiment(
      StopTime=25000,
      Tolerance=0.001,
      __Dymola_Algorithm="Dassl"), Documentation(revisions="<html>
<ul>
  <li>
  January 29, 2021, by Mirko Engelpracht:<br/>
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
end TwoBedAdsorptionChiller_SG_H2O_70EtOH;
