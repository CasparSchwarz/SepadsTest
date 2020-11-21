within TransHeat.Components.ClosedAdsorbers;
model ClosedAdsorber
  "Closed adsorber model"
  extends BaseClasses.partialAdsorber_SingleComponent;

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
  connect(workingPairCell.vlePortB, vLeSplitterJunction_B.vLeFluidPortB)
    annotation (Line(
      points={{0,-10},{0,-70}},
      color={153,204,0},
      thickness=0.5));
end ClosedAdsorber;
