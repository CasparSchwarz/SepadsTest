within TransHeat.Publications.Paper2019_AdHT_AdsorberDesign.Tester.ModelicaMediaLibrary;
model IdealHeatTransformer_FHP
  "Tester for ideal heat transformer models used to optimize the flex-hand Pareto frontier"
  extends BasesClasses.partialModelicaTester(redeclare
      MUSCOD.ModelicaMediaLibrary.IdealHeatTransformer_FHP idealHeatTransformer(cycle=
          cycleController.cou));

  //
  // Annotations
  //
  annotation (experiment(StopTime=25000));
end IdealHeatTransformer_FHP;
