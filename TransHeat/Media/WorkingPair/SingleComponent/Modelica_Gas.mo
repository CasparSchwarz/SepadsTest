within TransHeat.Media.WorkingPair.SingleComponent;
package Modelica_Gas
  "Package containing working pair models based on gas fluids  of Modelica
   library Modelica.Media"
  extends Internals.ClassTypes.ModelPackage;

  model CO2_ActivatedCarbon_Dantas
    "CO2 / Activated Carbon, published by Dantas (2011)"
    extends BaseClasses.partialSingleWPair_Surface_Modelica_Gas(
      final M_adsorpt = 0.0440098,
      final avoid_events = true,
      redeclare final package Medium =
          Modelica.Media.IdealGases.SingleGases.CO2);

    //
    // Definition of paramters
    //
    final parameter Real[4] c={10.05*0.04409, 0.678, 7.62e-5/(1e5), -21.84e3}
      "Coefficients for Toth isotherm (qm, n, K0, DHads)"
      annotation (Dialog(tab="General", group="Equilibrium Model"),
                  Evaluate=true,
                  HideResult = true);

    //
    // Definition of variables
    //
  protected
    Real[3] c_Toth = {c[1] * c[3] * Modelica.Math.exp(-c[4] /
                      Modelica.Constants.R / T_adsorpt),
                      c[3] * Modelica.Math.exp(-c[4] /
                      Modelica.Constants.R / T_adsorpt),
                      c[2]}
      "Temperature-dependent coefficients of Toth isotherm"
      annotation (HideResult = true);
    Real[3] dc_Toth_dT
      "Derivative of temperature-dependent coefficients of Toth isotherm wrt.
     temperature"
      annotation (HideResult = true);

  equation
    //
    // Check form of isotherm
    //
    if type_isotherm == Internals.Types.Isotherm.Classical then
      //
      // Classical form (i.e., x(p,T))
      //
      x_adsorpt =
        Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm(
        p_adsorpt, c_Toth)
        "Calculate equlibrium loading of adsorpt";

    else
      //
      // Inverse form (i.e., p(x,T))
      //
      p_adsorpt =
        Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm_inverse(
        x_adsorpt, c_Toth)
        "Calculate equlibrium pressure of adsorpt";

    end if;

    //
    // Calculate partial derivatives used for calculation of adsorption enthalpy
    //
    if calculate_caloric_properties then
      //
      // Calculate partial derivatives for Clausius-Clapyeron approach
      //
      dc_Toth_dT = {c[4] / (Modelica.Constants.R * T_adsorpt^2) * c_Toth[1],
                    c[4] / (Modelica.Constants.R * T_adsorpt^2) * c_Toth[2],
                    0}
        "Temperature-dependent coefficients of Toth isotherm";

      dx_adsorpt_dp_adsorpt =
        Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm__dxdp(
        p_adsorpt, c_Toth)
          "Partial derivative of x_adsorpt wrt. p_adsorpt";
      dx_adsorpt_dT_adsorpt =
        Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm__dxdT(
        p_adsorpt, c_Toth, dc_Toth_dT)
          "Partial derivative of x_adsorpt wrt. p_adsorpt";

    else
      //
      // Set dummy values
      //
      dc_Toth_dT = {-1,
                    -1,
                    -1}
        "Temperature-dependent coefficients of Toth isotherm";

      dx_adsorpt_dp_adsorpt = -1
        "Partial derivative of x_adsorpt wrt. p_adsorpt";
      dx_adsorpt_dT_adsorpt = -1
        "Partial derivative of x_adsorpt wrt. T_adsorpt";

    end if;
      annotation (Dialog(tab="General", group="Equilibrium Model"),
                  Evaluate=true,
                  HideResult = true);
  end CO2_ActivatedCarbon_Dantas;

  model CO2_Zeolite5A_Wang
    "CO2 / Zeolite 5A, published by Wang (2009)"
    extends BaseClasses.partialSingleWPair_Surface_Modelica_Gas(
      final M_adsorpt = 0.0440098,
      final avoid_events = true,
      redeclare final package Medium =
          Modelica.Media.IdealGases.SingleGases.CO2);

    //
    // Definition of paramters
    //
    final parameter  Real[5] c={9.875e-10*0.044091,6.761e-11,5.625e3,
      2.700e-1,-2.002e1}
      "Coefficients for Toth isotherm (a0, b0, E, t0, c)"
      annotation (Dialog(tab="General", group="Equilibrium Model"),
                  Evaluate=true,
                  HideResult = true);

    //
    // Definition of variables
    //
  protected
    Real[3] c_Toth = {c[1] * Modelica.Math.exp(c[3] / T_adsorpt),
                      c[2] * Modelica.Math.exp(c[3] / T_adsorpt),
                      c[4] + c[5] / T_adsorpt}
      "Temperature-dependent coefficients of Toth isotherm"
      annotation (HideResult = true);
    Real[3] dc_Toth_dT
      "Derivative of temperature-dependent coefficients of Toth isotherm wrt.
     temperature"
      annotation (HideResult = true);

  equation
    //
    // Check form of isotherm
    //
    if type_isotherm == Internals.Types.Isotherm.Classical then
      //
      // Classical form (i.e., x(p,T))
      //
      x_adsorpt =
        Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm(
        p_adsorpt, c_Toth)
        "Calculate equlibrium loading of adsorpt";

    else
      //
      // Inverse form (i.e., p(x,T))
      //
      p_adsorpt =
        Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm_inverse(
        x_adsorpt, c_Toth)
        "Calculate equlibrium pressure of adsorpt";

    end if;

    //
    // Calculate partial derivatives used for calculation of adsorption enthalpy
    //
    if calculate_caloric_properties then
      //
      // Calculate partial derivatives for Clausius-Clapyeron approach
      //
      dc_Toth_dT = {-c[3] / (T_adsorpt^2) * c_Toth[1],
                    -c[3] / (T_adsorpt^2) * c_Toth[2],
                    -c[5] / (T_adsorpt^2)}
        "Temperature-dependent coefficients of Toth isotherm";

      dx_adsorpt_dp_adsorpt =
        Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm__dxdp(
        p_adsorpt, c_Toth)
          "Partial derivative of x_adsorpt wrt. p_adsorpt";
      dx_adsorpt_dT_adsorpt =
        Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm__dxdT(
        p_adsorpt, c_Toth, dc_Toth_dT)
          "Partial derivative of x_adsorpt wrt. p_adsorpt";

    else
      //
      // Set dummy values
      //
      dc_Toth_dT = {-1,
                    -1,
                    -1}
        "Temperature-dependent coefficients of Toth isotherm";

      dx_adsorpt_dp_adsorpt = -1
        "Partial derivative of x_adsorpt wrt. p_adsorpt";
      dx_adsorpt_dT_adsorpt = -1
        "Partial derivative of x_adsorpt wrt. T_adsorpt";

    end if;
      annotation (Dialog(tab="General", group="Equilibrium Model"),
                  Evaluate=true,
                  HideResult = true);
  end CO2_Zeolite5A_Wang;

  model CO2_Zeolite13X_Dantas
    "CO2 / Zeolite 13X, published by Dantas (2011)"
    extends BaseClasses.partialSingleWPair_Surface_Modelica_Gas(
      final M_adsorpt = 0.0440098,
      final avoid_events = true,
      redeclare final package Medium =
          Modelica.Media.IdealGases.SingleGases.CO2);

    //
    // Definition of paramters
    //
    final parameter  Real[4] c={5.09*0.04409, 0.429, 4.305e-4/(1e5), -29.38e3}
      "Coefficients for Toth isotherm (qm, n, K0, DHads)"
      annotation (Dialog(tab="General", group="Equilibrium Model"),
                  Evaluate=true,
                  HideResult = true);

    //
    // Definition of variables
    //
  protected
    Real[3] c_Toth = {c[1] * c[3] * Modelica.Math.exp(-c[4] /
                      Modelica.Constants.R / T_adsorpt),
                      c[3] * Modelica.Math.exp(-c[4] /
                      Modelica.Constants.R / T_adsorpt),
                      c[2]}
      "Temperature-dependent coefficients of Toth isotherm"
      annotation (HideResult = true);
    Real[3] dc_Toth_dT
      "Derivative of temperature-dependent coefficients of Toth isotherm wrt.
     temperature"
      annotation (HideResult = true);

  equation
    //
    // Check form of isotherm
    //
    if type_isotherm == Internals.Types.Isotherm.Classical then
      //
      // Classical form (i.e., x(p,T))
      //
      x_adsorpt =
        Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm(
        p_adsorpt, c_Toth)
        "Calculate equlibrium loading of adsorpt";

    else
      //
      // Inverse form (i.e., p(x,T))
      //
      p_adsorpt =
        Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm_inverse(
        x_adsorpt, c_Toth)
        "Calculate equlibrium pressure of adsorpt";

    end if;

    //
    // Calculate partial derivatives used for calculation of adsorption enthalpy
    //
    if calculate_caloric_properties then
      //
      // Calculate partial derivatives for Clausius-Clapyeron approach
      //
      dc_Toth_dT = {c[4] / (Modelica.Constants.R * T_adsorpt^2) * c_Toth[1],
                    c[4] / (Modelica.Constants.R * T_adsorpt^2) * c_Toth[2],
                    0}
        "Temperature-dependent coefficients of Toth isotherm";

      dx_adsorpt_dp_adsorpt =
        Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm__dxdp(
        p_adsorpt, c_Toth)
          "Partial derivative of x_adsorpt wrt. p_adsorpt";
      dx_adsorpt_dT_adsorpt =
        Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm__dxdT(
        p_adsorpt, c_Toth, dc_Toth_dT)
          "Partial derivative of x_adsorpt wrt. p_adsorpt";

    else
      //
      // Set dummy values
      //
      dc_Toth_dT = {-1,
                    -1,
                    -1}
        "Temperature-dependent coefficients of Toth isotherm";

      dx_adsorpt_dp_adsorpt = -1
        "Partial derivative of x_adsorpt wrt. p_adsorpt";
      dx_adsorpt_dT_adsorpt = -1
        "Partial derivative of x_adsorpt wrt. T_adsorpt";

    end if;
      annotation (Dialog(tab="General", group="Equilibrium Model"),
                  Evaluate=true,
                  HideResult = true);
  end CO2_Zeolite13X_Dantas;

  model H2O_Silicagel_LambertEtAl
    "H2O / Silicagel, measured by Lambrecht et al. (1931) and fitted by
   Postweiler (2020)"
    extends BaseClasses.partialSingleWPair_Surface_Modelica_Gas(
      final M_adsorpt = 0.018015267,
      final avoid_events = true,
      redeclare final package Medium =
          Modelica.Media.IdealGases.SingleGases.H2O);

    //
    // Definition of paramters
    //
    final parameter Real[8] c={0.018015, 22.54842241457792, -3.279692381400645,
      274, 4.030856793652395e-11, 5028.074785958699, 1, 7.212267157959195}
      "Coefficients for Toth isotherm (M, q0, kappa, T0, b0, Q, t0, alpha)"
      annotation (Dialog(tab="General", group="Equilibrium Model"),
                  Evaluate=true,
                  HideResult = true);

    //
    // Definition of variables
    //
  protected
    Real[3] c_Toth = {c[1]*(c[2]*Modelica.Math.exp(c[3]*(1 - c[4]/T_adsorpt)))*
                     (c[5]*Modelica.Math.exp(c[6]/T_adsorpt)),
                      c[5]*Modelica.Math.exp(c[6]/T_adsorpt),
                      c[7] + c[8]*(1 - c[4]/T_adsorpt)}
      "Temperature-dependent coefficients of Toth isotherm"
      annotation (HideResult = true);
    Real[3] dc_Toth_dT
      "Derivative of temperature-dependent coefficients of Toth isotherm wrt.
     temperature"
      annotation (HideResult = true);

  equation
    //
    // Check form of isotherm
    //
    if type_isotherm == Internals.Types.Isotherm.Classical then
      //
      // Classical form (i.e., x(p,T))
      //
      x_adsorpt =
        Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm(
        p_adsorpt, c_Toth)
        "Calculate equlibrium loading of adsorpt";

    else
      //
      // Inverse form (i.e., p(x,T))
      //
      p_adsorpt =
        Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm_inverse(
        x_adsorpt, c_Toth)
        "Calculate equlibrium pressure of adsorpt";

    end if;

    //
    // Calculate partial derivatives used for calculation of adsorption enthalpy
    //
    if calculate_caloric_properties then
      //
      // Calculate partial derivatives for Clausius-Clapyeron approach
      //
      dc_Toth_dT = {-(c[6] - c[3] * c[4]) / (T_adsorpt^2) * c_Toth[1],
                    -c[6] / (T_adsorpt^2) * c_Toth[2],
                    c[8] * c[4] / (T_adsorpt^2)}
        "Temperature-dependent coefficients of Toth isotherm";

      dx_adsorpt_dp_adsorpt =
        Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm__dxdp(
        p_adsorpt, c_Toth)
          "Partial derivative of x_adsorpt wrt. p_adsorpt";
      dx_adsorpt_dT_adsorpt =
        Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm__dxdT(
        p_adsorpt, c_Toth, dc_Toth_dT)
          "Partial derivative of x_adsorpt wrt. p_adsorpt";

    else
      //
      // Set dummy values
      //
      dc_Toth_dT = {-1,
                    -1,
                    -1}
        "Temperature-dependent coefficients of Toth isotherm";

      dx_adsorpt_dp_adsorpt = -1
        "Partial derivative of x_adsorpt wrt. p_adsorpt";
      dx_adsorpt_dT_adsorpt = -1
        "Partial derivative of x_adsorpt wrt. T_adsorpt";

    end if;
  end H2O_Silicagel_LambertEtAl;

  model H2O_Zeolite5A_Wang "H2O / Zeolite 5A, published by Wang (2009)"
    extends BaseClasses.partialSingleWPair_Surface_Modelica_Gas(
      final M_adsorpt = 0.018015267,
      final avoid_events = true,
      redeclare final package Medium =
          Modelica.Media.IdealGases.SingleGases.H2O);

    //
    // Definition of paramters
    //
    final parameter Real[5] c={1.106e-11*0.01802,4.714e-13,9.955e3,
      3.548e-1,-5.114e1}
      "Coefficients for Toth isotherm (a0, b0, E, t0, c)"
      annotation (Dialog(tab="General", group="Equilibrium Model"),
                  Evaluate=true,
                  HideResult = true);

    //
    // Definition of variables
    //
  protected
    Real[3] c_Toth = {c[1] * Modelica.Math.exp(c[3]/T_adsorpt),
                      c[2] * Modelica.Math.exp(c[3]/T_adsorpt),
                      c[4] + c[5]/T_adsorpt}
      "Temperature-dependent coefficients of Toth isotherm"
      annotation (HideResult = true);
    Real[3] dc_Toth_dT
      "Derivative of temperature-dependent coefficients of Toth isotherm wrt.
     temperature"
      annotation (HideResult = true);

  equation
    //
    // Check form of isotherm
    //
    if type_isotherm == Internals.Types.Isotherm.Classical then
      //
      // Classical form (i.e., x(p,T))
      //
      x_adsorpt =
        Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm(
        p_adsorpt, c_Toth)
        "Calculate equlibrium loading of adsorpt";

    else
      //
      // Inverse form (i.e., p(x,T))
      //
      p_adsorpt =
        Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm_inverse(
        x_adsorpt, c_Toth)
        "Calculate equlibrium pressure of adsorpt";

    end if;

    //
    // Calculate partial derivatives used for calculation of adsorption enthalpy
    //
    if calculate_caloric_properties then
      //
      // Calculate partial derivatives for Clausius-Clapyeron approach
      //
      dc_Toth_dT = {-c[3] / (T_adsorpt^2) * c_Toth[1],
                    -c[3] / (T_adsorpt^2) * c_Toth[2],
                    -c[5] / (T_adsorpt^2)}
        "Temperature-dependent coefficients of Toth isotherm";

      dx_adsorpt_dp_adsorpt =
        Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm__dxdp(
        p_adsorpt, c_Toth)
          "Partial derivative of x_adsorpt wrt. p_adsorpt";
      dx_adsorpt_dT_adsorpt =
        Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm__dxdT(
        p_adsorpt, c_Toth, dc_Toth_dT)
          "Partial derivative of x_adsorpt wrt. p_adsorpt";

    else
      //
      // Set dummy values
      //
      dc_Toth_dT = {-1,
                    -1,
                    -1}
        "Temperature-dependent coefficients of Toth isotherm";

      dx_adsorpt_dp_adsorpt = -1
        "Partial derivative of x_adsorpt wrt. p_adsorpt";
      dx_adsorpt_dT_adsorpt = -1
        "Partial derivative of x_adsorpt wrt. T_adsorpt";

    end if;
  end H2O_Zeolite5A_Wang;

  model N2_ActivatedCarbon_Dantas
    "N2 / Activated Carbon, published by Dantas (2011)"
    extends BaseClasses.partialSingleWPair_Surface_Modelica_Gas(
      final M_adsorpt = 0.02801348,
      final avoid_events = true,
      redeclare final package Medium = Modelica.Media.IdealGases.SingleGases.N2);

    //
    // Definition of paramters
    //
    final parameter Real[4] c={9.74*0.02801348, 0.518, 6.91e-5/(1e5), -16.31e3}
      "Coefficients for Toth isotherm (qm, n, K0, DHads)"
      annotation (Dialog(tab="General", group="Equilibrium Model"),
                  Evaluate=true,
                  HideResult = true);

    //
    // Definition of variables
    //
  protected
    Real[3] c_Toth = {c[1] * c[3] * Modelica.Math.exp(-c[4] /
                      Modelica.Constants.R / T_adsorpt),
                      c[3] * Modelica.Math.exp(-c[4] /
                      Modelica.Constants.R / T_adsorpt),
                      c[2]}
      "Temperature-dependent coefficients of Toth isotherm"
      annotation (HideResult = true);
    Real[3] dc_Toth_dT
      "Derivative of temperature-dependent coefficients of Toth isotherm wrt.
     temperature"
      annotation (HideResult = true);

  equation
    //
    // Check form of isotherm
    //
    if type_isotherm == Internals.Types.Isotherm.Classical then
      //
      // Classical form (i.e., x(p,T))
      //
      x_adsorpt =
        Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm(
        p_adsorpt, c_Toth)
        "Calculate equlibrium loading of adsorpt";

    else
      //
      // Inverse form (i.e., p(x,T))
      //
      p_adsorpt =
        Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm_inverse(
        x_adsorpt, c_Toth)
        "Calculate equlibrium pressure of adsorpt";

    end if;

    //
    // Calculate partial derivatives used for calculation of adsorption enthalpy
    //
    if calculate_caloric_properties then
      //
      // Calculate partial derivatives for Clausius-Clapyeron approach
      //
      dc_Toth_dT = {c[4] / (Modelica.Constants.R * T_adsorpt^2) * c_Toth[1],
                    c[4] / (Modelica.Constants.R * T_adsorpt^2) * c_Toth[2],
                    0}
        "Temperature-dependent coefficients of Toth isotherm";

      dx_adsorpt_dp_adsorpt =
        Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm__dxdp(
        p_adsorpt, c_Toth)
          "Partial derivative of x_adsorpt wrt. p_adsorpt";
      dx_adsorpt_dT_adsorpt =
        Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm__dxdT(
        p_adsorpt, c_Toth, dc_Toth_dT)
          "Partial derivative of x_adsorpt wrt. p_adsorpt";

    else
      //
      // Set dummy values
      //
      dc_Toth_dT = {-1,
                    -1,
                    -1}
        "Temperature-dependent coefficients of Toth isotherm";

      dx_adsorpt_dp_adsorpt = -1
        "Partial derivative of x_adsorpt wrt. p_adsorpt";
      dx_adsorpt_dT_adsorpt = -1
        "Partial derivative of x_adsorpt wrt. T_adsorpt";

    end if;
      annotation (Dialog(tab="General", group="Equilibrium Model"),
                  Evaluate=true,
                  HideResult = true);
  end N2_ActivatedCarbon_Dantas;

  model N2_Zeolite13X_Dantas
    "N2 / Zeolite 13X, published by Dantas (2011)"
    extends BaseClasses.partialSingleWPair_Surface_Modelica_Gas(
      final M_adsorpt = 0.02801348,
      final avoid_events = true,
      redeclare final package Medium = Modelica.Media.IdealGases.SingleGases.N2);

    //
    // Definition of paramters
    //
    final parameter Real[4] c={3.08*0.02801348, 0.869, 0.882e-4/(1e5), -17.19e3}
      "Coefficients for Toth isotherm (qm, n, K0, DHads)"
      annotation (Dialog(tab="General", group="Equilibrium Model"),
                  Evaluate=true,
                  HideResult = true);

    //
    // Definition of variables
    //
  protected
    Real[3] c_Toth = {c[1] * c[3] * Modelica.Math.exp(-c[4] /
                      Modelica.Constants.R / T_adsorpt),
                      c[3] * Modelica.Math.exp(-c[4] /
                      Modelica.Constants.R / T_adsorpt),
                      c[2]}
      "Temperature-dependent coefficients of Toth isotherm"
      annotation (HideResult = true);
    Real[3] dc_Toth_dT
      "Derivative of temperature-dependent coefficients of Toth isotherm wrt.
     temperature"
      annotation (HideResult = true);

  equation
    //
    // Check form of isotherm
    //
    if type_isotherm == Internals.Types.Isotherm.Classical then
      //
      // Classical form (i.e., x(p,T))
      //
      x_adsorpt =
        Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm(
        p_adsorpt, c_Toth)
        "Calculate equlibrium loading of adsorpt";

    else
      //
      // Inverse form (i.e., p(x,T))
      //
      p_adsorpt =
        Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm_inverse(
        x_adsorpt, c_Toth)
        "Calculate equlibrium pressure of adsorpt";

    end if;

    //
    // Calculate partial derivatives used for calculation of adsorption enthalpy
    //
    if calculate_caloric_properties then
      //
      // Calculate partial derivatives for Clausius-Clapyeron approach
      //
      dc_Toth_dT = {c[4] / (Modelica.Constants.R * T_adsorpt^2) * c_Toth[1],
                    c[4] / (Modelica.Constants.R * T_adsorpt^2) * c_Toth[2],
                    0}
        "Temperature-dependent coefficients of Toth isotherm";

      dx_adsorpt_dp_adsorpt =
        Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm__dxdp(
        p_adsorpt, c_Toth)
          "Partial derivative of x_adsorpt wrt. p_adsorpt";
      dx_adsorpt_dT_adsorpt =
        Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm__dxdT(
        p_adsorpt, c_Toth, dc_Toth_dT)
          "Partial derivative of x_adsorpt wrt. p_adsorpt";

    else
      //
      // Set dummy values
      //
      dc_Toth_dT = {-1,
                    -1,
                    -1}
        "Temperature-dependent coefficients of Toth isotherm";

      dx_adsorpt_dp_adsorpt = -1
        "Partial derivative of x_adsorpt wrt. p_adsorpt";
      dx_adsorpt_dT_adsorpt = -1
        "Partial derivative of x_adsorpt wrt. T_adsorpt";

    end if;
      annotation (Dialog(tab="General", group="Equilibrium Model"),
                  Evaluate=true,
                  HideResult = true);
  end N2_Zeolite13X_Dantas;

  package Tester "Package containing test models"
    extends Internals.ClassTypes.ApplicationPackage;

    model test_CO2_ActivatedCarbon_Dantas
      "Test model for working pair CO2 / Activated Carbon, published by Dantas (2011)"
      extends BaseClasses.partialTester(
        redeclare final model WorkingPair =
          CO2_ActivatedCarbon_Dantas,
        workingPair(
          type_isotherm=TransHeat.Internals.Types.Isotherm.Inverse,
          calculate_caloric_properties=true,
          type_SpecEnthalpySorptive=
            TransHeat.Internals.Types.SpecificEnthalpySorptive.Media_pT,
          type_SpecHeatCapacityAdsorpt=
            TransHeat.Internals.Types.SpecificHeatCapacityAdsorpt.GasVapor));

      //
      // Annotations
      //
      annotation (experiment(StopTime=10));
    end test_CO2_ActivatedCarbon_Dantas;

    model test_CO2_Zeolite5A_Wang
      "Test model for working pair CO2 / Zeolite 5A, published by Wang (2009)"
      extends BaseClasses.partialTester(
        redeclare final model WorkingPair =
          CO2_Zeolite5A_Wang,
        workingPair(
          type_isotherm=TransHeat.Internals.Types.Isotherm.Inverse,
          calculate_caloric_properties=true,
          type_SpecEnthalpySorptive=
            TransHeat.Internals.Types.SpecificEnthalpySorptive.Media_pT,
          type_SpecHeatCapacityAdsorpt=
            TransHeat.Internals.Types.SpecificHeatCapacityAdsorpt.GasVapor));

      //
      // Annotations
      //
      annotation (experiment(StopTime=10));
    end test_CO2_Zeolite5A_Wang;

    model test_CO2_Zeolite13X_Dantas
      "Test model for working pair CO2 / Zeolite 13X, published by Dantas (2011)"
      extends BaseClasses.partialTester(
        redeclare final model WorkingPair =
          CO2_Zeolite13X_Dantas,
        workingPair(
          type_isotherm=TransHeat.Internals.Types.Isotherm.Inverse,
          calculate_caloric_properties=true,
          type_SpecEnthalpySorptive=
            TransHeat.Internals.Types.SpecificEnthalpySorptive.Media_pT,
          type_SpecHeatCapacityAdsorpt=
            TransHeat.Internals.Types.SpecificHeatCapacityAdsorpt.GasVapor));

      //
      // Annotations
      //
      annotation (experiment(StopTime=10));
    end test_CO2_Zeolite13X_Dantas;

    model test_H2O_Silicagel_LambertEtAl
      "Test model for working pair H2O / Silicagel, measured by Lambrecht et al.
   (1931) and fitted by Postweiler (2020)"
      extends BaseClasses.partialTester(
        redeclare final model WorkingPair =
          H2O_Silicagel_LambertEtAl,
        workingPair(
          type_isotherm=TransHeat.Internals.Types.Isotherm.Inverse,
          calculate_caloric_properties=true,
          type_SpecEnthalpySorptive=
            TransHeat.Internals.Types.SpecificEnthalpySorptive.Media_pT,
          type_SpecHeatCapacityAdsorpt=
            TransHeat.Internals.Types.SpecificHeatCapacityAdsorpt.GasVapor));

      //
      // Annotations
      //
      annotation (experiment(StopTime=15));
    end test_H2O_Silicagel_LambertEtAl;

    model test_H2O_Zeolite5A_Wang
      "Test model for working pair H2O / Zeolite 5A published by Wang (2009)"
      extends BaseClasses.partialTester(
        redeclare final model WorkingPair =
          H2O_Zeolite5A_Wang,
        workingPair(
          type_isotherm=TransHeat.Internals.Types.Isotherm.Inverse,
          calculate_caloric_properties=true,
          type_SpecEnthalpySorptive=
            TransHeat.Internals.Types.SpecificEnthalpySorptive.Media_pT,
          type_SpecHeatCapacityAdsorpt=
            TransHeat.Internals.Types.SpecificHeatCapacityAdsorpt.GasVapor));

      //
      // Annotations
      //
      annotation (experiment(StopTime=20));
    end test_H2O_Zeolite5A_Wang;

    model test_N2_ActivatedCarbon_Dantas
      "Test model for working pair N2 / Activated Carbon, published by Dantas (2011)"
      extends BaseClasses.partialTester(
        redeclare final model WorkingPair =
          N2_ActivatedCarbon_Dantas,
        workingPair(
          type_isotherm=TransHeat.Internals.Types.Isotherm.Inverse,
          calculate_caloric_properties=true,
          type_SpecEnthalpySorptive=
            TransHeat.Internals.Types.SpecificEnthalpySorptive.Media_pT,
          type_SpecHeatCapacityAdsorpt=
            TransHeat.Internals.Types.SpecificHeatCapacityAdsorpt.GasVapor));

      //
      // Annotations
      //
      annotation (experiment(StopTime=10));
    end test_N2_ActivatedCarbon_Dantas;

    model test_N2_Zeolite13X_Dantas
      "Test model for working pair N2 / Zeolite 13X, published by Dantas (2011)"
      extends BaseClasses.partialTester(
        redeclare final model WorkingPair =
          N2_Zeolite13X_Dantas,
        workingPair(
          type_isotherm=TransHeat.Internals.Types.Isotherm.Inverse,
          calculate_caloric_properties=true,
          type_SpecEnthalpySorptive=
            TransHeat.Internals.Types.SpecificEnthalpySorptive.Media_pT,
          type_SpecHeatCapacityAdsorpt=
            TransHeat.Internals.Types.SpecificHeatCapacityAdsorpt.GasVapor));

      //
      // Annotations
      //
      annotation (experiment(StopTime=0.5));
    end test_N2_Zeolite13X_Dantas;
  end Tester;
end Modelica_Gas;
