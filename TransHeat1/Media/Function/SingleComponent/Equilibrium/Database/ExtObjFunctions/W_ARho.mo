within TransHeat.Media.Function.SingleComponent.Equilibrium.Database.ExtObjFunctions;
function W_ARho
  "Function that calculates volumetric loading depending on adsorption potential and saturated liquid density of adsorpt"
  extends Modelica.Icons.Function;

  //
  // Definition of inputs
  //
  input Real A(unit="J/mol")
    "Adsorption potential"
    annotation(Dialog(tab="General", group="Inputs"));
  input Modelica.SIunits.Density rho_l
    "Saturated liquid density of adsorpt"
    annotation(Dialog(tab="General", group="Inputs"));
  input ExtObj extObj
    "External working pair object"
    annotation (Dialog(tab="General", group = "Inputs"));

  //
  // Definition of outputs
  //
  output Real W(unit="m3/kg")
    "Volumetric loading";

  //
  // Function call
  //
  external"C" W = iso_W_ARho(A, rho_l, extObj)
    annotation (Include = "#include \"workingPair.h\"",
                Library = "workingPair",
                IncludeDirectory = "modelica://TransHeat/Resources/Include/",
                LibraryDirectory = "modelica://TransHeat/Resources/Library/");
end W_ARho;
