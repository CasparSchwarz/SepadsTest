within TransHeat.Media.WorkingPair.MultiComponent.Modelica_Gas.Tester;
model test_H2O_EtOH_Silicagel_LambertEtAl_Superposition
  "Test model for superposition of H2O or EtOH / Silicagel, measured by 
   Lambrecht et al. (1931)and fitted by Postweiler (2020)"
  extends BaseClasses.partialTester(
    redeclare final model WorkingPair =
      H2O_EtOH_Silicagel_LambertEtAl_Superposition,
    workingPair(
      type_isotherm=
        TransHeat.Internals.Types.Isotherm.Inverse,
      calculate_caloric_properties=true,
      type_SpecEnthalpySorptive=
        TransHeat.Internals.Types.SpecificEnthalpySorptive.Media_pT,
      type_SpecHeatCapacityAdsorpt=
        TransHeat.Internals.Types.SpecificHeatCapacityAdsorpt.GasVapor));

equation
  //
  // Change equilibrium properties wrt. time
  //
  x_adsorpt = {1e-3 + 0.01*time,
               1e-3 + 0.01*time};
  T_adsorpt = (273.15 + 30) + 0.25*time^2;

  //
  // Annotations
  //
  annotation (experiment(StopTime=10), Documentation(revisions="<html>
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
end test_H2O_EtOH_Silicagel_LambertEtAl_Superposition;
