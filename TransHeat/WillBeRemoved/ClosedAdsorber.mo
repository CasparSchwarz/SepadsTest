within TransHeat.WillBeRemoved;
model ClosedAdsorber "Closed adsorber model"
  extends Components.ClosedAdsorbers.BaseClasses.partialAdsorber_N1(
      workingPairCell(each final nPorts_B=1));

equation
  //
  // Connections
  //
  connect(workingPairCell.heatPortA, heatPort) annotation (Line(
      points={{-12,0},{-100,0}},
      color={204,0,0},
      thickness=0.5));
  connect(vLeSplitterJunction_A.vLeFluidPortB, workingPairCell.vlePortA)
    annotation (Line(
      points={{0,70},{0,14}},
      color={153,204,0},
      thickness=0.5));
  connect(vLeSplitterJunction_B.vLeFluidPortB, workingPairCell.vlePortB[1])
    annotation (Line(
      points={{0,-70},{0,-10}},
      color={153,204,0},
      thickness=0.5));
end ClosedAdsorber;
