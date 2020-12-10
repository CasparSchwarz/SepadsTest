within TransHeat.Media.Functions.SingleComponent.Equilibrium;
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
      dh_bond =if calculate_dh_bond then -A_output + T_adsorpt*beta_adsorpt*
        W_int*CharCurve_Arctan__dAdW(W_int, c) else 0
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
