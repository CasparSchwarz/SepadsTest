within TransHeat.Applications.AdsorptionHeatTransformer.TILMediaLibrary;
model OneBedAdsorptionChiller
  "One-bed adsorption chiller model based on the TILMedia library"
  extends BasesClasses.partialOneBedSystem_N1_TILMediaLibrary(
    final is_activelyCloseable = true,
    final is_flapValve = false);

end OneBedAdsorptionChiller;
