within TransHeat.Publications.Paper2021_AC_BinaryMixture.MUSCOD;
model TwoBedAdsorptionChiller_SG_H2O_10EtOH
  "Two-bed adsorption chiller with silicagel / water+ethanol workingpair / 10-mol% ethanol"
  extends BasesClasses.partialAdsorptionChiller_N2(adsorptionChiller(
      final z_iInitial_evap_VLE={0.98},
      final z_iInitial_cond_VLE={0.98},
      final xInitial_Wpair_ads1={0.19,0.006},
      final xInitial_Wpair_ads2={0.19,0.005}));

end TwoBedAdsorptionChiller_SG_H2O_10EtOH;
