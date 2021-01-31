within TransHeat.Publications.HPC2021_AdHT_RecoverySchemes.BaseClasses;
partial model partialModelicaTester
  "Base model for all Modelica testers"
  extends Modelica.Icons.Example;

  //
  // Definition of models
  //
  replaceable partialAdHT twoBedAdHT
    "Model of the two-bed adsorption heat transformer"
    annotation (Placement(transformation(extent={{20,-30},{80,30}})));

end partialModelicaTester;
