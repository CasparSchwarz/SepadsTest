within TransHeat.Publications.Paper2019_AdHT_AdsorberDesign.Tester.ModelicaMediaLibrary;
model IdealHeatTransformer_FHP
  "Tester for ideal heat transformer models used to optimize the flex-hand Pareto frontier"
  extends BasesClasses.partialModelicaTester(redeclare
      MUSCOD.ModelicaMediaLibrary.IdealHeatTransformer_FHP idealHeatTransformer(cycle=
          cycleController.cou));

  //
  // Annotations
  //
  annotation (experiment(StopTime=25000), Documentation(revisions="<html>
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
end IdealHeatTransformer_FHP;
