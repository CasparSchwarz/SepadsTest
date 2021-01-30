within TransHeat.Publications.Paper2021_AC_BinaryMixture.Tester;
model TwoBedAdsorptionChiller_SG_H2O_10EtOH
  "Test model for two-bed adsorption chiller with silicagel / water + ethanol as working pair / 10-mol% ethanol"
  extends BasesClasses.partialModelicaTester(redeclare
      MUSCOD.TwoBedAdsorptionChiller_SG_H2O_10EtOH twoBedAdsorptionChiller);
  annotation (experiment(StopTime=25000));
end TwoBedAdsorptionChiller_SG_H2O_10EtOH;
