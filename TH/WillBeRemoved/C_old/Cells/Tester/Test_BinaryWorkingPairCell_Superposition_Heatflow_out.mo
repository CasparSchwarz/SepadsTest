within TransHeat.WillBeRemoved.C_old.Cells.Tester;
model Test_BinaryWorkingPairCell_Superposition_Heatflow_out
  "Tester for binary working pair cell based on superposition approach: Heat port"
  extends Test_BinaryWorkingPairCell_Superposition_Heatflow_in(heatBoundary(
        TFixed=278.15));

  //
  // Annotations
  //
  annotation (experiment(StopTime=500));
end Test_BinaryWorkingPairCell_Superposition_Heatflow_out;
