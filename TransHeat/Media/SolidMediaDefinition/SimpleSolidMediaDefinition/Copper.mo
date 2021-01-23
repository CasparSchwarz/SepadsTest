within TransHeat.Media.SolidMediaDefinition.SimpleSolidMediaDefinition;
model Copper
  "Simple model of copper with constant properties"
  extends BaseClasses.partialSimpleSolidMedia(
    final rho = 8960,
    final c_nom = 380,
    final lambda_nom = 298);

end Copper;
