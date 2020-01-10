within TransHeat.Media.Functions.SingleComponent.Database;
package ExtObjFunctions "Package containg function wrappers for functions of external working pair object"
  extends Internals.ClassTypes.InternalPackage;

  function dx_dp_pT
    "Function that calculates derivative of equilibrium loading wrt pressure depending on pressure and temperature"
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
    output Real dx_dp(unit="kg/(kg.Pa)")
      "Derivative of equilibrium loading wrt pressure";

    //
    // Function call
    //
    external"C" dx_dp = iso_dw_dp_pT(p, T, extObj)
      annotation (Include = "#include \"workingPair.h\"",
                  Library = "workingPair",
                  IncludeDirectory = "modelica://TransHeat/Resources/Include/",
                  LibraryDirectory = "modelica://TransHeat/Resources/Library/");
  end dx_dp_pT;
end ExtObjFunctions;
