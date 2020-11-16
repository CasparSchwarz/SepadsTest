within TransHeat.Applications.Paper2021_AC_BinaryMixture.MUSCOD;
model OneBedChiller_SG_EtOH_MUSCOD
  "One-bed adsorption chiller using working pair silica gel / ethanol for MUSCOD"
  extends OneBedChiller_SG_Water_MUSCOD(
    redeclare final model WorkingPair =
      Media.WorkingPair.SingleComponent.EtOH_Silicagel_LambertEtAl,
      sim(redeclare TILMedia.VLEFluidTypes.TILMedia_Ethanol vleFluidType1));

end OneBedChiller_SG_EtOH_MUSCOD;
