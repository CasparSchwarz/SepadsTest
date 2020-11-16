within TransHeat.Applications.Paper2021_AC_BinaryMixture.MUSCOD;
model TwoBedChiller_SG_EtOH_MUSCOD
  "Two-bed adsorption chiller using working pair silica gel / ethanol for MUSCOD"
  extends TwoBedChiller_SG_Water_MUSCOD(
    redeclare final model WorkingPair =
      Media.WorkingPair.SingleComponent.EtOH_Silicagel_LambertEtAl,
      sim(redeclare TILMedia.VLEFluidTypes.TILMedia_Ethanol vleFluidType1));

end TwoBedChiller_SG_EtOH_MUSCOD;
