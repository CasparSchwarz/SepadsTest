within TransHeat.Components.Boundaries.GenericMediaLibrary.Tester;
model test_genericBoundary "Model to test generic boundary"
  extends BaseClasses.partialBoundaryTester(
    redeclare GenericBoundary boundaryA_pConst_hConst,
    redeclare GenericBoundary boundaryA_mConst_hConst,
    redeclare GenericBoundary boundaryB_pVar_hConst,
    redeclare GenericBoundary boundaryB_mVar_hVar);

  //
  // Annotations
  //
  annotation (experiment(StopTime=2500));
end test_genericBoundary;
