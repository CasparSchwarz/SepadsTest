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

    //
    // Annotations
    //
    annotation (Documentation(revisions="<html>
<ul>
  <li>
  December 10, 2020, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>", info="<html>
<p>
A short introduction.
</p>
<h4>Main equations</h4>
<p>
Most important equations (e.g., mass and energy balances).
</p>
<h4>Assumptions and limitations</h4>
<p>
Main assumptions and limitations (e.g., ideal mixture).
</p>
<h4>Typical use</h4>
<p>
Typical use of model (e.g., to calculate mass transfer within sorbent).
</p>
<h4>Important parameters and options</h4>
<p>
Main parameters and options of the model (e.g., description of most important flags).
</p>
<h4>Dynamics</h4>
<p>
Describe which states and dynamics are present in the model
and which parameters may be used to influence them.
This need not be added in partial classes.
</p>
<h4>Validation</h4>
<p>
Describe whether the validation was done using
analytical validation, comparative model validation
or empirical validation.
</p>
<h4>References</h4>
<p>
xxx
</p>
</html>"));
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

    //
    // Annotations
    //
    annotation (Documentation(revisions="<html>
<ul>
  <li>
  December 10, 2020, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>", info="<html>
<p>
A short introduction.
</p>
<h4>Main equations</h4>
<p>
Most important equations (e.g., mass and energy balances).
</p>
<h4>Assumptions and limitations</h4>
<p>
Main assumptions and limitations (e.g., ideal mixture).
</p>
<h4>Typical use</h4>
<p>
Typical use of model (e.g., to calculate mass transfer within sorbent).
</p>
<h4>Important parameters and options</h4>
<p>
Main parameters and options of the model (e.g., description of most important flags).
</p>
<h4>Dynamics</h4>
<p>
Describe which states and dynamics are present in the model
and which parameters may be used to influence them.
This need not be added in partial classes.
</p>
<h4>Validation</h4>
<p>
Describe whether the validation was done using
analytical validation, comparative model validation
or empirical validation.
</p>
<h4>References</h4>
<p>
xxx
</p>
</html>"));
  end destructor;
  annotation (Documentation(revisions="<html>
<ul>
  <li>
  December 10, 2020, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>", info="<html>
<p>
A short introduction.
</p>
<h4>Main equations</h4>
<p>
Most important equations (e.g., mass and energy balances).
</p>
<h4>Assumptions and limitations</h4>
<p>
Main assumptions and limitations (e.g., ideal mixture).
</p>
<h4>Typical use</h4>
<p>
Typical use of model (e.g., to calculate mass transfer within sorbent).
</p>
<h4>Important parameters and options</h4>
<p>
Main parameters and options of the model (e.g., description of most important flags).
</p>
<h4>Dynamics</h4>
<p>
Describe which states and dynamics are present in the model
and which parameters may be used to influence them.
This need not be added in partial classes.
</p>
<h4>Validation</h4>
<p>
Describe whether the validation was done using
analytical validation, comparative model validation
or empirical validation.
</p>
<h4>References</h4>
<p>
xxx
</p>
</html>"));
end ExtObj;
