within TransHeat.Publications.Paper2021_AC_BinaryMixture.Geometry;
record PhDThesis_Lanzerath_cond
  "Geometry of condenser used by Lanzerath in his PhD thesis"
  extends Components.HeatExchangers.Geometry.EvaporatorCondenser(
    final d_inner = 0.008,
    final d_outer = 0.01,
    final length = 4.55,
    final refrigerantArea=9.503317777e-3,
    final refrigerantVolume=3.373677811/1000,
    final nParallelTubes = 1);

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
end PhDThesis_Lanzerath_cond;
