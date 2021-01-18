within TransHeat.Components.Connectors.Converter.Tester;
model test_converter_TILAndGeneric
  "Tester for converter models: Generic<->TILMedia and TILMedia <-> TILMedia"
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
    redeclare Boundaries.TILMediaLibrary.GasBoundary
      converterC_designOutlet,
    redeclare Boundaries.TILMediaLibrary.LiquidBoundary
      converterD_designOutlet,
    redeclare Generic__TIL_VLE      converterA_GenericVLE,
    redeclare TIL_VLE__TIL_Gas           converterA_VLEGas,
    redeclare TIL_VLE__TIL_Gas           converterA_GasVLE,
    redeclare Generic__TIL_VLE      converterA_VLEGeneric,
    redeclare Generic__TIL_VLE      converterB_GenericVLE,
    redeclare Generic__TIL_VLE      converterB_VLEGeneric,
    redeclare TIL_VLE__TIL_Liquid           converterB_VLELiquid,
    redeclare TIL_VLE__TIL_Liquid           converterB_LiquidVLE,
    redeclare Generic__TIL_Gas      converterC_GenericGas,
    redeclare Generic__TIL_Liquid      converterD_GenericLiquid);

  //
  // Annotations
  //
  annotation (experiment(StopTime=2500));
end test_converter_TILAndGeneric;
