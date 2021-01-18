within TransHeat.Media.Function.SingleComponent.Equilibrium.Database;
class ExtObj
  "Class containing constructor / destructor functions of external object"
  extends ExternalObject;
  function constructor
    "Function that initialises an external working pair object"

    //
    // Definition of inputs
    //
    input String path_db
      "Path to database, i.e. JSON-file of database."
      annotation (Dialog(tab="General", group = "Inputs"));

    input String name_sorbent
      "Name of sorbent, e.g. 'zeolite'"
      annotation (Dialog(tab="General", group = "Inputs"));
    input String name_sorbentSubType
      "Sub-type of sorbent, e.g. '13x'"
      annotation (Dialog(tab="General", group = "Inputs"));
    input String name_refrigerant
      "Name of refrigerant, e.g. 'water'"
      annotation (Dialog(tab="General", group = "Inputs"));

    input String func_isotherm
      "Name of functional approach for isotherm, e.g. 'toth'"
      annotation (Dialog(tab="General", group = "Inputs"));
    input String func_vapourPressure
      "Name of functional approach for vapour pressure, e.g. 'EoS_vapourPressure'"
      annotation (Dialog(tab="General", group = "Inputs"));
    input String func_saturatedLiquidDensity
      "Name of functional approach for saturated liquid density, e.g. 'EoS_saturatedLiquidDensity'"
      annotation (Dialog(tab="General", group = "Inputs"));
    input String func_activityCoefficient
      "Name of functional approach for activity coefficients, e.g. 'NoActivityCoefficients'"
      annotation (Dialog(tab="General", group = "Inputs"));

    //
    // Definition of inputs
    //
    output ExtObj extObj
      "External working pair object";

    //
    // Definie external function call
    //
    external"C" extObj = newWorkingPair(path_db,
      name_sorbent, name_sorbentSubType, name_refrigerant,
      func_isotherm, func_vapourPressure, func_saturatedLiquidDensity,
      func_activityCoefficient)
      annotation (Include = "#include \"workingPair.h\"",
                  Library = "workingPair",
                  IncludeDirectory = "modelica://TransHeat/Resources/Include/",
                  LibraryDirectory = "modelica://TransHeat/Resources/Library/");
  end constructor;

  function destructor
    "Function that destroys an external working pair object"

    //
    // Definition of inputs
    //
    input ExtObj extObj
      "External working pair object"
      annotation (Dialog(tab="General", group = "Inputs"));

    //
    // Definie external function call
    //
    external"C" delWorkingPair(extObj)
      annotation (Include = "#include \"workingPair.h\"",
                  Library = "workingPair",
                  IncludeDirectory = "modelica://TransHeat/Resources/Include/",
                  LibraryDirectory = "modelica://TransHeat/Resources/Library/");
  end destructor;
end ExtObj;
