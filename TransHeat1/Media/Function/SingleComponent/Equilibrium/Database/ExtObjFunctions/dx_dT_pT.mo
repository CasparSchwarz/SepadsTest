within TransHeat.Media.Function.SingleComponent.Equilibrium.Database.ExtObjFunctions;
function dx_dT_pT
  "Function that calculates derivative of equilibrium loading wrt temperature depending on pressure and temperature"
  extends Modelica.Icons.Function;

  //
  // Definition of inputs
  //
  input Modelica.SIunits.Pressure p
    "Equilibrium pressure"
    annotation(Dialog(tab="General", group="Inputs"));
  input Modelica.SIunits.Temperature T
    "Equilibrium temperature"
    annotation(Dialog(tab="General", group="Inputs"));
  input ExtObj extObj
    "External working pair object"
    annotation (Dialog(tab="General", group = "Inputs"));

  //
  // Definition of outputs
  //
  output Real dx_dT(unit="kg/(kg.K)")
    "Derivative of equilibrium loading wrt temperature";

  //
  // Function call
  //
  external"C" dx_dT = iso_dw_dT_pT(p, T, extObj)
    annotation (Include = "#include \"workingPair.h\"",
                Library = "workingPair",
                IncludeDirectory = "modelica://TransHeat/Resources/Include/",
                LibraryDirectory = "modelica://TransHeat/Resources/Library/");
end dx_dT_pT;
