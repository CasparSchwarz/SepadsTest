within TransHeat.Media.SolidMediaDefinition.SimpleSolidMediaDefinition;
model StainlessSteel
  "Simple model of stainless steel with constant properties"
  extends BaseClasses.partialSimpleSolidMedia(
    final rho = 7900,
    final c_nom = 455,
    final lambda_nom = 14.6);

end StainlessSteel;
