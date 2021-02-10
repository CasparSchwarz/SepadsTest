within TransHeat.Publications.Paper2021_AC_BinaryMixture.MUSCOD;
model TwoBedAdsorptionChiller_SG_H2O_40EtOH
  "Two-bed adsorption chiller with silicagel / water+ethanol workingpair / 40-mol% ethanol"
  extends BasesClasses.partialAdsorptionChiller_N2(adsorptionChiller(
      u_mInitial_evap_VLE=5000,
      u_mInitial_cond_VLE=6500,
      pInitial_evap_VLE = 3000,
      TInitial_evap_VLE = 283.15,
      pInitial_cond_VLE = 8000,
      TInitial_cond_VLE = 303.15,
      final z_iInitial_evap_VLE={0.57435},
      final z_iInitial_cond_VLE={0.57435},
      final K_evap_start={0.5,2},
      final q_evap_start=2.9e-5,
      final xInitial_Wpair_ads1={0.05,0.05},
      final xInitial_Wpair_ads2={0.05,0.05}));

end TwoBedAdsorptionChiller_SG_H2O_40EtOH;
