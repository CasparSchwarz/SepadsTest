within TransHeat.Media.SolidMediaDefinition.SimpleSolidMediaDefinition;
model Aluminium
  "Simple model of aluminium with constant properties"
  extends BaseClasses.partialSimpleSolidMedia(
    final rho = 2700,
    final c_nom = 920,
    final lambda_nom = 215);

end Aluminium;
