within TransHeat.Publications.Paper2021_AC_BinaryMixture.MUSCOD;
model TwoBedAdsorptionChiller_SG_EtOH
  "Two-bed adsorption chiller with silicagel / ethanol workingpair"
  extends BasesClasses.partialAdsorptionChiller_N1(adsorptionChiller(redeclare
        model WorkingPair =
          Media.WorkingPair.SingleComponent.TIL_VLE.EtOH_Silicagel_LambertEtAl,
        redeclare TILMedia.VLEFluidTypes.TILMedia_Ethanol Medium_VLE));
end TwoBedAdsorptionChiller_SG_EtOH;
