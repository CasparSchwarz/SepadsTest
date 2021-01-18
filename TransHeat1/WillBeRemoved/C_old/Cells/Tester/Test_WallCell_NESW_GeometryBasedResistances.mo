within TransHeat.WillBeRemoved.C_old.Cells.Tester;
model Test_WallCell_NESW_GeometryBasedResistances
  "Model to test wall cell"
  extends Modelica.Icons.Example;

  //
  // Definition of models
  //
  Wall.WallCell wall(
    balancingWallElement=Internals.Types.BalancingWallElement.NSandWE,
    redeclare model HeatTransferModel_WE =
        TransportPhenomena.HeatTransfer.Wall.LambdaPlain_GeometryBased,
    redeclare model HeatTransferModel_NS =
        TransportPhenomena.HeatTransfer.Wall.LambdaCircular_GeometryBased (
          d_inner=0.01, d_outer=1)) "Wall model"
    annotation (Placement(transformation(extent={{-10,-10},{10,10}})));

  TIL.OtherComponents.Thermal.HeatBoundary heatBoundary_N(
    Q_flowFixed=100,
    boundaryType="T",
    TFixed=363.15)
    "Heat source boundary at N port"
    annotation(Placement(transformation(extent={{-4,-6},{4,6}},rotation=90,origin={0,40})));

  TIL.OtherComponents.Thermal.HeatBoundary heatBoundary_S(
    Q_flowFixed=100,
    boundaryType="T")
    "Heat source boundary at S port"
    annotation(Placement(transformation(extent={{-4,-6},{4,6}},rotation=90,origin={0,-40})));

  TIL.OtherComponents.Thermal.HeatBoundary heatBoundary_W(
    Q_flowFixed=100,
    boundaryType="T",
    TFixed=333.15) "Heat source boundary at W port"
    annotation(Placement(transformation(extent={{-4,-6},{4,6}},rotation=180,origin={-40,0})));

  TIL.OtherComponents.Thermal.HeatBoundary heatBoundary_E(
    Q_flowFixed=100,
    boundaryType="T") "Heat source boundary at E port"
    annotation(Placement(transformation(extent={{-4,-6},{4,6}},rotation=180,origin={40,0})));

equation
  //
  // Connections
  //
  connect(heatBoundary_N.heatPort, wall.heatPort_N) annotation (Line(
      points={{0,40},{0,10}},
      color={204,0,0},
      thickness=0.5));
  connect(wall.heatPort_S, heatBoundary_S.heatPort) annotation (Line(
      points={{0,-10},{0,-40}},
      color={204,0,0},
      thickness=0.5));

  connect(heatBoundary_W.heatPort, wall.heatPort_W) annotation (Line(
      points={{-40,0},{-10,0}},
      color={204,0,0},
      thickness=0.5));
  connect(wall.heatPort_E, heatBoundary_E.heatPort) annotation (Line(
      points={{10,0},{40,0}},
      color={204,0,0},
      thickness=0.5));
  annotation (experiment(StopTime=100000));
end Test_WallCell_NESW_GeometryBasedResistances;
