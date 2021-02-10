within TransHeat.Publications.Paper2021_AC_BinaryMixture.Tester;
model TwoBedAdsorptionChiller_SG_H2O_70EtOH
  "Test model for two-bed adsorption chiller with silicagel / water + ethanol as working pair / 70-mol% ethanol"
  extends BasesClasses.partialModelicaTester(redeclare
      MUSCOD.TwoBedAdsorptionChiller_SG_H2O_70EtOH twoBedAdsorptionChiller);

  //
  // For dymola optimization
  //
  Integer integrate(start=0)
    " = 1, if ready for integration";

  Modelica.SIunits.Energy Q_E(start=0, fixed=true)
    "Integrated heat flow of evaporator";
  Modelica.SIunits.Energy Q_A_input(start=0, fixed=true)
    "Provided energy to adsorber for isosteric heating and desorption";

  Real COP(unit="J/J") = Q_E /
    (Q_A_input+Modelica.Constants.small)
    "Coefficient of performance";

  Real SCP_sor(unit="W/kg") = Q_E /
    ((2*cycleController.t_firstHalfe) * (2 * twoBedAdsorptionChiller.m_sorbent))
    "Specific cooling power";
  Real SCP_sor_ads(unit="W/kg") = Q_E /
    ((2*cycleController.t_firstHalfe) * (2 * twoBedAdsorptionChiller.m_sorbent +
    twoBedAdsorptionChiller.adsorptionChiller.summary.mass_hx_ads))
    "Specific cooling power";
  Real SCP_sor_ads_evp_cond(unit="W/kg") = Q_E /
    ((2*cycleController.t_firstHalfe) * (2 * twoBedAdsorptionChiller.m_sorbent +
    twoBedAdsorptionChiller.adsorptionChiller.summary.mass_hx_ads +
    twoBedAdsorptionChiller.adsorptionChiller.summary.mass_hx_evap +
    twoBedAdsorptionChiller.adsorptionChiller.summary.mass_hx_cond))
    "Specific cooling power";

algorithm
  when (cycleController.cou==30) then
    integrate :=1;
  end when;
  when not (cycleController.cou==30) then
    integrate :=0;
  end when;
equation
  if (integrate==1) then
    der(Q_E) =
      twoBedAdsorptionChiller.adsorptionChiller.summary.evaporator.DH_liquid;
    der(Q_A_input) =
      twoBedAdsorptionChiller.adsorptionChiller.summary.Q_flow_ads1_input +
      twoBedAdsorptionChiller.adsorptionChiller.summary.Q_flow_ads2_input;
  else
    der(Q_E) = 0;
    der(Q_A_input) = 0;
  end if;

  //
  // Annotations
  //
  annotation (experiment(
      StopTime=25000,
      Tolerance=0.001,
      __Dymola_Algorithm="Dassl"));
end TwoBedAdsorptionChiller_SG_H2O_70EtOH;
