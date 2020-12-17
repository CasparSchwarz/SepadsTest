within TransHeat.Media.WorkingPair.SingleComponent.TIL_VLE;
model H2O_AQSOAZ02_Goldsworthy
  "H2O / AQSOA Z02, published by Goldsworthy (2014)"
  extends ParameterizedModels.H2O_AQSOAZ02_Goldsworthy(
    final type_Media=Internals.Types.MediaModel.TIL_VLE,
    redeclare final model MediaModel =
      MediaModels.SingleMediaModel_Volumetric_TIL_VLE (
        redeclare final TILMedia.VLEFluidTypes.TILMedia_Water vleType),
    final avoid_events=true);

end H2O_AQSOAZ02_Goldsworthy;
