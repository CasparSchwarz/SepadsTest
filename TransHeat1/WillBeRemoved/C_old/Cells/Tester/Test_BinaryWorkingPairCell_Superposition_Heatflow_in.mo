within TransHeat.WillBeRemoved.C_old.Cells.Tester;
model Test_BinaryWorkingPairCell_Superposition_Heatflow_in
  "Tester for binary working pair cell based on superposition approach: Heat port"
  extends Test_BinaryWorkingPairCell_Superposition;

  //
  // Definition of auxillary models
  //
protected
  C_old.HeatTransfers.HeatTransfer heatTransfer(redeclare model HeatTransfer =
        C_old.HeatTransfers.HeatTransferPhenomena.ConstantAlphaA (
          constantAlphaA=100)) "Heat transfer model for working pair cell"
    annotation (Placement(transformation(
        extent={{-10,-6},{10,6}},
        rotation=270,
        origin={0,44})));

  //
  // Definition of boundaries
  //
  TIL.OtherComponents.Thermal.HeatBoundary heatBoundary(
    Q_flowFixed=25,
    boundaryType="T",
    TFixed=433.15)
    "Heat boundary for working pair cell"
    annotation(Placement(transformation(extent={{-4,-6},{4,6}},rotation=90,origin={0,60})));

equation
  //
  // Connections
  //
  connect(heatBoundary.heatPort,heatTransfer.heatPortA[1]) annotation (Line(
      points={{0,60},{0,54}},
      color={204,0,0},
      thickness=0.5));
  connect(heatTransfer.heatPortB[1], multiWorkingPairCell.heatPortB)
    annotation (Line(
      points={{0,34},{0,12}},
      color={204,0,0},
      thickness=0.5));

  //
  // Annotations
  //
  annotation (experiment(StopTime=500));
end Test_BinaryWorkingPairCell_Superposition_Heatflow_in;
