within TransHeat.Publications.Paper2021_AC_BinaryMixture.MUSCOD;
model TwoBedAdsorptionChiller_SG_H2O
  "Two-bed adsorption chiller with silicagel / water workingpair"
  extends BasesClasses.partialAdsorptionChiller_N1(adsorptionChiller(redeclare
        model WorkingPair =
          Media.WorkingPair.SingleComponent.TIL_VLE.H2O_Silicagel_LambertEtAl,
        redeclare TILMedia.VLEFluidTypes.TILMedia_Water Medium_VLE));
end TwoBedAdsorptionChiller_SG_H2O;
