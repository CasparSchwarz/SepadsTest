within TransHeat.Components.Cells.TILMediaLibrary;
model WallCell
  "Model of homogenous wall cell"

  //
  // Definition of parameters
  //
  replaceable model WallMaterial =
    TILMedia.SolidTypes.TILMedia_Aluminum
    constrainedby TILMedia.SolidTypes.BaseSolid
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
  TILMedia.Solid solid(
    final T = T,
    redeclare final model SolidType = WallMaterial)
    "Properties of wall material"
    annotation (Placement(transformation(extent={{-10,-10},{10,10}})));

equation
  //
  // Passing through properties of media model
  //
  rho = solid.d
    "Density of wall cell";

  c = solid.cp
    "Specific heat capacity of wall cell";
  lambda = solid.lambda
    "Thermal conductivity of wall cell";

end WallCell;
