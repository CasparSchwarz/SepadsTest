within TransHeat.Publications.HPC2021_AdHT_RecoverySchemes.Geometry;
record PhDThesis_Lanzerath_ads
  "Geometry of adsorber used by Lanzerath in his PhD thesis"
  extends Components.ClosedAdsorbers.Geometry.ClosedAdsorber(
    final d_inner_hx = 0.01285,
    final d_outer_hx = 0.02086,
    length_hx = 7.355,
    final nParallelTubes_hx = 1);

  //
  // Annotations
  //
  annotation (Documentation(revisions="<html>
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
end PhDThesis_Lanzerath_ads;
