within TransHeat.Media.WorkingPair.SingleComponent.BaseClasses;
partial model partialTester
  "Base test model for working pairs describing single component adsorption"
  extends Modelica.Icons.Example;

  //
  // Definition of parameters
  //
  replaceable model WorkingPair =
    partialSingleWPair constrainedby partialSingleWPair
    "Model of single-component working pair"
    annotation(choicesAllMatching = true);

  //
  // Instanziation of models
  //
  WorkingPair workingPair(
    final x_adsorpt=x_adsorpt,
    final T_adsorpt=T_adsorpt)
    "Working pair model"
    annotation(Placement(transformation(extent={{-10,-10},{10,10}})));

  //
  // Definition of variables
  //
protected
  Real x_adsorpt(unit="kg/kg")
    "Equilibrium loading"
    annotation (HideResult = true);
  Modelica.SIunits.Temperature T_adsorpt
    "Equilibrium temperature"
    annotation (HideResult = true);

equation
  //
  // Change equilibrium properties wrt. time
  //
  x_adsorpt = 1e-3 + 0.01*time;
  T_adsorpt = (273.15 + 30) + 0.25*time^2;

end partialTester;
