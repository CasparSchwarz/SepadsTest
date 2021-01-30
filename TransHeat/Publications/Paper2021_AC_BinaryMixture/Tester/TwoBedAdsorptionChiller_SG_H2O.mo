within TransHeat.Publications.Paper2021_AC_BinaryMixture.Tester;
model TwoBedAdsorptionChiller_SG_H2O
  "Test model for two-bed adsorption chiller with silicagel / water as working pair"
  extends BasesClasses.partialModelicaTester(redeclare
      MUSCOD.TwoBedAdsorptionChiller_SG_H2O twoBedAdsorptionChiller);
  annotation (experiment(StopTime=25000));
end TwoBedAdsorptionChiller_SG_H2O;
