within TransHeat.Publications.Paper2021_AC_BinaryMixture.MUSCOD;
model TwoBedAdsorptionChiller_SG_H2O_40EtOH
  "Two-bed adsorption chiller with silicagel / water+ethanol workingpair / 40-mol% ethanol"
  extends BasesClasses.partialAdsorptionChiller_N2(adsorptionChiller(
      final z_iInitial_evap_VLE={0.9195},
      final z_iInitial_cond_VLE={0.9195},
      final xInitial_Wpair_ads1={0.15,0.05},
      final xInitial_Wpair_ads2={0.15,0.05}));

end TwoBedAdsorptionChiller_SG_H2O_40EtOH;
