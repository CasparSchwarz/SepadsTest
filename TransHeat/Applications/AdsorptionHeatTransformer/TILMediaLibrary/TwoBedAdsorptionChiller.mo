within TransHeat.Applications.AdsorptionHeatTransformer.TILMediaLibrary;
model TwoBedAdsorptionChiller
  "Two-bed adsorption chiller model based on the TILMedia library"
  extends BasesClasses.partialTwoBedAdsorptionChiller_N1_TILMediaLibrary(
    final is_activelyCloseable = true,
    final is_flapValve = false);

end TwoBedAdsorptionChiller;
