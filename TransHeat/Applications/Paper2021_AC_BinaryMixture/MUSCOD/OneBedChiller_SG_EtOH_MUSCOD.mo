within TransHeat.Applications.Paper2021_AC_BinaryMixture.MUSCOD;
model OneBedChiller_SG_EtOH_MUSCOD
  "One-bed adsorption chiller using working pair silica gel / ethanol for MUSCOD"
  extends OneBedChiller_SG_Water_MUSCOD(
    redeclare final model WorkingPair =
        Media.WorkingPair.WillBeRemovedSoon.EtOH_Silicagel_LambertEtAl_Toth,
    sim(redeclare final TILMedia.VLEFluidTypes.TILMedia_Ethanol vleFluidType1),

    oneBedAdsorptionChiller(
      dInitial_VLE_evap=100,
      xInitial=0.05,
      dInitial_VLE_cond=100));

end OneBedChiller_SG_EtOH_MUSCOD;
