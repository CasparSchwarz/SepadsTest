within TransHeat.Media.WorkingPair.MultiComponent.TIL_VLE;
model H2O_EtOH_Silicagel_LambertEtAl_MultiSips
  "H2O and EtOH / Silicagel, individually measured by Lambrecht et al. (1931),
   individually fitted by Postweiler (2020), multi-component equilibrium 
   calculated via IAST by Postweiler (2020), and finally fitted by Engelpracht
   (2020)"
  extends ParameterizedModels.H2O_EtOH_Silicagel_LambertEtAl(
    final type_Media=Internals.Types.MediaModel.TIL_VLE,
    redeclare final model MediaModel =
      MediaModels.MultiMediaModel_Surface_N2_TIL_VLE (
        redeclare final TILMedia.VLEFluidTypes.TILMedia_Water vleType_comp1,
        redeclare final TILMedia.VLEFluidTypes.TILMedia_Ethanol vleType_comp2),
    final avoid_events = true,
    use_singleAdsorptionEnthalpy=false,
    use_du_avgi_dxj=true,
    use_du_avgi_dxj_diag=false,
    no_integral=25,
    dx_adsorpt=1e-6);

end H2O_EtOH_Silicagel_LambertEtAl_MultiSips;
