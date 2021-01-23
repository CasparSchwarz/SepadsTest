within TransHeat.Components.Cells.ModelicaMediaLibrary;
model WallCell
  "Model of homogenous wall cell"

  //
  // Definition of parameters
  //
  replaceable model Solid =
    Media.SolidMediaDefinition.SimpleSolidMediaDefinition.Aluminium
    constrainedby Media.SolidMediaDefinition.BaseClasses.partialSolidMedia
    "Model calculating properties of wall material"
    annotation (Dialog(tab="Media", group="Media Model"),
                choicesAllMatching = true,
                Evaluate=true,
                HideResult = true);

  //
  // Extensions
  //
  extends BaseClasses.partialWallCell;

  //
  // Instanziation of models
  //
  Solid solid(
    final T=T)
    "Properties of wall material"
    annotation (Placement(transformation(extent={{-10,-10},{10,10}})));

equation
  //
  // Passing through properties of media model
  //
  rho = solid.rho
    "Density of wall cell";

  c = solid.c
    "Specific heat capacity of wall cell";
  lambda = solid.lambda
    "Thermal conductivity of wall cell";

end WallCell;
