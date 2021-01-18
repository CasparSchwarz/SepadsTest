within TransHeat.Media.Function.SingleComponent.Equilibrium.Database.ExtObjFunctions;
function p_xT
  "Function that calculates equilibrium pressure depending on loading and temperature"
  extends Modelica.Icons.Function;

  //
  // Definition of inputs
  //
  input Real x(unit="kg/kg")
    "Equilibrium loading"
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
  output Modelica.SIunits.Pressure p
    "Equilibrium pressure";

  //
  // Function call
  //
  external"C" p = iso_p_wT(x, T, extObj)
    annotation (Include = "#include \"workingPair.h\"",
                Library = "workingPair",
                IncludeDirectory = "modelica://TransHeat/Resources/Include/",
                LibraryDirectory = "modelica://TransHeat/Resources/Library/");
end p_xT;
