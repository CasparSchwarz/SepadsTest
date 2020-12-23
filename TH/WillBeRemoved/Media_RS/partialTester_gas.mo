within TransHeat.WillBeRemoved.Media_RS;
partial model partialTester_gas
  "Base test model for single-component working pairs unsing gas media models"
  extends Modelica.Icons.Example;

  //
  // Definition of system information manager
  //
  inner TIL.SystemInformationManager sim(redeclare replaceable
      Media.TILMediaDefinition.Gas.TILMedia_CO2
                                          gasType1)
    "System Information Manager"
    annotation (Placement(transformation(extent={{80,80},{100,100}})));

  //
  // Definition of models
  //
  replaceable model WorkingPair =
    Media_RS.partialSurfaceWorkingPair_Gas       constrainedby
    Media_RS.partialWorkingPair_Gas
     "Model of single-component working pair"
    annotation(choicesAllMatching = true);

  WorkingPair workingPair(
    final x_adsorpt=x,
    final T_adsorpt=T)
    "Working pair"
    annotation(Placement(transformation(extent={{-10,-10},{10,10}})));

  //
  // Definition of variables
  //
  Real x(unit="kg/kg")
    "Equilibrium loading";
  Modelica.SIunits.Temperature T
    "Equilibrium temperature";

equation
  //
  // Change equilibrium properties
  //
  x = 1e-3 + 0.01*time;
  T = (273.15 + 30) + 0.25*time^2;

end partialTester_gas;
