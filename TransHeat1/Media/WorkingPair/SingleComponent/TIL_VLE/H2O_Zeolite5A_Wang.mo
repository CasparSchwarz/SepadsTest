within TransHeat.Media.WorkingPair.SingleComponent.TIL_VLE;
model H2O_Zeolite5A_Wang
  "H2O / Zeolite 5A, published by Wang (2009)"
  extends ParameterizedModels.H2O_Zeolite5A_Wang(
    final type_Media=Internals.Types.MediaModel.TIL_VLE,
    redeclare final model MediaModel =
      MediaModels.SingleMediaModel_Surface_TIL_VLE (
        redeclare final TILMedia.VLEFluidTypes.TILMedia_Water vleType),
    final avoid_events=true);

end H2O_Zeolite5A_Wang;
