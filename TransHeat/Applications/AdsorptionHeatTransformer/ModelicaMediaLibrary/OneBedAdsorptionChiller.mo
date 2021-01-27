within TransHeat.Applications.AdsorptionHeatTransformer.ModelicaMediaLibrary;
model OneBedAdsorptionChiller
  "One-bed adsorption chiller model based on the Modelica.Media library"
  extends BasesClasses.partialOneBedSystem_N1_ModelicaMediaLibrary(
    final is_activelyCloseable = true,
    final is_flapValve = false);

end OneBedAdsorptionChiller;
