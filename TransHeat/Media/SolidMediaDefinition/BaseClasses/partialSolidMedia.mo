within TransHeat.Media.SolidMediaDefinition.BaseClasses;
partial model partialSolidMedia
  "Base model for all solid media models"
  extends Internals.ClassTypes.Record;

  //
  // Definition of parameters
  //
  parameter Modelica.SIunits.Density rho = 2700
    "Density of wall material"
    annotation (Dialog(tab = "General", group = "Wall Properties"),
                HideResult = true);

  parameter Modelica.SIunits.SpecificHeatCapacity c_nom = 920
    "Heat capacity of wall material"
    annotation (Dialog(tab = "General", group = "Wall Properties"),
                HideResult = true);
  parameter Modelica.SIunits.ThermalConductivity lambda_nom = 215
    "Thermal conductivity of wall material"
    annotation (Dialog(tab = "General", group = "Wall Properties"),
                HideResult = true);

  //
  // Definition of inputs
  //
  input Modelica.SIunits.Temperature T
    "Temperature of wall material"
    annotation (Dialog(tab="General", group="Inputs"));

  //
  // Definition of outputs
  //
  output Modelica.SIunits.SpecificHeatCapacity c
    "Heat capacity of wall material"
    annotation (Dialog(tab="General", group="Outputs", enable=false));
  output Modelica.SIunits.ThermalConductivity lambda
    "Thermal conductivity of wall material"
    annotation (Dialog(tab="General", group="Outputs", enable=false));

end partialSolidMedia;
