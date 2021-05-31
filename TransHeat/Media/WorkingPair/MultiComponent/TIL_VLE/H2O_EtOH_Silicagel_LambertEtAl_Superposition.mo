within TransHeat.Media.WorkingPair.MultiComponent.TIL_VLE;
model H2O_EtOH_Silicagel_LambertEtAl_Superposition
  "Superposition of H2O or EtOH / Silicagel, measured by Lambrecht et al. (1931)
   and fitted by Postweiler (2020)"
  extends BaseClasses.PartialMultiWPair_Superposition_N2(
    final no_components = 2,
    final M_adsorpt = {0.018015267,0.04606844},
    type_SpecEnthalpySorptive=
      Internals.Types.SpecificEnthalpySorptive.Media_pT,
    type_SpecHeatCapacityAdsorpt=
      Internals.Types.SpecificHeatCapacityAdsorpt.GasVapor,
    final type_SpecEnthalpyAdsorpt=
      Internals.Types.SpecificEnthalpyAdsorpt.AdsEnthalpy,
    final type_AdsorptionEnthalpy=
      Internals.Types.AdsorptionEnthalpy.ClausiusClapeyron,
    final avoid_events = true,
    final type_Media=Internals.Types.MediaModel.TIL_VLE,
    redeclare final model WorkingPair_comp1 =
      SingleComponent.TIL_VLE.H2O_Silicagel_LambertEtAl,
    redeclare final model WorkingPair_comp2 =
      SingleComponent.TIL_VLE.EtOH_Silicagel_LambertEtAl,
    workingPair_comp1(
      final use_SpecVolumeAdsorpt=use_SpecVolumeAdsorpt,
      final use_stateLimiter=use_stateLimiter,
      final p_min=p_min[1]),
    workingPair_comp2(
      final use_SpecVolumeAdsorpt=use_SpecVolumeAdsorpt,
      final use_stateLimiter=use_stateLimiter,
      final p_min=p_min[2]));

  //
  // Annotations
  //
  annotation (Documentation(revisions="<html>
<ul>
  <li>
  December 15, 2020, by Mirko Engelpracht:<br/>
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
end H2O_EtOH_Silicagel_LambertEtAl_Superposition;
