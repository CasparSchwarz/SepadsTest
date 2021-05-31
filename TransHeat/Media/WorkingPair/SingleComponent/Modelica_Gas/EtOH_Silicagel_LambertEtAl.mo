within TransHeat.Media.WorkingPair.SingleComponent.Modelica_Gas;
model EtOH_Silicagel_LambertEtAl
  "Modelica Gas | EtOH / Silicagel, measured by Lambrecht et al. (1931) and fitted by
   Postweiler (2020)"
  extends ParameterizedModels.EtOH_Silicagel_LambertEtAl(
    final use_SpecVolumeAdsorpt=false,
    type_SpecEnthalpySorptive=
      Internals.Types.SpecificEnthalpySorptive.Media_pT,
    type_SpecHeatCapacityAdsorpt=
      Internals.Types.SpecificHeatCapacityAdsorpt.GasVapor,
    final type_Media=Internals.Types.MediaModel.Modelica_IG,
    redeclare final model MediaModel =
      MediaModels.SingleMediaModel_Surface_Modelica_Gas (
        redeclare final package Medium =
          Modelica.Media.IdealGases.SingleGases.C2H5OH),
    final avoid_events=true);

  //
  // Annotations
  //
  annotation (Documentation(revisions="<html>
<ul>
  <li>
  December 14, 2020, by Mirko Engelpracht:<br/>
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
end EtOH_Silicagel_LambertEtAl;
