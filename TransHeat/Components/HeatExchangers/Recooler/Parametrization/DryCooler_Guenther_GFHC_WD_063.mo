within TransHeat.Components.HeatExchangers.Recooler.Parametrization;
record DryCooler_Guenther_GFHC_WD_063
  "Dry cooler GFHC WD 063 from Guenther, fitted by Gibelhaus 2019"
  extends BaseClasses.PartialParametrizationRecord(
    final gamma = 11.52,
    final delta = 303.09,
    final m_flow_nom = 28.78 / 3600 * 1000,
    final pressureDrop_nom = 0.77*10^5,
    final V_flow_air_max = 88368/3600,
    final P_fan_max = 16.2*10^3);

  //
  // Annotations
  //
  annotation (Documentation(revisions="<html>
<ul>
  <li>
  January 14, 2021, by Mirko Engelpracht:<br/>
  First implementation, using the basic parametrization developed by Andrej Gibelhaus in 2018.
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
end DryCooler_Guenther_GFHC_WD_063;
