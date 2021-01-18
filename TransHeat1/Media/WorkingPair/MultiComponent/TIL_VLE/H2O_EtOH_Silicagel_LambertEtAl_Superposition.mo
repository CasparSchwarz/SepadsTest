within TransHeat.Media.WorkingPair.MultiComponent.TIL_VLE;
model H2O_EtOH_Silicagel_LambertEtAl_Superposition
  "Superposition of H2O or EtOH / Silicagel, measured by Lambrecht et al. (1931)
   and fitted by Postweiler (2020)"
  extends BaseClasses.partialMultiWPair_Superposition_N2(
    final no_components = 2,
    final M_adsorpt = {0.018015267,0.04606844},
    type_SpecEnthalpySorptive=
      Internals.Types.SpecificEnthalpySorptive.Media_pT,
    type_SpecHeatCapacityAdsorpt=
      Internals.Types.SpecificHeatCapacityAdsorpt.GasVapor,
    final type_SpecEnthalpyAdsorpt=
      Internals.Types.SpecificEnthalpyAdsorpt.AdsEnthalpy,
    final type_AdsorptionEnthalpy=
      Internals.Types.AdsorptionEnthalpy.ClausiusClapeyron,
    final avoid_events = true,
    final type_Media=Internals.Types.MediaModel.TIL_VLE,
    redeclare final model WorkingPair_comp1 =
      SingleComponent.TIL_VLE.H2O_Silicagel_LambertEtAl,
    redeclare final model WorkingPair_comp2 =
      SingleComponent.TIL_VLE.EtOH_Silicagel_LambertEtAl,
    workingPair_comp1(
      final use_SpecVolumeAdsorpt=use_SpecVolumeAdsorpt,
      final use_stateLimiter=use_stateLimiter,
      final p_min=p_min[1]),
    workingPair_comp2(
      final use_SpecVolumeAdsorpt=use_SpecVolumeAdsorpt,
      final use_stateLimiter=use_stateLimiter,
      final p_min=p_min[2]));

end H2O_EtOH_Silicagel_LambertEtAl_Superposition;
