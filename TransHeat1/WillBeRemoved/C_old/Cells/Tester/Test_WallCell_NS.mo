within TransHeat.WillBeRemoved.C_old.Cells.Tester;
model Test_WallCell_NS
  "Model to test wall cell"
  extends Modelica.Icons.Example;

  //
  // Definition of models
  //
  Wall.WallCell wall "Wall model"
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

  annotation (experiment(StopTime=100000));
end Test_WallCell_NS;
