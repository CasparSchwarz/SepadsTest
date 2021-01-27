within TransHeat.Applications.AdsorptionHeatTransformer.ModelicaMediaLibrary;
model TwoBedAdsorptionChiller
  "Two-bed adsorption chiller model based on the Modelica.Media library"
  extends BasesClasses.partialTwoBedAdsorptionChiller_N1_ModelicaMediaLibrary(
    final is_activelyCloseable = true,
    final is_flapValve = false);

end TwoBedAdsorptionChiller;
