within TransHeat;
package WillBeRemovedSoon
extends Internals.ClassTypes.UnderConstructionPackage;

  package Media_RS
    partial model partialWorkingPair_Multi
      "Base model for all multi-component working pairs"

      //
      // Definition of inputs
      //
      input Real[no_components] x_adsorpt(unit="kg/kg")
        "Loadings in kg_adsorpt/kg_sorbent"
        annotation(Dialog(tab = "General", group = "Inputs"));
      input Modelica.SIunits.Temperature T_adsorpt
        "Temperature of adsorpt"
        annotation(Dialog(tab = "General", group = "Inputs"));

      //
      // Definition of parameters
      //
      final parameter Integer no_components = 2
        "Number of components"
        annotation(Dialog(tab="General",group="General"));

      parameter Modelica.SIunits.SpecificHeatCapacity c_sorbent = 1000
        "Constant heat capacity of sorbent"
        annotation(Dialog(tab = "General", group = "Sorbens"));

      parameter Boolean use_pInitial = false
        "= true, if initial value for pressure is used for calculations"
        annotation(Dialog(group = "General", tab = "Initialisation"));
      parameter Modelica.SIunits.Pressure[no_components] pInitial=
        fill(5000, no_components)
        "Initial values for adsorpt pressures"
        annotation(Dialog(group = "Initialisation", tab = "Initialisation",
          enable = use_pInitial));

      parameter TILMedia.VLEFluidTypes.BaseVLEFluid[no_components]
        vleType = fill(sim.vleFluidType1, no_components)
        "VLE types"
        annotation(Dialog(tab = "SIM", group = "SIM"));

      parameter Boolean calculate_caloric_properties=true
        "= true, if caloric properties (e.g. u_adsorpt, h_adsorpt, ...) are calculated"
        annotation (Dialog(tab="Advanced", group="General"));
      parameter Internals.Types.Isotherm type_isotherm=
        Internals.Types.Isotherm.Classical
        "Form of isotherm"
        annotation (Dialog(tab="Advanced", group="General"));

      parameter Boolean use_state_pT = false
        "= true, if sorptives are calculated by p and T (may be numerically difficult)"
        annotation(Dialog(tab="Advanced",group="State Selection",
                   enable = calculate_caloric_properties));

      parameter Boolean use_stateLimiter = true
        "= true, if limiter is used for pressure of media object *_pT"
        annotation(Dialog(group = "Numerics", tab = "Advanced",
          enable = use_state_pT and calculate_caloric_properties));

      parameter Internals.Types.AdsorptionEnthalpy type_AdsorptionEnthalpy=
        Internals.Types.AdsorptionEnthalpy.Bonding
        "Calculation approach for adsorption enthalpy"
        annotation(Dialog(tab="Advanced",group="Adsorption Enthalpy",
                   enable=calculate_caloric_properties));
      parameter Real dT(unit="1") = 0.01
        "Infinitesimale change of temperature for calculation of adsorption enthalpy
    with Clausius-Clapeyron approach: (1-dT)*T_adsorpt and (1+dT)*T_adsorpt"
        annotation(Dialog(tab="Advanced",group="Adsorption Enthalpy",
          enable = (type_AdsorptionEnthalpy==
          Internals.Types.AdsorptionEnthalpy.ClausiusClapeyron)
          and calculate_caloric_properties));

      parameter Modelica.SIunits.Pressure[no_components] p_min=
        fill(10, no_components)
        "Minimal pressures used as state variable for *_pT media models"
        annotation(Dialog(tab = "Advanced", group = "Limits",
          enable = use_state_pT and calculate_caloric_properties and use_stateLimiter));

      //
      // Definition of system information manager
      //
    protected
      outer TIL.SystemInformationManager sim
        "System information manager"
         annotation(Placement(transformation(extent={{80,80},{100,100}},
                                                                      rotation=0)));

      //
      // Definition of media models
      //
    public
      TILMedia.VLEFluid_pT[no_components] sorptive(
        final vleFluidType=vleType,
        each final computeTransportProperties=false,
        each final computeSurfaceTension=false,
        each final computeVLEAdditionalProperties=true,
        final p= if use_stateLimiter then noEvent(max(p_min, p_adsorpt))
          else p_adsorpt,
        each final T=T_adsorpt) if
        use_state_pT and calculate_caloric_properties
        "Fluid properties of sorptive"
        annotation (Placement(transformation(extent={{-10,30},{10,50}})));

      TILMedia.VLEFluid_dT[no_components] adsorpt(
        final vleFluidType=vleType,
        each final computeTransportProperties=false,
        each final interpolateTransportProperties=true,
        each final computeSurfaceTension=false,
        each final computeVLEAdditionalProperties=true,
        final d=adsorpt.VLE.d_l,
        each final T=T_adsorpt)
        "Fluid properties of adsorpt"
        annotation (Placement(transformation(extent={{-10,-50},{10,-30}})));

      //
      // Definition of variables
      //
      Modelica.SIunits.SpecificEnthalpy[no_components] h_adsorpt
        "Specific enthalpies of adsorpts";

      Modelica.SIunits.SpecificEnthalpy[no_components] dh_bond
        "Bonding enthalpies of adsorpts";
      Modelica.SIunits.SpecificEnthalpy[no_components] dh_ads
        "Adsorption enthalpies of adsorpts";

      final Modelica.SIunits.SpecificHeatCapacity[no_components] R_adsorpt=
        Modelica.Constants.R./adsorpt.M
        "Specific gas constants of adsorpts";

      //
      // Definition of outputs
      //
      output Modelica.SIunits.Pressure[no_components] p_adsorpt(
        start=fill(50, no_components))
        "Pressures of adsorpts"
        annotation(Dialog(tab = "General", group = "Outputs", enable = false));
      output Modelica.SIunits.SpecificInternalEnergy[no_components] u_adsorpt
        "Internal energies of adsorpts"
        annotation(Dialog(tab = "General", group = "Outputs", enable = false));
      output Real[no_components] dudT_x(unit="J/(kg.K)")
        "Partial derivatives of u_adsorbat wrt T at constant x_adsorpt"
        annotation(Dialog(tab = "General", group = "Outputs", enable = false));

      //
      // Definition of internal variables
      //
    protected
        Modelica.Blocks.Interfaces.RealInput[no_components] cp_l_adsorpt_dlT(
          final unit="J/(kg.K)")= adsorpt.VLEAdditional.cp_l if not use_state_pT
          or not calculate_caloric_properties
          "Liquid specific heat capacities of adsorpts calculated by state dlT";
        Modelica.Blocks.Interfaces.RealInput[no_components] cp_l_adsorpt_pT(
          final unit="J/(kg.K)")= sorptive.VLEAdditional.cp_l if use_state_pT and
          calculate_caloric_properties
          "Liquid specific heat capacities of adsorpts calculated by state pT";
        Modelica.Blocks.Interfaces.RealOutput[no_components] cp_l_adsorpt(
          final unit="J/(kg.K)")
          "Liquid specific heat capacities of adsorpts depending on state-approach";

        Modelica.Blocks.Interfaces.RealInput[no_components] h_sorptive_dlT(
          final unit="J/kg")= adsorpt.VLE.h_v if not use_state_pT or not
          calculate_caloric_properties
          "Specific enthalpies of sorptivse calculated by state dlT";
        Modelica.Blocks.Interfaces.RealInput[no_components] h_sorptive_pT(
          final unit="J/kg")= sorptive.h if use_state_pT and
          calculate_caloric_properties
          "Specific enthalpies of sorptives calculated by state pT";
    public
        Modelica.Blocks.Interfaces.RealOutput[no_components] h_sorptive(
          final unit="J/kg")
          "Specific enthalpies of sorptives depending on state-approach"
          annotation(Dialog(tab = "General", group = "Outputs", enable = false));

    initial equation
      //
      // Check if start values are required
      //
      if use_pInitial then
        p_adsorpt = pInitial;
      end if;

    equation
      //
      // Connections required for correct usesage of conditional removed variables
      //
      connect(cp_l_adsorpt,cp_l_adsorpt_dlT);
      connect(cp_l_adsorpt,cp_l_adsorpt_pT);
      connect(h_sorptive,h_sorptive_dlT);
      connect(h_sorptive,h_sorptive_pT);

      //
      // Annotations
      //
      annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
              Ellipse(
              extent={{-100,100},{100,-100}},
              lineColor={0,0,0},
              fillColor={217,67,180},
              fillPattern=FillPattern.Solid), Text(
              extent={{-80,80},{80,-80}},
              lineColor={0,0,0},
              fillColor={217,67,180},
              fillPattern=FillPattern.Solid,
              textString="WP")}), Diagram(coordinateSystem(preserveAspectRatio=false),
            graphics={                                             Line(
              points={{0,20},{0,-20}},
              color={0,0,0},
              arrow={Arrow.Open,Arrow.Open}), Text(
              extent={{-20,10},{20,-10}},
              lineColor={0,0,0},
              textString="Equilibrium",
              origin={-10,0},
              rotation=90)}));
    end partialWorkingPair_Multi;

    model Test_Sips1 "Tester for Multi-Sips isotherm"
      extends Modelica.Icons.Example;

      //
      // Definition of parameters
      //
      parameter Integer no_integral = 15;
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
    // protected
      Real[3,no_components] c_MultiSips
        "Temperature-dependent coefficients of Multi-Sips isotherm";

    public
      Modelica.SIunits.Pressure p_total
        "Total equilibrium pressure";
        Modelica.SIunits.Pressure[no_integral] p_total_inv_comp1
          "Total equilibrium pressure (start={10/no_integral*i for i in 1:no_integral})";
          Modelica.SIunits.Pressure[no_integral] p_total_inv_comp1_inv
            "Total equilibrium pressure (start={10/no_integral*i for i in 1:no_integral})";
    //    Modelica.SIunits.Pressure[no_integral] p_total_inv_comp2(each start = 10)
    //      "Total equilibrium pressure (start={10/no_integral*i for i in 1:no_integral})";
        Modelica.SIunits.Pressure[no_integral] p_total_inv_comp2_inv
          "Total equilibrium pressure (start={10/no_integral*i for i in 1:no_integral})";
      Modelica.SIunits.MoleFraction[no_components-1] y_i
        "Mole fractions of independent components in vapor or gas phase";
        Modelica.SIunits.MoleFraction[no_integral,no_components-1] y_i_inv_comp1
          "Mole fractions of independent components in vapor or gas phase";
          Modelica.SIunits.MoleFraction[no_integral,no_components-1] y_i_inv_comp1_inv
         "Mole fractions of independent components in vapor or gas phase";
    //         "Mole fractions of independent components in vapor or gas phase";
    //    Modelica.SIunits.MoleFraction[no_integral,no_components-1] y_i_inv_comp2(start = fill({1-0.05}, no_integral))
        Modelica.SIunits.MoleFraction[no_integral,no_components-1] y_i_inv_comp2_inv
          "Mole fractions of independent components in vapor or gas phase";
      Modelica.SIunits.Temperature T_adsorpt
        "Equilibrium temperature";

      Real[no_components] x_adsorpt(unit="1")
        "Equilibrium loadings of all components";

      Real[no_integral,no_components] x_adsorpt_integral_comp1(unit="1")
        "Equilibrium loadings of all components";
      Real[no_integral,no_components] x_adsorpt_integral_comp2(unit="1")
        "Equilibrium loadings of all components";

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

      //
      // Calculate equilibrium properties
      //
     p_total = 0 + time*1.85e4
       "Define equilibrium pressure";
     y_i[1] = 0+ 1 / 100 * time
       "Vapor mole fraction of first component";
     T_adsorpt = 273.15 + 1.5 * time
       "Equilibrium temperature";

      x_adsorpt =
        Media.Function.MultiComponent.Equilibrium.SurfaceApproach.SipsIsotherm(
          no_components,
          c_MultiSips,
          p_total,
          y_i) "Equilibrium loadings of all components";

      x_adsorpt_integral_comp1[:,2] = fill(x_adsorpt[2], no_integral);
      x_adsorpt_integral_comp2[:,1] = fill(x_adsorpt[1], no_integral);

      /** y und p Grenzen, ab wann es Null sein sollte! **/
      for ind in 1:no_integral loop
        x_adsorpt_integral_comp1[ind,1] = (x_adsorpt[1])/(no_integral)*(ind);
    //     x_adsorpt_integral_comp1[ind,:] =
    //       SurfaceApproach.SipsIsotherm(no_components, c_MultiSips, p_total_inv_comp1[ind], y_i_inv_comp1[ind,:])
    //       "Equilibrium loadings of all components";
    //     (p_total_inv_comp1_inv[ind], y_i_inv_comp1_inv[ind,:]) =
    //       SurfaceApproach.SipsIsotherm_inverse(no_components, c_MultiSips, x_adsorpt_integral_comp1[ind,:], p_total/(no_integral-ind+1), y_i)
    //       "p_total_inv_comp1_inv[ind], y_i_inv_comp1_inv[ind,:]";
        (p_total_inv_comp1_inv[ind],y_i_inv_comp1_inv[ind, :]) =
          SipsIsotherm_inverse_n2(
            no_components,
            c_MultiSips,
            x_adsorpt_integral_comp1[ind, :])
          "p_total_inv_comp1_inv[ind], y_i_inv_comp1_inv[ind,:]";
        (p_total_inv_comp1[ind],y_i_inv_comp1[ind, :]) =
          Media.Function.MultiComponent.Equilibrium.SurfaceApproach.SipsIsotherm_inverse(
            no_components,
            c_MultiSips,
            x_adsorpt_integral_comp1[ind, :])
          "p_total_inv_comp1_inv[ind], y_i_inv_comp1_inv[ind,:]";

        x_adsorpt_integral_comp2[ind,2] = (x_adsorpt[2])/(no_integral)*(ind);
    //     x_adsorpt_integral_comp2[ind,:] =
    //       SurfaceApproach.SipsIsotherm(no_components, c_MultiSips, p_total_inv_comp2[ind], y_i_inv_comp2[ind,:])
    //       "Equilibrium loadings of all components";
    //      (,) =
    //        SurfaceApproach.SipsIsotherm_inverse(no_components, c_MultiSips, x_adsorpt, p_total, y_i)
    //        "p_total_inv_comp2_inv[ind], y_i_inv_comp2_inv[ind,:]";
        (p_total_inv_comp2_inv[ind],y_i_inv_comp2_inv[ind, :]) =
          SipsIsotherm_inverse_n2(
            no_components,
            c_MultiSips,
            x_adsorpt_integral_comp2[ind, :])
          "p_total_inv_comp1_inv[ind], y_i_inv_comp1_inv[ind,:]";

      end for;

      //
      // Annotations
      //
      annotation (experiment(StopTime=100));
    end Test_Sips1;

    function SipsIsotherm_inverse_n2
      "Inverse of Multi-Sips isotherm for two components (i.e., no_components = 2)"
      extends Modelica.Icons.Function;

      //
      // Definition of inputs
      //
      final input Integer no_components = 2
        "Number of components"
        annotation (Dialog(tab="General", group="Inputs"));
      input Real[3,no_components] c
        "Coefficients of Multi-Sips isotherm"
        annotation (Dialog(tab="General", group="Inputs"));

      input Real[no_components] x_adsorpt(min=0, unit="1")
        "Loadings in kg_i/kg_sor"
        annotation (Dialog(tab="General", group="Inputs"));

      //
      // Definition of outputs
      //
      output Modelica.SIunits.Pressure p_total
        "Total equilibrium pressure"
        annotation (Dialog(tab="General", group="Outputs", enable=false));
      output Modelica.SIunits.MoleFraction[no_components-1] y_i
        "Mole fractions of independent components in vapor or gas phase"
        annotation (Dialog(tab="General", group="Outputs", enable=false));

      //
      // Definition of variables
      //
    protected
      Real[no_components] Z;
      Real[no_components] p_i;

    algorithm

      Z[1] := (-x_adsorpt[1] - (x_adsorpt[1]*x_adsorpt[2]) / (c[1,2]-x_adsorpt[2])) / (x_adsorpt[1] + (x_adsorpt[1]*x_adsorpt[2]) / (c[1,2]-x_adsorpt[2]) - c[1,1]);

      Z[2] := x_adsorpt[2] / (c[1,2]-x_adsorpt[2]) * (1 + Z[1]);

      p_i[1] := (Z[1]/c[2,1]) ^c[3,1];
      p_i[2] := (Z[2]/c[2,2]) ^c[3,2];

       p_total := sum(p_i);

       y_i[1] := p_i[1] / p_total;

    end SipsIsotherm_inverse_n2;

    model Test_H2O_Silicagel123_Henninger
      "Test model for working pair H2O / Silicagel 123, measured by Henninger (2020)"
      extends partialTester(redeclare final model WorkingPair =
            H2O_Silicagel123_Henninger, workingPair(
          use_pInitial=false,
          use_stateLimiter=true,
          type_isotherm=TransHeat.Internals.Types.Isotherm.Inverse,
          type_AdsorptionEnthalpy=TransHeat.Internals.Types.AdsorptionEnthalpy.Bonding,

          use_state_pT=false,
          calculate_caloric_properties=true));

      annotation (experiment(StartTime=2, StopTime=20));
    end Test_H2O_Silicagel123_Henninger;

    model Test_H2O_Silicagel123_Schawe
      "Test model for working pair H2O / Silicagel 123, published by Schawe (1999)"
      extends partialTester(redeclare final model WorkingPair =
            H2O_Silicagel123_Schawe, workingPair(
          use_pInitial=false,
          use_stateLimiter=true,
          type_isotherm=TransHeat.Internals.Types.Isotherm.Inverse,
          type_AdsorptionEnthalpy=TransHeat.Internals.Types.AdsorptionEnthalpy.Bonding,

          use_state_pT=false,
          calculate_caloric_properties=true));

      annotation (experiment(StartTime=2, StopTime=20));
    end Test_H2O_Silicagel123_Schawe;

    model H2O_Silicagel123_Henninger
      "H2O / Silicagel 123, measured by Henninger (2020)"
      extends partialVolumetricWorkingPair(
        final c={0.391281246025161e-3,150.046558488528e3,-99.0176385679672e3,
            0.0117762579561623e-3},
        redeclare final model CharCurve =
            Media.Function.SingleComponent.Equilibrium.VolumetricApproach.CharCurve_Arctan_Summary,
        use_CharCurveLimiter=true,
        A_min=0,
        W_max=(c[1]/Modelica.Constants.pi*(Modelica.Math.atan(-c[2]/c[3]) +
            Modelica.Constants.pi/2) + c[4]),
        dT=0.1);

    equation
       //
       // Check form of characteristic curve
       //
      if type_isotherm == Internals.Types.Isotherm.Classical then
         //
         // Classical form of characteristic curve: W(A)
         //
        W =
          Media.Function.SingleComponent.Equilibrium.VolumetricApproach.CharCurve_Arctan(
          A_eff, c) "Specific volume of adsorbat";
        dh_bond = if calculate_caloric_properties then -A + T_adsorpt*
          beta_adsorpt*W/
          Media.Function.SingleComponent.Equilibrium.VolumetricApproach.CharCurve_Arctan__dWdA(
          A_eff, c) else -1 "Bonding enthalpy";

       else
         //
         // Inverse form of characteristic curve: A(W)
         //
        A =
          Media.Function.SingleComponent.Equilibrium.VolumetricApproach.CharCurve_Arctan_inverse(
          W_eff, c) "Adsorption potential";
        dh_bond = if calculate_caloric_properties then -A + T_adsorpt*
          beta_adsorpt*W*
          Media.Function.SingleComponent.Equilibrium.VolumetricApproach.CharCurve_Arctan__dAdW(
          W_eff, c) else -1 "Bonding enthalpy";

       end if;

    end H2O_Silicagel123_Henninger;

    model H2O_Silicagel123_Schawe
      "H2O / Silicagel 123, published by Schawe (1999)"
      extends partialVolumetricWorkingPair(
        final c={5.072313e-4,1.305531e5,-8.492403e4,4.128962e-6},
        redeclare final model CharCurve =
            Media.Function.SingleComponent.Equilibrium.VolumetricApproach.CharCurve_Arctan_Summary,
        use_CharCurveLimiter=true,
        A_min=0,
        W_max=(c[1]/Modelica.Constants.pi*(Modelica.Math.atan(-c[2]/c[3]) +
            Modelica.Constants.pi/2) + c[4]),
        dT=0.1);

    equation
       //
       // Check form of characteristic curve
       //
      if type_isotherm == Internals.Types.Isotherm.Classical then
         //
         // Classical form of characteristic curve: W(A)
         //
        W =
          Media.Function.SingleComponent.Equilibrium.VolumetricApproach.CharCurve_Arctan(
          A_eff, c) "Specific volume of adsorbat";
        dh_bond = if calculate_caloric_properties then -A + T_adsorpt*
          beta_adsorpt*W/
          Media.Function.SingleComponent.Equilibrium.VolumetricApproach.CharCurve_Arctan__dWdA(
          A_eff, c) else -1 "Bonding enthalpy";

       else
         //
         // Inverse form of characteristic curve: A(W)
         //
        A =
          Media.Function.SingleComponent.Equilibrium.VolumetricApproach.CharCurve_Arctan_inverse(
          W_eff, c) "Adsorption potential";
        dh_bond = if calculate_caloric_properties then -A + T_adsorpt*
          beta_adsorpt*W*
          Media.Function.SingleComponent.Equilibrium.VolumetricApproach.CharCurve_Arctan__dAdW(
          W_eff, c) else -1 "Bonding enthalpy";

       end if;

    end H2O_Silicagel123_Schawe;

    partial model partialVolumetricWorkingPair
      "Base model for working pairs using volumetric approach (e.g. Dubinin)"
      extends partialWorkingPair;

      //
      // Definition of parameters
      //
      parameter Real[:] c={3.466e-4, 3.094e5, -9.765e4, 7.312e-7}
        "Coefficients for characteristic curve"
        annotation(Dialog(tab = "General", group = "General"));

      parameter Modelica.SIunits.SpecificEnergy AInitial = 1e5
        "Initial value for adsorption potential"
        annotation(Dialog(group = "Initialisation", tab = "Initialisation"));
      parameter Modelica.SIunits.SpecificVolume WInitial = 5e-5
        "Initial value for specific volume of adsorbate"
        annotation(Dialog(group = "Initialisation", tab = "Initialisation"));

      parameter Boolean use_CharCurveLimiter = true
        "= true, if limiter is used for characteristic curve (e.g., A and W)"
        annotation(Dialog(group = "Numerics", tab = "Advanced"));
      parameter Modelica.SIunits.SpecificEnergy A_min = 0
        "Minimal adsorption Potential"
        annotation(Dialog(tab = "Advanced", group = "Limits",
          enable = use_CharCurveLimiter));
      parameter Modelica.SIunits.SpecificVolume W_max = 1e-4
        "Maximal specific volume of adsorbate"
        annotation(Dialog(tab = "Advanced", group = "Limits",
          enable = use_CharCurveLimiter));

      //
      // Definition of models
      //
      replaceable model CharCurve =
        Media.Function.SingleComponent.Equilibrium.VolumetricApproach.CharCurve_Arctan_Summary
        constrainedby
        Media.Function.SingleComponent.BaseClasses.partialCharCurve_Summary
        "Equilibrium model that is required if adsorption enthalpy is calculated
    by Clausius-Clapeyron approach"
        annotation(Dialog(tab = "General", group = "General"));

      //
      // Instantiation of models
      //
    protected
      CharCurve charCurve_mdT(
        final type_charCurve=Internals.Types.Isotherm.Inverse,
        final c=c,
        final beta_adsorpt=0,
        final A_input=0,
        final AInitial=AInitial,
        final WInitial=WInitial,
        final calculate_dh_bond=false,
        final T_adsorpt=(1-dT)*T_adsorpt,
        final W_input=if use_CharCurveLimiter then noEvent(min(x_adsorpt/
            adsorpt_ClausiusClapeyron_mdT.VLE.d_l, W_max)) else x_adsorpt/
            adsorpt_ClausiusClapeyron_mdT.VLE.d_l) if not
        type_AdsorptionEnthalpy == Internals.Types.AdsorptionEnthalpy.Bonding
        "Functions of characteristic curve calculated for x_adsorpt and (1-dT)*T_adsorpt"
        annotation (Placement(transformation(extent={{-40,-90},{-20,-70}})));

      CharCurve charCurve_pdT(
        final type_charCurve=Internals.Types.Isotherm.Inverse,
        final c=c,
        final beta_adsorpt=0,
        final A_input=0,
        final AInitial=AInitial,
        final WInitial=WInitial,
        final calculate_dh_bond=false,
        final T_adsorpt=(1+dT)*T_adsorpt,
        final W_input=if use_CharCurveLimiter then noEvent(min(x_adsorpt/
            adsorpt_ClausiusClapeyron_pdT.VLE.d_l, W_max)) else x_adsorpt/
            adsorpt_ClausiusClapeyron_pdT.VLE.d_l) if not
        type_AdsorptionEnthalpy == Internals.Types.AdsorptionEnthalpy.Bonding
        "Functions of characteristic curve calculated for x_adsorpt and (1+dT)*T_adsorpt"
        annotation (Placement(transformation(extent={{22,-90},{42,-70}})));

      //
      // Definition of media models
      //
    protected
      TILMedia.VLEFluid_dT adsorpt_ClausiusClapeyron_mdT(
        final vleFluidType=vleType,
        final computeTransportProperties=false,
        final computeSurfaceTension=false,
        final computeVLEAdditionalProperties=true,
        final d=adsorpt.VLE.d_l,
        final T=(1-dT)*T_adsorpt) if type_AdsorptionEnthalpy==
        Internals.Types.AdsorptionEnthalpy.ClausiusClapeyron
        "Fluid properties of adsorpt for x_adsorpt and (1-dT)*T_adsorpt"
        annotation (Placement(transformation(extent={{-40,-60},{-20,-40}})));

      TILMedia.VLEFluid_dT adsorpt_ClausiusClapeyron_pdT(
        final vleFluidType=vleType,
        final computeTransportProperties=false,
        final computeSurfaceTension=false,
        final computeVLEAdditionalProperties=true,
        final d=adsorpt.VLE.d_l,
        final T=(1+dT)*T_adsorpt) if type_AdsorptionEnthalpy==
        Internals.Types.AdsorptionEnthalpy.ClausiusClapeyron
        "Fluid properties of adsorpt for x_adsorpt and (1+dT)*T_adsorpt"
        annotation (Placement(transformation(extent={{20,-60},{40,-40}})));

      //
      // Definition of variables
      //
    public
       Modelica.SIunits.SpecificEnergy A(start=AInitial)
         "Adsorption potential";
       Modelica.SIunits.SpecificVolume W(start=WInitial)
         "Specific volume of adsorbate";

    protected
       Modelica.SIunits.SpecificEnergy A_eff(start=AInitial)
         "Limited adsorption potential";
       Modelica.SIunits.SpecificVolume W_eff(start=WInitial)
         "Limited specific volume of adsorbat";

      //
      // Definition of internal variables
      //
    protected
      Modelica.Blocks.Interfaces.RealInput beta_adsorpt_dlT(final unit="1/K")=
        adsorpt.VLEAdditional.beta_l if not use_state_pT or not
        calculate_caloric_properties
        "Liquid isobaric expansion coefficient of adsorpt calculated by state dlT";
      Modelica.Blocks.Interfaces.RealInput beta_adsorpt_pT(final unit="1/K")=
        sorptive.VLEAdditional.beta_l if use_state_pT and
        calculate_caloric_properties
        "Liquid isobaric expansion coefficient of adsorpt calculated by state pT";
      Modelica.Blocks.Interfaces.RealOutput beta_adsorpt(final unit="1/K")
        "Liquid isobaric expansion coefficient of adsorpt";

      Modelica.Blocks.Interfaces.RealInput h_l_adsorpt_dlT(final unit="J/kg")=
        adsorpt.VLE.h_l if not use_state_pT or not calculate_caloric_properties
        "Liquid specific enthalpy of adsorpt calculated by state dlT";
      Modelica.Blocks.Interfaces.RealInput h_l_adsorpt_pT(final unit="J/kg")=
        sorptive.VLE.h_l if use_state_pT and calculate_caloric_properties
        "Liquid specific enthalpy of adsorpt calculated by state pT";
      Modelica.Blocks.Interfaces.RealOutput h_l_adsorpt(final unit="J/kg")
        "Liquid specific enthalpy of adsorpt";

      Modelica.Blocks.Interfaces.RealInput dh_ads_Bonding(final unit="J/kg")=
        Media.Function.SingleComponent.AdsorptionEnthalpy.dhAds_Bonding(
                                                                  h_sorptive,
        h_adsorpt) if type_AdsorptionEnthalpy == Internals.Types.AdsorptionEnthalpy.Bonding
        "Specific enthalpy of adsorption calculated with specific bonding enthalpy";
      Modelica.Blocks.Interfaces.RealInput dh_ads_ClausiusClapeyron(final unit=
            "J/kg")=
        Media.Function.SingleComponent.AdsorptionEnthalpy.dhAds_ClausiusClapeyron_num(
        R_adsorpt,
        adsorpt_ClausiusClapeyron_mdT.p*exp(-charCurve_mdT.A_output/R_adsorpt/((1
           - dT)*T_adsorpt)),
        adsorpt_ClausiusClapeyron_pdT.p*exp(-charCurve_pdT.A_output/R_adsorpt/((1
           + dT)*T_adsorpt)),
        (1 - dT)*T_adsorpt,
        (1 + dT)*T_adsorpt) if not type_AdsorptionEnthalpy == Internals.Types.AdsorptionEnthalpy.Bonding
        "Specific enthalpy of adsorption calculated with Clausius-Clapeyron approach";
       Modelica.Blocks.Interfaces.RealOutput dh_ads_int(final unit="J/kg")
         "Specific enthalpy of adsorption used for internal calculations";

    equation
      //
      // Connections required for correct usesage of conditional removed variables
      //
      connect(beta_adsorpt,beta_adsorpt_dlT);
      connect(beta_adsorpt,beta_adsorpt_pT);
      connect(h_l_adsorpt,h_l_adsorpt_dlT);
      connect(h_l_adsorpt,h_l_adsorpt_pT);
      connect(dh_ads_int,dh_ads_Bonding);
      connect(dh_ads_int,dh_ads_ClausiusClapeyron);

      //
      // Calculate internal energies
      //
      u_adsorpt = if calculate_caloric_properties then
        h_adsorpt - p_adsorpt/adsorpt.VLE.d_l else -1
        "Internal energy of adsorpt";
      dudT_x = if calculate_caloric_properties then
        c_sorbent + x_adsorpt*cp_l_adsorpt else -1
        "Derivative of internal energy of adsorpt wrt temperature at x_adsorpt=const.";

      //
      // Calculate specific enthalpies
      //
      h_adsorpt = if calculate_caloric_properties then
        (if type_AdsorptionEnthalpy==Internals.Types.AdsorptionEnthalpy.Bonding then
        h_l_adsorpt + dh_bond else h_sorptive - dh_ads) else -1
        "Calculation of specific enthalpy of adsorpt depending on calculation-approach";

      dh_ads = if calculate_caloric_properties then
        dh_ads_int else -1
        "Calculation of specific enthalpy of adsorption";

      //
      // Calculate volumetric specific variables
      //
      p_adsorpt = adsorpt.p * exp(-A/R_adsorpt/T_adsorpt)
        "Equilibrium pressure of adsorpt";
      W = x_adsorpt/adsorpt.VLE.d_l
        "Specific volume of adsorbat";

      //
      // Limit specific volume of adsorbat and adsorption potential if necessary
      //
      A_eff = if use_CharCurveLimiter then noEvent(max(A, A_min)) else A
        "Limited adsorption potential";
      W_eff = if use_CharCurveLimiter then noEvent(min(W, W_max)) else W
        "Limited specific volume of adsorbat";

    end partialVolumetricWorkingPair;

    model Test_H2O_AQSOAZ02_Goldsworthy
      "Test model for working pair H2O / AQSOA Z02 published by Goldsworthy (2014)"
      extends partialTester(redeclare final model WorkingPair =
            H2O_AQSOAZ02_Goldsworthy, workingPair(
          use_pInitial=false,
          use_stateLimiter=true,
          type_isotherm=Internals.Types.Isotherm.Inverse,
          type_AdsorptionEnthalpy=TransHeat.Internals.Types.AdsorptionEnthalpy.ClausiusClapeyron,

          use_state_pT=false,
          calculate_caloric_properties=true,
          dT=0.1,
          A_min=Modelica.Constants.small,
          W_max=(workingPair.c[1]/Modelica.Constants.pi*(Modelica.Math.atan(
              Modelica.Constants.small - workingPair.c[2]/workingPair.c[3]) +
              Modelica.Constants.pi/2) + workingPair.c[4])));

      annotation (experiment(StopTime=20));
    end Test_H2O_AQSOAZ02_Goldsworthy;

    model H2O_AQSOAZ02_Goldsworthy
      "H2O / AQSOA Z02, published by Goldsworthy (2014)"
      extends Media_RS.partialVolumetricWorkingPair(
        final c={3.466e-4,3.094e5,-9.765e4,7.312e-7},
        redeclare final model CharCurve =
            Media.Function.SingleComponent.Equilibrium.VolumetricApproach.CharCurve_Arctan_Summary,
        use_CharCurveLimiter=true,
        A_min=0,
        W_max=(c[1]/Modelica.Constants.pi*(Modelica.Math.atan(-c[2]/c[3]) +
            Modelica.Constants.pi/2) + c[4]),
        dT=0.1);

    equation
       //
       // Check form of characteristic curve
       //
      if type_isotherm == Internals.Types.Isotherm.Classical then
         //
         // Classical form of characteristic curve: W(A)
         //
        W =
          Media.Function.SingleComponent.Equilibrium.VolumetricApproach.CharCurve_Arctan(
          A_eff, c) "Specific volume of adsorbat";
        dh_bond = if calculate_caloric_properties then -A + T_adsorpt*
          beta_adsorpt*W/
          Media.Function.SingleComponent.Equilibrium.VolumetricApproach.CharCurve_Arctan__dWdA(
          A_eff, c) else -1 "Bonding enthalpy";

       else
         //
         // Inverse form of characteristic curve: A(W)
         //
        A =
          Media.Function.SingleComponent.Equilibrium.VolumetricApproach.CharCurve_Arctan_inverse(
          W_eff, c) "Adsorption potential";
        dh_bond = if calculate_caloric_properties then -A + T_adsorpt*
          beta_adsorpt*W*
          Media.Function.SingleComponent.Equilibrium.VolumetricApproach.CharCurve_Arctan__dAdW(
          W_eff, c) else -1 "Bonding enthalpy";

       end if;

    end H2O_AQSOAZ02_Goldsworthy;

    model test_N2_Zeolite13X_Dantas_Gas
      "Test model for working pair N2 / Zeolite 13X published by Dantas (2011)"
      extends partialTester_gas(
        redeclare final model WorkingPair = N2_Zeolite13X_Dantas_Gas,
        workingPair(calculate_caloric_properties=true, type_isotherm=Internals.Types.Isotherm.Inverse),

        sim(redeclare Media.TILMediaDefinition.Gas.TILMedia_N2 gasType1));

      annotation (experiment(StopTime=0.5));
    end test_N2_Zeolite13X_Dantas_Gas;

    model N2_Zeolite13X_Dantas_Gas
      "N2 / Zeolite 13X, published by Dantas (2011)"
      extends partialSurfaceWorkingPair_Gas(                  dT=1e-2);

      //
      // Definition of paramters
      //
      final parameter Real[4] c={3.08*0.0140067, 0.869, 0.882e-4/(1e5), -17.19e3}
        "Coefficients for Toth isotherm (qm, n, K0, DHads)";

    equation
      //
      // Check form of isotherm
      //
      if type_isotherm == Internals.Types.Isotherm.Classical then
        //
        // Classical form (i.e. x(p,T))
        //
        x_adsorpt =
          Media.Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm(
          p_adsorpt, {c[1]*c[3]*Modelica.Math.exp(-c[4]/Modelica.Constants.R/
          T_adsorpt),c[3]*Modelica.Math.exp(-c[4]/Modelica.Constants.R/T_adsorpt),
          c[2]}) "Calculate equlibrium loading of adsorpt";

      else
        //
        // Inverse form (i.e. p(x,T))
        //
        p_adsorpt =
          Media.Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm_inverse(
          x_adsorpt, {c[1]*c[3]*Modelica.Math.exp(-c[4]/Modelica.Constants.R/
          T_adsorpt),c[3]*Modelica.Math.exp(-c[4]/Modelica.Constants.R/T_adsorpt),
          c[2]}) "Calculate equlibrium pressure of adsorpt";

      end if;

      //
      // Calculate pressures used for calculation of adsorption enthalpy
      //
      if calculate_caloric_properties then
        //
        // Calculate pressures for Clausius-Clapyeron approach
        //
        p_mdT =
          Media.Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm_inverse(
          x_adsorpt, {c[1]*c[3]*Modelica.Math.exp(-c[4]/Modelica.Constants.R/
          T_mdT),c[3]*Modelica.Math.exp(-c[4]/Modelica.Constants.R/T_mdT),c[2]}) "Calculate equlibrium pressure of adsorpt that is required for calculation
       of adsorption enthalpy";
        p_pdT =
          Media.Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm_inverse(
          x_adsorpt, {c[1]*c[3]*Modelica.Math.exp(-c[4]/Modelica.Constants.R/
          T_pdT),c[3]*Modelica.Math.exp(-c[4]/Modelica.Constants.R/T_pdT),c[2]}) "Calculate equlibrium pressure of adsorpt that is required for calculation
       of adsorption enthalpy";

        dp_mdT_dT_mdT =
          Media.Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm_inverse__dpdT(
            x_adsorpt,
            {c[1]*c[3]*Modelica.Math.exp(-c[4]/Modelica.Constants.R/T_mdT),c[3]*
            Modelica.Math.exp(-c[4]/Modelica.Constants.R/T_mdT),c[2]},
            {c[1]*c[3]*Modelica.Math.exp(-c[4]/Modelica.Constants.R/T_mdT)*c[4]/
            Modelica.Constants.R/T_mdT^2,c[3]*Modelica.Math.exp(-c[4]/Modelica.Constants.R
            /T_mdT)*c[4]/Modelica.Constants.R/T_mdT^2,0}) "Calculate derivative of saturation pressure of adsorpt calculated at 
       x_adsorpt and T_mdT wrt T_mdT";
        dp_pdT_dT_pdT =
          Media.Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm_inverse__dpdT(
            x_adsorpt,
            {c[1]*c[3]*Modelica.Math.exp(-c[4]/Modelica.Constants.R/T_pdT),c[3]*
            Modelica.Math.exp(-c[4]/Modelica.Constants.R/T_pdT),c[2]},
            {c[1]*c[3]*Modelica.Math.exp(-c[4]/Modelica.Constants.R/T_pdT)*c[4]/
            Modelica.Constants.R/T_pdT^2,c[3]*Modelica.Math.exp(-c[4]/Modelica.Constants.R
            /T_pdT)*c[4]/Modelica.Constants.R/T_pdT^2,0}) "Calculate derivative of saturation pressure of adsorpt calculated at 
       x_adsorpt and T_pdT wrt T_pdT";

      else
        //
        // Set dummy values
        //
        p_mdT = 0
          "Calculate equlibrium pressure of adsorpt that is required for calculation
       of adsorption enthalpy";
        p_pdT = 0
          "Calculate equlibrium pressure of adsorpt that is required for calculation
       of adsorption enthalpy";

        dp_mdT_dT_mdT = 0
          "Calculate derivative of saturation pressure of adsorpt calculated at 
       x_adsorpt and T_mdT wrt T_mdT";
        dp_pdT_dT_pdT = 0
          "Calculate derivative of saturation pressure of adsorpt calculated at 
       x_adsorpt and T_pdT wrt T_pdT";

      end if;

    end N2_Zeolite13X_Dantas_Gas;

    model Test_H2O_AQSOAZ02_Goldsworthy_SorpLib
      "Test model for working pair H2O / AQSOA Z02 published by Goldsworthy (2014)"
      extends partialTester(redeclare final model WorkingPair =
            Media_RS.H2O_AQSOAZ02_Goldsworthy, workingPair(
          use_pInitial=false,
          use_stateLimiter=true,
          calculate_caloric_properties=true,
          type_isotherm=Internals.Types.Isotherm.Classical,
          use_state_pT=false,
          type_AdsorptionEnthalpy=Internals.Types.AdsorptionEnthalpy.Bonding));

      //
      // Definition of models
      //
      SorpLib.Media.AdsorbentAdsorbate.AQSOAZ02WaterGoldsworthy workingPair_SorpLib(
        final x=x,
        final T=T,
        abortion=SorpLib.Internals.Types.Abortion.Off,
        characteristicCurve=SorpLib.Internals.Types.CharacteristicCurve.Classical)
        "Working pair as modelld with SorpLib library"
        annotation (Placement(transformation(extent={{-10,-70},{10,-50}})));

      //
      // Definition of variables
      //
      Real diff_p = workingPair.p_adsorpt - workingPair_SorpLib.p
        "Difference of calculated equilibrium pressure";
      Real diff_h_adsorpt = workingPair.h_adsorpt - workingPair_SorpLib.h_ads
        "Difference of calculated specific enthalpy of adsorpt";
      Real diff_u_adsorpt = workingPair.u_adsorpt - workingPair_SorpLib.u_ads
        "Difference of calculated specific internal energy of adsorpt";
      Real diff_dudT_adsorpt = workingPair.dudT_x - workingPair_SorpLib.dudT_x
        "Difference of calculated derivative of specific internal energy with
    respect to temperature of adsorpt";

      annotation (experiment(StopTime=20));
    end Test_H2O_AQSOAZ02_Goldsworthy_SorpLib;

    model test_CO2_Zeolite13X_Dantas_Gas
      "Test model for working pair CO2 / Zeolite 13X published by Dantas (2011)"
      extends partialTester_gas(
        redeclare final model WorkingPair = CO2_Zeolite13X_Dantas_Gas,
        workingPair(
          calculate_caloric_properties=true,
          type_isotherm=Internals.Types.Isotherm.Inverse,
          gasType=sim.gasType1),
        sim(redeclare Media.TILMediaDefinition.Gas.TILMedia_CO2 gasType1));

      annotation (experiment(StopTime=10));
    end test_CO2_Zeolite13X_Dantas_Gas;

    model test_H2O_Zeolite5A_Wang_Gas
      "Test model for working pair H2O / Zeolite 5A published by Wang (2009)"
      extends partialTester_gas(
        redeclare final model WorkingPair = H2O_Zeolite5A_Wang_Gas,
        workingPair(type_isotherm=Internals.Types.Isotherm.Inverse),
        sim(redeclare Media.TILMediaDefinition.Gas.TILMedia_H2O gasType1));

      annotation (experiment(StopTime=20));
    end test_H2O_Zeolite5A_Wang_Gas;

    model test_EtOH_Silicagel_LambertEtAl_Toth
      "Test model for working pair EtOH / Silicagel, measured by Lambrecht et al. (1931) and fitted by Postweiler (2020)"
      extends partialTester(
        redeclare final model WorkingPair = EtOH_Silicagel_LambertEtAl_Toth,
        workingPair(
          use_state_pT=true,
          p_min(displayUnit="Pa"),
          type_isotherm=TransHeat.Internals.Types.Isotherm.Inverse),
        sim(redeclare TILMedia.VLEFluidTypes.TILMedia_Ethanol vleFluidType1));

      annotation (experiment(StopTime=15));
    end test_EtOH_Silicagel_LambertEtAl_Toth;

    model test_N2_ActivatedCarbon_Dantas_Gas
      "Test model for working pair N2 / Activated Carbon published by Dantas (2011)"
      extends partialTester_gas(
        redeclare final model WorkingPair = N2_ActivatedCarbon_Dantas_Gas,
        workingPair(calculate_caloric_properties=true, type_isotherm=Internals.Types.Isotherm.Inverse),

        sim(redeclare Media.TILMediaDefinition.Gas.TILMedia_N2 gasType1));

      annotation (experiment(StopTime=10));
    end test_N2_ActivatedCarbon_Dantas_Gas;

    model N2_ActivatedCarbon_Dantas_Gas
      "N2 / Activated Carbon, published by Dantas (2011)"
      extends partialSurfaceWorkingPair_Gas(                  dT=1e-2);

      //
      // Definition of paramters
      //
      final parameter Real[4] c={9.74*0.02801348, 0.518, 6.91e-5/(1e5), -16.31e3}
        "Coefficients for Toth isotherm (qm, n, K0, DHads)";

    equation
      //
      // Check form of isotherm
      //
      if type_isotherm == Internals.Types.Isotherm.Classical then
        //
        // Classical form (i.e. x(p,T))
        //
        x_adsorpt =
          Media.Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm(
          p_adsorpt, {c[1]*c[3]*Modelica.Math.exp(-c[4]/Modelica.Constants.R/
          T_adsorpt),c[3]*Modelica.Math.exp(-c[4]/Modelica.Constants.R/T_adsorpt),
          c[2]}) "Calculate equlibrium loading of adsorpt";

      else
        //
        // Inverse form (i.e. p(x,T))
        //
        p_adsorpt =
          Media.Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm_inverse(
          x_adsorpt, {c[1]*c[3]*Modelica.Math.exp(-c[4]/Modelica.Constants.R/
          T_adsorpt),c[3]*Modelica.Math.exp(-c[4]/Modelica.Constants.R/T_adsorpt),
          c[2]}) "Calculate equlibrium pressure of adsorpt";

      end if;

      //
      // Calculate pressures used for calculation of adsorption enthalpy
      //
      if calculate_caloric_properties then
        //
        // Calculate pressures for Clausius-Clapyeron approach
        //
        p_mdT =
          Media.Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm_inverse(
          x_adsorpt, {c[1]*c[3]*Modelica.Math.exp(-c[4]/Modelica.Constants.R/
          T_mdT),c[3]*Modelica.Math.exp(-c[4]/Modelica.Constants.R/T_mdT),c[2]}) "Calculate equlibrium pressure of adsorpt that is required for calculation
       of adsorption enthalpy";
        p_pdT =
          Media.Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm_inverse(
          x_adsorpt, {c[1]*c[3]*Modelica.Math.exp(-c[4]/Modelica.Constants.R/
          T_pdT),c[3]*Modelica.Math.exp(-c[4]/Modelica.Constants.R/T_pdT),c[2]}) "Calculate equlibrium pressure of adsorpt that is required for calculation
       of adsorption enthalpy";

        dp_mdT_dT_mdT =
          Media.Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm_inverse__dpdT(
            x_adsorpt,
            {c[1]*c[3]*Modelica.Math.exp(-c[4]/Modelica.Constants.R/T_mdT),c[3]*
            Modelica.Math.exp(-c[4]/Modelica.Constants.R/T_mdT),c[2]},
            {c[1]*c[3]*Modelica.Math.exp(-c[4]/Modelica.Constants.R/T_mdT)*c[4]/
            Modelica.Constants.R/T_mdT^2,c[3]*Modelica.Math.exp(-c[4]/Modelica.Constants.R
            /T_mdT)*c[4]/Modelica.Constants.R/T_mdT^2,0}) "Calculate derivative of saturation pressure of adsorpt calculated at 
       x_adsorpt and T_mdT wrt T_mdT";
        dp_pdT_dT_pdT =
          Media.Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm_inverse__dpdT(
            x_adsorpt,
            {c[1]*c[3]*Modelica.Math.exp(-c[4]/Modelica.Constants.R/T_pdT),c[3]*
            Modelica.Math.exp(-c[4]/Modelica.Constants.R/T_pdT),c[2]},
            {c[1]*c[3]*Modelica.Math.exp(-c[4]/Modelica.Constants.R/T_pdT)*c[4]/
            Modelica.Constants.R/T_pdT^2,c[3]*Modelica.Math.exp(-c[4]/Modelica.Constants.R
            /T_pdT)*c[4]/Modelica.Constants.R/T_pdT^2,0}) "Calculate derivative of saturation pressure of adsorpt calculated at 
       x_adsorpt and T_pdT wrt T_pdT";

      else
        //
        // Set dummy values
        //
        p_mdT = 0
          "Calculate equlibrium pressure of adsorpt that is required for calculation
       of adsorption enthalpy";
        p_pdT = 0
          "Calculate equlibrium pressure of adsorpt that is required for calculation
       of adsorption enthalpy";

        dp_mdT_dT_mdT = 0
          "Calculate derivative of saturation pressure of adsorpt calculated at 
       x_adsorpt and T_mdT wrt T_mdT";
        dp_pdT_dT_pdT = 0
          "Calculate derivative of saturation pressure of adsorpt calculated at 
       x_adsorpt and T_pdT wrt T_pdT";

      end if;

    end N2_ActivatedCarbon_Dantas_Gas;

    model CO2_Zeolite13X_Dantas_Gas
      "CO2 / Zeolite 13X, published by Dantas (2011)"
      extends partialSurfaceWorkingPair_Gas(                  dT=1e-2);

      //
      // Definition of paramters
      //
      final parameter Real[4] c={5.09*0.04409, 0.429, 4.305e-4/(1e5), -29.38e3}
        "Coefficients for Toth isotherm (qm, n, K0, DHads)";

    equation
      //
      // Check form of isotherm
      //
      if type_isotherm == Internals.Types.Isotherm.Classical then
        //
        // Classical form (i.e. x(p,T))
        //
        x_adsorpt =
          Media.Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm(
          p_adsorpt, {c[1]*c[3]*Modelica.Math.exp(-c[4]/Modelica.Constants.R/
          T_adsorpt),c[3]*Modelica.Math.exp(-c[4]/Modelica.Constants.R/T_adsorpt),
          c[2]}) "Calculate equlibrium loading of adsorpt";

      else
        //
        // Inverse form (i.e. p(x,T))
        //
        p_adsorpt =
          Media.Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm_inverse(
          x_adsorpt, {c[1]*c[3]*Modelica.Math.exp(-c[4]/Modelica.Constants.R/
          T_adsorpt),c[3]*Modelica.Math.exp(-c[4]/Modelica.Constants.R/T_adsorpt),
          c[2]}) "Calculate equlibrium pressure of adsorpt";

      end if;

      //
      // Calculate pressures used for calculation of adsorption enthalpy
      //
      if calculate_caloric_properties then
        //
        // Calculate pressures for Clausius-Clapyeron approach
        //
        p_mdT =
          Media.Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm_inverse(
          x_adsorpt, {c[1]*c[3]*Modelica.Math.exp(-c[4]/Modelica.Constants.R/
          T_mdT),c[3]*Modelica.Math.exp(-c[4]/Modelica.Constants.R/T_mdT),c[2]}) "Calculate equlibrium pressure of adsorpt that is required for calculation
       of adsorption enthalpy";
        p_pdT =
          Media.Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm_inverse(
          x_adsorpt, {c[1]*c[3]*Modelica.Math.exp(-c[4]/Modelica.Constants.R/
          T_pdT),c[3]*Modelica.Math.exp(-c[4]/Modelica.Constants.R/T_pdT),c[2]}) "Calculate equlibrium pressure of adsorpt that is required for calculation
       of adsorption enthalpy";

        dp_mdT_dT_mdT =
          Media.Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm_inverse__dpdT(
            x_adsorpt,
            {c[1]*c[3]*Modelica.Math.exp(-c[4]/Modelica.Constants.R/T_mdT),c[3]*
            Modelica.Math.exp(-c[4]/Modelica.Constants.R/T_mdT),c[2]},
            {c[1]*c[3]*Modelica.Math.exp(-c[4]/Modelica.Constants.R/T_mdT)*c[4]/
            Modelica.Constants.R/T_mdT^2,c[3]*Modelica.Math.exp(-c[4]/Modelica.Constants.R
            /T_mdT)*c[4]/Modelica.Constants.R/T_mdT^2,0}) "Calculate derivative of saturation pressure of adsorpt calculated at 
       x_adsorpt and T_mdT wrt T_mdT";
        dp_pdT_dT_pdT =
          Media.Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm_inverse__dpdT(
            x_adsorpt,
            {c[1]*c[3]*Modelica.Math.exp(-c[4]/Modelica.Constants.R/T_pdT),c[3]*
            Modelica.Math.exp(-c[4]/Modelica.Constants.R/T_pdT),c[2]},
            {c[1]*c[3]*Modelica.Math.exp(-c[4]/Modelica.Constants.R/T_pdT)*c[4]/
            Modelica.Constants.R/T_pdT^2,c[3]*Modelica.Math.exp(-c[4]/Modelica.Constants.R
            /T_pdT)*c[4]/Modelica.Constants.R/T_pdT^2,0}) "Calculate derivative of saturation pressure of adsorpt calculated at 
       x_adsorpt and T_pdT wrt T_pdT";

      else
        //
        // Set dummy values
        //
        p_mdT = 0
          "Calculate equlibrium pressure of adsorpt that is required for calculation
       of adsorption enthalpy";
        p_pdT = 0
          "Calculate equlibrium pressure of adsorpt that is required for calculation
       of adsorption enthalpy";

        dp_mdT_dT_mdT = 0
          "Calculate derivative of saturation pressure of adsorpt calculated at 
       x_adsorpt and T_mdT wrt T_mdT";
        dp_pdT_dT_pdT = 0
          "Calculate derivative of saturation pressure of adsorpt calculated at 
       x_adsorpt and T_pdT wrt T_pdT";

      end if;

    end CO2_Zeolite13X_Dantas_Gas;

    model CO2_Zeolite5A_Wang_Gas "CO2 / Zeolite 5A, published by Wang (2009)"
      extends partialSurfaceWorkingPair_Gas(                  dT=1e-2);

      //
      // Definition of paramters
      //
      final parameter Real[5] c={9.875e-10*0.044091,6.761e-11,5.625e3,
        2.700e-1,-2.002e1}
        "Coefficients for Toth isotherm (a0, b0, E, t0, c)";

    equation
      //
      // Check form of isotherm
      //
      if type_isotherm == Internals.Types.Isotherm.Classical then
        //
        // Classical form (i.e. x(p,T))
        //
        x_adsorpt =
          Media.Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm(
          p_adsorpt, {c[1]*Modelica.Math.exp(c[3]/T_adsorpt),c[2]*
          Modelica.Math.exp(c[3]/T_adsorpt),c[4] + c[5]/T_adsorpt})
          "Calculate equlibrium loading of adsorpt";

      else
        //
        // Inverse form (i.e. p(x,T))
        //
        p_adsorpt =
          Media.Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm_inverse(
          x_adsorpt, {c[1]*Modelica.Math.exp(c[3]/T_adsorpt),c[2]*
          Modelica.Math.exp(c[3]/T_adsorpt),c[4] + c[5]/T_adsorpt})
          "Calculate equlibrium pressure of adsorpt";

      end if;

      //
      // Calculate pressures used for calculation of adsorption enthalpy
      //
      if calculate_caloric_properties then
        //
        // Calculate pressures for Clausius-Clapyeron approach
        //
        p_mdT =
          Media.Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm_inverse(
          x_adsorpt, {c[1]*Modelica.Math.exp(c[3]/T_mdT),c[2]*Modelica.Math.exp(c[
          3]/T_mdT),c[4] + c[5]/T_mdT}) "Calculate equlibrium pressure of adsorpt that is required for calculation
       of adsorption enthalpy";
        p_pdT =
          Media.Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm_inverse(
          x_adsorpt, {c[1]*Modelica.Math.exp(c[3]/T_pdT),c[2]*Modelica.Math.exp(c[
          3]/T_pdT),c[4] + c[5]/T_pdT}) "Calculate equlibrium pressure of adsorpt that is required for calculation
       of adsorption enthalpy";

        dp_mdT_dT_mdT =
          Media.Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm_inverse__dpdT(
            x_adsorpt,
            {c[1]*Modelica.Math.exp(c[3]/T_mdT),c[2]*Modelica.Math.exp(c[3]/T_mdT),
            c[4] + c[5]/T_mdT},
            {-c[1]*Modelica.Math.exp(c[3]/T_mdT)*c[3]/T_mdT^2,-c[2]*
            Modelica.Math.exp(c[3]/T_mdT)*c[3]/T_mdT^2,-c[5]/T_mdT^2}) "Calculate derivative of saturation pressure of adsorpt calculated at 
       x_adsorpt and T_mdT wrt T_mdT";
        dp_pdT_dT_pdT =
          Media.Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm_inverse__dpdT(
            x_adsorpt,
            {c[1]*Modelica.Math.exp(c[3]/T_pdT),c[2]*Modelica.Math.exp(c[3]/T_pdT),
            c[4] + c[5]/T_pdT},
            {-c[1]*Modelica.Math.exp(c[3]/T_pdT)*c[3]/T_pdT^2,-c[2]*
            Modelica.Math.exp(c[3]/T_pdT)*c[3]/T_pdT^2,-c[5]/T_pdT^2}) "Calculate derivative of saturation pressure of adsorpt calculated at 
       x_adsorpt and T_pdT wrt T_pdT";

      else
        //
        // Set dummy values
        //
        p_mdT = 0
          "Calculate equlibrium pressure of adsorpt that is required for calculation
       of adsorption enthalpy";
        p_pdT = 0
          "Calculate equlibrium pressure of adsorpt that is required for calculation
       of adsorption enthalpy";

        dp_mdT_dT_mdT = 0
          "Calculate derivative of saturation pressure of adsorpt calculated at 
       x_adsorpt and T_mdT wrt T_mdT";
        dp_pdT_dT_pdT = 0
          "Calculate derivative of saturation pressure of adsorpt calculated at 
       x_adsorpt and T_pdT wrt T_pdT";

      end if;

    end CO2_Zeolite5A_Wang_Gas;

    model test_CO2_ActivatedCarbon_Dantas_Gas
      "Test model for working pair CO2 / Activated Carbon published by Dantas (2011)"
      extends partialTester_gas(
        redeclare final model WorkingPair = CO2_ActivatedCarbon_Dantas_Gas,
        workingPair(
          calculate_caloric_properties=true,
          type_isotherm=Internals.Types.Isotherm.Inverse,
          gasType=sim.gasType1),
        sim(redeclare Media.TILMediaDefinition.Gas.TILMedia_CO2 gasType1));

      annotation (experiment(StopTime=10));
    end test_CO2_ActivatedCarbon_Dantas_Gas;

    model CO2_ActivatedCarbon_Dantas_Gas
      "CO2 / Activated Carbon, published by Dantas (2011)"
      extends partialSurfaceWorkingPair_Gas(                  dT=1e-2);

      //
      // Definition of paramters
      //
      final parameter Real[4] c={10.05*0.04409, 0.678, 7.62e-5/(1e5), -21.84e3}
        "Coefficients for Toth isotherm (qm, n, K0, DHads)";

    equation
      //
      // Check form of isotherm
      //
      if type_isotherm == Internals.Types.Isotherm.Classical then
        //
        // Classical form (i.e. x(p,T))
        //
        x_adsorpt =
          Media.Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm(
          p_adsorpt, {c[1]*c[3]*Modelica.Math.exp(-c[4]/Modelica.Constants.R/
          T_adsorpt),c[3]*Modelica.Math.exp(-c[4]/Modelica.Constants.R/T_adsorpt),
          c[2]}) "Calculate equlibrium loading of adsorpt";

      else
        //
        // Inverse form (i.e. p(x,T))
        //
        p_adsorpt =
          Media.Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm_inverse(
          x_adsorpt, {c[1]*c[3]*Modelica.Math.exp(-c[4]/Modelica.Constants.R/
          T_adsorpt),c[3]*Modelica.Math.exp(-c[4]/Modelica.Constants.R/T_adsorpt),
          c[2]}) "Calculate equlibrium pressure of adsorpt";

      end if;

      //
      // Calculate pressures used for calculation of adsorption enthalpy
      //
      if calculate_caloric_properties then
        //
        // Calculate pressures for Clausius-Clapyeron approach
        //
        p_mdT =
          Media.Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm_inverse(
          x_adsorpt, {c[1]*c[3]*Modelica.Math.exp(-c[4]/Modelica.Constants.R/
          T_mdT),c[3]*Modelica.Math.exp(-c[4]/Modelica.Constants.R/T_mdT),c[2]}) "Calculate equlibrium pressure of adsorpt that is required for calculation
       of adsorption enthalpy";
        p_pdT =
          Media.Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm_inverse(
          x_adsorpt, {c[1]*c[3]*Modelica.Math.exp(-c[4]/Modelica.Constants.R/
          T_pdT),c[3]*Modelica.Math.exp(-c[4]/Modelica.Constants.R/T_pdT),c[2]}) "Calculate equlibrium pressure of adsorpt that is required for calculation
       of adsorption enthalpy";

        dp_mdT_dT_mdT =
          Media.Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm_inverse__dpdT(
            x_adsorpt,
            {c[1]*c[3]*Modelica.Math.exp(-c[4]/Modelica.Constants.R/T_mdT),c[3]*
            Modelica.Math.exp(-c[4]/Modelica.Constants.R/T_mdT),c[2]},
            {c[1]*c[3]*Modelica.Math.exp(-c[4]/Modelica.Constants.R/T_mdT)*c[4]/
            Modelica.Constants.R/T_mdT^2,c[3]*Modelica.Math.exp(-c[4]/Modelica.Constants.R
            /T_mdT)*c[4]/Modelica.Constants.R/T_mdT^2,0}) "Calculate derivative of saturation pressure of adsorpt calculated at 
       x_adsorpt and T_mdT wrt T_mdT";
        dp_pdT_dT_pdT =
          Media.Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm_inverse__dpdT(
            x_adsorpt,
            {c[1]*c[3]*Modelica.Math.exp(-c[4]/Modelica.Constants.R/T_pdT),c[3]*
            Modelica.Math.exp(-c[4]/Modelica.Constants.R/T_pdT),c[2]},
            {c[1]*c[3]*Modelica.Math.exp(-c[4]/Modelica.Constants.R/T_pdT)*c[4]/
            Modelica.Constants.R/T_pdT^2,c[3]*Modelica.Math.exp(-c[4]/Modelica.Constants.R
            /T_pdT)*c[4]/Modelica.Constants.R/T_pdT^2,0}) "Calculate derivative of saturation pressure of adsorpt calculated at 
       x_adsorpt and T_pdT wrt T_pdT";

      else
        //
        // Set dummy values
        //
        p_mdT = 0
          "Calculate equlibrium pressure of adsorpt that is required for calculation
       of adsorption enthalpy";
        p_pdT = 0
          "Calculate equlibrium pressure of adsorpt that is required for calculation
       of adsorption enthalpy";

        dp_mdT_dT_mdT = 0
          "Calculate derivative of saturation pressure of adsorpt calculated at 
       x_adsorpt and T_mdT wrt T_mdT";
        dp_pdT_dT_pdT = 0
          "Calculate derivative of saturation pressure of adsorpt calculated at 
       x_adsorpt and T_pdT wrt T_pdT";

      end if;

    end CO2_ActivatedCarbon_Dantas_Gas;

    model H2O_Zeolite5A_Wang_Gas "H2O / Zeolite 5A, published by Wang (2009)"
      extends partialSurfaceWorkingPair_Gas(                  dT=1e-2);

      //
      // Definition of paramters
      //
      final parameter Real[5] c={1.106e-11*0.01802,4.714e-13,9.955e3,
        3.548e-1,-5.114e1}
        "Coefficients for Toth isotherm (a0, b0, E, t0, c)";

      //
      // Einzufügende Änderungen: Ableitungen können sauber analytisch eingebunden werden!
      //
      Real dp_dT=
          Media.Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm_inverse__dpdT(
          x_adsorpt,
          {c[1]*Modelica.Math.exp(c[3]/T_adsorpt),c[2]*Modelica.Math.exp(c[3]/
            T_adsorpt),c[4] + c[5]/T_adsorpt},
          {-c[1]*Modelica.Math.exp(c[3]/T_adsorpt)*c[3]/T_adsorpt^2,-c[2]*
            Modelica.Math.exp(c[3]/T_adsorpt)*c[3]/T_adsorpt^2,-c[5]/T_adsorpt^2});

      Real ddp_dT_dT= (dp_pdT_dT_pdT-dp_mdT_dT_mdT)/(2*dT);

      Real test_dh_ads = R_adsorpt * T_adsorpt^2 / p_adsorpt *dp_dT;

      Real test_ddh_ads_dT = R_adsorpt * (
        2*T_adsorpt/p_adsorpt * dp_dT +
        T_adsorpt^2 *(-1) / p_adsorpt^2 * dp_dT^2 +
        T_adsorpt^2 / p_adsorpt * ddp_dT_dT);

    equation
      //
      // Check form of isotherm
      //
      if type_isotherm == Internals.Types.Isotherm.Classical then
        //
        // Classical form (i.e. x(p,T))
        //
        x_adsorpt =
          Media.Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm(
          p_adsorpt, {c[1]*Modelica.Math.exp(c[3]/T_adsorpt),c[2]*
          Modelica.Math.exp(c[3]/T_adsorpt),c[4] + c[5]/T_adsorpt})
          "Calculate equlibrium loading of adsorpt";

      else
        //
        // Inverse form (i.e. p(x,T))
        //
        p_adsorpt =
          Media.Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm_inverse(
          x_adsorpt, {c[1]*Modelica.Math.exp(c[3]/T_adsorpt),c[2]*
          Modelica.Math.exp(c[3]/T_adsorpt),c[4] + c[5]/T_adsorpt})
          "Calculate equlibrium pressure of adsorpt";

      end if;

      //
      // Calculate pressures used for calculation of adsorption enthalpy
      //
      if calculate_caloric_properties then
        //
        // Calculate pressures for Clausius-Clapyeron approach
        //
        p_mdT =
          Media.Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm_inverse(
          x_adsorpt, {c[1]*Modelica.Math.exp(c[3]/T_mdT),c[2]*Modelica.Math.exp(c[
          3]/T_mdT),c[4] + c[5]/T_mdT}) "Calculate equlibrium pressure of adsorpt that is required for calculation
       of adsorption enthalpy";
        p_pdT =
          Media.Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm_inverse(
          x_adsorpt, {c[1]*Modelica.Math.exp(c[3]/T_pdT),c[2]*Modelica.Math.exp(c[
          3]/T_pdT),c[4] + c[5]/T_pdT}) "Calculate equlibrium pressure of adsorpt that is required for calculation
       of adsorption enthalpy";

        dp_mdT_dT_mdT =
          Media.Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm_inverse__dpdT(
            x_adsorpt,
            {c[1]*Modelica.Math.exp(c[3]/T_mdT),c[2]*Modelica.Math.exp(c[3]/T_mdT),
            c[4] + c[5]/T_mdT},
            {-c[1]*Modelica.Math.exp(c[3]/T_mdT)*c[3]/T_mdT^2,-c[2]*
            Modelica.Math.exp(c[3]/T_mdT)*c[3]/T_mdT^2,-c[5]/T_mdT^2}) "Calculate derivative of saturation pressure of adsorpt calculated at 
       x_adsorpt and T_mdT wrt T_mdT";
        dp_pdT_dT_pdT =
          Media.Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm_inverse__dpdT(
            x_adsorpt,
            {c[1]*Modelica.Math.exp(c[3]/T_pdT),c[2]*Modelica.Math.exp(c[3]/T_pdT),
            c[4] + c[5]/T_pdT},
            {-c[1]*Modelica.Math.exp(c[3]/T_pdT)*c[3]/T_pdT^2,-c[2]*
            Modelica.Math.exp(c[3]/T_pdT)*c[3]/T_pdT^2,-c[5]/T_pdT^2}) "Calculate derivative of saturation pressure of adsorpt calculated at 
       x_adsorpt and T_pdT wrt T_pdT";

      else
        //
        // Set dummy values
        //
        p_mdT = 0
          "Calculate equlibrium pressure of adsorpt that is required for calculation
       of adsorption enthalpy";
        p_pdT = 0
          "Calculate equlibrium pressure of adsorpt that is required for calculation
       of adsorption enthalpy";

        dp_mdT_dT_mdT = 0
          "Calculate derivative of saturation pressure of adsorpt calculated at 
       x_adsorpt and T_mdT wrt T_mdT";
        dp_pdT_dT_pdT = 0
          "Calculate derivative of saturation pressure of adsorpt calculated at 
       x_adsorpt and T_pdT wrt T_pdT";

      end if;

    end H2O_Zeolite5A_Wang_Gas;

    partial model partialSurfaceWorkingPair_Gas
      "Base model for working pairs using surface approach (e.g. Langmuir) and gas media models"
      extends partialWorkingPair_Gas(                  final
          type_AdsorptionEnthalpy=Internals.Types.AdsorptionEnthalpy.ClausiusClapeyron);

      //
      // Definition of variables
      //
    protected
      Modelica.SIunits.Pressure p_mdT
        "Saturation pressure of adsorpt calculated at x_adsorpt and T_adsorpt-dT";
      Modelica.SIunits.Pressure p_pdT
        "Saturation pressuree of adsorpt calculated at x_adsorpt and T_adsorpt+dT";

      Real dp_mdT_dT_mdT
        "Derivative of saturation pressure of adsorpt calculated at x_adsorpt and
    T_mdT wrt T_mdT";
      Real dp_pdT_dT_pdT
        "Derivative of saturation pressure of adsorpt calculated at x_adsorpt and
    T_pdT wrt T_pdT";

      Modelica.SIunits.Temperature T_mdT = T_adsorpt-dT
        "Saturation temperature of adsorpt: T_adsorpt-dT";
      Modelica.SIunits.Temperature T_pdT = T_adsorpt+dT
        "Saturation temperature of adsorpt: T_adsorpt+dT";

      Real dT_mdT_dT(unit="1/K") = 1
        "Derivative of saturation temperature of adsorpt T_mdT wrt T_adsorpt";
      Real dT_pdT_dT(unit="1/K") = 1
        "Derivative of saturation temperature of adsorpt T_pdT wrt T_adsorpt";

    equation
      //
      // Calculate internal energies
      //
      u_adsorpt = if calculate_caloric_properties then
        h_adsorpt else -1
        "Internal energy of adsorpt: Neglect '-p_adsorpt * v_adsorpt' (overcritical)";
      dudT_x = if calculate_caloric_properties then
        c_sorbent + x_adsorpt*(cp_sorptive - 0*ddh_ads_dT)
        else -1
        "Derivative of internal energy of adsorpt wrt temperature at x_adsorpt=const.";

      ddh_ads_dT = if calculate_caloric_properties then
        Media.Function.SingleComponent.AdsorptionEnthalpy.dhAds_ClausiusClapeyron_ddhAdsdT_num(
          R_adsorpt,
          p_mdT,
          p_pdT,
          T_mdT,
          T_pdT,
          dp_mdT_dT_mdT*dT_mdT_dT,
          dp_pdT_dT_pdT*dT_pdT_dT,
          dT_mdT_dT,
          dT_pdT_dT) else -1
        "Derivative of adsorption enthalpy wrt temperature at x_adsorpt=const.";

      //
      // Calculate specific enthalpies
      //
      h_adsorpt = if calculate_caloric_properties then
        h_sorptive - dh_ads else -1
        "Calculation of specific enthalpy of adsorpt";

      dh_bond = -1
        "Calculation of specific enthalpy of bonding";
      dh_ads = if calculate_caloric_properties then
        Media.Function.SingleComponent.AdsorptionEnthalpy.dhAds_ClausiusClapeyron_num(
          R_adsorpt,
          p_mdT,
          p_pdT,
          T_mdT,
          T_pdT) else -1 "Calculation of specific enthalpy of adsorption";

    end partialSurfaceWorkingPair_Gas;

    model EtOH_Silicagel_LambertEtAl_Toth
      "EtOH / Silicagel, measured by Lambrecht et al. (1931) and fitted by Postweiler (2020)"
      extends partialSurfaceWorkingPair(                  dT=0.0001);

      //
      // Definition of paramters
      //
      final parameter Real[8] c={0.046068,
                                 13.9321418,
                                 0.107163327,
                                 274,
                                 9.99908103e-6,
                                 6521.87167,
                                 0.101370042,
                                 7.63194185e-7}
        "Coefficients for Toth isotherm (M, q0, kappa, T0, b0, Q, t0, alpha)";

    equation
      //
      // Check form of isotherm
      //
      if type_isotherm == Internals.Types.Isotherm.Classical then
        //
        // Classical form (i.e. x(p,T))
        //
        x_adsorpt =
          Media.Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm(
          p_adsorpt, {c[1]*(c[2]*Modelica.Math.exp(c[3]*(1 - c[4]/T_adsorpt)))*(c[
          5]*Modelica.Math.exp(c[6]/T_adsorpt)),c[5]*Modelica.Math.exp(c[6]/
          T_adsorpt),c[7] + c[8]*(1 - c[4]/T_adsorpt)})
          "Calculate equlibrium loading of adsorpt";

      else
        //
        // Inverse form (i.e. p(x,T))
        //
        p_adsorpt =
          Media.Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm_inverse(
          x_adsorpt, {c[1]*(c[2]*Modelica.Math.exp(c[3]*(1 - c[4]/T_adsorpt)))*(c[
          5]*Modelica.Math.exp(c[6]/T_adsorpt)),c[5]*Modelica.Math.exp(c[6]/
          T_adsorpt),c[7] + c[8]*(1 - c[4]/T_adsorpt)})
          "Calculate equlibrium pressure of adsorpt";

      end if;

      //
      // Calculate pressures used for calculation of adsorption enthalpy
      //
      if calculate_caloric_properties then
        //
        // Calculate pressures for Clausius-Clapyeron approach
        //
        p_mdT =
          Media.Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm_inverse(
          x_adsorpt, {c[1]*(c[2]*Modelica.Math.exp(c[3]*(1 - c[4]/T_mdT)))*(c[5]*
          Modelica.Math.exp(c[6]/T_mdT)),c[5]*Modelica.Math.exp(c[6]/T_mdT),c[7]
           + c[8]*(1 - c[4]/T_mdT)}) "Calculate equlibrium pressure of adsorpt that is required for calculation
       of adsorption enthalpy";
        p_pdT =
          Media.Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm_inverse(
          x_adsorpt, {c[1]*(c[2]*Modelica.Math.exp(c[3]*(1 - c[4]/T_pdT)))*(c[5]*
          Modelica.Math.exp(c[6]/T_pdT)),c[5]*Modelica.Math.exp(c[6]/T_pdT),c[7]
           + c[8]*(1 - c[4]/T_pdT)}) "Calculate equlibrium pressure of adsorpt that is required for calculation
       of adsorption enthalpy";

      else
        //
        // Set dummy values
        //
        p_mdT = 0
          "Calculate equlibrium pressure of adsorpt that is required for calculation
       of adsorption enthalpy";
        p_pdT = 0
          "Calculate equlibrium pressure of adsorpt that is required for calculation
       of adsorption enthalpy";

      end if;

    end EtOH_Silicagel_LambertEtAl_Toth;

    partial model partialWorkingPair_Gas
      "Base model for all working pairs using gas media models"

      //
      // Definition of inputs
      //
      input Real x_adsorpt(unit="kg/kg", start=1e-4)
        "Water mass fraction in kg_adsorpt/kg_sorbent"
        annotation(Dialog(tab = "General", group = "Inputs"));
      input Modelica.SIunits.Temperature T_adsorpt
        "Temperature of adsorpt"
        annotation(Dialog(tab = "General", group = "Inputs"));

      //
      // Definition of parameters
      //
      parameter Modelica.SIunits.SpecificHeatCapacity c_sorbent = 1000
        "Constant heat capacity of sorbent"
        annotation(Dialog(tab = "General", group = "Sorbens"));

      parameter Boolean use_pInitial = false
        "= true, if initial value for pressure is used for calculations"
        annotation(Dialog(group = "General", tab = "Initialisation"));
      parameter Modelica.SIunits.Pressure pInitial = 5000
        "Initial value for adsorpt pressure"
        annotation(Dialog(group = "Initialisation", tab = "Initialisation",
          enable = use_pInitial));

      parameter TILMedia.GasTypes.BaseGas
        gasType = sim.gasType1
        "VLE type"
        annotation(Dialog(tab = "SIM", group = "SIM"),choices(
                   choice = sim.gasType1 "Gas 1 as defined in SIM",
                   choice = sim.gasType2 "Gas 2 as defined in SIM",
                   choice = sim.gasType3 "Gas 3 as defined in SIM"));

      parameter Boolean calculate_caloric_properties=true
        "= true, if caloric properties (e.g. u_adsorpt, h_adsorpt, ...) are calculated"
        annotation (Dialog(tab="Advanced", group="General"));
      parameter Internals.Types.Isotherm type_isotherm=
        Internals.Types.Isotherm.Classical
        "Form of isotherm"
        annotation (Dialog(tab="Advanced", group="General"));

      parameter Boolean use_stateLimiter = true
        "= true, if limiter is used for pressure of media object *_pT"
        annotation(Dialog(group = "Numerics", tab = "Advanced",
          enable = use_state_pT and calculate_caloric_properties));

      parameter Internals.Types.AdsorptionEnthalpy type_AdsorptionEnthalpy=
        Internals.Types.AdsorptionEnthalpy.Bonding
        "Calculation approach for adsorption enthalpy"
        annotation(Dialog(tab="Advanced",group="Adsorption Enthalpy",
                   enable=calculate_caloric_properties));
      parameter Real dT(unit="1") = 0.01
        "Infinitesimale change of temperature for calculation of adsorption enthalpy
    with Clausius-Clapeyron approach: T_adsorpt-dT and T_adsorpt+dT"
        annotation(Dialog(tab="Advanced",group="Adsorption Enthalpy",
          enable = (type_AdsorptionEnthalpy==
          Internals.Types.AdsorptionEnthalpy.ClausiusClapeyron)
          and calculate_caloric_properties));

      parameter Modelica.SIunits.Pressure p_min = 10
        "Minimal pressure used as state variable for *_pT media models"
        annotation(Dialog(tab = "Advanced", group = "Limits",
          enable = use_state_pT and calculate_caloric_properties and use_stateLimiter));

      //
      // Definition of system information manager
      //
    protected
      outer TIL.SystemInformationManager sim
        "System information manager"
         annotation(Placement(transformation(extent={{80,80},{100,100}},
                                                                      rotation=0)));

      //
      // Definition of media models
      //
    public
      TILMedia.Gas_pT sorptive(
        final gasType=gasType,
        final computeTransportProperties=false,
        final p= if use_stateLimiter then noEvent(max(p_min, p_adsorpt))
          else p_adsorpt,
        final T=T_adsorpt)
        "Fluid properties of sorptive"
        annotation (Placement(transformation(extent={{-10,30},{10,50}})));

      //
      // Definition of variables
      //
      Modelica.SIunits.SpecificEnthalpy h_adsorpt
        "Specific enthalpy of adsorpt";

      Modelica.SIunits.SpecificEnthalpy dh_bond
        "Bonding enthalpy";
      Modelica.SIunits.SpecificEnthalpy dh_ads
        "Adsorption enthalpy";
      Real ddh_ads_dT(unit="J/(kg.K)")
        "Derivative of adsorption enthalpy wrt temperature";

      final Modelica.SIunits.SpecificHeatCapacity R_adsorpt=
        Modelica.Constants.R/sorptive.M
        "Specific gas constant of adsorpt";

      //
      // Definition of outputs
      //
      output Modelica.SIunits.Pressure p_adsorpt(start=500)
        "Pressure of adsorpt"
        annotation(Dialog(tab = "General", group = "Outputs", enable = false));
      output Modelica.SIunits.SpecificInternalEnergy u_adsorpt
        "Internal energy of adsorpt"
        annotation(Dialog(tab = "General", group = "Outputs", enable = false));
      output Real dudT_x(unit="J/(kg.K)")
        "Partial derivative of u_adsorbat wrt T at constant x_adsorpt"
        annotation(Dialog(tab = "General", group = "Outputs", enable = false));

      //
      // Definition of internal variables
      //
    protected
      Modelica.Blocks.Interfaces.RealInput cp_sorptive_calcProp(final unit="J/(kg.K)")=
        sorptive.cp if calculate_caloric_properties
        "Specific heat capacity of sorptive";
      Modelica.Blocks.Interfaces.RealInput cp_sorptive_notCalcProp(final unit="J/(kg.K)")=
        -1 if not calculate_caloric_properties
        "Specific heat capacity of sorptive";
      Modelica.Blocks.Interfaces.RealOutput cp_sorptive(final unit="J/(kg.K)")
        "Specific heat capacity of sorptive depending on calculation-approach";

      Modelica.Blocks.Interfaces.RealInput h_sorptive_calcProp(final unit="J/kg")=
        sorptive.h if calculate_caloric_properties
        "Specific enthalpy of sorptive";
      Modelica.Blocks.Interfaces.RealInput h_sorptive_notCalcProp(final unit="J/kg")=
        -1 if not calculate_caloric_properties
        "Specific enthalpy of sorptive";
    public
      Modelica.Blocks.Interfaces.RealOutput h_sorptive(final unit="J/kg")
        "Specific enthalpy of sorptive depending on calculation-approach"
        annotation(Dialog(tab = "General", group = "Outputs", enable = false));

    initial equation
      //
      // Check if start values are required
      //
      if use_pInitial then
        p_adsorpt = pInitial;
      end if;

    equation
      //
      // Connections required for correct usesage of conditional removed variables
      //
      connect(cp_sorptive,cp_sorptive_calcProp);
      connect(cp_sorptive,cp_sorptive_notCalcProp);
      connect(h_sorptive,h_sorptive_calcProp);
      connect(h_sorptive,h_sorptive_notCalcProp);

      //
      // Annotations
      //
      annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
              Ellipse(
              extent={{-100,100},{100,-100}},
              lineColor={0,0,0},
              fillColor={217,67,180},
              fillPattern=FillPattern.Solid), Text(
              extent={{-80,80},{80,-80}},
              lineColor={0,0,0},
              fillColor={217,67,180},
              fillPattern=FillPattern.Solid,
              textString="WP")}), Diagram(coordinateSystem(preserveAspectRatio=false),
            graphics={                                             Line(
              points={{0,20},{0,-20}},
              color={0,0,0},
              arrow={Arrow.Open,Arrow.Open}), Text(
              extent={{-20,10},{20,-10}},
              lineColor={0,0,0},
              textString="Equilibrium",
              origin={-10,0},
              rotation=90),
            Rectangle(extent={{-60,-30},{60,-60}}, lineColor={0,0,0}),
            Text(
              extent={{-60,-30},{60,-60}},
              lineColor={0,0,0},
              textString="Adsorbate")}));
    end partialWorkingPair_Gas;

    model H2O_Silicagel_LambertEtAl_Toth
      "H2O / Silicagel, measured by Lambrecht et al. (1931) and fitted by Postweiler (2020)"
      extends partialSurfaceWorkingPair(                  dT=0.0001);

      //
      // Definition of paramters
      //
      final parameter Real[8] c={0.018015,
                                 22.54842241457792,
                                 -3.279692381400645,
                                 274,
                                 4.030856793652395e-11,
                                 5028.074785958699,
                                 1,
                                 7.212267157959195}
        "Coefficients for Toth isotherm (M, q0, kappa, T0, b0, Q, t0, alpha)";

    equation
      //
      // Check form of isotherm
      //
      if type_isotherm == Internals.Types.Isotherm.Classical then
        //
        // Classical form (i.e. x(p,T))
        //
        x_adsorpt =
          Media.Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm(
          p_adsorpt, {c[1]*(c[2]*Modelica.Math.exp(c[3]*(1 - c[4]/T_adsorpt)))*(c[
          5]*Modelica.Math.exp(c[6]/T_adsorpt)),c[5]*Modelica.Math.exp(c[6]/
          T_adsorpt),c[7] + c[8]*(1 - c[4]/T_adsorpt)})
          "Calculate equlibrium loading of adsorpt";

      else
        //
        // Inverse form (i.e. p(x,T))
        //
        p_adsorpt =
          Media.Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm_inverse(
          x_adsorpt, {c[1]*(c[2]*Modelica.Math.exp(c[3]*(1 - c[4]/T_adsorpt)))*(c[
          5]*Modelica.Math.exp(c[6]/T_adsorpt)),c[5]*Modelica.Math.exp(c[6]/
          T_adsorpt),c[7] + c[8]*(1 - c[4]/T_adsorpt)})
          "Calculate equlibrium pressure of adsorpt";

      end if;

      //
      // Calculate pressures used for calculation of adsorption enthalpy
      //
      if calculate_caloric_properties then
        //
        // Calculate pressures for Clausius-Clapyeron approach
        //
        p_mdT =
          Media.Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm_inverse(
          x_adsorpt, {c[1]*(c[2]*Modelica.Math.exp(c[3]*(1 - c[4]/T_mdT)))*(c[5]*
          Modelica.Math.exp(c[6]/T_mdT)),c[5]*Modelica.Math.exp(c[6]/T_mdT),c[7]
           + c[8]*(1 - c[4]/T_mdT)}) "Calculate equlibrium pressure of adsorpt that is required for calculation
       of adsorption enthalpy";
        p_pdT =
          Media.Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm_inverse(
          x_adsorpt, {c[1]*(c[2]*Modelica.Math.exp(c[3]*(1 - c[4]/T_pdT)))*(c[5]*
          Modelica.Math.exp(c[6]/T_pdT)),c[5]*Modelica.Math.exp(c[6]/T_pdT),c[7]
           + c[8]*(1 - c[4]/T_pdT)}) "Calculate equlibrium pressure of adsorpt that is required for calculation
       of adsorption enthalpy";

      else
        //
        // Set dummy values
        //
        p_mdT = 0
          "Calculate equlibrium pressure of adsorpt that is required for calculation
       of adsorption enthalpy";
        p_pdT = 0
          "Calculate equlibrium pressure of adsorpt that is required for calculation
       of adsorption enthalpy";

      end if;

    end H2O_Silicagel_LambertEtAl_Toth;

    model test_H2O_Silicagel_LambertEtAl_Toth
      "Test model for working pair H2O / Silicagel, measured by Lambrecht et al. (1931) and fitted by Postweiler (2020)"
      extends partialTester(
        redeclare final model WorkingPair =
            Media_RS.H2O_Silicagel_LambertEtAl_Toth,
        workingPair(
          use_state_pT=true,
          p_min(displayUnit="Pa"),
          type_isotherm=TransHeat.Internals.Types.Isotherm.Inverse),
        sim(redeclare TILMedia.VLEFluidTypes.TILMedia_Water vleFluidType1));

      annotation (experiment(StopTime=15));
    end test_H2O_Silicagel_LambertEtAl_Toth;

    model Test_EtOH_Silicagel_LambertEtAl
      "Test model for working pair H2O / Silicagel 123, measured by Henninger (2020)"
      extends partialTester(
        redeclare final model WorkingPair = EtOH_Silicagel_LambertEtAl,
        workingPair(
          use_pInitial=false,
          use_stateLimiter=true,
          type_isotherm=TransHeat.Internals.Types.Isotherm.Inverse,
          type_AdsorptionEnthalpy=Internals.Types.AdsorptionEnthalpy.ClausiusClapeyron,

          use_state_pT=true,
          calculate_caloric_properties=true),
        sim(redeclare TILMedia.VLEFluidTypes.TILMedia_Ethanol vleFluidType1));

      annotation (experiment(StartTime=2, StopTime=20));
    end Test_EtOH_Silicagel_LambertEtAl;

    model test_H2O_Zeolite5A_Wang
      "Test model for working pair H2O / Zeolite 5A published by Wang (2009)"
      extends partialTester(redeclare final model WorkingPair =
            H2O_Zeolite5A_Wang, workingPair(use_state_pT=true, type_isotherm=
              Internals.Types.Isotherm.Inverse));

      annotation (experiment(StopTime=20));
    end test_H2O_Zeolite5A_Wang;

    partial model partialTester_gas
      "Base test model for single-component working pairs unsing gas media models"
      extends Modelica.Icons.Example;

      //
      // Definition of system information manager
      //
      inner TIL.SystemInformationManager sim(redeclare replaceable
          Media.TILMediaDefinition.Gas.TILMedia_CO2
                                              gasType1)
        "System Information Manager"
        annotation (Placement(transformation(extent={{80,80},{100,100}})));

      //
      // Definition of models
      //
      replaceable model WorkingPair =
        Media_RS.partialSurfaceWorkingPair_Gas       constrainedby
        Media_RS.partialWorkingPair_Gas
         "Model of single-component working pair"
        annotation(choicesAllMatching = true);

      WorkingPair workingPair(
        final x_adsorpt=x,
        final T_adsorpt=T)
        "Working pair"
        annotation(Placement(transformation(extent={{-10,-10},{10,10}})));

      //
      // Definition of variables
      //
      Real x(unit="kg/kg")
        "Equilibrium loading";
      Modelica.SIunits.Temperature T
        "Equilibrium temperature";

    equation
      //
      // Change equilibrium properties
      //
      x = 1e-3 + 0.01*time;
      T = (273.15 + 30) + 0.25*time^2;

    end partialTester_gas;

    partial model partialTester
      "Base test model for single-component working pairs"
      extends Modelica.Icons.Example;

      //
      // Definition of system information manager
      //
      inner TIL.SystemInformationManager sim(redeclare replaceable
        TILMedia.VLEFluidTypes.TILMedia_Water vleFluidType1)
        "System Information Manager"
        annotation (Placement(transformation(extent={{80,80},{100,100}})));

      //
      // Definition of models
      //
      replaceable model WorkingPair =
        Media_RS.partialVolumetricWorkingPair
                                     constrainedby partialWorkingPair
         "Model of single-component working pair"
        annotation(choicesAllMatching = true);

      WorkingPair workingPair(
        final x_adsorpt=x,
        final T_adsorpt=T)
        "Working pair"
        annotation(Placement(transformation(extent={{-10,-10},{10,10}})));

      //
      // Definition of variables
      //
      Real x(unit="kg/kg")
        "Equilibrium loading";
      Modelica.SIunits.Temperature T
        "Equilibrium temperature";

    equation
      //
      // Change equilibrium properties
      //
      x = 1e-3 + 0.01*time;
      T = (273.15 + 30) + 0.25*time^2;

    end partialTester;

    partial model partialSurfaceWorkingPair
      "Base model for working pairs using surface approach (e.g. Langmuir)"
      extends partialWorkingPair(                  final type_AdsorptionEnthalpy=
            Internals.Types.AdsorptionEnthalpy.ClausiusClapeyron);

      //
      // Definition of variables
      //
    protected
      Modelica.SIunits.Pressure p_mdT
        "Saturation pressure of adsorpt calculated at x_adsorpt and (1-dT)*T_adsorpt";
      Modelica.SIunits.Pressure p_pdT
        "Saturation pressuree of adsorpt calculated at x_adsorpt and (1+dT)*T_adsorpt";
      Modelica.SIunits.Temperature T_mdT = (1-dT)*T_adsorpt
        "Saturation temperature of adsorpt: (1-dT)*T_adsorpt";
      Modelica.SIunits.Temperature T_pdT = (1+dT)*T_adsorpt
        "Saturation temperature of adsorpt: (1+dT)*T_adsorpt";

    equation
      //
      // Calculate internal energies
      //
      u_adsorpt = if calculate_caloric_properties then
        h_adsorpt - p_adsorpt/adsorpt.VLE.d_l else -1
        "Internal energy of adsorpt";
      dudT_x = if calculate_caloric_properties then
        c_sorbent + x_adsorpt*cp_l_adsorpt else -1
        "Derivative of internal energy of adsorpt wrt temperature at x_adsorpt=const.";

      //
      // Calculate specific enthalpies
      //
      h_adsorpt = if calculate_caloric_properties then
        h_sorptive - dh_ads else -1
        "Calculation of specific enthalpy of adsorpt";

      dh_bond = -1
        "Calculation of specific enthalpy of bonding";
      dh_ads = if calculate_caloric_properties then
        Media.Function.SingleComponent.AdsorptionEnthalpy.dhAds_ClausiusClapeyron_num(
          R_adsorpt,
          p_mdT,
          p_pdT,
          T_mdT,
          T_pdT) else -1 "Calculation of specific enthalpy of adsorption";

    end partialSurfaceWorkingPair;

    partial model partialWorkingPair "Base model for all working pairs"

      //
      // Definition of inputs
      //
      input Real x_adsorpt(unit="kg/kg")
        "Loading in kg_adsorpt/kg_sorbent"
        annotation(Dialog(tab = "General", group = "Inputs"));
      input Modelica.SIunits.Temperature T_adsorpt
        "Temperature of adsorpt"
        annotation(Dialog(tab = "General", group = "Inputs"));

      //
      // Definition of parameters
      //
      parameter Modelica.SIunits.SpecificHeatCapacity c_sorbent = 1000
        "Constant heat capacity of sorbent"
        annotation(Dialog(tab = "General", group = "Sorbens"));

      parameter Boolean use_pInitial = false
        "= true, if initial value for pressure is used for calculations"
        annotation(Dialog(group = "General", tab = "Initialisation"));
      parameter Modelica.SIunits.Pressure pInitial = 5000
        "Initial value for adsorpt pressure"
        annotation(Dialog(group = "Initialisation", tab = "Initialisation",
          enable = use_pInitial));

      parameter TILMedia.VLEFluidTypes.BaseVLEFluid
        vleType = sim.vleFluidType1
        "VLE type"
        annotation(Dialog(tab = "SIM", group = "SIM"),choices(
                   choice = sim.liquidType1 "Liquid 1 as defined in SIM",
                   choice = sim.liquidType2 "Liquid 2 as defined in SIM",
                   choice = sim.liquidType3 "Liquid 3 as defined in SIM"));

      parameter Boolean calculate_caloric_properties=true
        "= true, if caloric properties (e.g. u_adsorpt, h_adsorpt, ...) are calculated"
        annotation (Dialog(tab="Advanced", group="General"));
      parameter Internals.Types.Isotherm type_isotherm=
        Internals.Types.Isotherm.Classical
        "Form of isotherm"
        annotation (Dialog(tab="Advanced", group="General"));

      parameter Boolean use_state_pT = false
        "= true, if sorptive is calculated by p and T (may be numerically difficult)"
        annotation(Dialog(tab="Advanced",group="State Selection",
                   enable = calculate_caloric_properties));

      parameter Boolean use_stateLimiter = true
        "= true, if limiter is used for pressure of media object *_pT"
        annotation(Dialog(group = "Numerics", tab = "Advanced",
          enable = use_state_pT and calculate_caloric_properties));

      parameter Internals.Types.AdsorptionEnthalpy type_AdsorptionEnthalpy=
        Internals.Types.AdsorptionEnthalpy.Bonding
        "Calculation approach for adsorption enthalpy"
        annotation(Dialog(tab="Advanced",group="Adsorption Enthalpy",
                   enable=calculate_caloric_properties));
      parameter Real dT(unit="1") = 0.01
        "Infinitesimale change of temperature for calculation of adsorption enthalpy
    with Clausius-Clapeyron approach: (1-dT)*T_adsorpt and (1+dT)*T_adsorpt"
        annotation(Dialog(tab="Advanced",group="Adsorption Enthalpy",
          enable = (type_AdsorptionEnthalpy==
          Internals.Types.AdsorptionEnthalpy.ClausiusClapeyron)
          and calculate_caloric_properties));

      parameter Modelica.SIunits.Pressure p_min = 10
        "Minimal pressure used as state variable for *_pT media models"
        annotation(Dialog(tab = "Advanced", group = "Limits",
          enable = use_state_pT and calculate_caloric_properties and use_stateLimiter));

      //
      // Definition of system information manager
      //
    protected
      outer TIL.SystemInformationManager sim
        "System information manager"
         annotation(Placement(transformation(extent={{80,80},{100,100}},
                                                                      rotation=0)));

      //
      // Definition of media models
      //
    public
      TILMedia.VLEFluid_pT sorptive(
        final vleFluidType=vleType,
        final computeTransportProperties=false,
        final computeSurfaceTension=false,
        final computeVLEAdditionalProperties=true,
        final p= if use_stateLimiter then noEvent(max(p_min, p_adsorpt))
          else p_adsorpt,
        final T=T_adsorpt) if
        use_state_pT and calculate_caloric_properties
        "Fluid properties of sorptive"
        annotation (Placement(transformation(extent={{-10,30},{10,50}})));

      TILMedia.VLEFluid_dT adsorpt(
        final vleFluidType=vleType,
        final computeTransportProperties=false,
        final interpolateTransportProperties=true,
        final computeSurfaceTension=false,
        final computeVLEAdditionalProperties=true,
        final d=adsorpt.VLE.d_l,
        final T=T_adsorpt)
        "Fluid properties of adsorpt"
        annotation (Placement(transformation(extent={{-10,-50},{10,-30}})));

      //
      // Definition of variables
      //
      Modelica.SIunits.SpecificEnthalpy h_adsorpt
        "Specific enthalpy of adsorpt";

      Modelica.SIunits.SpecificEnthalpy dh_bond
        "Bonding enthalpy";
      Modelica.SIunits.SpecificEnthalpy dh_ads
        "Adsorption enthalpy";

      final Modelica.SIunits.SpecificHeatCapacity R_adsorpt=
        Modelica.Constants.R/adsorpt.M
        "Specific gas constant of adsorpt";

      //
      // Definition of outputs
      //
      output Modelica.SIunits.Pressure p_adsorpt(start=50)
        "Pressure of adsorpt"
        annotation(Dialog(tab = "General", group = "Outputs", enable = false));
      output Modelica.SIunits.SpecificInternalEnergy u_adsorpt
        "Internal energy of adsorpt"
        annotation(Dialog(tab = "General", group = "Outputs", enable = false));
      output Real dudT_x(unit="J/(kg.K)")
        "Partial derivative of u_adsorbat wrt T at constant x_adsorpt"
        annotation(Dialog(tab = "General", group = "Outputs", enable = false));

      //
      // Definition of internal variables
      //
    protected
      Modelica.Blocks.Interfaces.RealInput cp_l_adsorpt_dlT(final unit="J/(kg.K)")=
        adsorpt.VLEAdditional.cp_l if not use_state_pT or not
        calculate_caloric_properties
        "Liquid specific heat capacity of adsorpt calculated by state dlT";
      Modelica.Blocks.Interfaces.RealInput cp_l_adsorpt_pT(final unit="J/(kg.K)")=
        sorptive.VLEAdditional.cp_l if use_state_pT and calculate_caloric_properties
        "Liquid specific heat capacity of adsorpt calculated by state pT";
      Modelica.Blocks.Interfaces.RealOutput cp_l_adsorpt(final unit="J/(kg.K)")
        "Liquid specific heat capacity of adsorpt depending on state-approach";

      Modelica.Blocks.Interfaces.RealInput h_sorptive_dlT(final unit="J/kg")=
        adsorpt.VLE.h_v if not use_state_pT or not calculate_caloric_properties
        "Specific enthalpy of sorptive calculated by state dlT";
      Modelica.Blocks.Interfaces.RealInput h_sorptive_pT(final unit="J/kg")=
        sorptive.h if use_state_pT and calculate_caloric_properties
        "Specific enthalpy of sorptive calculated by state pT";
    public
      Modelica.Blocks.Interfaces.RealOutput h_sorptive(final unit="J/kg")
        "Specific enthalpy of sorptive depending on state-approach"
        annotation(Dialog(tab = "General", group = "Outputs", enable = false));

    initial equation
      //
      // Check if start values are required
      //
      if use_pInitial then
        p_adsorpt = pInitial;
      end if;

    equation
      //
      // Connections required for correct usesage of conditional removed variables
      //
      connect(cp_l_adsorpt,cp_l_adsorpt_dlT);
      connect(cp_l_adsorpt,cp_l_adsorpt_pT);
      connect(h_sorptive,h_sorptive_dlT);
      connect(h_sorptive,h_sorptive_pT);

      //
      // Annotations
      //
      annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
              Ellipse(
              extent={{-100,100},{100,-100}},
              lineColor={0,0,0},
              fillColor={217,67,180},
              fillPattern=FillPattern.Solid), Text(
              extent={{-80,80},{80,-80}},
              lineColor={0,0,0},
              fillColor={217,67,180},
              fillPattern=FillPattern.Solid,
              textString="WP")}), Diagram(coordinateSystem(preserveAspectRatio=false),
            graphics={                                             Line(
              points={{0,20},{0,-20}},
              color={0,0,0},
              arrow={Arrow.Open,Arrow.Open}), Text(
              extent={{-20,10},{20,-10}},
              lineColor={0,0,0},
              textString="Equilibrium",
              origin={-10,0},
              rotation=90)}));
    end partialWorkingPair;

    model EtOH_Silicagel_LambertEtAl
      "Ethanol / Silicagel, measured by Lambert et al. (1931)"
      extends Media_RS.partialVolumetricWorkingPair(
        final c={3.93861060375288e-3,-196.515365071735e3,-79.17710003307e3,-0.0966934589192797e-3},
        redeclare final model CharCurve =
            Media.Function.SingleComponent.Equilibrium.VolumetricApproach.CharCurve_Arctan_Summary,
        use_CharCurveLimiter=true,
        A_min=0,
        W_max=(c[1]/Modelica.Constants.pi*(Modelica.Math.atan(-c[2]/c[3]) +
            Modelica.Constants.pi/2) + c[4]),
        dT=0.1);

    equation
       //
       // Check form of characteristic curve
       //
      if type_isotherm == Internals.Types.Isotherm.Classical then
         //
         // Classical form of characteristic curve: W(A)
         //
        W =
          Media.Function.SingleComponent.Equilibrium.VolumetricApproach.CharCurve_Arctan(
          A_eff, c) "Specific volume of adsorbat";
        dh_bond = if calculate_caloric_properties then -A + T_adsorpt*
          beta_adsorpt*W/
          Media.Function.SingleComponent.Equilibrium.VolumetricApproach.CharCurve_Arctan__dWdA(
          A_eff, c) else -1 "Bonding enthalpy";

       else
         //
         // Inverse form of characteristic curve: A(W)
         //
        A =
          Media.Function.SingleComponent.Equilibrium.VolumetricApproach.CharCurve_Arctan_inverse(
          W_eff, c) "Adsorption potential";
        dh_bond = if calculate_caloric_properties then -A + T_adsorpt*
          beta_adsorpt*W*
          Media.Function.SingleComponent.Equilibrium.VolumetricApproach.CharCurve_Arctan__dAdW(
          W_eff, c) else -1 "Bonding enthalpy";

       end if;

    end EtOH_Silicagel_LambertEtAl;

    model H2O_Zeolite5A_Wang "H2O / Zeolite 5A, published by Wang (2009)"
      extends Media_RS.partialSurfaceWorkingPair(
        dT=0.0001);

      //
      // Definition of paramters
      //
      final parameter Real[5] c={1.106e-11*0.01802,4.714e-13,9.955e3,
        3.548e-1,-5.114e1}
        "Coefficients for Toth isotherm (a0, b0, E, t0, c)";

    equation
      //
      // Check form of isotherm
      //
      if type_isotherm == Internals.Types.Isotherm.Classical then
        //
        // Classical form (i.e. x(p,T))
        //
        x_adsorpt =
          Media.Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm(
          p_adsorpt, {c[1]*Modelica.Math.exp(c[3]/T_adsorpt),c[2]*
          Modelica.Math.exp(c[3]/T_adsorpt),c[4] + c[5]/T_adsorpt})
          "Calculate equlibrium loading of adsorpt";

      else
        //
        // Inverse form (i.e. p(x,T))
        //
        p_adsorpt =
          Media.Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm_inverse(
          x_adsorpt, {c[1]*Modelica.Math.exp(c[3]/T_adsorpt),c[2]*
          Modelica.Math.exp(c[3]/T_adsorpt),c[4] + c[5]/T_adsorpt})
          "Calculate equlibrium pressure of adsorpt";

      end if;

      //
      // Calculate pressures used for calculation of adsorption enthalpy
      //
      if calculate_caloric_properties then
        //
        // Calculate pressures for Clausius-Clapyeron approach
        //
        p_mdT =
          Media.Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm_inverse(
          x_adsorpt, {c[1]*Modelica.Math.exp(c[3]/T_mdT),c[2]*Modelica.Math.exp(c[
          3]/T_mdT),c[4] + c[5]/T_mdT}) "Calculate equlibrium pressure of adsorpt that is required for calculation
       of adsorption enthalpy";
        p_pdT =
          Media.Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm_inverse(
          x_adsorpt, {c[1]*Modelica.Math.exp(c[3]/T_pdT),c[2]*Modelica.Math.exp(c[
          3]/T_pdT),c[4] + c[5]/T_pdT}) "Calculate equlibrium pressure of adsorpt that is required for calculation
       of adsorption enthalpy";

      else
        //
        // Set dummy values
        //
        p_mdT = 0
          "Calculate equlibrium pressure of adsorpt that is required for calculation
       of adsorption enthalpy";
        p_pdT = 0
          "Calculate equlibrium pressure of adsorpt that is required for calculation
       of adsorption enthalpy";

      end if;

    end H2O_Zeolite5A_Wang;
  end Media_RS;
end WillBeRemovedSoon;
