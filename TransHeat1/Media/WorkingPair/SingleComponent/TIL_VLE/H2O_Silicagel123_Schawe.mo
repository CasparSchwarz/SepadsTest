within TransHeat.Media.WorkingPair.SingleComponent.TIL_VLE;
model H2O_Silicagel123_Schawe
  "H2O / Silicagel 123, published by Schawe (1999)"
  extends ParameterizedModels.H2O_Silicagel123_Schawe(
    final type_Media=Internals.Types.MediaModel.TIL_VLE,
    redeclare final model MediaModel =
      MediaModels.SingleMediaModel_Volumetric_TIL_VLE (
        redeclare final TILMedia.VLEFluidTypes.TILMedia_Water vleType),
    final avoid_events=true);

end H2O_Silicagel123_Schawe;
