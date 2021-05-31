within TransHeat.Components.PhaseSeperators.TILMediaLibrary.Tester;
model test_binaryPhaseSeperator_GE
  "Tester for phase seperator of binary mixturing using GE model and depending on u_m, v_m, and z_m"
  extends BaseClasses.partialTester_binaryPhaseSeperator_GE(
    redeclare final model PhaseSeperator = BinaryPhaseSeperator_GE,
      phaseSeperator(
      V=10/1000,
      final no_components=no_components,
      z_iInitial=z_i_start,
      v_mInitial=v_m_start,
      u_mInitial=u_m_start,
      final vleFluidType1=vleFluidType1,
      final vleFluidType2=vleFluidType2));

  //
  // Definition of mixture
  //
  parameter TILMedia.VLEFluidTypes.TILMedia_Water vleFluidType1
    "Type record of the VLE fluid or VLE fluid mixture"
    annotation(Dialog(tab="General", group="Mixture"));
  parameter TILMedia.VLEFluidTypes.TILMedia_Ethanol vleFluidType2
    "Type record of the VLE fluid or VLE fluid mixture"
    annotation(Dialog(tab="General", group="Mixture"));

  // Start parameters
  //
  parameter Modelica.SIunits.MoleFraction z_i_start[no_components - 1]={0.78}
    "Start values for overall molar composition of independent components";
  parameter Modelica.SIunits.MolarVolume v_m_start=0.0001
    "Start value for molar volume";
  parameter Modelica.SIunits.MolarInternalEnergy u_m_start=5000
    "Start value for molar internal energy";

  // Annotations
  //
  annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(
        coordinateSystem(preserveAspectRatio=false)),
    experiment(StopTime=100000),
    Documentation(revisions="<html>
<ul>
  <li>
  January 13, 2021, by Mirko Engelpracht:<br/>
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
end test_binaryPhaseSeperator_GE;
