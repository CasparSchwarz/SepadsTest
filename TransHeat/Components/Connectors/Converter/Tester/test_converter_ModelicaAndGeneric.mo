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
  annotation (experiment(StopTime=2500));
end test_converter_ModelicaAndGeneric;
