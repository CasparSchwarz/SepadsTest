within TransHeat.Media.VLE.GibbsExcess;
package FlashCalculation
  "Package containing models to perform falsh calculations"
extends Internals.ClassTypes.ModelPackage;
  package BaseClasses "Package containing base models"
  extends Internals.ClassTypes.PartialPackage;
    partial model partialBinaryFlash
      "Base model for all binary flash models"

      //
      // Definition of mixture
      //
      final parameter Integer no_components = 2
        "Number of components"
        annotation(Dialog(tab="General", group="Mixture"));

      parameter TILMedia.VLEFluidTypes.TILMedia_Water vleFluidType1
        "Type record of the VLE fluid of component 1"
        annotation(Dialog(tab="General", group="Mixture"));
      parameter TILMedia.VLEFluidTypes.TILMedia_Ethanol vleFluidType2
        "Type record of the VLE fluid of component 2"
        annotation(Dialog(tab="General", group="Mixture"));

      parameter Modelica.SIunits.MolarMass[no_components] M=
        {0.01801528, 0.04607}
        "Molar masses of all components"
        annotation(Dialog(tab="General", group="Mixture"));

      replaceable model ActivityModel =
        GibbsExcess.ActivityCoefficient.idealActivities
        constrainedby
        GibbsExcess.ActivityCoefficient.BaseClasses.partialActivityModel
        "Model to calculate activity coefficients"
        annotation(Dialog(tab="General", group="Vapor-Liquid-Equilibrium"),
                   __Dymola_choicesAllMatching=true);

      //
      // Definition of advanced parameters
      //
      parameter Real K_start[no_components] = fill(1, no_components)
        "Start values for K-values"
        annotation(Dialog(tab="Advanced", group="Numerics"),
                   HideResult = true);
      parameter Real q_start = 0.5
        "Start value for vaporized fraction"
        annotation(Dialog(tab="Advanced", group="Numerics"),
                   HideResult = true);

      parameter Boolean debug_assertations = false
        "For debugging: Throw assertions"
        annotation(Dialog(tab="Advanced", group="Debug"),
                   HideResult = true);

      //
      // Definition of inputs
      //
      input Modelica.SIunits.MoleFraction[no_components] z_m(start={0.5, 0.5})
        "Overall molar composition"
        annotation(Dialog(tab="General", group="Inputs"));

      //
      // Definition of variables
      //
      Modelica.SIunits.Pressure[no_components] p_sat=
        {component1_liq.VLE.p_l, component2_liq.VLE.p_l}
        "Saturation pressures";

      Real[no_components] K(min={1E-12, 1E-12}, nominal={1.5,1.5}, start=K_start)
        "K-values according to Raoult's Law";
      Real q(min=0, nominal=0.5, start=q_start)
        "Vaporized fraction of total amount of substances";

    protected
      Modelica.SIunits.SpecificVolume[no_components] v_liq=
        {1/component1_liq.VLE.d_l, 1/component2_liq.VLE.d_l}
        "Specific volumes in liquid phase";
      Modelica.SIunits.SpecificVolume[no_components] v_vap=
        {1/component1_liq.VLE.d_v, 1/component2_liq.VLE.d_v}
        "Specific volumes in vapor phase";

      Modelica.SIunits.SpecificEnthalpy[no_components] h_liq=
        {component1_liq.VLE.h_l, component2_liq.VLE.h_l}
        "Specific enthalpies in liquid phase";
      Modelica.SIunits.SpecificEnthalpy[no_components] h_vap=
        {component1_liq.VLE.h_v, component2_liq.VLE.h_v}
        "Specific enthalpies in vapor phase";

      Modelica.SIunits.SpecificInternalEnergy[no_components] u_liq=
        h_liq .- p_sat.*v_liq
        "Specific internal energies in liquid phase";
      Modelica.SIunits.SpecificInternalEnergy[no_components] u_vap=
        h_vap .- p_sat.*v_vap
        "Specific internal energies in vapor phase";

      //
      // Definition of further variables required to rearange in- and outputs
      //
      Modelica.SIunits.Pressure p_internal
        "Overall molar composition";
      Modelica.SIunits.Temperature T_internal
        "Overall molar composition";
      Modelica.SIunits.MolarVolume v_avg_m_internal
        "Average molar volume of whole system";

      Modelica.SIunits.MolarInternalEnergy u_avg_m_internal
        "Average molar internal energy of whole system";

      //
      // Definition of further variables for assertions
      //
      Modelica.SIunits.MoleFraction check_x_m = sum(x_m)
        "Sum of liquid molar fractions";
      Modelica.SIunits.MoleFraction check_y_m = sum(y_m)
        "Sum of vapor molar fractions";

      //
      // Definition of outputs
      //
    public
      output Modelica.SIunits.MoleFraction[no_components] x_m
        "Liquid molar fractions of all components"
        annotation(Dialog(tab="Outputs", group="Composition", enable=false));
      output Modelica.SIunits.MoleFraction[no_components] y_m
        "Vapor molar fractions of all components"
        annotation(Dialog(tab="Outputs", group="Composition", enable=false));

      output Modelica.SIunits.MolarVolume[no_components] v_liq_m
        "Molar volumes in liquid phase"
        annotation(Dialog(tab="Outputs", group="Thermal properties", enable=false));
      output Modelica.SIunits.MolarVolume[no_components] v_vap_m
        "Molar volumes in vapor phase"
        annotation(Dialog(tab="Outputs", group="Thermal properties", enable=false));

      output Modelica.SIunits.MolarVolume v_liq_avg_m
        "Average molar volumes in liquid phase"
        annotation(Dialog(tab="Outputs", group="Thermal properties", enable=false));
      output Modelica.SIunits.MolarVolume v_vap_avg_m
        "Average molar volumes in vapor phase"
        annotation(Dialog(tab="Outputs", group="Thermal properties", enable=false));

      output Modelica.SIunits.MolarEnthalpy[no_components] h_liq_m
        "Molar enthalpies in liquid phase"
        annotation(Dialog(tab="Outputs", group="Caloric properties", enable=false));
      output Modelica.SIunits.MolarEnthalpy[no_components] h_vap_m
        "Molar enthalpies in vapor phase"
        annotation(Dialog(tab="Outputs", group="Caloric properties", enable=false));

      output Modelica.SIunits.MolarEnthalpy h_liq_avg_m
        "Average molar enthalpies in liquid phase"
        annotation(Dialog(tab="Outputs", group="Caloric properties", enable=false));
      output Modelica.SIunits.MolarEnthalpy h_vap_avg_m
        "Average molar enthalpies in vapor phase"
        annotation(Dialog(tab="Outputs", group="Caloric properties", enable=false));

      output Modelica.SIunits.MolarInternalEnergy[no_components] u_liq_m
        "Molar internal energies in liquid phase"
        annotation(Dialog(tab="Outputs", group="Caloric properties", enable=false));
      output Modelica.SIunits.MolarInternalEnergy[no_components] u_vap_m
        "Molar internal energies in vapor phase"
        annotation(Dialog(tab="Outputs", group="Caloric properties", enable=false));

      output Modelica.SIunits.MolarInternalEnergy u_liq_avg_m
        "Average molar internal energies in liquid phase"
        annotation(Dialog(tab="Outputs", group="Caloric properties", enable=false));
      output Modelica.SIunits.MolarInternalEnergy u_vap_avg_m
        "Average molar internal energies in vapor phase"
        annotation(Dialog(tab="Outputs", group="Caloric properties", enable=false));

      output Modelica.SIunits.MolarMass M_avg
        "Average molar mass of whole system"
        annotation(Dialog(tab="Outputs", group="Overall system", enable=false));
      output Modelica.SIunits.MolarEnthalpy h_avg_m
        "Average molar enthalpy of whole system"
        annotation(Dialog(tab="Outputs", group="Overall system", enable=false));

      //
      // Definition of TILMedia models
      //
      TILMedia.VLEFluid_dT component1_liq(
        final vleFluidType=vleFluidType1,
        final computeSurfaceTension=false,
        final T=T_internal,
        final d=component1_liq.VLE.d_l)
        "Properties at saturated liquid line of first component"
        annotation (Placement(transformation(extent={{-50,-20},{-30,0}})));
      TILMedia.VLEFluid_dT component2_liq(
        final vleFluidType=vleFluidType2,
        final computeSurfaceTension=false,
        final T=T_internal,
        final d=component2_liq.VLE.d_l)
        "Properties at saturated liquid line of first component"
        annotation (Placement(transformation(extent={{30,-20},{50,0}})));

      //
      // Definition of activity model
      //
      ActivityModel activityModel(
        final T=T_internal,
        final x_m=x_m)
        "Model to calculate activity coefficients"
        annotation (Placement(transformation(extent={{-16,-16},{16,16}})));

    equation
      //
      // Assertions
      //
      if debug_assertations then
        for i in 1:no_components loop
          assert(x_m[i] >= 0, "Some liquid molar fraction is less than zero",
                 AssertionLevel.warning);
          assert(y_m[i] >= 0, "Some vapor molar fraction is less than zero",
                 AssertionLevel.warning);
        end for;

        assert(abs(1-check_x_m) < 1E-8, "Sum of liquid molar fractions is not one",
               AssertionLevel.warning);
        assert(abs(1-check_y_m) < 1E-8, "Sum of vapor molar fractions is not one",
               AssertionLevel.warning);

        assert(q <= 1 and q >= 0, "No sound solution: Overall mass fraction is bad",
               AssertionLevel.warning);
      end if;

      //
      // Use Rachford-Rice approach to calculate equilibrium compositions
      //
      K = activityModel.gamma .* p_sat ./ p_internal
        "Calculate K-values";

      0 = sum(z_m .* (K .- 1) ./ (1 .+ q .* (K .- 1)))
        "Rachefor-Rice equation to calculate fraction q that is vaporized";

      //
      // Calculate liquid and vapor molar fractions
      //
      x_m = z_m ./ (1 .+ q .* (K .- 1))
        "Liquid molar fractions";

      y_m = K .* x_m
        "Vapor molar fractions";

      //
      // Calculate thermal properties
      //
      v_liq_m = v_liq .* M
        "Molar volumes in liquid phase";
      v_vap_m = v_vap .* M
        "Molar volumes in vapor phase";

      v_liq_avg_m = sum(x_m .* v_liq_m)
        "Average molar volume in liquid phase";
      //v_vap_avg_m = Modelica.Constants.R * T_internal / p_internal
      //  "Average molar volume in vapor phase: Ideal mixture!";
      v_vap_avg_m = sum(y_m .* v_vap_m)
        "Average molar volume in vapor phase";

      //
      // Calculate caloric properties
      //
      h_liq_m = h_liq .* M
        "Molar enthalpies in liquid phase";
      h_vap_m = h_vap .* M
        "Molar enthalpies in vapor phase";

      h_liq_avg_m = sum(x_m .* h_liq_m)
        "Average molar enthalpies in liquid phase";
      h_vap_avg_m = sum(y_m .* h_vap_m)
        "Average molar enthalpies in vapor phase";

      u_liq_m = u_liq .* M
        "Molar internal energies in liquid phase";
      u_vap_m = u_vap .* M
        "Molar onternal energies in vapor phase";

      u_liq_avg_m = sum(x_m .* u_liq_m)
        "Average molar internal energy in liquid phase";
      u_vap_avg_m = sum(y_m .* u_vap_m)
        "Average molar internal energy in vapor phase";

      //
      // Calculate average values of whole system
      //
      M_avg = sum(z_m .* M)
        "Average molar mass of whole system";

      v_avg_m_internal = (1-q) * v_liq_avg_m + q * v_vap_avg_m
        "Average molar volume of whole system";

      h_avg_m = (1-q) * h_liq_avg_m + q * h_vap_avg_m
        "Average molar enthalpy of whole system";
      u_avg_m_internal = (1-q) * u_liq_avg_m + q * u_vap_avg_m
        "Average molar internal energy of whole system";

      //
      // Annotations
      //
      annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
            Rectangle(
              extent={{-110,110},{110,-112}},
              lineColor={0,0,0},
              lineThickness=1,
              fillPattern=FillPattern.Solid,
              fillColor={215,215,215}),
            Ellipse(
              extent={{-80,90},{80,-70}},
              lineColor={0,0,0},
              lineThickness=1),
            Line(
              points={{-80,10},{80,10}},
              color={0,0,0},
              thickness=1,
              smooth=Smooth.Bezier),
            Line(
              points={{-40,30},{-60,-10}},
              color={0,0,0},
              thickness=1,
              smooth=Smooth.Bezier,
              arrow={Arrow.Filled,Arrow.None}),
            Line(
              points={{40,-30},{20,30}},
              color={0,0,0},
              thickness=1,
              smooth=Smooth.Bezier,
              arrow={Arrow.Filled,Arrow.None}),
            Text(
              extent={{-56,70},{56,50}},
              lineColor={0,0,0},
              lineThickness=1,
              textStyle={TextStyle.Bold},
              textString="VLE"),
            Ellipse(
              extent={{-60,-12},{-48,-24}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{-52,2},{-40,-10}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{-46,-14},{-34,-26}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{-74,-4},{-62,-16}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{-56,-28},{-44,-40}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{-42,-28},{-30,-40}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{-46,-42},{-34,-54}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{-32,-52},{-20,-64}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{-14,-56},{-2,-68}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{-26,-40},{-14,-52}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{-12,-38},{0,-50}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{-70,-20},{-58,-32}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{-68,8},{-56,-4}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{-40,8},{-28,-4}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{-34,-4},{-22,-16}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{-28,-18},{-16,-30}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{-14,-24},{-2,-36}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{0,-48},{12,-60}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{12,-54},{24,-66}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{26,-48},{38,-60}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{14,-38},{26,-50}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{0,-30},{12,-42}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{14,-24},{26,-36}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{28,-32},{40,-44}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{42,-34},{54,-46}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{54,-24},{66,-36}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{42,-14},{54,-26}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{54,-10},{66,-22}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{66,6},{78,-6}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{50,8},{62,-4}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{38,0},{50,-12}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{14,8},{26,-4}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{30,10},{42,-2}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{22,-14},{34,-26}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{10,-4},{22,-16}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{2,-14},{14,-26}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{-14,-10},{-2,-22}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{-24,4},{-12,-8}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{-4,-2},{8,-14}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{-12,8},{0,-4}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{-56,40},{-44,28}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Solid),
            Ellipse(
              extent={{-18,82},{-6,70}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Solid),
            Ellipse(
              extent={{-10,38},{2,26}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Solid),
            Ellipse(
              extent={{30,50},{42,38}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Solid),
            Ellipse(
              extent={{42,34},{54,22}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Solid)}),                      Diagram(
            coordinateSystem(preserveAspectRatio=false)));
    end partialBinaryFlash;
  end BaseClasses;

  package Flashes "Package containing different flash models"
  extends Internals.ClassTypes.ModelPackage;
    model Flash_pTz
      "Model performing flash calculation based on p, T, and z_m"
      extends BaseClasses.partialBinaryFlash;

      //
      // Definition of inputs
      //
      input Modelica.SIunits.Pressure p(start = 4000)
        "Equilibrium pressure"
        annotation(Dialog(tab="General", group="Inputs"));
      input Modelica.SIunits.Temperature T(start=293.15)
        "Equilibrium temperature"
        annotation(Dialog(tab="General", group="Inputs"));

      //
      // Definition of outputs
      //
      output Modelica.SIunits.MolarVolume v_avg_m
        "Average molar volume of whole system"
        annotation(Dialog(tab="Outputs", group="Overall system", enable=false));
      output Modelica.SIunits.MolarInternalEnergy u_avg_m
        "Average molar internal energy of whole system"
        annotation(Dialog(tab="Outputs", group="Overall system", enable=false));

    equation
      //
      // Binding equations
      //
      p_internal = p
        "Equilibrium pressure";
      T_internal = T
        "Equilibrium temperature";
      v_avg_m = v_avg_m_internal
        "Average molar volume of whole system";

      u_avg_m = u_avg_m_internal
        "Average molar internal energy of whole system";

      annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={Text(
              extent={{-80,-80},{80,-100}},
              lineColor={0,0,0},
              lineThickness=1,
              textStyle={TextStyle.Bold},
              textString="@ p = %p
@ T = %T")}),                                                        Diagram(
            coordinateSystem(preserveAspectRatio=false)));
    end Flash_pTz;

    model Flash_uvz
      "Model performing flash calculation based on u_m, v_m, and z_m"
      extends BaseClasses.partialBinaryFlash;

      //
      // Definition of inputs
      //
      input Modelica.SIunits.MolarVolume v_avg_m(start = 0.08399997)
        "Average molar volume of whole system"
        annotation(Dialog(tab="General", group="Inputs"));
      input Modelica.SIunits.MolarInternalEnergy u_avg_m(start = 12059.5)
        "Average molar internal energy of whole system"
        annotation(Dialog(tab="General", group="Inputs"));

      //
      // Definition of outputs
      //
      output Modelica.SIunits.Pressure p(start = p_start)
        "Equilibrium pressure"
        annotation(Dialog(tab="Outputs", group="Overall system", enable=false));
      output Modelica.SIunits.Temperature T(start = T_start)
        "Equilibrium temperature"
        annotation(Dialog(tab="Outputs", group="Overall system", enable=false));

      //
      // Definition of advanced parameters
      //
      parameter Modelica.SIunits.Pressure p_start = 4000
        "Start value for equilibrium pressure"
        annotation(Dialog(tab="Advanced", group="Numerics"),
                   HideResult = true);
      parameter Modelica.SIunits.Temperature T_start = 293.15
        "Start value for equilibrium temperature"
        annotation(Dialog(tab="Advanced", group="Numerics"),
                   HideResult = true);

    equation
      //
      // Binding equations
      //
      p_internal = p
        "Equilibrium pressure";
      T_internal = T
        "Equilibrium temperature";
      v_avg_m = v_avg_m_internal
        "Average molar volume of whole system";

      u_avg_m = u_avg_m_internal
        "Average molar internal energy of whole system";

      annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={Text(
              extent={{-80,-80},{80,-100}},
              lineColor={0,0,0},
              lineThickness=1,
              textStyle={TextStyle.Bold},
              textString="@ u = %u_avg_m
@ v = %v_avg_m")}),                                                        Diagram(
            coordinateSystem(preserveAspectRatio=false)));
    end Flash_uvz;
  end Flashes;

  package Tester "Package containing test models"
  extends Internals.ClassTypes.ApplicationPackage;
    model WaterEthanol_idealActivities
      "Test model for all flash models using ideal activities"
      extends Modelica.Icons.Example;

      //
      // Definition of mixture
      //
      final parameter Integer no_components = 2
        "Number of components"
        annotation(Dialog(tab="General", group="Mixture"));

      parameter TILMedia.VLEFluidTypes.TILMedia_Water vleFluidType1
        "Type record of the VLE fluid or VLE fluid mixture"
        annotation(Dialog(tab="General", group="Mixture"));
      parameter TILMedia.VLEFluidTypes.TILMedia_Ethanol vleFluidType2
        "Type record of the VLE fluid or VLE fluid mixture"
        annotation(Dialog(tab="General", group="Mixture"));

      parameter Modelica.SIunits.MolarMass[no_components] M=
        {0.01801528, 0.04607}
        "Molar masses of all components"
        annotation(Dialog(tab="General", group="Mixture"));

      replaceable model ActivityModel =
        GibbsExcess.ActivityCoefficient.idealActivities
        constrainedby
        GibbsExcess.ActivityCoefficient.BaseClasses.partialActivityModel
        "Model to calculate activity coefficients"
        annotation(Dialog(tab="General", group="Vapor-Liquid-Equilibrium"),
                   __Dymola_choicesAllMatching=true);

      //
      // Definition of input conditions
      //
      parameter Modelica.SIunits.Temperature T = 273.15
        "Fixed temperature"
        annotation(Dialog(tab="General", group="Input conditions"));

      //
      // Definition of parameters and variables to dynamically change the pressure
      //
    protected
      parameter Modelica.SIunits.Pressure p_sat1=
        TILMedia.VLEFluidFunctions.bubblePressure_Txi(T=T,
          vleFluidType=vleFluidType1)
        "Saturation temperature of first component";
      parameter Modelica.SIunits.Pressure p_sat2=
        TILMedia.VLEFluidFunctions.bubblePressure_Txi(T=T,
          vleFluidType=vleFluidType2)
        "Saturation temperature of second component";

      parameter Modelica.SIunits.Pressure[no_components] p_sat={p_sat1,p_sat2}
        "Saturation pressures";

      Modelica.SIunits.Pressure p = 1.075*min(p_sat) +
        (0.925*max(p_sat)-1.075*min(p_sat))/100 * time
         "Current pressure";

      // Definition of flash models
      //
    public
      TransHeat.Media.VLE.GibbsExcess.FlashCalculation.Flashes.Flash_pTz Flash_pTz(
        vleFluidType1=vleFluidType1,
        vleFluidType2=vleFluidType2,
        redeclare model ActivityModel = ActivityModel,
        M=M,
        debug_assertations=true,
        T=T,
        z_m={0.75,0.25},
        p=p) "Flash calculation for given p, T, and z_m"
        annotation (Placement(transformation(extent={{-80,-20},{-20,40}})));

      TransHeat.Media.VLE.GibbsExcess.FlashCalculation.Flashes.Flash_uvz Flash_uvz(
        vleFluidType1=vleFluidType1,
        vleFluidType2=vleFluidType2,
        redeclare model ActivityModel = ActivityModel,
        M=M,
        debug_assertations=true,
        z_m={0.75,0.25},
        v_avg_m=Flash_pTz.v_avg_m,
        u_avg_m=Flash_pTz.u_avg_m,
        p_start=min(p_sat),
        T_start=T) "Flash calculation for given u_m, v_m, and z_m"
        annotation (Placement(transformation(extent={{20,-20},{80,40}})));

      annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(
            coordinateSystem(preserveAspectRatio=false)),
        experiment(StopTime=100, __Dymola_NumberOfIntervals=100));
    end WaterEthanol_idealActivities;

    model WatherEthanol_WilsonAspen
      "Test model for all flash models using activities calculated according to Wilson with Aspen approach"
      extends WaterEthanol_idealActivities(redeclare final model ActivityModel
          = GibbsExcess.ActivityCoefficient.Wilson.ParametrizedModels.binaryMixture_AspenApproach_WaterEthanol,
          Flash_uvz(
          q_start=5,
          p_start=min(p_sat),
          T_start=T + 10));

      annotation (experiment(StopTime=100));
    end WatherEthanol_WilsonAspen;

    model WatherEthanol_NRTLAspen
      "Test model for all flash models using activities calculated according to Wilson with NRTL approach"
      extends WaterEthanol_idealActivities(
        redeclare final model ActivityModel =
            GibbsExcess.ActivityCoefficient.NRTL.ParametrizedModels.binaryMixture_AspenApproach_WaterEthanol,

        Flash_uvz(
          K_start={1,10},
          q_start=2,
          T_start=T + 5),
        T=303.15,
        Flash_pTz(K_start={1,10}, q_start=2));

      annotation (experiment(StopTime=100));
    end WatherEthanol_NRTLAspen;
  end Tester;
end FlashCalculation;
