within TransHeat.Publications.Paper2021_AC_BinaryMixture.MUSCOD;
model TwoBedAdsorptionChiller_SG_H2O_85EtOH
  "Two-bed adsorption chiller with silicagel / water+ethanol workingpair / 85-mol% ethanol"
  extends BasesClasses.PartialAdsorptionChiller_N2(adsorptionChiller(
      u_mInitial_evap_VLE=10000,
      u_mInitial_cond_VLE=11000,
      pInitial_evap_VLE = 3000,
      TInitial_evap_VLE = 283.15,
      pInitial_cond_VLE = 6000,
      TInitial_cond_VLE=283.15,
      final z_iInitial_evap_VLE={0.05},
      final z_iInitial_cond_VLE={0.05},
      final K_evap_start={0.5,2},
      final q_evap_start=2.9e-5,
      final K_cond_start={0.5,2},
      final q_cond_start=2.9e-4,
      final xInitial_Wpair_ads1={0.04655,0.125},
      final xInitial_Wpair_ads2={0.04655,0.125}));

  //
  // Annotations
  //
  annotation (Documentation(revisions="<html>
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
end TwoBedAdsorptionChiller_SG_H2O_85EtOH;
