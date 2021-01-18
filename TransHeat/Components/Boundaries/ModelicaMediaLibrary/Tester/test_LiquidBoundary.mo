within TransHeat.Components.Boundaries.ModelicaMediaLibrary.Tester;
model test_LiquidBoundary "Model to test liquid boundary"
  extends BaseClasses.partialMediaBoundaryTester(
    redeclare LiquidBoundary boundaryA_pConst_hConst,
    redeclare LiquidBoundary boundaryA_mConst_hConst,
    redeclare LiquidBoundary boundaryB_pVar_hConst,
    redeclare LiquidBoundary boundaryB_mVar_hVar,
    redeclare LiquidBoundary boundaryC_pConst_TConst,
    redeclare LiquidBoundary boundaryC_VConst_TConst,
    redeclare LiquidBoundary boundaryD_pVar_TConst,
    redeclare LiquidBoundary boundaryD_VVar_TVar(final use_VFlowInput=true, final
        use_TInput=true));

equation
  //
  // Connection of input signals
  //
  connect(input_VVar.y, boundaryD_VVar_TVar.V_flow_input) annotation (Line(
        points={{59,30},{54,30},{54,-59},{31.2,-59}}, color={0,0,127}));
  connect(input_TVar.y, boundaryD_VVar_TVar.T_input) annotation (Line(points={{59,
          -70},{46,-70},{46,-67},{31.2,-67}}, color={0,0,127}));

  //
  // Annotations
  //
  annotation (experiment(StopTime=2500));
end test_LiquidBoundary;
