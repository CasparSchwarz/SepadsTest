within TransHeat.Media.Functions.SingleComponent;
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
      "Specific gas constant of adsorpt";

    input Modelica.SIunits.Pressure p_adsorpt
      "Pressure of adsorpt";
    input Modelica.SIunits.Temperature T_adsorpt
      "Temperature of adsorpt";

    input Real dx_dT(unit="kg/(kg.K)")
      "Partial derivative of x_adsorpt w.r.t. temperature";
    input Real dx_dp(unit="kg/(kg.Pa)")
      "Partial derivative of x_adsorpt w.r.t. pressure";

    //
    // Definition of outputs
    //
    output Modelica.SIunits.SpecificEnthalpy dh_ads
      "Adsorption enthalpy";

  algorithm
    dh_ads := -R_adsorpt*T_adsorpt*T_adsorpt/p_adsorpt * dx_dT / dx_dp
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
      "Specific gas constant of adsorpt";

    input Modelica.SIunits.Pressure p_mdT
      "Pressure of adsorpt for x_adsorpt and T_mdT";
    input Modelica.SIunits.Pressure p_pdT
      "Pressure of adsorpt for x_adsorpt and T_pdT";
    input Modelica.SIunits.Temperature T_mdT
      "Temperature of adsorpt: (1-dT)*T_adsorpt";
    input Modelica.SIunits.Temperature T_pdT
      "Temperature of adsorpt: (1+dT)*T_adsorpt";

    //
    // Definition of outputs
    //
    output Modelica.SIunits.SpecificEnthalpy dh_ads
      "Adsorption enthalpy";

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
      "Specific gas constant of adsorpt";

    input Modelica.SIunits.Pressure p_mdT
      "Pressure of adsorpt for x_adsorpt and T_mdT";
    input Modelica.SIunits.Pressure p_pdT
      "Pressure of adsorpt for x_adsorpt and T_pdT";
    input Modelica.SIunits.Temperature T_mdT
      "Temperature of adsorpt: (1-dT)*T_adsorpt";
    input Modelica.SIunits.Temperature T_pdT
      "Temperature of adsorpt: (1+dT)*T_adsorpt";

    input Real dp_mdT_dT(unit="Pa/K")
      "Derivative of pressure of adsorpt for x_adsorpt and T_mdT wrt temperature";
    input Real dp_pdT_dT(unit="Pa/K")
      "Derivative of pressure of adsorpt for x_adsorpt and T_pdT wrt temperature";
    input Real dT_mdT_dT(unit="1")
      "Derivative of pemperature of adsorpt: (1-dT)*T_adsorpt wrt temperature";
    input Real dT_pdT_dT(unit="1")
      "Derivative of pemperature of adsorpt: (1+dT)*T_adsorpt wrt temperature";

    //
    // Definition of outputs
    //
    output Real ddh_ads_dT(unit="J/(kg.K)")
      "Derivative of adsorption enthalpy wrt temperature";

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

      Modelica.SIunits.Temperature T_adsorpt = if (time<=50) then 273.15 + 1*time
        else 273.15+100 - 1*time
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
