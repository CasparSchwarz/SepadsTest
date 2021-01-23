within TransHeat.Media.SolidMediaDefinition.SimpleSolidMediaDefinition;
model Steel
  "Simple model of steel with constant properties"
  extends BaseClasses.partialSimpleSolidMedia(
    final rho = 7800,
    final c_nom = 490,
    final lambda_nom = 40);

end Steel;
