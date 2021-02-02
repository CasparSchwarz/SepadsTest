within TransHeat.Publications.Paper2021_AC_BinaryMixture.MUSCOD;
model TwoBedAdsorptionChiller_SG_H2O_55EtOH
  "Two-bed adsorption chiller with silicagel / water+ethanol workingpair / 55-mol% ethanol"
  extends BasesClasses.partialAdsorptionChiller_N2(adsorptionChiller(
      final z_iInitial_evap_VLE={0.820425},
      final z_iInitial_cond_VLE={0.820425},
      final xInitial_Wpair_ads1={0.15,0.05},
      final xInitial_Wpair_ads2={0.15,0.05}));

end TwoBedAdsorptionChiller_SG_H2O_55EtOH;
