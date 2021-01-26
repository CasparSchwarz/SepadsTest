within TransHeat.Components.Machines.Pumps.ModelicaMediaLibrary;
model SimplePump
  "Model of a simple steady-state pump with constant efficiencies based on the Modelica.Media library"
  extends BaseClasses.partialSimplePump(
    final type_Media=Internals.Types.MediaModel.Modelica_IL,
    redeclare final Connectors.ModelicaMediaLibrary.LiquidPort_a port_a(
      redeclare final package Medium = Medium),
    redeclare final Connectors.ModelicaMediaLibrary.LiquidPort_b port_b(
      redeclare final package Medium = Medium));

  //
  // Definition of parameters
  //
  replaceable package Medium = Modelica.Media.Water.ConstantPropertyLiquidWater
    constrainedby Modelica.Media.Interfaces.PartialMedium
    "Liquid media"
    annotation (Dialog(tab = "Media", group = "Media Model"),
                choicesAllMatching=true,
                Evaluate=true,
                Hide=true);

equation
  //
  // Calculation of density
  //
  rho_in = Medium.density_phX(
    p=port_a.p,
    h=inStream(port_a.h_outflow),
    X=inStream(port_a.xi_outflow))
    "Density of fluid at inlet";

end SimplePump;
