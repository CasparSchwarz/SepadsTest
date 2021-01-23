within TransHeat.Media.SolidMediaDefinition.BaseClasses;
partial model partialSimpleSolidMedia
  "Base record all simple solid media models"
  extends partialSolidMedia;

equation
  //
  // Constant wall properties
  //
  c = c_nom
    "Heat capacity of wall material";
  lambda = lambda_nom
    "Thermal conductivity of wall material";

end partialSimpleSolidMedia;
