within TransHeat.Components.Connectors.Converter.Tester;
model test_converter_ModelicaAndGeneric
  "Tester for converter models: Generic<->Modelica.Media and Modelica.Media <-> Modelica.Media"
  extends BaseClasses.partialTest_converter(
    redeclare Boundaries.GenericMediaLibrary.GenericBoundary
      converterA_designInput,
    redeclare Boundaries.GenericMediaLibrary.GenericBoundary
      converterB_designInput,
    redeclare Boundaries.GenericMediaLibrary.GenericBoundary
      converterA_designOutput,
    redeclare Boundaries.GenericMediaLibrary.GenericBoundary
      converterB_designOutput,
    redeclare Boundaries.GenericMediaLibrary.GenericBoundary
      converterC_designInput,
    redeclare Boundaries.GenericMediaLibrary.GenericBoundary
      converterD_designInput,
    redeclare Boundaries.ModelicaMediaLibrary.GasBoundary
      converterC_designOutlet,
    redeclare Boundaries.ModelicaMediaLibrary.LiquidBoundary
      converterD_designOutlet,
    redeclare Generic__Modelica_VLE converterA_GenericVLE,
    redeclare Modelica_VLE__Modelica_Gas converterA_VLEGas,
    redeclare Modelica_VLE__Modelica_Gas converterA_GasVLE,
    redeclare Generic__Modelica_VLE converterA_VLEGeneric,
    redeclare Generic__Modelica_VLE converterB_GenericVLE,
    redeclare Generic__Modelica_VLE converterB_VLEGeneric,
    redeclare Modelica_VLE__Modelica_Liquid converterB_VLELiquid,
    redeclare Modelica_VLE__Modelica_Liquid converterB_LiquidVLE,
    redeclare Generic__Modelica_Gas converterC_GenericGas,
    redeclare Generic__Modelica_Liquid converterD_GenericLiquid);

  //
  // Annotations
  //
  annotation (experiment(StopTime=2500), Documentation(revisions="<html>
<ul>
  <li>
  January 11, 2021, by Mirko Engelpracht:<br/>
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
end test_converter_ModelicaAndGeneric;
