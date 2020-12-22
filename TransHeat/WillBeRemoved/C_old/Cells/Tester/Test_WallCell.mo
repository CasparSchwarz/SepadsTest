within TransHeat.WillBeRemoved.C_old.Cells.Tester;
model Test_WallCell
  "Model to test wall cell"
  extends Modelica.Icons.Example;

  //
  // Definition of models
  //
  Wall.WallCell wall(balancingWallElement=Internals.Types.BalancingWallElement.NoResistances)
    "Wall model"
    annotation (Placement(transformation(extent={{-10,-10},{10,10}})));

equation

  annotation (experiment(StopTime=100000));
end Test_WallCell;
