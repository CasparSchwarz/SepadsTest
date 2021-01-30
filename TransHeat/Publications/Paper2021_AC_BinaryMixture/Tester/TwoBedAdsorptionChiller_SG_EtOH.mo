within TransHeat.Publications.Paper2021_AC_BinaryMixture.Tester;
model TwoBedAdsorptionChiller_SG_EtOH
  "Test model for two-bed adsorption chiller with silicagel / ethanol as working pair"
  extends BasesClasses.partialModelicaTester(redeclare
      MUSCOD.TwoBedAdsorptionChiller_SG_EtOH twoBedAdsorptionChiller);
  annotation (experiment(StopTime=25000));
end TwoBedAdsorptionChiller_SG_EtOH;
