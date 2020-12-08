within TransHeat.Media.Functions.SingleComponent.Equilibrium;
package Database
  "Package containing functions implemented by external C dode"
  extends Internals.ClassTypes.InternalPackage;
  extends Internals.ClassTypes.UnderConstructionPackage;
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

  package ExtObjFunctions "Package containg function wrappers for functions of external working pair object"
    extends Internals.ClassTypes.InternalPackage;

    function x_pT
      "Function that calculates equilibrium loading depending on pressure and temperature"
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
      output Real x(unit="kg/kg")
        "Equilibrium loading";

      //
      // Function call
      //
      external"C" x = iso_w_pT(p, T, extObj)
        annotation (Include = "#include \"workingPair.h\"",
                    Library = "workingPair",
                    IncludeDirectory = "modelica://TransHeat/Resources/Include/",
                    LibraryDirectory = "modelica://TransHeat/Resources/Library/");
    end x_pT;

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
  end ExtObjFunctions;

  package Tester "Package containing test models"
    extends Internals.ClassTypes.ApplicationPackage;
    model Test_extObj
      "Test model that creates external working pair object and calls its functions"
      extends Modelica.Icons.Example;

      //
      // Definition of parameters
      //
      parameter String path_db=
        "D:/Engelpracht/01-Modelica/01-Bib/TransHeat/TransHeat/Resources/Data/sorpproplib_ValidationCInterface.json"
        "Path to database, i.e. JSON-file of database."
        annotation (Dialog(tab="General", group = "Working pair"));

      parameter String name_sorbent = "zeolite"
        "Name of sorbent, e.g. 'zeolite'"
        annotation (Dialog(tab="General", group = "Working pair"));
      parameter String name_sorbentSubType = "13x"
        "Sub-type of sorbent, e.g. '13x'"
        annotation (Dialog(tab="General", group = "Working pair"));
      parameter String name_refrigerant = "water"
        "Name of refrigerant, e.g. 'water'"
        annotation (Dialog(tab="General", group = "Working pair"));

      parameter String func_isotherm = "toth"
        "Name of functional approach for isotherm, e.g. 'toth'"
        annotation (Dialog(tab="General", group = "Working pair"));
      parameter String func_vapourPressure = "EoS_vapourPressure"
        "Name of functional approach for vapour pressure, e.g. 'EoS_vapourPressure'"
        annotation (Dialog(tab="General", group = "Working pair"));
      parameter String func_saturatedLiquidDensity = "EoS_saturatedLiquidDensity"
        "Name of functional approach for saturated liquid density, e.g. 'EoS_saturatedLiquidDensity'"
        annotation (Dialog(tab="General", group = "Working pair"));
      parameter String func_activityCoefficient = "NoActivityCoefficients"
        "Name of functional approach for activity coefficients, e.g. 'NoActivityCoefficients'"
        annotation (Dialog(tab="General", group = "Working pair"));

      //
      // Definition of external object
      //
      Database.ExtObj extObj=Database.ExtObj(
              path_db,
              name_sorbent,
              name_sorbentSubType,
              name_refrigerant,
              func_isotherm,
              func_vapourPressure,
              func_saturatedLiquidDensity,
              func_activityCoefficient)
        "Initialise external object of working pair by calling its class";

      //
      // Definition of variables
      //
      Modelica.SIunits.Pressure p = 1e5 -250*time
        "Equilibrium pressure";
      Modelica.SIunits.Temperature T = 303.15 + 1*time
        "Equilibrium temperature";
      Real x(unit="kg/kg")
        "Equilibrium loading";

      Modelica.SIunits.Pressure p_inv
        "Equilibrium pressure calculated by inverse";
      Modelica.SIunits.Temperature T_inv
        "Equilibrium temperature calculated by inverse";

      Real dx_dp(unit="kg/(kg.Pa)")
        "Derivative of equilibrium loading wrt pressure";
      Real dx_dT(unit="kg/(kg.K)")
        "Derivative of equilibrium loading wrt temperature";

      Real W(unit="m3/kg")
        "Volumetric loading";

    equation
      //
      // Call external functions
      //
      x = Database.ExtObjFunctions.x_pT(
            p,
            T,
            extObj=extObj)
        "Calculate loading depending on pressure and temperature";

      p_inv = Database.ExtObjFunctions.p_xT(
            x,
            T,
            extObj=extObj)
        "Calculate pressure depending on loading and temperature";
      T_inv = Database.ExtObjFunctions.T_px(
            p,
            x,
            extObj=extObj)
        "Calculate temperature depending on pressure and loading";

      dx_dp = Database.ExtObjFunctions.dx_dp_pT(
            p,
            T,
            extObj=extObj)
        "Calculate derivative of equilibrium loading wrt pressure";
      dx_dT = Database.ExtObjFunctions.dx_dT_pT(
            p,
            T,
            extObj=extObj)
        "Calculate derivative of equilibrium loading wrt temperature";

      W = Database.ExtObjFunctions.W_ARho(
            1000,
            10,
            extObj=extObj) "Calculate volumetric loading";

      //
      // Annotations
      //
      annotation (
        experiment(StopTime=100),
        __Dymola_experimentSetupOutput,
        __Dymola_experimentFlags(
          Advanced(GenerateVariableDependencies=false, OutputModelicaCode=false),
          Evaluate=false,
          OutputCPUtime=false,
          OutputFlatModelica=false));
    end Test_extObj;
  end Tester;
end Database;
