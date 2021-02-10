within TransHeat.Publications.Paper2021_AC_BinaryMixture.MUSCOD;
model TwoBedAdsorptionChiller_SG_H2O_10EtOH
  "Two-bed adsorption chiller with silicagel / water+ethanol workingpair / 10-mol% ethanol"
  extends BasesClasses.partialAdsorptionChiller_N2(adsorptionChiller(
      u_mInitial_evap_VLE=2000,
      u_mInitial_cond_VLE=4000,
      pInitial_evap_VLE = 3000,
      TInitial_evap_VLE = 283.15,
      pInitial_cond_VLE = 10000,
      TInitial_cond_VLE = 303.15,
      final z_iInitial_evap_VLE={0.859473},
      final z_iInitial_cond_VLE={0.859473},
      final xInitial_Wpair_ads1={0.15,0.006},
      final xInitial_Wpair_ads2={0.15,0.005}));

end TwoBedAdsorptionChiller_SG_H2O_10EtOH;
