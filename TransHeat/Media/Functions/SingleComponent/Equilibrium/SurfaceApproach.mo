within TransHeat.Media.Functions.SingleComponent.Equilibrium;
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
      p_adsorpt = 25 + time*0.85e4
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
        (SurfaceApproach.TothIsotherm(p_adsorpt+1, c_Toth) -
         SurfaceApproach.TothIsotherm(p_adsorpt-1, c_Toth)) / 2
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
