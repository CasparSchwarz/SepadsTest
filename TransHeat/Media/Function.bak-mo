within TransHeat.Media;
package Function "Package containing functions of isotherms"
  extends Internals.ClassTypes.InternalPackage;
  package SingleComponent "Package containing functions for single-component isotherms"
    extends Internals.ClassTypes.InternalPackage;
    package BaseClasses "Package containing base classes"
      extends Internals.ClassTypes.PartialPackage;
      partial model partialCharCurve_Summary
        "Base models for all models that summarise functions of the characteristic curve"
        extends Modelica.Icons.MaterialProperty;

        //
        // Definition of inputs
        //
        input Modelica.SIunits.Temperature T_adsorpt
          "Temperature of adsorpt"
          annotation(Dialog(group = "Inputs", tab = "Interfaces"));
        input Real beta_adsorpt(final unit="1/K")
          "Liquid isobaric expansion coefficient"
          annotation(Dialog(group = "Inputs", tab = "Interfaces"));

        input Modelica.SIunits.SpecificEnergy A_input
          "Adsorption potential"
          annotation(Dialog(group = "Inputs", tab = "Interfaces",
                     enable=type_charCurve==Internals.Types.Isotherm.Classical));
        input Modelica.SIunits.SpecificVolume W_input
          "Specific volume of adsorbate"
          annotation(Dialog(group = "Inputs", tab = "Interfaces",
                     enable=not type_charCurve==Internals.Types.Isotherm.Classical));

        //
        // Definition of parameters
        //
        parameter Internals.Types.Isotherm type_charCurve=
          Internals.Types.Isotherm.Classical
          "Form of characteristic curve"
          annotation (Dialog(tab="General", group="General"),
                      Evaluate=true,
                      HideResult = true);
        parameter Real[:] c={3.466e-4, 3.094e5, -9.765e4, 7.312e-7}
          "Coefficients for characteristic curve"
          annotation(Dialog(tab = "General", group = "General"),
                     HideResult=true);

        parameter Modelica.SIunits.SpecificEnergy AInitial = 1e5
          "Initial value for adsorption potential"
          annotation(Dialog(group = "Initialisation", tab = "Initialisation"),
                     HideResult=true);
        parameter Modelica.SIunits.SpecificVolume WInitial = 5e-5
          "Initial value for specific volume of adsorbate"
          annotation(Dialog(group = "Initialisation", tab = "Initialisation"),
                     HideResult=true);

        parameter Boolean calculate_dh_bond = true
          "=true, if specific bonding enthalpy is calculated"
          annotation(Dialog(group = "Calculations", tab = "Advanced"),
                     HideResult=true);

        //
        // Definition of outputs
        //
        output Modelica.SIunits.SpecificEnergy A_output(start=AInitial)
          "Adsorption potential"
          annotation(Dialog(group = "Outputs", tab = "Interfaces", enable = false),
                     HideResult=type_charCurve==Internals.Types.Isotherm.Classical);
        output Real W_output(final quantity="SpecificVolume", final unit="m3/kg",
          min=-1, start=WInitial)
          "Specific volume of adsorbate"
          annotation(Dialog(group = "Outputs", tab = "Interfaces", enable = false),
                     HideResult=not type_charCurve==
                     Internals.Types.Isotherm.Classical);
        output Modelica.SIunits.SpecificEnthalpy dh_bond
          "Bonding enthalpy"
          annotation(Dialog(group = "Outputs", tab = "Interfaces", enable=false),
                     HideResult=not calculate_dh_bond);

        //
        // Definition of internal variables
        //
      protected
        Modelica.Blocks.Interfaces.RealInput A_input_(final unit="J/kg") = A_input if
          type_charCurve == Internals.Types.Isotherm.Classical
          "Adsorption potential used for internal calculations";
        Modelica.Blocks.Interfaces.RealInput A_int_(final unit="J/kg") = -1 if not
          type_charCurve == Internals.Types.Isotherm.Classical
          "Adsorption potential used for internal calculations";
        Modelica.Blocks.Interfaces.RealOutput A_int(final unit="J/kg")
          "Adsorption potential used for internal calculations";

        Modelica.Blocks.Interfaces.RealInput W_input_(final unit="m3/kg") = W_input if not
          type_charCurve == Internals.Types.Isotherm.Classical
          "Specific volume of adsorbate used for internal calculations";
        Modelica.Blocks.Interfaces.RealInput W_int_(final unit="m3/kg") = -1 if
          type_charCurve == Internals.Types.Isotherm.Classical
          "Specific volume of adsorbate used for internal calculations";
        Modelica.Blocks.Interfaces.RealOutput W_int(final unit="m3/kg")
          "Specific volume of adsorbate used for internal calculations";

      equation
        //
        // Connections required for correct usesage of conditional removed variables
        //
        connect(A_int, A_input_);
        connect(A_int, A_int_);
        connect(W_int, W_input_);
        connect(W_int, W_int_);

        //
        // Annotations
        //
        annotation (Icon(graphics={Text(
                extent={{-80,80},{80,-80}},
                lineColor={0,0,0},
                textString="W
A
dh_bond"),       Text(
                extent={{-100,-120},{100,-140}},
                lineColor={0,0,0},
                textString="%name")}));
      end partialCharCurve_Summary;
    end BaseClasses;

    package Equilibrium "Package containing equilibrium models"
      extends Internals.ClassTypes.InternalPackage;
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

      package SurfaceApproach "Package containing functions using surface approach"
        extends Internals.ClassTypes.InternalPackage;

        function LangmuirIsotherm
          "Langmuir isotherm"
          extends Modelica.Icons.Function;

          //
          // Definition of inputs
          //
          input Modelica.SIunits.Pressure p_adsorpt
            "Equilibrium pressure of adsorpt"
            annotation (Dialog(tab="General", group="Inputs"));
          input Real[2] c
            "Coefficients of Langmuir isotherm (qm, b)"
            annotation (Dialog(tab="General", group="Inputs"));

          //
          // Definition of outputs
          //
          output Real x_adsorpt(min=0, unit="1")
            "Loading in kg/kg"
            annotation (Dialog(tab="General", group="Outputs", enable=false));

        algorithm
          //
          // Calculation of equilibrium loading
          //
          x_adsorpt := ((c[1]*c[2]*p_adsorpt)/(1 + c[2]*p_adsorpt))
            "Loading in kg/kg";

          //
          // Annotations
          //
          annotation(smoothOrder=2,
                     inverse(p_adsorpt=LangmuirIsotherm_inverse(x_adsorpt,c)),
                     Inline=false, LateInline=true);
        end LangmuirIsotherm;

        function LangmuirIsotherm__dxdp
          "Derivative of Langmuir isotherm with resprect to pressure at constant 
   temperature"
          extends Modelica.Icons.Function;

          //
          // Definition of inputs
          //
          input Modelica.SIunits.Pressure p_adsorpt
            "Equilibrium pressure of adsorpt"
            annotation (Dialog(tab="General", group="Inputs"));
          input Real[2] c
            "Coefficients of Langmuir isotherm (qm, b)"
            annotation (Dialog(tab="General", group="Inputs"));

          //
          // Definition of outputs
          //
          output Real dx_adsorpt_dp(unit="kg/(kg.Pa)")
            "Derivative of loading wrt. pressure in kg/kg/Pa"
            annotation (Dialog(tab="General", group="Outputs", enable=false));

        algorithm
          //
          // Calculation of derivative of equilibrium loading wrt. pressure
          //
          dx_adsorpt_dp := ((c[1]*c[2])/(1 + c[2]*p_adsorpt)) -
            ((c[1]*c[2]*c[2]*p_adsorpt)/(1 + c[2]*p_adsorpt)^2)
            "Derivative of loading wrt. pressure in kg/kg/Pa";

          //
          // Annotations
          //
          annotation(smoothOrder=2,
                     Inline=false, LateInline=true);
        end LangmuirIsotherm__dxdp;

        function LangmuirIsotherm__dxdT
          "Derivative of Langmuir isotherm with resprect to temperature at constant
   pressure"
          extends Modelica.Icons.Function;

          //
          // Definition of inputs
          //
          input Modelica.SIunits.Pressure p_adsorpt
            "Equilibrium pressure of adsorpt"
            annotation (Dialog(tab="General", group="Inputs"));
          input Real[2] c
            "Coefficients of Langmuir isotherm (qm, b)"
            annotation (Dialog(tab="General", group="Inputs"));
          input Real[2] dc_dT
            "Derivatives of coefficients of Langmuir isotherm (qm, b) wrt. temperature"
            annotation (Dialog(tab="General", group="Inputs"));

          //
          // Definition of outputs
          //
          output Real dx_adsorpt_dT(unit="kg/(kg.K)")
            "Derivative of loading wrt. temperature in kg/kg/K"
            annotation (Dialog(tab="General", group="Outputs", enable=false));

          //
          // Definition of variables
          //
        protected
          Real dx_adsorpt_dc1 = (c[2]*p_adsorpt)/(1 + c[2]*p_adsorpt)
            "Derivative of loading wrt. to first coefficient of Langmuir isotherm";
          Real dx_adsorpt_dc2 = c[1]*p_adsorpt / (1 + c[2]*p_adsorpt) ^2
            "Derivative of loading wrt. to second coefficient of Langmuir isotherm";

        algorithm
          //
          // Calculation of derivative of equilibrium loading wrt. temperature
          //
          dx_adsorpt_dT := (dx_adsorpt_dc1 * dc_dT[1]) + (dx_adsorpt_dc2 * dc_dT[2])
            "Derivative of loading wrt. temperature in kg/kg/K";

          //
          // Annotations
          //
          annotation(smoothOrder=2,
                     Inline=false, LateInline=true);
        end LangmuirIsotherm__dxdT;

        function LangmuirIsotherm_inverse
          "Inverse of Langmuir isotherm"
          extends Modelica.Icons.Function;

          //
          // Definition of inputs
          //
          input Real x_adsorpt(min=0, unit="1")
            "Loading in kg/kg"
            annotation (Dialog(tab="General", group="Inputs"));
          input Real[2] c
            "Coefficients of Langmuir isotherm (qm, b)"
            annotation (Dialog(tab="General", group="Inputs"));

          //
          // Definition of outputs
          //
          output Modelica.SIunits.Pressure p_adsorpt
            "Equilibrium pressure of adsorpt"
            annotation (Dialog(tab="General", group="Outputs", enable=false));

        algorithm
          //
          // Calculation of equilibrium pressure
          //
          p_adsorpt := x_adsorpt / (c[1]*c[2]-c[2]*x_adsorpt)
            "Pressure in Pa";

          //
          // Annotations
          //
          annotation (smoothOrder=2,
                      inverse(x_adsorpt=LangmuirIsotherm(p_adsorpt,c)),
                      Inline=false, LateInline=true);
        end LangmuirIsotherm_inverse;

        function LangmuirIsotherm_inverse__dpdx
          "Derivative of inverse of Langmuir isotherm with respect to loading at 
   constant temperature"
          extends Modelica.Icons.Function;

          //
          // Definition of inputs
          //
          input Real x_adsorpt(min=0, unit="1")
            "Loading in kg/kg"
            annotation (Dialog(tab="General", group="Inputs"));
          input Real[2] c
            "Coefficients of Langmuir isotherm (qm, b)"
            annotation (Dialog(tab="General", group="Inputs"));

          //
          // Definition of outputs
          //
          output Real dp_adsorpt_dx(unit="kg.Pa/kg")
            "Derivative of equilibrium pressure of adsorpt wrt. loading"
            annotation (Dialog(tab="General", group="Outputs", enable=false));

        algorithm
          //
          // Calculation of derivative of equilibrium pressure wrt. loading
          //
          dp_adsorpt_dx := c[1] / ((x_adsorpt-c[1])^2 * c[2])
            "Derivative of equilibrium pressure of adsorpt wrt. loading";

          //
          // Annotations
          //
          annotation(smoothOrder=2,
                     Inline=false, LateInline=true);
        end LangmuirIsotherm_inverse__dpdx;

        function LangmuirIsotherm_inverse__dpdT
          "Derivative of inverse of Langmuir isotherm with respect to temperature at 
   constant loading"
          extends Modelica.Icons.Function;

          //
          // Definition of inputs
          //
          input Real x_adsorpt(min=0, unit="1")
            "Loading in kg/kg"
            annotation (Dialog(tab="General", group="Inputs"));
          input Real[2] c
            "Coefficients of Langmuir isotherm (qm, b)"
            annotation (Dialog(tab="General", group="Inputs"));
          input Real[2] dc_dT
            "Derivatives of coefficients of Langmuir isotherm (qm, b) wrt. temperature"
            annotation (Dialog(tab="General", group="Inputs"));

          //
          // Definition of outputs
          //
          output Real dp_adsorpt_dT(unit="Pa/K")
            "Derivative of equilibrium pressure of adsorpt wrt. temperature"
            annotation (Dialog(tab="General", group="Outputs", enable=false));

          //
          // Definition of variables
          //
        protected
          Real dp_adsorpt_dc1 = -x_adsorpt/(c[2] * (c[1]-x_adsorpt)^2)
            "Derivative of pressure wrt. to first coefficient of Langmuir isotherm";
          Real dp_adsorpt_dc2 = x_adsorpt / ((x_adsorpt - c[1]) * c[2]^2)
            "Derivative of pressure wrt. to second coefficient of Langmuir isotherm";

        algorithm
          //
          // Calculation of derivative of equilibrium pressure wrt. temperature
          //
          dp_adsorpt_dT := (dp_adsorpt_dc1 * dc_dT[1]) + (dp_adsorpt_dc2 * dc_dT[2])
            "Derivative of equilibrium pressure of adsorpt wrt. temperature";

          //
          // Annotations
          //
          annotation(smoothOrder=2,
                     Inline=false, LateInline=true);
        end LangmuirIsotherm_inverse__dpdT;

        function TothIsotherm
          "Toth isotherm"
          extends Modelica.Icons.Function;

          //
          // Definition of inputs
          //
          input Modelica.SIunits.Pressure p_adsorpt
            "Equilibrium pressure of adsorpt"
            annotation (Dialog(tab="General", group="Inputs"));
          input Real[3] c
            "Coefficients of Toth isotherm (a, b, t)"
            annotation (Dialog(tab="General", group="Inputs"));

          //
          // Definition of outputs
          //
          output Real x_adsorpt(min=0, unit="1")
            "Loading in kg/kg"
            annotation (Dialog(tab="General", group="Outputs", enable=false));

          //
          // Definition of variables
          //
        protected
          Modelica.SIunits.Pressure p_adsorpt_eff=
            max(p_adsorpt,Modelica.Constants.small)
            "Effective pressure to avoid errors";

        algorithm
          //
          // Calculation of equilibrium loading
          //
          x_adsorpt := (c[1]*p_adsorpt_eff) /
            ((1 + (c[2]*p_adsorpt_eff)^c[3])^(1/c[3]))
            "Loading in kg/kg";

          //
          // Annotations
          //
          annotation (smoothOrder=2,
                      inverse(p_adsorpt=TothIsotherm_inverse(x_adsorpt,c)),
                      Inline=false, LateInline=true);
        end TothIsotherm;

        function TothIsotherm__dxdp
          "Derivative of Toth isotherm with respect to pressure at constant temperature"
          extends Modelica.Icons.Function;

          //
          // Definition of inputs
          //
          input Modelica.SIunits.Pressure p_adsorpt
            "Equilibrium pressure of adsorpt"
            annotation (Dialog(tab="General", group="Inputs"));
          input Real[3] c
            "Coefficients of Toth isotherm (a, b, t)"
            annotation (Dialog(tab="General", group="Inputs"));

          //
          // Definition of outputs
          //
          output Real dx_adsorpt_dp(unit="kg/(kg.Pa)")
            "Derivative of loading wrt. pressure in kg/kg/Pa"
            annotation (Dialog(tab="General", group="Outputs", enable=false));

          //
          // Definition of variables
          //
        protected
          Modelica.SIunits.Pressure p_adsorpt_eff=
            max(p_adsorpt,Modelica.Constants.small)
            "Effective pressure to avoid errors";

        algorithm
          //
          // Calculation of derivative of equilibrium loading wrt. pressure
          //
          dx_adsorpt_dp := c[1] * (1 + (c[2]*p_adsorpt_eff)^c[3]) ^(-1/c[3] - 1)
            "Derivative of loading wrt. pressure in kg/kg/Pa";

          //
          // Annotations
          //
          annotation(smoothOrder=2,
                     Inline=false, LateInline=true);
        end TothIsotherm__dxdp;

        function TothIsotherm__dxdT
          "Derivative of Toth isotherm with respect to temperature at constant pressure"
          extends Modelica.Icons.Function;

          //
          // Definition of inputs
          //
          input Modelica.SIunits.Pressure p_adsorpt
            "Equilibrium pressure of adsorpt"
            annotation (Dialog(tab="General", group="Inputs"));
          input Real[3] c
            "Coefficients of Toth isotherm (a, b, t)"
            annotation (Dialog(tab="General", group="Inputs"));
          input Real[3] dc_dT
            "Derivatives of coefficients of Toth isotherm (a, b, t) wrt. temperature"
            annotation (Dialog(tab="General", group="Inputs"));

          //
          // Definition of outputs
          //
          //
          // Definition of outputs
          //
          output Real dx_adsorpt_dT(unit="kg/(kg.K)")
            "Derivative of loading wrt. temperature in kg/kg/K"
            annotation (Dialog(tab="General", group="Outputs", enable=false));

          //
          // Definition of variables
          //
        protected
          Modelica.SIunits.Pressure p_adsorpt_eff=
            max(p_adsorpt,Modelica.Constants.small)
            "Effective pressure to avoid errors";

          Real dx_adsorpt_dc1 = p_adsorpt_eff /
            ((1 + (c[2]*p_adsorpt_eff)^c[3])^(1/c[3]))
            "Derivative of loading wrt. to first coefficient of Toth isotherm";
          Real dx_adsorpt_dc2 = -p_adsorpt_eff * (c[2]*p_adsorpt_eff)^c[3] / c[2] *
            TothIsotherm__dxdp(p_adsorpt, c)
            "Derivative of loading wrt. to second coefficient of Toth isotherm";
          Real dx_adsorpt_dc3 = c[1] * dx_adsorpt_dc1 *
            (log((c[2]*p_adsorpt_eff)^c[3] + 1) / c[3]^2 -
            (c[2]*p_adsorpt_eff)^c[3] * log(c[2]*p_adsorpt_eff) /
            (((c[2]*p_adsorpt_eff)^c[3] + 1) * c[3]))
            "Derivative of loading wrt. to third coefficient of Toth isotherm";

        algorithm
          //
          // Calculation of derivative of equilibrium loading wrt. temperature
          //
          dx_adsorpt_dT := (dx_adsorpt_dc1 * dc_dT[1]) + (dx_adsorpt_dc2 * dc_dT[2]) +
            (dx_adsorpt_dc3 * dc_dT[3])
            "Derivative of loading wrt. temperature in kg/kg/K";

          //
          // Annotations
          //
          annotation(smoothOrder=2,
                     Inline=false, LateInline=true);
        end TothIsotherm__dxdT;

        function TothIsotherm_inverse
          "Inverse of Toth isotherm"
          extends Modelica.Icons.Function;

          //
          // Definition of inputs
          //
          input Real x_adsorpt(min=0, unit="1")
            "Loading in kg/kg"
            annotation (Dialog(tab="General", group="Inputs"));
          input Real[3] c
            "Coefficients of Toth isotherm (a, b, t)"
            annotation (Dialog(tab="General", group="Inputs"));

          //
          // Definition of outputs
          //
          output Modelica.SIunits.Pressure p_adsorpt
            "Equilibrium pressure of adsorpt"
            annotation (Dialog(tab="General", group="Outputs", enable=false));

          //
          // Definition of variables
          //
        protected
          Real x_adsorpt_eff(min=0, unit="1") = max(x_adsorpt,Modelica.Constants.small)
            "Effective loading to avoid errors";

        algorithm
          //
          // Calculation of equilibrium pressure
          //
          p_adsorpt := x_adsorpt_eff /
            ((c[1]^c[3]-(c[2]*x_adsorpt_eff)^c[3])^(1/c[3]))
            "Pressure in Pa";

          //
          // Annotations
          //
          annotation (smoothOrder=2,
                      inverse(x_adsorpt=TothIsotherm(p_adsorpt,c)),
                      Inline=false, LateInline=true);
        end TothIsotherm_inverse;

        function TothIsotherm_inverse__dpdx
          "Derivative of inverse of Toth isotherm with respect to loading at constant
   temperature"
          extends Modelica.Icons.Function;

          //
          // Definition of inputs
          //
          input Real x_adsorpt(min=0, unit="1")
            "Loading in kg/kg"
            annotation (Dialog(tab="General", group="Inputs"));
          input Real[3] c
            "Coefficients of Toth isotherm (a, b, t)"
            annotation (Dialog(tab="General", group="Inputs"));

          //
          // Definition of outputs
          //
          output Real dp_adsorpt_dx(unit="kg.Pa/kg")
            "Derivative of equilibrium pressure of adsorpt wrt. loading"
            annotation (Dialog(tab="General", group="Outputs", enable=false));

          //
          // Definition of variables
          //
        protected
          Real x_adsorpt_eff(min=0, unit="1") = max(x_adsorpt,Modelica.Constants.small)
            "Effective loading to avoid errors";

        algorithm
          //
          // Calculation of derivative of equilibrium pressure wrt. loading
          //
          dp_adsorpt_dx := -c[1]^c[3] /
            ((c[1]^c[3] - (c[2]*x_adsorpt_eff)^c[3])^(1/c[3]) *
            ((c[2]*x_adsorpt_eff)^c[3] - c[1]^c[3]))
            "Derivative of equilibrium pressure of adsorpt wrt. loading";

          //
          // Annotations
          //
          annotation (smoothOrder=2,
                      Inline=false, LateInline=true);
        end TothIsotherm_inverse__dpdx;

        function TothIsotherm_inverse__dpdT
          "Derivative of inverse of Toth isotherm with respect to temperature at constant
   loading"
          extends Modelica.Icons.Function;

          //
          // Definition of inputs
          //
          input Real x_adsorpt(min=0, unit="1")
            "Loading in kg/kg"
            annotation (Dialog(tab="General", group="Inputs"));
          input Real[3] c
            "Coefficients of Toth isotherm (a, b, t)"
            annotation (Dialog(tab="General", group="Inputs"));
          input Real[3] dcdT
            "Derivatives of coefficients of Toth isotherm (a, b, t) wrt temperature"
            annotation (Dialog(tab="General", group="Inputs"));

          //
          // Definition of outputs
          //
          output Real dp_adsorpt_dT(final unit="Pa/K")
            "Derivative of equilibrium pressure of adsorpt wrt temperature"
            annotation (Dialog(tab="General", group="Outputs", enable=false));

          //
          // Definition of variables
          //
        protected
          Real x_adsorpt_eff(min=0, unit="1") = max(x_adsorpt,Modelica.Constants.small)
            "Effective loading to avoid errors";

          Real dp_adsorpt_dc1 = -x_adsorpt_eff * c[1]^(c[3]-1) *
            (c[1]^c[3]-(c[2]*x_adsorpt_eff)^c[3])^(-1/c[3]-1)
            "Derivative of equilibrium pressure of adsorpt wrt. coefficient 1";
          Real dp_adsorpt_dc2 = x_adsorpt_eff/c[2] * (c[2]*x_adsorpt_eff)^c[3] *
            (c[1]^c[3]-(c[2]*x_adsorpt_eff)^c[3])^(-1/c[3]-1)
            "Derivative of equilibrium pressure of adsorpt wrt. coefficient 2";
          Real dp_adsorpt_dc3 = x_adsorpt_eff * (
            log(c[1]^c[3]-(c[2]*x_adsorpt_eff)^c[3]) / c[3]^2 -
            (c[1]^c[3] * log(c[1]) - (c[2]*x_adsorpt_eff)^c[3] *
            log(c[2]*x_adsorpt_eff)) /
            ((c[1]^c[3]-(c[2]*x_adsorpt_eff)^c[3])*c[3])) /
            ((c[1]^c[3]-(c[2]*x_adsorpt_eff)^c[3])^(1/c[3]))
            "Derivative of equilibrium pressure of adsorpt wrt. coefficient 3";

        algorithm
          //
          // Calculation of derivative of equilibrium pressure wrt. temperature
          //
          dp_adsorpt_dT := dp_adsorpt_dc1*dcdT[1] + dp_adsorpt_dc2*dcdT[2] +
            dp_adsorpt_dc3*dcdT[3]
            "Derivative of equilibrium pressure of adsorpt wrt. temperature";

          //
          // Annotations
          //
          annotation (smoothOrder=2,
                      Inline=false, LateInline=true);
        end TothIsotherm_inverse__dpdT;

        package Tester "Package containing test models"
          extends Internals.ClassTypes.ApplicationPackage;
          model Test_Langmuir
            "Tester for Langmuir isotherm"
            extends Modelica.Icons.Example;

            //
            // Definition of parameters
            //
            final parameter Real[3] c={7.94*44.0098/1000,3.22e-10,-2.35e4}
              "Coefficients for Langmuir isotherm (qm, b0, dH)";

            //
            // Definition of variables
            //
          protected
            Real[2] c_Langmuir
              "Temperature-dependent coefficients of Langmuir isotherm";
            Real[2] c_Langmuir_pdT
              "Temperature-dependent coefficients of Langmuir isotherm: T + 1e-4K";
            Real[2] c_Langmuir_mdT
              "Temperature-dependent coefficients of Langmuir isotherm: T - 1e-4K";

            Real[2] dc_Langmuir_dT
              "Derivative of temperature-dependent coefficients of Langmuir isotherm wrt.
     temperature";

          public
            Modelica.SIunits.Pressure p_adsorpt
              "Equilibrium pressure";
            Modelica.SIunits.Pressure p_adsorpt_inv
              "Equilibrium pressure calculates with inverse of Langmuir isotherm";

            Modelica.SIunits.Temperature T_adsorpt
              "Equilibrium temperature";

            Real x_adsorpt(unit="1")
              "Equilibrium loading";

            Real dx_adsorpt_dp(unit="kg/(kg.Pa)")
              "Derivative of loading wrt. pressure";
            Real dx_adsorpt_dp_num(unit="kg/(kg.Pa)")
              "Derivative of loading wrt. pressure";

            Real dx_adsorpt_dT(unit="kg/(kg.K)")
              "Derivative of loading wrt. temperature";
            Real dx_adsorpt_dT_num(unit="kg/(kg.K)")
              "Derivative of loading wrt. temperature";

            Real dp_adsorpt_dx(unit="kg.Pa/kg")
              "Derivative of equilibrium pressure of adsorpt wrt. loading";
            Real dp_adsorpt_dx_num(unit="kg.Pa/kg")
              "Derivative of equilibrium pressure of adsorpt wrt. loading";

            Real dp_adsorpt_dT(unit="Pa/K")
              "Derivative of equilibrium pressure of adsorpt wrt. temperature";
            Real dp_adsorpt_dT_num(unit="Pa/K")
              "Derivative of equilibrium pressure of adsorpt wrt. temperature";

          equation
            //
            // Calculate temperature-dependent coefficients
            //
            c_Langmuir = {c[1],
                          c[2]*Modelica.Math.exp(-c[3]/Modelica.Constants.R/T_adsorpt)}
              "Temperature-dependent coefficients of Langmuir isotherm";
            c_Langmuir_pdT = {c[1],
                              c[2]*Modelica.Math.exp(-c[3]/Modelica.Constants.R/(
                              T_adsorpt+1e-4))}
              "Temperature-dependent coefficients of Langmuir isotherm: T + 1e-4K";
            c_Langmuir_mdT = {c[1],
                              c[2]*Modelica.Math.exp(-c[3]/Modelica.Constants.R/(
                              T_adsorpt-1e-4))}
              "Temperature-dependent coefficients of Langmuir isotherm: T - 1e-4K";

            dc_Langmuir_dT = {0,
                              c[3]/(Modelica.Constants.R*T_adsorpt^2) * c_Langmuir[2]}
              "Temperature-dependent coefficients of Langmuir isotherm";

            //
            // Calculate equilibrium properties
            //
            p_adsorpt = time*0.85e4
              "Define equilibrium pressure";
            T_adsorpt = 293.15 + 0.5 * time
              "Equilibrium temperature";
            x_adsorpt = SurfaceApproach.LangmuirIsotherm(p_adsorpt, c_Langmuir)
              "Calculate equilibrium loading";

            p_adsorpt_inv = SurfaceApproach.LangmuirIsotherm_inverse(x_adsorpt,
              c_Langmuir)
              "Calculate equilibrium pressure with inverse of Langmuir isotherm";

            //
            // Calculate equilibrium properties
            //
            dx_adsorpt_dp =
              SurfaceApproach.LangmuirIsotherm__dxdp(
              p_adsorpt, c_Langmuir)
              "Derivative of loading wrt. pressure";
            dx_adsorpt_dp_num =
              (SurfaceApproach.LangmuirIsotherm(p_adsorpt+1, c_Langmuir) -
               SurfaceApproach.LangmuirIsotherm(p_adsorpt-1, c_Langmuir)) / 2
              "Derivative of loading wrt. pressure";

            dx_adsorpt_dT =
              SurfaceApproach.LangmuirIsotherm__dxdT(
              p_adsorpt, c_Langmuir, dc_Langmuir_dT)
              "Derivative of loading wrt. temperature";
            dx_adsorpt_dT_num =
              (SurfaceApproach.LangmuirIsotherm(p_adsorpt, c_Langmuir_pdT) -
               SurfaceApproach.LangmuirIsotherm(p_adsorpt, c_Langmuir_mdT)) / (2e-4)
              "Derivative of loading wrt. temperature";

            dp_adsorpt_dx =
              SurfaceApproach.LangmuirIsotherm_inverse__dpdx(
              x_adsorpt, c_Langmuir)
              "Derivative of equilibrium pressure of adsorpt wrt. loading";
            dp_adsorpt_dx_num =
              (SurfaceApproach.LangmuirIsotherm_inverse(x_adsorpt+1e-6, c_Langmuir) -
               SurfaceApproach.LangmuirIsotherm_inverse(x_adsorpt-1e-6, c_Langmuir)) /
               (2e-6)
              "Derivative of equilibrium pressure of adsorpt wrt. loading";

            dp_adsorpt_dT =
              SurfaceApproach.LangmuirIsotherm_inverse__dpdT(
              x_adsorpt, c_Langmuir, dc_Langmuir_dT)
              "Derivative of equilibrium pressure of adsorpt wrt. temperature";
            dp_adsorpt_dT_num =
              (SurfaceApproach.LangmuirIsotherm_inverse(x_adsorpt, c_Langmuir_pdT) -
               SurfaceApproach.LangmuirIsotherm_inverse(x_adsorpt, c_Langmuir_mdT)) /
               (2e-4)
              "Derivative of equilibrium pressure of adsorpt wrt. temperature";

            //
            // Annotations
            //
            annotation (experiment(StopTime=100));
          end Test_Langmuir;

          model Test_Toth
            "Tester for Toth isotherm"
            extends Modelica.Icons.Example;

            //
            // Definition of parameters
            //
            final parameter Real[5] c={1.106e-11*0.01802,4.714e-13,9.955e3,
              3.548e-1,-5.114e1}
              "Coefficients for Toth isotherm (a0, b0, E, t0, c)";

            //
            // Definition of variables
            //
          protected
            Real[3] c_Toth
              "Temperature-dependent coefficients of Toth isotherm";
            Real[3] c_Toth_pdT
              "Temperature-dependent coefficients of Toth isotherm: T + 1e-4K";
            Real[3] c_Toth_mdT
              "Temperature-dependent coefficients of Toth isotherm: T - 1e-4K";

            Real[3] dc_Toth_dT
              "Derivative of temperature-dependent coefficients of Toth isotherm wrt.
     temperature";

          public
            Modelica.SIunits.Pressure p_adsorpt
              "Equilibrium pressure";
            Modelica.SIunits.Pressure p_adsorpt_inv
              "Equilibrium pressure calculates with inverse of Toth isotherm";

            Modelica.SIunits.Temperature T_adsorpt
              "Equilibrium temperature";

            Real x_adsorpt(unit="1")
              "Equilibrium loading";

            Real dx_adsorpt_dp(unit="kg/(kg.Pa)")
              "Derivative of loading wrt. pressure";
            Real dx_adsorpt_dp_num(unit="kg/(kg.Pa)")
              "Derivative of loading wrt. pressure";

            Real dx_adsorpt_dT(unit="kg/(kg.K)")
              "Derivative of loading wrt. temperature";
            Real dx_adsorpt_dT_num(unit="kg/(kg.K)")
              "Derivative of loading wrt. temperature";

            Real dp_adsorpt_dx(unit="kg.Pa/kg")
              "Derivative of equilibrium pressure of adsorpt wrt. loading";
            Real dp_adsorpt_dx_num(unit="kg.Pa/kg")
              "Derivative of equilibrium pressure of adsorpt wrt. loading";

            Real dp_adsorpt_dT(unit="Pa/K")
              "Derivative of equilibrium pressure of adsorpt wrt. temperature";
            Real dp_adsorpt_dT_num(unit="Pa/K")
              "Derivative of equilibrium pressure of adsorpt wrt. temperature";

          equation
            //
            // Calculate temperature-dependent coefficients
            //
            c_Toth = {c[1] * Modelica.Math.exp(c[3]/T_adsorpt),
                      c[2] * Modelica.Math.exp(c[3]/T_adsorpt),
                      c[4] + c[5]/T_adsorpt}
              "Temperature-dependent coefficients of Toth isotherm";
            c_Toth_pdT = {c[1] * Modelica.Math.exp(c[3]/(T_adsorpt+1e-4)),
                          c[2] * Modelica.Math.exp(c[3]/(T_adsorpt+1e-4)),
                          c[4] + c[5]/(T_adsorpt+1e-4)}
              "Temperature-dependent coefficients of Toth isotherm: T + 1e-4K";
            c_Toth_mdT = {c[1] * Modelica.Math.exp(c[3]/(T_adsorpt-1e-4)),
                          c[2] * Modelica.Math.exp(c[3]/(T_adsorpt-1e-4)),
                          c[4] + c[5]/(T_adsorpt-1e-4)}
              "Temperature-dependent coefficients of Toth isotherm: T - 1e-4K";

            dc_Toth_dT = {-c[3] / (T_adsorpt^2) * c_Toth[1],
                          -c[3] / (T_adsorpt^2) * c_Toth[2],
                          -c[5] / (T_adsorpt^2)}
              "Temperature-dependent coefficients of Toth isotherm";

            //
            // Calculate equilibrium properties
            //
            p_adsorpt = 1 + time*0.85e4
              "Define equilibrium pressure";
            T_adsorpt = 293.15 + 0.5 * time
              "Equilibrium temperature";
            x_adsorpt = SurfaceApproach.TothIsotherm(p_adsorpt, c_Toth)
              "Calculate equilibrium loading";

            p_adsorpt_inv = SurfaceApproach.TothIsotherm_inverse(x_adsorpt, c_Toth)
              "Calculate equilibrium pressure with inverse of Toth isotherm";

            //
            // Calculate equilibrium properties
            //
            dx_adsorpt_dp =
              SurfaceApproach.TothIsotherm__dxdp(p_adsorpt, c_Toth)
              "Derivative of loading wrt. pressure";
            dx_adsorpt_dp_num =
              (SurfaceApproach.TothIsotherm(p_adsorpt+1e-4, c_Toth) -
               SurfaceApproach.TothIsotherm(p_adsorpt-1e-4, c_Toth)) / (2e-4)
              "Derivative of loading wrt. pressure";

            dx_adsorpt_dT =
              SurfaceApproach.TothIsotherm__dxdT(p_adsorpt, c_Toth, dc_Toth_dT)
              "Derivative of loading wrt. temperature";
            dx_adsorpt_dT_num =
              (SurfaceApproach.TothIsotherm(p_adsorpt, c_Toth_pdT) -
               SurfaceApproach.TothIsotherm(p_adsorpt, c_Toth_mdT)) / (2e-4)
              "Derivative of loading wrt. temperature";

            dp_adsorpt_dx =
              SurfaceApproach.TothIsotherm_inverse__dpdx(x_adsorpt, c_Toth)
              "Derivative of equilibrium pressure of adsorpt wrt. loading";
            dp_adsorpt_dx_num =
              (SurfaceApproach.TothIsotherm_inverse(x_adsorpt+1e-6, c_Toth) -
               SurfaceApproach.TothIsotherm_inverse(x_adsorpt-1e-6, c_Toth)) /
               (2e-6)
              "Derivative of equilibrium pressure of adsorpt wrt. loading";

            dp_adsorpt_dT =
              SurfaceApproach.TothIsotherm_inverse__dpdT(x_adsorpt, c_Toth, dc_Toth_dT)
              "Derivative of equilibrium pressure of adsorpt wrt. temperature";
            dp_adsorpt_dT_num =
              (SurfaceApproach.TothIsotherm_inverse(x_adsorpt, c_Toth_pdT) -
               SurfaceApproach.TothIsotherm_inverse(x_adsorpt, c_Toth_mdT)) /
               (2e-4)
              "Derivative of equilibrium pressure of adsorpt wrt. temperature";

            //
            // Annotations
            //
            annotation (experiment(StopTime=100));
          end Test_Toth;

        end Tester;
      end SurfaceApproach;

      package VolumetricApproach
        "Package containing functions using volumetric approach"
        extends Internals.ClassTypes.InternalPackage;
        function CharCurve_Arctan
          "Function for characteristic curve W(A) using arctan-approach"
          extends Modelica.Icons.Function;

          //
          // Definition of inputs
          //
          input Modelica.SIunits.SpecificEnergy A
            "Adsorption potential"
            annotation(Dialog(tab = "General", group= "Inputs"));
          input Real c[4]
            "Coefficients for arctan-function"
            annotation(Dialog(tab = "General", group= "Inputs"));

          //
          // Definition of outputs
          //
          output Modelica.SIunits.SpecificVolume W
            "Specific volume of adsorbate"
            annotation(Dialog(tab = "General", group= "Outputs", enable=false));

        algorithm
          //
          // Calculate specific volume
          //
          W := c[1]/Modelica.Constants.pi * (Modelica.Math.atan(
            (A - c[2])/c[3]) + Modelica.Constants.pi/2) + c[4];

          annotation(smoothOrder=2, inverse(A=CharCurve_Arctan_inverse(W,c)),
                     Inline=false, LateInline=true);
        end CharCurve_Arctan;

        function CharCurve_Arctan_inverse
          "Function for inverse of characteristic curve W(A) using arctan-approach"
          extends Modelica.Icons.Function;

          //
          // Definition of inputs
          //
          input Modelica.SIunits.SpecificVolume W
            "Specific volume of adsorbate"
            annotation(Dialog(tab = "General", group= "Inputs"));
          input Real c[4]
            "Coefficients for arctan-function"
            annotation(Dialog(tab = "General", group= "Inputs"));

          //
          // Definition of outputs
          //
          output Modelica.SIunits.SpecificEnergy A
            "Adsorption potential"
            annotation(Dialog(tab = "General", group= "Outputs", enable=false));

        algorithm
          //
          // Calculate adsorption potential
          //
          A := c[3] * Modelica.Math.tan((W-c[4])/c[1]*Modelica.Constants.pi -
            Modelica.Constants.pi/2)+c[2];

          annotation(smoothOrder=2, inverse(W=CharCurve_Arctan(A,c)),
                     Inline=false, LateInline=true);
        end CharCurve_Arctan_inverse;

        function CharCurve_Arctan__dWdA
          "Function for derivative dWdA of characteristic curve W(A) using arctan-approach"
          extends Modelica.Icons.Function;

          //
          // Definition of inputs
          //
          input Modelica.SIunits.SpecificEnergy A
            "Adsorption potential"
            annotation(Dialog(tab = "General", group= "Inputs"));
          input Real c[4]
            "Coefficients for arctan-function"
            annotation(Dialog(tab = "General", group= "Inputs"));

          //
          // Definition of outputs
          //
          output Real dWdA(unit="m3/J")
            "Derivative of specific volume of adsorbate W wrt to adsorption potential A"
            annotation(Dialog(tab = "General", group= "Outputs", enable=false));

        algorithm
          //
          // Calculate derivative
          //
          dWdA := c[1]/(Modelica.Constants.pi*c[3]*(1 + (A
             - c[2])^2/c[3]^2));

          annotation(smoothOrder=2,
                     Inline=false, LateInline=true);
        end CharCurve_Arctan__dWdA;

        function CharCurve_Arctan__dAdW
          "Function for derivative dAdW of characteristic curve W(A) using arctan-approach"
          extends Modelica.Icons.Function;

          //
          // Definition of inputs
          //
          input Modelica.SIunits.SpecificVolume W
            "Specific volume of adsorbate"
            annotation(Dialog(tab = "General", group= "Inputs"));
          input Real c[4]
            "Coefficients for arctan-function"
            annotation(Dialog(tab = "General", group= "Inputs"));

          //
          // Definition of outputs
          //
          output Real dAdW(unit="J/m3")
            "Derivative of adsorption potential A wrt to specific volume of adsorbate W"
            annotation(Dialog(tab = "General", group= "Outputs", enable=false));

        algorithm
          //
          // Calculate derivative
          //
          dAdW := c[3]*Modelica.Constants.pi /
            (c[1]*cos((W-c[4])/c[1]*Modelica.Constants.pi-Modelica.Constants.pi/2)^2);

          annotation(smoothOrder=2,
                     Inline=false, LateInline=true);
        end CharCurve_Arctan__dAdW;

        model CharCurve_Arctan_Summary
          "Summary of functions using arctan-approach"
          extends BaseClasses.partialCharCurve_Summary;

        equation
          //
          // Check form of characteristic curve
          //
          if type_charCurve == Internals.Types.Isotherm.Classical then
            //
            // Classical form of characteristic curve
            //
            A_output =-1
              "Adsorption potential";
            W_output = CharCurve_Arctan(A_int,c)
              "Specific volume of adsorbat";
            dh_bond =if calculate_dh_bond then -A_int + T_adsorpt*beta_adsorpt*
              W_output/CharCurve_Arctan__dWdA(A_int, c) else 0
              "Bonding enthalpy";

          else
            //
            // Inverse form of characteristic curve
            //
            A_output = CharCurve_Arctan_inverse(W_int,c)
              "Adsorption potential";
            W_output = -1
              "Specific volume of adsorbat";
            dh_bond =if calculate_dh_bond then -A_output + T_adsorpt*
              beta_adsorpt*W_int*CharCurve_Arctan__dAdW(W_int, c) else 0
              "Bonding enthalpy";

          end if;

        end CharCurve_Arctan_Summary;

        package Tester "Package containing test models"
          extends Internals.ClassTypes.ApplicationPackage;

          model Test_CharCurve_Arctan "Tester for arctan-approach"
            extends Modelica.Icons.Example;

            //
            // Definition of parameters
            //
            final parameter Real[4] c={5.072313e-4,1.305531e5,-8.492403e4,4.128962e-6}
              "Coefficients for characteristic curve";

            parameter Modelica.SIunits.Temperature T_adsorpt = 273.15 + 60
              "Temperature of adsorpt";
            parameter Real beta_adsorpt(final unit="1/K") = 0.000523293
              "Liquid isobaric expansion coefficient";

            //
            // Definition of models
            //
            CharCurve_Arctan_Summary summary_classical(
              final T_adsorpt=T_adsorpt,
              final beta_adsorpt=beta_adsorpt,
              final A_input=A,
              final W_input=0,
              final type_charCurve=Internals.Types.Isotherm.Classical,
              final c=c)
              "Summary model using classical approach for characteristic curve"
              annotation (Placement(transformation(extent={{-10,20},{10,40}})));
            CharCurve_Arctan_Summary summary_inverse(
              final T_adsorpt=T_adsorpt,
              final beta_adsorpt=beta_adsorpt,
              final c=c,
              final A_input=0,
              final W_input=summary_classical.W_output,
              final type_charCurve=Internals.Types.Isotherm.Inverse)
              "Summary model using inverse approach for characteristic curve"
              annotation (Placement(transformation(extent={{-10,-40},{10,-20}})));

            //
            // Definition of variables
            //
            Modelica.SIunits.SpecificEnergy A
              "Adsorption potential";
            Modelica.SIunits.SpecificEnergy A_inv
              "Adsorption potential calculated with inverse function";

            Modelica.SIunits.SpecificVolume W
              "Specific volume of adsorbate";

            Real dW_dA(unit="m3/J")
              "Derivative of specific volume of adsorbate W wrt. to adsorption 
     potential A";
            Real dW_dA_num(unit="m3/J")
              "Numerical derivative of specific volume of adsorbate W wrt. to adsorption 
     potential A";

            Real dA_dW(unit="J/m3")
              "Derivative of adsorption potential A wrt. to specific volume of 
     adsorbate W";
            Real dA_dW_num(unit="J/m3")
              "Numerical derivative of adsorption potential A wrt. to specific volume of
     adsorbate W";

          equation
            //
            // Calculate equilibrium properties
            //
            A = 1e2 + time*1e4
              "Adsorption potential";
            W = VolumetricApproach.CharCurve_Arctan(A, c)
              "Specific volume of adsorbate";

            A_inv = VolumetricApproach.CharCurve_Arctan_inverse(W, c)
              "Adsorption potential calculated with inverse function";

            dW_dA =CharCurve_Arctan__dWdA(A, c)
              "Derivative of specific volume of adsorbate W wrt. to adsorption 
     potential A";
            dW_dA_num =
              (VolumetricApproach.CharCurve_Arctan(A + 0.5, c) -
               VolumetricApproach.CharCurve_Arctan(A - 0.5, c)) / 1
              "Numerical derivative of specific volume of adsorbate W wrt. to adsorption 
     potential A";

            dA_dW =CharCurve_Arctan__dAdW(W, c)
              "Derivative of adsorption potential A wrt. to specific volume of 
     adsorbate W";
            dA_dW_num =
              (VolumetricApproach.CharCurve_Arctan_inverse(W + 1e-12, c) -
               VolumetricApproach.CharCurve_Arctan_inverse(W - 1e-12, c)) / (2e-12)
              "Numerical derivative of adsorption potential A wrt. to specific volume of
     adsorbate W";

            //
            // Annotations
            //
            annotation (experiment(StopTime=100));
          end Test_CharCurve_Arctan;

        end Tester;
      end VolumetricApproach;
    end Equilibrium;

    package AdsorptionEnthalpy
      "Package containing models for calculating adsorption enthalpy"
      extends Internals.ClassTypes.InternalPackage;

      function dhAds_ClausiusClapeyron
        "Function that calculates adsorption enthalpy using Clausius-Clapeyron
   approach"
        extends Modelica.Icons.Function;

        //
        // Definition of inputs
        //
        input Modelica.SIunits.SpecificHeatCapacity R_adsorpt
          "Specific gas constant of adsorpt"
          annotation (Dialog(tab="General", group="Inputs"));

        input Modelica.SIunits.Pressure p_adsorpt
          "Pressure of adsorpt"
          annotation (Dialog(tab="General", group="Inputs"));
        input Modelica.SIunits.Temperature T_adsorpt
          "Temperature of adsorpt"
          annotation (Dialog(tab="General", group="Inputs"));

        input Real dx_dT(unit="kg/(kg.K)")
          "Partial derivative of x_adsorpt w.r.t. temperature"
          annotation (Dialog(tab="General", group="Inputs"));
        input Real dx_dp(unit="kg/(kg.Pa)")
          "Partial derivative of x_adsorpt w.r.t. pressure"
          annotation (Dialog(tab="General", group="Inputs"));

        //
        // Definition of outputs
        //
        output Modelica.SIunits.SpecificEnthalpy dh_ads
          "Adsorption enthalpy"
          annotation (Dialog(tab="General", group="Outputs", enable=false));

      algorithm
        dh_ads := -R_adsorpt*T_adsorpt*T_adsorpt/
          max(p_adsorpt, Modelica.Constants.small) * dx_dT /
          max(dx_dp, Modelica.Constants.small)
         "Calculation of adsorption enthalpy";

      end dhAds_ClausiusClapeyron;

      function dhAds_ClausiusClapeyron_num
        "Function that calculates adsorption enthalpy using Clausius-Clapeyron
   approach and method of finite differences"
        extends Modelica.Icons.Function;

        //
        // Definition of inputs
        //
        input Modelica.SIunits.SpecificHeatCapacity R_adsorpt
          "Specific gas constant of adsorpt"
          annotation (Dialog(tab="General", group="Inputs"));

        input Modelica.SIunits.Pressure p_mdT
          "Pressure of adsorpt for x_adsorpt and T_mdT"
          annotation (Dialog(tab="General", group="Inputs"));
        input Modelica.SIunits.Pressure p_pdT
          "Pressure of adsorpt for x_adsorpt and T_pdT"
          annotation (Dialog(tab="General", group="Inputs"));
        input Modelica.SIunits.Temperature T_mdT
          "Temperature of adsorpt: (1-dT)*T_adsorpt"
          annotation (Dialog(tab="General", group="Inputs"));
        input Modelica.SIunits.Temperature T_pdT
          "Temperature of adsorpt: (1+dT)*T_adsorpt"
          annotation (Dialog(tab="General", group="Inputs"));

        //
        // Definition of outputs
        //
        output Modelica.SIunits.SpecificEnthalpy dh_ads
          "Adsorption enthalpy"
          annotation (Dialog(tab="General", group="Outputs", enable=false));

      algorithm
        dh_ads := -R_adsorpt*log(p_mdT/p_pdT)/(1/(T_mdT)-1/(T_pdT))
         "Calculation of adsorption enthalpy";

      end dhAds_ClausiusClapeyron_num;

      function dhAds_ClausiusClapeyron_ddhAdsdT_num
        "Function that calculates derivative of adsorption enthalpy using 
   Clausius-Clapeyron approach and method of finite differences with respect to
   temperature"
        extends Modelica.Icons.Function;

        //
        // Definition of inputs
        //
        input Modelica.SIunits.SpecificHeatCapacity R_adsorpt
          "Specific gas constant of adsorpt"
          annotation (Dialog(tab="General", group="Inputs"));

        input Modelica.SIunits.Pressure p_mdT
          "Pressure of adsorpt for x_adsorpt and T_mdT"
          annotation (Dialog(tab="General", group="Inputs"));
        input Modelica.SIunits.Pressure p_pdT
          "Pressure of adsorpt for x_adsorpt and T_pdT"
          annotation (Dialog(tab="General", group="Inputs"));
        input Modelica.SIunits.Temperature T_mdT
          "Temperature of adsorpt: (1-dT)*T_adsorpt"
          annotation (Dialog(tab="General", group="Inputs"));
        input Modelica.SIunits.Temperature T_pdT
          "Temperature of adsorpt: (1+dT)*T_adsorpt"
          annotation (Dialog(tab="General", group="Inputs"));

        input Real dp_mdT_dT(unit="Pa/K")
          "Derivative of pressure of adsorpt for x_adsorpt and T_mdT wrt temperature"
          annotation (Dialog(tab="General", group="Inputs"));
        input Real dp_pdT_dT(unit="Pa/K")
          "Derivative of pressure of adsorpt for x_adsorpt and T_pdT wrt temperature"
          annotation (Dialog(tab="General", group="Inputs"));
        input Real dT_mdT_dT(unit="1")
          "Derivative of pemperature of adsorpt: (1-dT)*T_adsorpt wrt temperature"
          annotation (Dialog(tab="General", group="Inputs"));
        input Real dT_pdT_dT(unit="1")
          "Derivative of pemperature of adsorpt: (1+dT)*T_adsorpt wrt temperature"
          annotation (Dialog(tab="General", group="Inputs"));

        //
        // Definition of outputs
        //
        output Real ddh_ads_dT(unit="J/(kg.K)")
          "Derivative of adsorption enthalpy wrt temperature"
          annotation (Dialog(tab="General", group="Outputs", enable=false));

        //
        // Definition of variables
        //
      protected
        Real ddh_ads_dp_mdT(unit="K/Pa")
          "Derivative of adsorption enthalpy wrt p_mdT";
        Real ddh_ads_dp_pdT(unit="K/Pa")
          "Derivative of adsorption enthalpy wrt p_pdT";
        Real ddh_ads_dT_mdT(unit="1")
          "Derivative of adsorption enthalpy wrt T_mdT";
        Real ddh_ads_dT_pdT(unit="1")
          "Derivative of adsorption enthalpy wrt T_pdT";

      algorithm
        //
        // Calculate partial derivatives
        //
        ddh_ads_dp_mdT := T_mdT*T_pdT / ((T_pdT-T_mdT) * p_mdT)
          "Calculate derivative of adsorption enthalpy wrt p_mdT";
        ddh_ads_dp_pdT := -T_mdT*T_pdT / ((T_pdT-T_mdT) * p_pdT)
          "Calculate derivative of adsorption enthalpy wrt p_pdT";
        ddh_ads_dT_mdT := log(p_mdT/p_pdT) * T_pdT^2 / (T_mdT-T_pdT)^2
          "Calculate derivative of adsorption enthalpy wrt T_mdT";
        ddh_ads_dT_pdT := -log(p_mdT/p_pdT) * T_mdT^2 / (T_pdT-T_mdT)^2
          "Calculate derivative of adsorption enthalpy wrt T_pdT";

        //
        // Calculate derivative of adsorption enthalpy wrt temperature
        //
        ddh_ads_dT := -R_adsorpt *(ddh_ads_dp_mdT*dp_mdT_dT +
          ddh_ads_dp_pdT*dp_pdT_dT + ddh_ads_dT_mdT*dT_mdT_dT +
          ddh_ads_dT_pdT*dT_pdT_dT)
         "Calculation of derivative of adsorption enthalpy wrt temperature";

      end dhAds_ClausiusClapeyron_ddhAdsdT_num;

      function dhAds_Bonding
        "Function that calculates adsorption enthalpy using bonding approach
   (e.g., Dubinin)"
        extends Modelica.Icons.Function;

        //
        // Definition of inputs
        //
        input Modelica.SIunits.SpecificEnthalpy h_sorptive
          "Specific enthalpy of sorptive";
        input Modelica.SIunits.SpecificEnthalpy h_adsorpt
          "Specific enthalpy of adsorpt";

        //
        // Definition of outputs
        //
        output Modelica.SIunits.SpecificEnthalpy dh_ads
          "Adsorption enthalpy";

      algorithm
        dh_ads := h_sorptive - h_adsorpt
         "Calculation of adsorption enthalpy";

      end dhAds_Bonding;

      package Tester "Package containing test models"
        extends Internals.ClassTypes.ApplicationPackage;

        model test_dhAds_ClausiusClapeyron
          "Model to test Clausius-Clapeyron approach for calculating adsorption enthalpy"
          extends Modelica.Icons.Example;

          //
          // Definition of temperature
          //
          final parameter Real[3] c={7.94*44.0098/1000,3.22e-10,-2.35e4}
            "Coefficients for Langmuir isotherm (qm, b0, dH)";
          final parameter Modelica.SIunits.Pressure M = 0.018015
            "Molar mass of sorptive";

          //
          // Definition of variables
          //
        protected
          Real[2] c_Langmuir
            "Temperature-dependent coefficients of Langmuir isotherm";
          Real[2] dc_Langmuir_dT
            "Derivative of temperature-dependent coefficients of Langmuir isotherm wrt.
     temperature";

        public
          Modelica.SIunits.Pressure p_adsorpt
            "Adsorption pressure";
          Modelica.SIunits.Temperature T_adsorpt
            "Adsorption temperature";
          Real x_adsorpt(unit="1")
            "Equilibrium loading";

          Real dx_adsorpt_dp(unit="kg/(kg.Pa)")
            "Derivative of loading wrt. pressure";
          Real dx_adsorpt_dT(unit="kg/(kg.K)")
            "Derivative of loading wrt. temperature";

          Modelica.SIunits.SpecificEnthalpy dhAds
            "Specific enthalpy of adsorption";

        equation
          //
          // Calculate temperature-dependent coefficients
          //
          c_Langmuir = {c[1],
                        c[2]*Modelica.Math.exp(-c[3]/Modelica.Constants.R/T_adsorpt)}
            "Temperature-dependent coefficients of Langmuir isotherm";
          dc_Langmuir_dT = {0,
                            c[3]/(Modelica.Constants.R*T_adsorpt^2) * c_Langmuir[2]}
            "Temperature-dependent coefficients of Langmuir isotherm";

          //
          // Calculate equilibrium properties
          //
          p_adsorpt = time*0.85e4
            "Define equilibrium pressure";
          T_adsorpt = 293.15 + 0.5 * time
            "Equilibrium temperature";
          x_adsorpt =
            Equilibrium.SurfaceApproach.LangmuirIsotherm(p_adsorpt, c_Langmuir)
            "Calculate equilibrium loading";

          dx_adsorpt_dp =
            Equilibrium.SurfaceApproach.LangmuirIsotherm__dxdp(
            p_adsorpt, c_Langmuir)
            "Derivative of loading wrt. pressure";
          dx_adsorpt_dT =
            Equilibrium.SurfaceApproach.LangmuirIsotherm__dxdT(
            p_adsorpt, c_Langmuir, dc_Langmuir_dT)
            "Derivative of loading wrt. temperature";

          //
          // Calculation of specific enthalpy of adsorption
          //
          dhAds =dhAds_ClausiusClapeyron(
                Modelica.Constants.R/M,
                p_adsorpt,
                T_adsorpt,
                dx_adsorpt_dT,
                dx_adsorpt_dp)
            "Calculating adsorption enthalpy";

        end test_dhAds_ClausiusClapeyron;

        model test_dhAds_ClausiusClapeyron_num
          "Model to test Clausius-Clapeyron approach for calculating adsorption enthalpy"
          extends Modelica.Icons.Example;

          //
          // Definition of temperature
          //
          parameter Modelica.SIunits.Pressure M = 0.018015
            "Molar mass of sorptive";

          parameter Modelica.SIunits.Pressure p = 250
            "Adsorption pressure";
          parameter  Modelica.SIunits.Temperature T = 303.15
            "Adsorption temperature";

          //
          // Definition of variables
          //
          Modelica.SIunits.SpecificEnthalpy dhAds
            "Specific enthalpy of adsorption";

        equation
          //
          // Calculation of specific enthalpy of adsorption
          //
          dhAds =dhAds_ClausiusClapeyron_num(
                Modelica.Constants.R/M,
                0.99*p,
                1.01*p,
                0.99*T,
                1.01*T)
            "Calculating adsorption enthalpy";

        end test_dhAds_ClausiusClapeyron_num;

        model test_dhAds_ClausiusClapeyron_ddhadsdT_num
          "Model to test Clausius-Clapeyron approach for calculating derivative of 
   adsorption enthalpy with respect to temperature"
          extends Modelica.Icons.Example;

          //
          // Definition of temperature
          //
          final parameter Real[5] c={1.106e-11*0.01802,4.714e-13,9.955e3,
            3.548e-1,-5.114e1}
            "Coefficients for Toth isotherm (a0, b0, E, t0, c)";
          final parameter Modelica.SIunits.Pressure M = 0.01802
            "Molar mass of sorptive";

          //
          // Definition of variables
          //
          Modelica.SIunits.Pressure p_adsorpt
            "Equilibrium pressure";

          Modelica.SIunits.Temperature T_adsorpt = if noEvent((time<=50)) then
            273.15 + 1*time else 273.15+100 - 1*time
            "Equilibrium temperature";
        protected
          Modelica.SIunits.Temperature T_adsorpt_pdT = T_adsorpt + 1e-3
            "Equilibrium temperature + dT";
          Modelica.SIunits.Temperature T_adsorpt_mdT = T_adsorpt - 1e-3
            "Equilibrium temperature - dT";

          Modelica.SIunits.Temperature T_adsorpt_pdT_pdT = T_adsorpt + 2e-3
            "Equilibrium temperature + dT + dT";
          Modelica.SIunits.Temperature T_adsorpt_mdT_mdT = T_adsorpt - 2e-3
            "Equilibrium temperature - dT";

        public
          Real x_adsorpt(unit="1")
            "Equilibrium loading";

        protected
          Real a(unit="kg/(kg.Pa)")
            "Coefficient a of Toth isotherm";
          Real b(unit="1/Pa")
            "Coefficient b of Toth isotherm";
          Real t(unit="1")
            "Coefficient t of Toth isotherm";

        public
          Modelica.SIunits.SpecificEnthalpy dhAds
            "Specific enthalpy of adsorption";
        protected
          Modelica.SIunits.SpecificEnthalpy dhAds_pdT
            "Specific enthalpy of adsorption at T+dT";
          Modelica.SIunits.SpecificEnthalpy dhAds_mdT
            "Specific enthalpy of adsorption at T-dT";

        public
          Real ddh_ads_dT(unit="J/(kg.K)")
            "Derivative of adsorption enthalpy wrt temperature";
          Real ddh_ads_dT_num(unit="J/(kg.K)")
            "Numerical derivative of adsorption enthalpy wrt temperature";

        protected
          Modelica.SIunits.Pressure p_adsorpt_mdT
            "Equilibrium pressure at T-dT";
          Modelica.SIunits.Pressure p_adsorpt_mdT_mdT
            "Equilibrium pressure at T-dT-dT";

          Modelica.SIunits.Pressure p_adsorpt_pdT
            "Equilibrium pressure at T+dT";
          Modelica.SIunits.Pressure p_adsorpt_pdT_pdT
            "Equilibrium pressure at T+dT+dT";

          Real a_pdT(unit="kg/(kg.Pa)")
            "Coefficient a of Toth isotherm at T+dT";
          Real b_pdT(unit="1/Pa")
            "Coefficient b of Toth isotherm at T+dT";
          Real t_pdT(unit="1")
            "Coefficient t of Toth isotherm at T+dT";

          Real a_pdT_pdT(unit="kg/(kg.Pa)")
            "Coefficient a of Toth isotherm at T+dT+dT";
          Real b_pdT_pdT(unit="1/Pa")
            "Coefficient b of Toth isotherm at T+dT+dT";
          Real t_pdT_pdT(unit="1")
            "Coefficient t of Toth isotherm at T+dT+dT";

          Real a_mdT(unit="kg/(kg.Pa)")
            "Coefficient a of Toth isotherm at T-dT";
          Real b_mdT(unit="1/Pa")
            "Coefficient b of Toth isotherm at T-dT";
          Real t_mdT(unit="1")
            "Coefficient t of Toth isotherm at T-dT";

          Real a_mdT_mdT(unit="kg/(kg.Pa)")
            "Coefficient a of Toth isotherm at T-dT-dT";
          Real b_mdT_mdT(unit="1/Pa")
            "Coefficient b of Toth isotherm at T-dT-dT";
          Real t_mdT_mdT(unit="1")
            "Coefficient t of Toth isotherm at T-dT-dT";

          Real dadT_mdT(unit="kg/(kg.Pa.K)")
            "Derivative of coefficient a of Toth isotherm wrt temperature_mdT";
          Real dbdT_mdT(unit="1/(Pa.K)")
            "Derivative of coefficient b of Toth isotherm wrt temperature_mdT";
          Real dtdT_mdT(unit="1/K")
            "Derivative of coefficient t of Toth isotherm wrt temperature_mdT";

          Real dadT_pdT(unit="kg/(kg.Pa.K)")
            "Derivative of coefficient a of Toth isotherm wrt temperature_pdT";
          Real dbdT_pdT(unit="1/(Pa.K)")
            "Derivative of coefficient b of Toth isotherm wrt temperature_pdT";
          Real dtdT_pdT(unit="1/K")
            "Derivative of coefficient t of Toth isotherm wrt temperature_pdT";

        equation
          //
          // Calculate equilibrium properties
          //
          p_adsorpt = 1e-12 + time*2930
            "Define equilibrium pressure";

          a = c[1] * Modelica.Math.exp(c[3]/T_adsorpt)
            "Calculate first coefficient of Toth isotherm";
          b = c[2] * Modelica.Math.exp(c[3]/T_adsorpt)
            "Calculate second coefficient of Toth isotherm";
          t = c[4] + c[5]/T_adsorpt
            "Calculate third coefficient of Toth isotherm";

          a_pdT = c[1] * Modelica.Math.exp(c[3]/T_adsorpt_pdT)
            "Calculate first coefficient of Toth isotherm at T+dT";
          b_pdT = c[2] * Modelica.Math.exp(c[3]/T_adsorpt_pdT)
            "Calculate second coefficient of Toth isotherm at T+dT";
          t_pdT = c[4] + c[5]/T_adsorpt_pdT
            "Calculate third coefficient of Toth isotherm at T+dT";

          a_pdT_pdT = c[1] * Modelica.Math.exp(c[3]/T_adsorpt_pdT_pdT)
            "Calculate first coefficient of Toth isotherm at T+dT+dT";
          b_pdT_pdT = c[2] * Modelica.Math.exp(c[3]/T_adsorpt_pdT_pdT)
            "Calculate second coefficient of Toth isotherm at T+dT+dT";
          t_pdT_pdT = c[4] + c[5]/T_adsorpt_pdT_pdT
            "Calculate third coefficient of Toth isotherm at T+dT+dT";

          a_mdT = c[1] * Modelica.Math.exp(c[3]/T_adsorpt_mdT)
            "Calculate first coefficient of Toth isotherm at T-dT";
          b_mdT = c[2] * Modelica.Math.exp(c[3]/T_adsorpt_mdT)
            "Calculate second coefficient of Toth isotherm at T-dT";
          t_mdT = c[4] + c[5]/T_adsorpt_mdT
            "Calculate third coefficient of Toth isotherm at T-dT";

          a_mdT_mdT = c[1] * Modelica.Math.exp(c[3]/T_adsorpt_mdT_mdT)
            "Calculate first coefficient of Toth isotherm at T-dT-dT";
          b_mdT_mdT = c[2] * Modelica.Math.exp(c[3]/T_adsorpt_mdT_mdT)
            "Calculate second coefficient of Toth isotherm at T-dT-dT";
          t_mdT_mdT = c[4] + c[5]/T_adsorpt_mdT_mdT
            "Calculate third coefficient of Toth isotherm at T-dT-dT";

          x_adsorpt =SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm(
            p_adsorpt, {a,b,t})
            "Calculate equilibrium loading";

          p_adsorpt_mdT =
            SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm_inverse(
            x_adsorpt, {a_mdT,b_mdT,t_mdT})
            "Calculate equilibrium pressure with inverse of Toth isotherm at T-dT";
          p_adsorpt_mdT_mdT =
            SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm_inverse(
            x_adsorpt, {a_mdT_mdT,b_mdT_mdT,t_mdT_mdT})
            "Calculate equilibrium pressure with inverse of Toth isotherm at T-dT";

          p_adsorpt_pdT =
            SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm_inverse(
            x_adsorpt, {a_pdT,b_pdT,t_pdT})
            "Calculate equilibrium pressure with inverse of Toth isotherm at T+dT";
          p_adsorpt_pdT_pdT =
            SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm_inverse(
            x_adsorpt, {a_pdT_pdT,b_pdT_pdT,t_pdT_pdT})
            "Calculate equilibrium pressure with inverse of Toth isotherm at T+dT";

          dhAds =dhAds_ClausiusClapeyron_num(
            Modelica.Constants.R/M,
            p_adsorpt_mdT,
            p_adsorpt_pdT,
            T_adsorpt_mdT,
            T_adsorpt_pdT)
            "Calculating adsorption enthalpy";

          dhAds_mdT =dhAds_ClausiusClapeyron_num(
            Modelica.Constants.R/M,
            p_adsorpt_mdT_mdT,
            p_adsorpt,
            T_adsorpt_mdT_mdT,
            T_adsorpt)
            "Calculating adsorption enthalpy at T-dT";

          dhAds_pdT =dhAds_ClausiusClapeyron_num(
            Modelica.Constants.R/M,
            p_adsorpt,
            p_adsorpt_pdT_pdT,
            T_adsorpt,
            T_adsorpt_pdT_pdT)
            "Calculating adsorption enthalpy at T+dT";

          //
          // Calculation derivative of specific enthalpy of adsorption wrt temperature
          //
          dadT_mdT = -a_mdT * c[3]/T_adsorpt_mdT^2
            "Calculate derivative of coefficient a of Toth isotherm wrt temperature_mdT";
          dbdT_mdT =  -b_mdT * c[3]/T_adsorpt_mdT^2
            "Calculate derivative of coefficient b of Toth isotherm wrt temperature_mdT";
          dtdT_mdT = -c[5]/T_adsorpt_mdT^2
            "Calculate derivative of coefficient t of Toth isotherm wrt temperature_mdT";

          dadT_pdT = -a_pdT * c[3]/T_adsorpt_pdT^2
            "Calculate derivative of coefficient a of Toth isotherm wrt temperature_pdT";
          dbdT_pdT = -b_pdT * c[3]/T_adsorpt_pdT^2
            "Calculate derivative of coefficient b of Toth isotherm wrt temperature_pdT";
          dtdT_pdT = -c[5]/T_adsorpt_pdT^2
            "Calculate derivative of coefficient t of Toth isotherm wrt temperature_pdT";

          ddh_ads_dT =dhAds_ClausiusClapeyron_ddhAdsdT_num(
                Modelica.Constants.R/M,
                p_adsorpt_mdT,
                p_adsorpt_pdT,
                T_adsorpt_mdT,
                T_adsorpt_pdT,
                Equilibrium.SurfaceApproach.TothIsotherm_inverse__dpdT(
                  x_adsorpt,
                  {a_mdT,b_mdT,t_mdT},
                  {dadT_mdT,dbdT_mdT,dtdT_mdT})*1,
                Equilibrium.SurfaceApproach.TothIsotherm_inverse__dpdT(
                  x_adsorpt,
                  {a_pdT,b_pdT,t_pdT},
                  {dadT_pdT,dbdT_pdT,dtdT_pdT})*1,
                1,
                1)
            "Calculate derivative of adsorption enthalpy wrt temperature";

          ddh_ads_dT_num = (dhAds_pdT-dhAds_mdT) / 2e-3
            "Calculate numerical derivative of adsorption enthalpy wrt temperature";

          annotation (experiment(StopTime=100));
        end test_dhAds_ClausiusClapeyron_ddhadsdT_num;

        model test_dhAds_Bonding
          "Model to test bonding enthalpy approach for calculating adsorption enthalpy"
          extends Modelica.Icons.Example;

          //
          // Definition of temperature
          //
          parameter Modelica.SIunits.SpecificEnthalpy h_sorptive = 2e6
            "Specific enthalpy of sorptive";
          parameter Modelica.SIunits.SpecificEnthalpy h_adsorpt = 1e6
            "Specific enthalpy of adsorpt";

          //
          // Definition of variables
          //
          Modelica.SIunits.SpecificEnthalpy dhAds
            "Specific enthalpy of adsorption";

        equation
          //
          // Calculation of specific enthalpy of adsorption
          //
          dhAds = AdsorptionEnthalpy.dhAds_Bonding(h_sorptive, h_adsorpt)
            "Calculating adsorption enthalpy";

        end test_dhAds_Bonding;
      end Tester;
    end AdsorptionEnthalpy;
  end SingleComponent;

  package MultiComponent "Package containing functions for multi-component isotherms"
    extends Internals.ClassTypes.InternalPackage;
    package BaseClasses "Package containing base models"
      extends Internals.ClassTypes.PartialPackage;
      partial function partial_dhAds_ClausiusClapeyron
        "Partial function to calculate adsorption enthalpy using Clausius-Clapeyron
   approach"
        extends Modelica.Icons.Function;

        //
        // Definition of inputs
        //
        input Integer no_components
          "Number of components"
          annotation (Dialog(tab="General", group="Inputs"));
        input Modelica.SIunits.SpecificHeatCapacity[no_components] R_adsorpt
          "Specific gas constants of all components"
          annotation (Dialog(tab="General", group="Inputs"));

        input Modelica.SIunits.Pressure p_total
          "Total equilibrium pressure"
          annotation (Dialog(tab="General", group="Inputs"));
        input Modelica.SIunits.MoleFraction[no_components-1] y_i
          "Mole fractions of independent components in vapor or gas phase"
          annotation (Dialog(tab="General", group="Inputs"));
        input Modelica.SIunits.Temperature T_adsorpt
          "Temperature of adsorpt"
          annotation (Dialog(tab="General", group="Inputs"));

        input Real[no_components] dx_adsorpt_dp_total(unit="kg/(kg.Pa)")
          "Derivatives of loadings wrt. total pressure in kg/kg/Pa"
          annotation (Dialog(tab="General", group="Inputs"));
        input Real[no_components,no_components-1] dx_adsorpt_dy_i(
          unit="kg.mol/(kg.mol)")
          "Derivatives of loadings wrt. independent molar fractions in kg.mol/kg/mol"
          annotation (Dialog(tab="General", group="Inputs"));
        input Real[no_components] dx_adsorpt_dT(unit="kg/(kg.K)")
          "Derivatives of loadings wrt. temperature in kg/kg/K"
          annotation (Dialog(tab="General", group="Inputs"));

        //
        // Definition of outputs
        //
        output Modelica.SIunits.SpecificEnthalpy[no_components] dh_ads
          "Adsorption enthalpies of all components"
          annotation (Dialog(tab="General", group="Outputs", enable=false));

      end partial_dhAds_ClausiusClapeyron;
    end BaseClasses;

    package Equilibrium "Package containing equilibrium models"
      extends Internals.ClassTypes.InternalPackage;
      package SurfaceApproach "Package containing functions using surface approach"
        extends Internals.ClassTypes.InternalPackage;

        function SipsIsotherm
          "Multi-Sips isotherm"
          extends Modelica.Icons.Function;

          //
          // Definition of inputs
          //
          input Integer no_components
            "Number of components"
            annotation (Dialog(tab="General", group="Inputs"));
          input Real[3,no_components] c
            "Coefficients of Multi-Sips isotherm"
            annotation (Dialog(tab="General", group="Inputs"));

          input Modelica.SIunits.Pressure p_total
            "Total equilibrium pressure"
            annotation (Dialog(tab="General", group="Inputs"));
          input Modelica.SIunits.MoleFraction[no_components-1] y_i
            "Mole fractions of independent components in vapor or gas phase"
            annotation (Dialog(tab="General", group="Inputs"));

          //
          // Definition of outputs
          //
          output Real[no_components] x_adsorpt(min=0, unit="1")
            "Loadings in kg_i/kg_sor"
            annotation (Dialog(tab="General", group="Outputs", enable=false));

          //
          // Definition of variables
          //
        protected
          Modelica.SIunits.MoleFraction[no_components] y_i_=
            cat(1, y_i, {1-sum(y_i)})
            "Mole fractions of all components in vapor or gas phase";
          Modelica.SIunits.Pressure[no_components] p_i=
            p_total .* y_i_
            "Partial pressures of all components";

          Real[no_components] numerator_i
            "Numerators";
          Real denominator
            "Denominator required to calculate equilibrium loadings of all components";

        algorithm
          //
          // Calculate denominator
          //
          denominator := 1
            "Start value of denominator";

          for ind_comp in 1:no_components loop
             p_i[ind_comp] := max(p_i[ind_comp], 1e-4)
               "Limiter to avoid division by zero";

            numerator_i[ind_comp] := c[1,ind_comp] * c[2,ind_comp] *
              p_i[ind_comp] ^(1/c[3,ind_comp])
              "Numerators";

            denominator := denominator +
              c[2,ind_comp] * p_i[ind_comp] ^(1/c[3,ind_comp])
              "Denominator depends on all components";
          end for;

          //
          // Calculate equilibrium loadings
          //
          x_adsorpt := numerator_i  ./ denominator
            "Calculate equilibrium loadings of all components";

          //
          // Annotations
          //
          annotation(smoothOrder=2,
                     Inline=false, LateInline=true);
        end SipsIsotherm;

        function SipsIsotherm__dxdp
          "Derivative of Multi-Sips isotherm with respect to total pressure at constant
   vapor molar fractions and temperature"
          extends Modelica.Icons.Function;

          //
          // Definition of inputs
          //
          input Integer no_components
            "Number of components"
            annotation (Dialog(tab="General", group="Inputs"));
          input Real[3,no_components] c
            "Coefficients of Multi-Sips isotherm"
            annotation (Dialog(tab="General", group="Inputs"));

          input Modelica.SIunits.Pressure p_total
            "Total equilibrium pressure"
            annotation (Dialog(tab="General", group="Inputs"));
          input Modelica.SIunits.MoleFraction[no_components-1] y_i
            "Mole fractions of independent components in vapor or gas phase"
            annotation (Dialog(tab="General", group="Inputs"));

          //
          // Definition of outputs
          //
          output Real[no_components] dx_adsorpt_dp_total(unit="kg/(kg.Pa)")
            "Derivatives of loadings wrt. total pressure in kg/kg/Pa"
            annotation (Dialog(tab="General", group="Outputs", enable=false));

          //
          // Definition of variables
          //
        protected
          Modelica.SIunits.MoleFraction[no_components] y_i_=
            cat(1, y_i, {1-sum(y_i)})
            "Mole fractions of all components in vapor or gas phase";
          Modelica.SIunits.Pressure[no_components] p_i=
            p_total .* y_i_
            "Partial pressures of all components";

          Real[no_components] numerator_i
            "Numerators";
          Real denominator
            "Denominator required to calculate equilibrium loadings of all components";

          Real[no_components] dnumerator_i_dp_total
            "Derivatives of numerators wrt. total pressure";
          Real ddenominator_dp_total
            "Derivative of denominator wrt. total pressure";

        algorithm
          //
          // Calculate numerators and denominator
          //
          denominator := 1
            "Start value of denominator";

          for ind_comp in 1:no_components loop
             p_i[ind_comp] := max(p_i[ind_comp], 1e-4)
               "Limiter to avoid division by zero";

            numerator_i[ind_comp] := c[1,ind_comp] * c[2,ind_comp] *
              p_i[ind_comp] ^(1/c[3,ind_comp])
              "Numerators";

            denominator := denominator +
              c[2,ind_comp] * p_i[ind_comp] ^(1/c[3,ind_comp])
              "Denominator depends on all components";
          end for;

          //
          // Calculate partial derivatives
          //
          ddenominator_dp_total := 0
            "Start value if derivative of denominator wrt. total pressure";

          for ind_comp in 1:no_components loop
            dnumerator_i_dp_total[ind_comp] := c[1,ind_comp] * c[2,ind_comp] *
              p_i[ind_comp] ^(1/c[3,ind_comp] - 1) * y_i_[ind_comp] / c[3,ind_comp]
              "Derivatives of numerators wrt. total pressure";

            ddenominator_dp_total := ddenominator_dp_total + c[2,ind_comp] *
              p_i[ind_comp] ^(1/c[3,ind_comp] - 1) * y_i_[ind_comp] / c[3,ind_comp]
              "Derivative of denominator wrt. total pressure";
          end for;

          //
          // Calculate derivatives of loadings wrt. total pressure
          //
          dx_adsorpt_dp_total := (dnumerator_i_dp_total.* denominator .-
            numerator_i.* ddenominator_dp_total) ./ denominator^2
            "Calculate derivatives of loadings wrt. total pressure";

          //
          // Annotations
          //
          annotation(smoothOrder=2,
                     Inline=false, LateInline=true);
        end SipsIsotherm__dxdp;

        function SipsIsotherm__dxdy_i
          "Derivative of Multi-Sips isotherm with respect to independent vapor mole
   fractions at constant total pressure and temperature"
          extends Modelica.Icons.Function;

          //
          // Definition of inputs
          //
          input Integer no_components
            "Number of components"
            annotation (Dialog(tab="General", group="Inputs"));
          input Real[3,no_components] c
            "Coefficients of Multi-Sips isotherm"
            annotation (Dialog(tab="General", group="Inputs"));

          input Modelica.SIunits.Pressure p_total
            "Total equilibrium pressure"
            annotation (Dialog(tab="General", group="Inputs"));
          input Modelica.SIunits.MoleFraction[no_components-1] y_i
            "Mole fractions of independent components in vapor or gas phase"
            annotation (Dialog(tab="General", group="Inputs"));

          //
          // Definition of outputs
          //
          output Real[no_components,no_components-1] dx_adsorpt_dy_i(
            unit="kg.mol/(kg.mol)")
            "Derivatives of loadings wrt. independent molar fractions in kg.mol/kg/mol"
            annotation (Dialog(tab="General", group="Outputs", enable=false));

          //
          // Definition of variables
          //
        protected
          Modelica.SIunits.MoleFraction[no_components] y_i_=
            cat(1, y_i, {1-sum(y_i)})
            "Mole fractions of all components in vapor or gas phase";
          Modelica.SIunits.Pressure[no_components] p_i=
            p_total .* y_i_
            "Partial pressures of all components";

          Real[no_components] numerator_i
            "Numerators";
          Real denominator
            "Denominator required to calculate equilibrium loadings of all components";

          Real[no_components,no_components-1] dnumerator_i_dy_i
            "Derivatives of numerators wrt. independent molar fractions";
          Real ddenominator_dy_i[no_components-1]
            "Derivative of denominator wrt. independent molar fractions";

        algorithm
          //
          // Calculate numerators and denominator
          //
          denominator := 1
            "Start value of denominator";

          for ind_comp in 1:no_components loop
             p_i[ind_comp] := max(p_i[ind_comp], 1e-4)
               "Limiter to avoid division by zero";

            numerator_i[ind_comp] := c[1,ind_comp] * c[2,ind_comp] *
              p_i[ind_comp] ^(1/c[3,ind_comp])
              "Numerators";

            denominator := denominator +
              c[2,ind_comp] * p_i[ind_comp] ^(1/c[3,ind_comp])
              "Denominator depends on all components";
          end for;

          //
          // Calculate partial derivatives of numerators:
          // Varies for both components and independent mole fractions
          //
          dnumerator_i_dy_i := zeros(no_components,no_components-1)
            "Most derivatives are zero";

          for ind_comp in 1:no_components loop
            if ind_comp < no_components then
              // Derivatives for independent components
              //
              dnumerator_i_dy_i[ind_comp,ind_comp] := c[1,ind_comp] * c[2,ind_comp] *
                p_i[ind_comp] ^(1/c[3,ind_comp] - 1) * p_total / c[3,ind_comp]
                "Derivatives of numerators wrt. independent molar fractions";

            else
              // Derivatives for dependent component
              //
              for ind_y_i in 1:no_components-1 loop
                dnumerator_i_dy_i[ind_comp,ind_y_i] := -c[1,ind_comp] * c[2,ind_comp] *
                  p_i[ind_comp] ^(1/c[3,ind_comp] - 1) * p_total / c[3,ind_comp]
                  "Derivatives of numerators wrt. independent molar fractions";

              end for;
            end if;
          end for;

          //
          // Calculate partial derivatives of denominator:
          // Identical for all components but varies with independent mole fractions
          //
          ddenominator_dy_i := zeros(no_components-1)
            "Start value if derivatives of denominator wrt. independent mole fractions";

          for ind_y_i in 1:no_components-1 loop
            ddenominator_dy_i[ind_y_i] := ddenominator_dy_i[ind_y_i] +
              c[2,ind_y_i] * p_i[ind_y_i] ^(1/c[3,ind_y_i] - 1) *
              p_total / c[3,ind_y_i] -
              c[2,no_components] * p_i[no_components] ^(1/c[3,no_components] - 1) *
              p_total / c[3,no_components]
              "Derivative of denominator wrt. independent molar fractions";
          end for;

          //
          // Calculate derivatives of loadings wrt. independent mole fractions
          //
          for ind_comp in 1:no_components loop
            for ind_y_i in 1:no_components-1 loop
              dx_adsorpt_dy_i[ind_comp,ind_y_i] :=
                (dnumerator_i_dy_i[ind_comp,ind_y_i] * denominator -
                 numerator_i[ind_comp] * ddenominator_dy_i[ind_y_i]) ./ denominator^2
                "Derivatives of loadings wrt. independent molar fractions";
            end for;
          end for;

          //
          // Annotations
          //
          annotation(smoothOrder=2,
                     Inline=false, LateInline=true);
        end SipsIsotherm__dxdy_i;

        function SipsIsotherm__dxdT
          "Derivative of Multi-Sips isotherm with respect to temperature at constant
   total pressure and vapor mole fractions"
          extends Modelica.Icons.Function;

          //
          // Definition of inputs
          //
          input Integer no_components
            "Number of components"
            annotation (Dialog(tab="General", group="Inputs"));
          input Real[3,no_components] c
            "Coefficients of Multi-Sips isotherm"
            annotation (Dialog(tab="General", group="Inputs"));
          input Real[3,no_components] dc_dT
            "Derivatives of coefficients of Multi-Sips isotherm wrt. temperature"
            annotation (Dialog(tab="General", group="Inputs"));

          input Modelica.SIunits.Pressure p_total
            "Total equilibrium pressure"
            annotation (Dialog(tab="General", group="Inputs"));
          input Modelica.SIunits.MoleFraction[no_components-1] y_i
            "Mole fractions of independent components in vapor or gas phase"
            annotation (Dialog(tab="General", group="Inputs"));

          //
          // Definition of outputs
          //
          output Real[no_components] dx_adsorpt_dT(unit="kg/(kg.K)")
            "Derivatives of loadings wrt. temperature in kg/kg/K"
            annotation (Dialog(tab="General", group="Outputs", enable=false));

          //
          // Definition of variables
          //
        protected
          Modelica.SIunits.MoleFraction[no_components] y_i_=
            cat(1, y_i, {1-sum(y_i)})
            "Mole fractions of all components in vapor or gas phase";
          Modelica.SIunits.Pressure[no_components] p_i=
            p_total .* y_i_
            "Partial pressures of all components";

          Real[no_components] numerator_i
            "Numerators";
          Real denominator
            "Denominator required to calculate equilibrium loadings of all components";

          Real[no_components] dnumerator_i_dT
            "Derivatives of numerators wrt. temperature";
          Real ddenominator_dT
            "Derivative of denominator wrt. temperature";

        algorithm
          //
          // Calculate numerators and denominator
          //
          denominator := 1
            "Start value of denominator";

          for ind_comp in 1:no_components loop
             p_i[ind_comp] := max(p_i[ind_comp], 1e-4)
               "Limiter to avoid division by zero";

            numerator_i[ind_comp] := c[1,ind_comp] * c[2,ind_comp] *
              p_i[ind_comp] ^(1/c[3,ind_comp])
              "Numerators";

            denominator := denominator +
              c[2,ind_comp] * p_i[ind_comp] ^(1/c[3,ind_comp])
              "Denominator depends on all components";
          end for;

          //
          // Calculate partial derivatives
          //
          ddenominator_dT := 0
            "Start value if derivative of denominator wrt. total pressure";

          for ind_comp in 1:no_components loop
            dnumerator_i_dT[ind_comp] :=
              (numerator_i[ind_comp] / c[1,ind_comp]) * dc_dT[1,ind_comp] +
              (numerator_i[ind_comp] / c[2,ind_comp]) * dc_dT[2,ind_comp] +
              (-numerator_i[ind_comp] * log(p_i[ind_comp]) / c[3,ind_comp]^2) *
               dc_dT[3,ind_comp]
              "Derivatives of numerators wrt. temperature";

            ddenominator_dT := ddenominator_dT +
              (p_i[ind_comp] ^(1/c[3,ind_comp])) * dc_dT[2,ind_comp] +
              (-c[2,ind_comp] * p_i[ind_comp] ^(1/c[3,ind_comp]) * log(p_i[ind_comp]) /
               c[3,ind_comp]^2) * dc_dT[3,ind_comp]
              "Derivative of denominator wrt. total pressure";
          end for;

          //
          // Calculate derivatives of loadings wrt. total pressure
          //
          dx_adsorpt_dT := (dnumerator_i_dT.* denominator .-
            numerator_i.* ddenominator_dT) ./ denominator^2
            "Calculate derivatives of loadings wrt. total pressure";

          //
          // Annotations
          //
          annotation(smoothOrder=2,
                     Inline=false, LateInline=true);
        end SipsIsotherm__dxdT;
      end SurfaceApproach;

      package Tester "Package containing test models"
        extends Internals.ClassTypes.ApplicationPackage;
        model Test_Sips
          "Tester for Multi-Sips isotherm"
          extends Modelica.Icons.Example;

          //
          // Definition of parameters
          //
          final parameter Integer no_components = 2
            "Number of components";
          final parameter Real[14] c={0.30620863359646*0.01801528, 1.3209805655838,
            -613.01592541995, 3.8916073213789e-15, 44595.074352637, 0.99571012086038,
            -0.17700763275615,
            0.02564329029352*0.04607, 2.8514085417568, -246.60639301369,
            0.014369921390881, 1272.3649815857, 3.5908436839053, -1.090719057443}
            "Coefficients of Multi-Sips isotherm";

          //
          // Definition of variables
          //
        protected
          Real[3,no_components] c_MultiSips
            "Temperature-dependent coefficients of Multi-Sips isotherm";
          Real[3,no_components] c_MultiSips_pdT
            "Temperature-dependent coefficients of Multi-Sips isotherm: T + 1e-4K";
          Real[3,no_components] c_MultiSips_mdT
            "Temperature-dependent coefficients of Multi-Sips isotherm: T - 1e-4K";

          Real[3,no_components] dc_MultiSips_dT
            "Derivative of temperature-dependent coefficients of Multi-Sips isotherm
     wrt. temperature";

        public
          Modelica.SIunits.Pressure p_total
            "Total equilibrium pressure";
          Modelica.SIunits.MoleFraction[no_components-1] y_i
            "Mole fractions of independent components in vapor or gas phase";
          Modelica.SIunits.Temperature T_adsorpt
            "Equilibrium temperature";

          Real[no_components] x_adsorpt(unit="1")
            "Equilibrium loadings of all components";

          Real[no_components] dx_adsorpt_dp_total(unit="kg/(kg.Pa)")
            "Derivatives of loadings wrt. total pressure";
          Real[no_components] dx_adsorpt_dp_total_num(unit="kg/(kg.Pa)")
            "Derivatives of loadings wrt. total pressure";

          Real[no_components,no_components-1] dx_adsorpt_dy_i(unit="kg.mol/(kg.mol)")
            "Derivatives of loadings wrt. independent molar fractions";
          Real[no_components,no_components-1] dx_adsorpt_dy_i_num(unit="kg.mol/(kg.mol)")
            "Derivatives of loadings wrt. independent molar fractions";

          Real[no_components] dx_adsorpt_dT(unit="kg/(kg.K)")
            "Derivatives of loadings wrt. temperature";
          Real[no_components] dx_adsorpt_dT_num(unit="kg/(kg.K)")
            "Derivatives of loadings wrt. temperature";

        equation
          //
          // Calculate temperature-dependent coefficients
          //
          c_MultiSips = [c[1] * exp(c[2] * (1 - c[3]/T_adsorpt)),
                         c[8] * exp(c[9] * (1 - c[10]/T_adsorpt));
                         c[4] * exp(c[5] / (Modelica.Constants.R * T_adsorpt)),
                         c[11] * exp(c[12] / (Modelica.Constants.R * T_adsorpt));
                         c[6] + c[7] * (1 - c[3]/T_adsorpt),
                         c[13] + c[14] * (1 - c[10]/T_adsorpt)]
            "Temperature-dependent coefficients of Multi-Sips isotherm";
          c_MultiSips_pdT = [c[1] * exp(c[2] * (1 - c[3]/(T_adsorpt+1e-4))),
                             c[8] * exp(c[9] * (1 - c[10]/(T_adsorpt+1e-4)));
                             c[4] * exp(c[5] / (Modelica.Constants.R * (T_adsorpt+1e-4))),
                             c[11] * exp(c[12] / (Modelica.Constants.R * (T_adsorpt+1e-4)));
                             c[6] + c[7] * (1 - c[3]/(T_adsorpt+1e-4)),
                             c[13] + c[14] * (1 - c[10]/(T_adsorpt+1e-4))]
            "Temperature-dependent coefficients of Multi-Sips isotherm: T + 1e-4K";
          c_MultiSips_mdT = [c[1] * exp(c[2] * (1 - c[3]/(T_adsorpt-1e-4))),
                             c[8] * exp(c[9] * (1 - c[10]/(T_adsorpt-1e-4)));
                             c[4] * exp(c[5] / (Modelica.Constants.R * (T_adsorpt-1e-4))),
                             c[11] * exp(c[12] / (Modelica.Constants.R * (T_adsorpt-1e-4)));
                             c[6] + c[7] * (1 - c[3]/(T_adsorpt-1e-4)),
                             c[13] + c[14] * (1 - c[10]/(T_adsorpt-1e-4))]
            "Temperature-dependent coefficients of Multi-Sips isotherm: T - 1e-4K";

          dc_MultiSips_dT = [c[2]*c[3] / (T_adsorpt^2) * c_MultiSips[1,1],
                             c[9]*c[10] / (T_adsorpt^2) * c_MultiSips[1,2];
                             -c[5] / (Modelica.Constants.R * T_adsorpt^2) * c_MultiSips[2,1],
                             -c[12] / (Modelica.Constants.R * T_adsorpt^2) * c_MultiSips[2,2];
                             c[7] *c[3]/(T_adsorpt^2),
                             c[14] *c[10]/(T_adsorpt^2)]
            "Derivative of temperature-dependent coefficients of Multi-Sips isotherm
     wrt. temperature";

          //
          // Calculate equilibrium properties
          //
          p_total = 10 + time*0.85e4
            "Define equilibrium pressure";
          y_i[1] = 0.01 + 0.98 / 100 * time
            "Vapor mole fraction of first component";
          T_adsorpt = 293.15 + 0.5 * time
            "Equilibrium temperature";

          x_adsorpt =
            SurfaceApproach.SipsIsotherm(no_components, c_MultiSips, p_total, y_i)
            "Equilibrium loadings of all components";

          dx_adsorpt_dp_total =
            SurfaceApproach.SipsIsotherm__dxdp(no_components, c_MultiSips, p_total, y_i)
            "Derivatives of loadings wrt. total pressure";
          dx_adsorpt_dp_total_num =
            (SurfaceApproach.SipsIsotherm(no_components, c_MultiSips, p_total+1, y_i).-
             SurfaceApproach.SipsIsotherm(no_components, c_MultiSips, p_total-1, y_i))./
             2 "Derivatives of loadings wrt. total pressure";

          dx_adsorpt_dy_i =
            SurfaceApproach.SipsIsotherm__dxdy_i(no_components, c_MultiSips, p_total, y_i)
            "Derivatives of loadings wrt. independent molar fractions";
          for ind_y_i in 1:no_components-1 loop
            dx_adsorpt_dy_i_num[:,ind_y_i] =
              (SurfaceApproach.SipsIsotherm(no_components, c_MultiSips, p_total,
               cat(1, y_i[1:ind_y_i-1], {y_i[ind_y_i]+1e-6}, y_i[ind_y_i+1:no_components-1])).-
               SurfaceApproach.SipsIsotherm(no_components, c_MultiSips, p_total,
               cat(1, y_i[1:ind_y_i-1], {y_i[ind_y_i]-1e-6}, y_i[ind_y_i+1:no_components-1])))./
               (2e-6)
              "Derivatives of loadings wrt. independent molar fractions";
          end for;

          dx_adsorpt_dT =
            SurfaceApproach.SipsIsotherm__dxdT(
            no_components, c_MultiSips, dc_MultiSips_dT, p_total, y_i)
            "Derivatives of loadings wrt. temperature";
          dx_adsorpt_dT_num =
            (SurfaceApproach.SipsIsotherm(no_components, c_MultiSips_pdT, p_total, y_i).-
             SurfaceApproach.SipsIsotherm(no_components, c_MultiSips_mdT, p_total, y_i))./
             (2e-4) "Derivatives of loadings wrt. temperature";

          //
          // Annotations
          //
          annotation (experiment(StopTime=100));
        end Test_Sips;
      end Tester;
    end Equilibrium;

    package AdsorptionEnthalpy
      "Package containing models for calculating adsorption enthalpy"
      extends Internals.ClassTypes.InternalPackage;

      function dhAds_ClausiusClapeyron
        "Function that calculates adsorption enthalpy using Clausius-Clapeyron
  approach for an abitrary  mixture"
        extends BaseClasses.partial_dhAds_ClausiusClapeyron;

        //
        // Definition of variables
        //
      protected
        Modelica.SIunits.Pressure p_total_
          "Total equilibrium pressure";
        Modelica.SIunits.MoleFraction[no_components-1] y_i_
          "Mole fractions of independent components in vapor or gas phase";

        Real[no_components,no_components+1,no_components+1] numerator_i
          "Numerators";
        Real[no_components,no_components+1,no_components+1] denominator_i
          "Denominators of all components";

      algorithm
        //
        // Limiters to avoid numerical errors
        //
        p_total_ := max(p_total, 1e-6)
          "Avoid division by zero";

        for ind in 1:no_components-1 loop
          y_i_[ind] := min(max(y_i[ind], 1e-6), 1-1e-6)
            "Avoid division by zero";
        end for;

        //
        // Set up numerators and denominators
        //
        for ind_comp in 1:no_components loop
          // Derivatives of partial pressures wrt. total pressure, temperature, and
          // independent molar fractions
          //
          if ind_comp < no_components then
            numerator_i[ind_comp,1,1:no_components+1] :=cat(
              1,
              {1/p_total_},
              {0},
              fill(1, no_components - 1) ./ y_i_)
              "First row of numerator: All components except last component";
          else
            numerator_i[ind_comp,1,1:no_components+1] :=cat(
              1,
              {1/p_total_},
              {0},
              fill(-1, no_components - 1) ./ fill(1-sum(y_i_), no_components - 1))
              "First row of numerator: Last component";
          end if;

          // Derivatives of temperature wrt. total pressure, temperature, and
          // independent molar fractions
          //
          denominator_i[ind_comp,1,1:no_components+1] :=cat(
            1,
            {0},
            {1},
            fill(0,no_components-1))
            "First row of denominator";

          // Derivatives of loadings wrt. total pressure
          //
          numerator_i[ind_comp,2:no_components+1,1] :=
            dx_adsorpt_dp_total;
          denominator_i[ind_comp,2:no_components+1,1] :=
            dx_adsorpt_dp_total;

          // Derivatives of loadings wrt. temperature
          //
          numerator_i[ind_comp,2:no_components+1,2] :=
            dx_adsorpt_dT;
          denominator_i[ind_comp,2:no_components+1,2] :=
            dx_adsorpt_dT;

          // Derivatives of loadings wrt. independent molar fractios
          //
          numerator_i[ind_comp,2:no_components+1,3:no_components+1] :=
            dx_adsorpt_dy_i;
          denominator_i[ind_comp,2:no_components+1,3:no_components+1] :=
            dx_adsorpt_dy_i;
        end for;

        //
        // Calculate adsorption enthalpies
        //
        if p_total < 1e-6 then
          // Nearly vacuum
          //
          dh_ads := fill(Modelica.Constants.small, no_components)
            "Adsorption enthalpies of both components";
        else
          // No vacuum
          //
          for ind_comp in 1:no_components-1 loop
            dh_ads[ind_comp] := if y_i[ind_comp] >= 1e-6 then
              (R_adsorpt[ind_comp] * T_adsorpt^2) *
              Modelica.Math.Matrices.det(numerator_i[ind_comp,:,:]) /
             Modelica.Math.Matrices.det(denominator_i[ind_comp,:,:]) else
              Modelica.Constants.small;
          end for;

          dh_ads[no_components] := if 1-sum(y_i) >= 1e-6 then
            (R_adsorpt[no_components] * T_adsorpt^2) *
            Modelica.Math.Matrices.det(numerator_i[no_components,:,:]) /
            Modelica.Math.Matrices.det(denominator_i[no_components,:,:]) else
            Modelica.Constants.small;

        end if;

        //
        // Annotations
        //
        annotation(smoothOrder=2,
                   Inline=false, LateInline=true);
      end dhAds_ClausiusClapeyron;

      function dhAds_ClausiusClapeyron_binaryMixture
        "Function that calculates adsorption enthalpy using Clausius-Clapeyron
  approach for a binary mixture"
        extends BaseClasses.partial_dhAds_ClausiusClapeyron(
          final no_components=2);

        //
        // Definition of variables
        //
      protected
        Modelica.SIunits.Pressure p_total_
          "Total equilibrium pressure";
        Modelica.SIunits.MoleFraction[no_components-1] y_i_
          "Mole fractions of independent components in vapor or gas phase";
        Real[no_components] flag_available
          "= 1, if component is available; otherwise, Modelica.Constants.small";

        Real numerator_summand1
          "First summand of numerator";
        Real numerator_summand2
          "Second summand of numerator";
        Real[no_components] numerator_i
          "Numerators";

        Real denominator
          "Denominator required to calculate adsorption enthalpies of both components";

      algorithm
        //
        // Limiters to avoid numerical errors
        //
        p_total_ := max(p_total, 1e-6)
          "Avoid division by zero";
        y_i_[1] := min(max(y_i[1], 1e-6), 1-1e-6)
          "Avoid division by zero";

        if y_i[1] < 1e-6 then
          // Only component 1 available
          //
          flag_available[1] :=Modelica.Constants.small;
          flag_available[2] :=1;
        elseif y_i[1] > 1-1e-6 then
          // Only component 2 available
          //
          flag_available[1] :=1;
          flag_available[2] :=Modelica.Constants.small;
        else
          // Both components available
          //
          flag_available[1] :=1;
          flag_available[2] :=1;
        end if;

        //
        // Calculate numerators
        //
        numerator_summand1 := dx_adsorpt_dT[1]*dx_adsorpt_dy_i[2,1] -
          dx_adsorpt_dy_i[1,1]*dx_adsorpt_dT[2]
          "First summand of numerator";
        numerator_summand2 := dx_adsorpt_dp_total[1]*dx_adsorpt_dT[2] -
          dx_adsorpt_dT[1]*dx_adsorpt_dp_total[2]
          "Second summand of numerator";

        numerator_i[1] := 1/p_total_ * numerator_summand1 +
          1/y_i_[1] * numerator_summand2
          "Numerators: Component 1";
        numerator_i[2] := 1/p_total_ * numerator_summand1 -
          1/(1-y_i_[1]) * numerator_summand2
          "Numerators: Component 2";

        //
        // Calculate denominator
        //
        denominator := dx_adsorpt_dy_i[1,1]*dx_adsorpt_dp_total[2] -
          dx_adsorpt_dp_total[1]*dx_adsorpt_dy_i[2,1]
          "Denominator required to calculate adsorption enthalpies of both components";

        //
        // Calculate adsorption enthalpies
        //
        if p_total < 1e-6 then
          // Nearly vacuum
          //
          dh_ads := fill(Modelica.Constants.small, no_components)
            "Adsorption enthalpies of both components";
        else
          // No vacuum
          //
          dh_ads := flag_available .* (R_adsorpt .* T_adsorpt^2) .* numerator_i ./
            denominator
            "Adsorption enthalpies of both components";
        end if;

        //
        // Annotations
        //
        annotation(smoothOrder=2,
                   Inline=false, LateInline=true);
      end dhAds_ClausiusClapeyron_binaryMixture;

      package Tester
        "Package containing test models"
        extends Internals.ClassTypes.ApplicationPackage;

        model Test_dhAds_ClausiusClapeyron "Tester for adsorption enthalpy"
          extends Modelica.Icons.Example;

          //
          // Definition of parameters
          //
          final parameter Integer no_components = 2
            "Number of components";
          final parameter Real[14] c={0.30620863359646*0.01801528, 1.3209805655838,
            -613.01592541995, 3.8916073213789e-15, 44595.074352637, 0.99571012086038,
            -0.17700763275615,
            0.02564329029352*0.04607, 2.8514085417568, -246.60639301369,
            0.014369921390881, 1272.3649815857, 3.5908436839053, -1.090719057443}
            "Coefficients of Multi-Sips isotherm";
          final parameter Modelica.SIunits.SpecificHeatCapacity[no_components] R_adsorpt=
            Modelica.Constants.R ./ {0.01801528, 0.04607}
            "Specific gas constants of all components";

          //
          // Definition of variables
          //
        protected
          Real[3,no_components] c_MultiSips
            "Temperature-dependent coefficients of Multi-Sips isotherm";
          Real[3,no_components] dc_MultiSips_dT
            "Derivative of temperature-dependent coefficients of Multi-Sips isotherm
     wrt. temperature";

        public
          Modelica.SIunits.Pressure p_total
            "Total equilibrium pressure";
          Modelica.SIunits.MoleFraction[no_components-1] y_i
            "Mole fractions of independent components in vapor or gas phase";
          Modelica.SIunits.Temperature T_adsorpt
            "Equilibrium temperature";

          Real[no_components] x_adsorpt(unit="1")
            "Equilibrium loadings of all components";

        protected
          Real[no_components] dx_adsorpt_dp_total(unit="kg/(kg.Pa)")
            "Derivatives of loadings wrt. total pressure";
          Real[no_components,no_components-1] dx_adsorpt_dy_i(unit="kg.mol/(kg.mol)")
            "Derivatives of loadings wrt. independent molar fractions";
          Real[no_components] dx_adsorpt_dT(unit="kg/(kg.K)")
            "Derivatives of loadings wrt. temperature";

        public
          Modelica.SIunits.SpecificEnthalpy[no_components] dh_ads
            "Adsorption enthalpies of all components";

        equation
          //
          // Calculate temperature-dependent coefficients
          //
          c_MultiSips = [c[1] * exp(c[2] * (1 - c[3]/T_adsorpt)),
                         c[8] * exp(c[9] * (1 - c[10]/T_adsorpt));
                         c[4] * exp(c[5] / (Modelica.Constants.R * T_adsorpt)),
                         c[11] * exp(c[12] / (Modelica.Constants.R * T_adsorpt));
                         c[6] + c[7] * (1 - c[3]/T_adsorpt),
                         c[13] + c[14] * (1 - c[10]/T_adsorpt)]
            "Temperature-dependent coefficients of Multi-Sips isotherm";
          dc_MultiSips_dT = [c[2]*c[3] / (T_adsorpt^2) * c_MultiSips[1,1],
                             c[9]*c[10] / (T_adsorpt^2) * c_MultiSips[1,2];
                             -c[5] / (Modelica.Constants.R * T_adsorpt^2) * c_MultiSips[2,1],
                             -c[12] / (Modelica.Constants.R * T_adsorpt^2) * c_MultiSips[2,2];
                             c[7] *c[3]/(T_adsorpt^2),
                             c[14] *c[10]/(T_adsorpt^2)]
            "Derivative of temperature-dependent coefficients of Multi-Sips isotherm
     wrt. temperature";

          //
          // Calculate equilibrium properties
          //
          p_total = 0 + time*0.85e4
            "Define equilibrium pressure";
          y_i[1] = 0.01 + 0.99 / 100 * time
            "Vapor mole fraction of first component";
          T_adsorpt = 293.15 + 0.5 * time
            "Equilibrium temperature";

          x_adsorpt = Equilibrium.SurfaceApproach.SipsIsotherm(
            no_components,
            c_MultiSips,
            p_total,
            y_i) "Equilibrium loadings of all components";

          dx_adsorpt_dp_total = Equilibrium.SurfaceApproach.SipsIsotherm__dxdp(
            no_components,
            c_MultiSips,
            p_total,
            y_i) "Derivatives of loadings wrt. total pressure";

          dx_adsorpt_dy_i = Equilibrium.SurfaceApproach.SipsIsotherm__dxdy_i(
            no_components,
            c_MultiSips,
            p_total,
            y_i) "Derivatives of loadings wrt. independent molar fractions";

          dx_adsorpt_dT = Equilibrium.SurfaceApproach.SipsIsotherm__dxdT(
            no_components,
            c_MultiSips,
            dc_MultiSips_dT,
            p_total,
            y_i) "Derivatives of loadings wrt. temperature";

          dh_ads = AdsorptionEnthalpy.dhAds_ClausiusClapeyron(
            no_components,
            R_adsorpt,
            p_total,
            y_i,
            T_adsorpt,
            dx_adsorpt_dp_total,
            dx_adsorpt_dy_i,
            dx_adsorpt_dT) "Adsorption enthalpies of all components";

          //
          // Annotations
          //
          annotation (experiment(StopTime=100));
        end Test_dhAds_ClausiusClapeyron;

        model Test_dhAds_ClausiusClapeyron_binaryMixture
          "Tester for adsorption enthalpy of a binary mixture"
          extends Modelica.Icons.Example;

          //
          // Definition of parameters
          //
          final parameter Integer no_components = 2
            "Number of components";
          final parameter Real[14] c={0.30620863359646*0.01801528, 1.3209805655838,
            -613.01592541995, 3.8916073213789e-15, 44595.074352637, 0.99571012086038,
            -0.17700763275615,
            0.02564329029352*0.04607, 2.8514085417568, -246.60639301369,
            0.014369921390881, 1272.3649815857, 3.5908436839053, -1.090719057443}
            "Coefficients of Multi-Sips isotherm";
          final parameter Modelica.SIunits.SpecificHeatCapacity[no_components] R_adsorpt=
            Modelica.Constants.R ./ {0.01801528, 0.04607}
            "Specific gas constants of all components";

          //
          // Definition of variables
          //
        protected
          Real[3,no_components] c_MultiSips
            "Temperature-dependent coefficients of Multi-Sips isotherm";
          Real[3,no_components] dc_MultiSips_dT
            "Derivative of temperature-dependent coefficients of Multi-Sips isotherm
     wrt. temperature";

        public
          Modelica.SIunits.Pressure p_total
            "Total equilibrium pressure";
          Modelica.SIunits.MoleFraction[no_components-1] y_i
            "Mole fractions of independent components in vapor or gas phase";
          Modelica.SIunits.Temperature T_adsorpt
            "Equilibrium temperature";

          Real[no_components] x_adsorpt(unit="1")
            "Equilibrium loadings of all components";

        protected
          Real[no_components] dx_adsorpt_dp_total(unit="kg/(kg.Pa)")
            "Derivatives of loadings wrt. total pressure";
          Real[no_components,no_components-1] dx_adsorpt_dy_i(unit="kg.mol/(kg.mol)")
            "Derivatives of loadings wrt. independent molar fractions";
          Real[no_components] dx_adsorpt_dT(unit="kg/(kg.K)")
            "Derivatives of loadings wrt. temperature";

        public
          Modelica.SIunits.SpecificEnthalpy[no_components] dh_ads
            "Adsorption enthalpies of all components";

        equation
          //
          // Calculate temperature-dependent coefficients
          //
          c_MultiSips = [c[1] * exp(c[2] * (1 - c[3]/T_adsorpt)),
                         c[8] * exp(c[9] * (1 - c[10]/T_adsorpt));
                         c[4] * exp(c[5] / (Modelica.Constants.R * T_adsorpt)),
                         c[11] * exp(c[12] / (Modelica.Constants.R * T_adsorpt));
                         c[6] + c[7] * (1 - c[3]/T_adsorpt),
                         c[13] + c[14] * (1 - c[10]/T_adsorpt)]
            "Temperature-dependent coefficients of Multi-Sips isotherm";
          dc_MultiSips_dT = [c[2]*c[3] / (T_adsorpt^2) * c_MultiSips[1,1],
                             c[9]*c[10] / (T_adsorpt^2) * c_MultiSips[1,2];
                             -c[5] / (Modelica.Constants.R * T_adsorpt^2) * c_MultiSips[2,1],
                             -c[12] / (Modelica.Constants.R * T_adsorpt^2) * c_MultiSips[2,2];
                             c[7] *c[3]/(T_adsorpt^2),
                             c[14] *c[10]/(T_adsorpt^2)]
            "Derivative of temperature-dependent coefficients of Multi-Sips isotherm
     wrt. temperature";

          //
          // Calculate equilibrium properties
          //
          p_total = 0 + time*0.85e4
            "Define equilibrium pressure";
          y_i[1] = 0.01 + 0.99 / 100 * time
            "Vapor mole fraction of first component";
          T_adsorpt = 293.15 + 0.5 * time
            "Equilibrium temperature";

          x_adsorpt = Equilibrium.SurfaceApproach.SipsIsotherm(
            no_components,
            c_MultiSips,
            p_total,
            y_i) "Equilibrium loadings of all components";

          dx_adsorpt_dp_total = Equilibrium.SurfaceApproach.SipsIsotherm__dxdp(
            no_components,
            c_MultiSips,
            p_total,
            y_i) "Derivatives of loadings wrt. total pressure";

          dx_adsorpt_dy_i = Equilibrium.SurfaceApproach.SipsIsotherm__dxdy_i(
            no_components,
            c_MultiSips,
            p_total,
            y_i) "Derivatives of loadings wrt. independent molar fractions";

          dx_adsorpt_dT = Equilibrium.SurfaceApproach.SipsIsotherm__dxdT(
            no_components,
            c_MultiSips,
            dc_MultiSips_dT,
            p_total,
            y_i) "Derivatives of loadings wrt. temperature";

          dh_ads = AdsorptionEnthalpy.dhAds_ClausiusClapeyron_binaryMixture(
            no_components,
            R_adsorpt,
            p_total,
            y_i,
            T_adsorpt,
            dx_adsorpt_dp_total,
            dx_adsorpt_dy_i,
            dx_adsorpt_dT) "Adsorption enthalpies of all components";

          //
          // Annotations
          //
          annotation (experiment(StopTime=100));
        end Test_dhAds_ClausiusClapeyron_binaryMixture;
      end Tester;
    end AdsorptionEnthalpy;
  end MultiComponent;
end Function;
