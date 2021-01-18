within TransHeat.Media.Function.SingleComponent.Equilibrium.Database.ExtObjFunctions;
function T_px
  "Function that calculates equilibrium temperature depending on pressure and loading"
  extends Modelica.Icons.Function;

  //
  // Definition of inputs
  //
  input Modelica.SIunits.Pressure p
    "Equilibrium pressure"
    annotation(Dialog(tab="General", group="Inputs"));
  input Real x(unit="kg/kg")
    "Equilibrium loading"
    annotation(Dialog(tab="General", group="Inputs"));
  input ExtObj extObj
    "External working pair object"
    annotation (Dialog(tab="General", group = "Inputs"));

  //
  // Definition of outputs
  //
  output Modelica.SIunits.Temperature T
    "Equilibrium temperature";

  //
  // Function call
  //
  external"C" T = iso_T_pw(p, x, extObj)
    annotation (Include = "#include \"workingPair.h\"",
                Library = "workingPair",
                IncludeDirectory = "modelica://TransHeat/Resources/Include/",
                LibraryDirectory = "modelica://TransHeat/Resources/Library/");
end T_px;
