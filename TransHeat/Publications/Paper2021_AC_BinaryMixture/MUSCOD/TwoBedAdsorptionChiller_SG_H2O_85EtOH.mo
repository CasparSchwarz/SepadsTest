within TransHeat.Publications.Paper2021_AC_BinaryMixture.MUSCOD;
model TwoBedAdsorptionChiller_SG_H2O_85EtOH
  "Two-bed adsorption chiller with silicagel / water+ethanol workingpair / 85-mol% ethanol"
  extends BasesClasses.partialAdsorptionChiller_N2(adsorptionChiller(
      u_mInitial_evap_VLE=10000,
      u_mInitial_cond_VLE=11000,
      pInitial_evap_VLE = 3000,
      TInitial_evap_VLE = 283.15,
      pInitial_cond_VLE = 6000,
      TInitial_cond_VLE=283.15,
      final z_iInitial_evap_VLE={0.05},
      final z_iInitial_cond_VLE={0.05},
      final K_evap_start={0.5,2},
      final q_evap_start=2.9e-5,
      final K_cond_start={0.5,2},
      final q_cond_start=2.9e-4,
      final xInitial_Wpair_ads1={0.04655,0.125},
      final xInitial_Wpair_ads2={0.04655,0.125}));

end TwoBedAdsorptionChiller_SG_H2O_85EtOH;
