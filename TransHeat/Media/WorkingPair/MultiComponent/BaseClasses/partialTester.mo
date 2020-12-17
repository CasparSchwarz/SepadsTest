within TransHeat.Media.WorkingPair.MultiComponent.BaseClasses;
partial model partialTester
  "Base test model for working pairs describing multi-component adsorption"
  extends Modelica.Icons.Example;

  //
  // Definition of parameters
  //
  parameter Integer no_components = 2
    "Number of components"
    annotation (Dialog(tab = "General", group = "Adsorpt"),
                HideResult = true);

  replaceable model WorkingPair =
    BaseClasses.partialMultiWPair
    constrainedby BaseClasses.partialMultiWPair
    "Model of multi-component working pair"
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
  Real[no_components] x_adsorpt(unit="kg/kg")
    "Equilibrium loading"
    annotation (HideResult = true);
  Modelica.SIunits.Temperature T_adsorpt
    "Equilibrium temperature"
    annotation (HideResult = true);

end partialTester;
