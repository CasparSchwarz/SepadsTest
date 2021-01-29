within TransHeat.Publications.Paper2019_AdHT_AdsorberDesign.Tester.ModelicaMediaLibrary;
model IdealHeatTransformer_IP
  "Tester for ideal heat transformer models used to optimize ideal Pareto frontiers"
  extends BasesClasses.partialModelicaTester(redeclare
      MUSCOD.ModelicaMediaLibrary.IdealHeatTransformer_IP idealHeatTransformer);

  //
  // Annotations
  //
  annotation (experiment(StopTime=25000));
end IdealHeatTransformer_IP;
