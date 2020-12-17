within TransHeat.Media.WorkingPair.SingleComponent.TIL_VLE;
model H2O_Silicagel_LambertEtAl
  "H2O / Silicagel, measured by Lambrecht et al. (1931) and fitted by
   Postweiler (2020)"
  extends ParameterizedModels.H2O_Silicagel_LambertEtAl(
    final type_Media=Internals.Types.MediaModel.TIL_VLE,
    redeclare final model MediaModel =
      MediaModels.SingleMediaModel_Surface_TIL_VLE (
        redeclare final TILMedia.VLEFluidTypes.TILMedia_Water vleType),
    final avoid_events=true);

end H2O_Silicagel_LambertEtAl;
