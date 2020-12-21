within TransHeat.Media.VLE.GibbsExcess;
package ActivityCoefficient
  "Package containing models for calculating activity coefficients"
  extends Internals.ClassTypes.ModelPackage;
  package BaseClasses "Package containing base models"
  extends Internals.ClassTypes.PartialPackage;
    partial model partialActivityModel
      "Base model for all activity models"

      //
      // Definition of parameters
      //
      parameter Integer no_components = 2
        "Number of components"
        annotation(Dialog(tab="General", group="Mixture"));

      //
      // Definition of inputs
      //
      input Modelica.SIunits.Temperature T
        "Current temperature"
        annotation(Dialog(tab="General", group="Inputs"));
      input Modelica.SIunits.MoleFraction[no_components] x_m
        "Liquid molar fractions of all components"
        annotation(Dialog(tab="General", group="Inputs"));

      //
      // Definition of outputs
      //
      output Real[no_components] gamma(min=fill(0,no_components),
        start=fill(1.5,no_components), nominal=fill(2.5,no_components))
        "Activity coefficients"
        annotation(Dialog(tab="General", group="Outputs",enable=false));

      annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
            Ellipse(
              extent={{-80,80},{80,-80}},
              lineColor={0,0,0},
              lineThickness=1),
            Line(
              points={{-80,0},{80,0}},
              color={0,0,0},
              thickness=1,
              smooth=Smooth.Bezier),
            Line(
              points={{-40,20},{-60,-20}},
              color={0,0,0},
              thickness=1,
              smooth=Smooth.Bezier,
              arrow={Arrow.Filled,Arrow.None}),
            Line(
              points={{40,-40},{20,20}},
              color={0,0,0},
              thickness=1,
              smooth=Smooth.Bezier,
              arrow={Arrow.Filled,Arrow.None}),
            Text(
              extent={{-56,60},{56,40}},
              lineColor={0,0,0},
              lineThickness=1,
              textStyle={TextStyle.Bold},
              textString="Gamma @ T & x_m"),
            Ellipse(
              extent={{-60,-22},{-48,-34}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{-52,-8},{-40,-20}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{-46,-24},{-34,-36}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{-74,-14},{-62,-26}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{-56,-38},{-44,-50}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{-42,-38},{-30,-50}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{-46,-52},{-34,-64}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{-32,-62},{-20,-74}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{-14,-66},{-2,-78}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{-26,-50},{-14,-62}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{-12,-48},{0,-60}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{-70,-30},{-58,-42}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{-68,-2},{-56,-14}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{-40,-2},{-28,-14}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{-34,-14},{-22,-26}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{-28,-28},{-16,-40}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{-14,-34},{-2,-46}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{0,-58},{12,-70}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{12,-64},{24,-76}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{26,-58},{38,-70}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{14,-48},{26,-60}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{0,-40},{12,-52}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{14,-34},{26,-46}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{28,-42},{40,-54}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{42,-44},{54,-56}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{54,-34},{66,-46}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{42,-24},{54,-36}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{54,-20},{66,-32}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{66,-4},{78,-16}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{50,-2},{62,-14}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{38,-10},{50,-22}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{14,-2},{26,-14}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{30,0},{42,-12}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{22,-24},{34,-36}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{10,-14},{22,-26}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{2,-24},{14,-36}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{-14,-20},{-2,-32}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{-24,-6},{-12,-18}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{-4,-12},{8,-24}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{-12,-2},{0,-14}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Sphere),
            Ellipse(
              extent={{-56,30},{-44,18}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Solid),
            Ellipse(
              extent={{-18,72},{-6,60}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Solid),
            Ellipse(
              extent={{-10,28},{2,16}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Solid),
            Ellipse(
              extent={{30,40},{42,28}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Solid),
            Ellipse(
              extent={{42,24},{54,12}},
              lineColor={28,108,200},
              lineThickness=1,
              fillColor={28,108,200},
              fillPattern=FillPattern.Solid)}),                      Diagram(
            coordinateSystem(preserveAspectRatio=false)));
    end partialActivityModel;
  end BaseClasses;

  package NRTL "Package containing activity models based on the NRTL approach"
  extends Internals.ClassTypes.ModelPackage;
    model binaryMixture_AspenApproach
      "Aspen approach for temperature-dependent parameters of a binary mixture"
      extends BaseClasses.partialActivityModel(
        final no_components = 2);

      //
      // Definition of parameters
      //
      parameter Real a_12 = 3.4578
        "First parameter for interaction of component 1 and 2"
        annotation(Dialog(tab="GE Model", group="Component 1 - Component 2"));
      parameter Real b_12 = -586.0809
        "Second parameter for interaction of component 1 and 2"
        annotation(Dialog(tab="GE Model", group="Component 1 - Component 2"));
      parameter Real c_12 = 0.3
        "Third parameter for interaction of component 1 and 2"
        annotation(Dialog(tab="GE Model", group="Component 1 - Component 2"));
      parameter Real d_12 = 0
        "Fourth parameter for interaction of component 1 and 2"
        annotation(Dialog(tab="GE Model", group="Component 1 - Component 2"));
      parameter Real e_12 = 0
        "Fifth parameter for interaction of component 1 and 2"
        annotation(Dialog(tab="GE Model", group="Component 1 - Component 2"));
      parameter Real f_12 = 0
        "Sixth parameter for interaction of component 1 and 2"
        annotation(Dialog(tab="GE Model", group="Component 1 - Component 2"));

      parameter Real a_21 = -0.8009
        "First parameter for interaction of component 2 and 1"
        annotation(Dialog(tab="GE Model", group="Component 2 - Component 1"));
      parameter Real b_21 = 246.18
        "Second parameter for interaction of component 2 and 1"
        annotation(Dialog(tab="GE Model", group="Component 2 - Component 1"));
      parameter Real c_21 = 0.3
        "Third parameter for interaction of component 2 and 1"
        annotation(Dialog(tab="GE Model", group="Component 2 - Component 1"));
      parameter Real d_21 = 0
        "Fourth parameter for interaction of component 2 and 1"
        annotation(Dialog(tab="GE Model", group="Component 2 - Component 1"));
      parameter Real e_21 = 0
        "Fifth parameter for interaction of component 2 and 1"
        annotation(Dialog(tab="GE Model", group="Component 2 - Component 1"));
      parameter Real f_21 = 0
        "Sixth parameter for interaction of component 2 and 1"
        annotation(Dialog(tab="GE Model", group="Component 2 - Component 1"));

      //
      // Definition of variables
      //
      Real G_12
        "Temperature dependence of component1 - component2";
      Real G_21
        "Temperature dependence of component2 - component1";

      Real tau_12
        "Temperature dependence of component1 - component2";
      Real tau_21
        "Temperature dependence of component2 - component1";

      Real alpha_12
        "Temperature dependence of component1 - component2";
      Real alpha_21
        "Temperature dependence of component2 - component1";

    equation
      //
      // Calculation of temperature dependent variables
      //
      G_12 = exp(-alpha_12)
        "Temperature dependence of component1 - component2";
      G_21 = exp(-alpha_21)
        "Temperature dependence of component2 - component1";

      tau_12 = a_12 + b_12 / T + e_12 * log(T) + f_12 * T
        "Temperature dependence of component1 - component2";
      tau_21 = a_21 + b_21 / T + e_21 * log(T) + f_21 * T
        "Temperature dependence of component2 - component1";

      alpha_12 = c_12 + d_12 * (T - 273.15)
        "Temperature dependence of component1 - component2";
      alpha_21 = c_21 + d_21 * (T - 273.15)
        "Temperature dependence of component2 - component1";

      //
      // Calculation of activity coefficients
      //
      gamma[1] = exp(x_m[2]^2 * (tau_21 * (G_21 / (x_m[1] + x_m[2]*G_21))^2 +
        tau_12 * G_12 / (x_m[2] + x_m[1]*G_12)^2))
        "Activity coefficient of first component";
      gamma[2] = exp(x_m[1]^2 * (tau_12 * (G_12 / (x_m[2] + x_m[1]*G_12))^2 +
        tau_21 * G_21 / (x_m[1] + x_m[2]*G_21)^2))
        "Activity coefficient of second component";

      annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
            Text(
              extent={{-60,100},{60,80}},
              lineColor={0,0,0},
              lineThickness=1,
              textStyle={TextStyle.Bold},
              textString="NRTL")}),                                  Diagram(
            coordinateSystem(preserveAspectRatio=false)));
    end binaryMixture_AspenApproach;

    package ParametrizedModels "Package containing parametrized NRTL models"
      extends Internals.ClassTypes.RecordPackage;
      model binaryMixture_AspenApproach_WaterEthanol
        "Calculates activity coefficients of the binary mixture 'Water/Ethanol' according to Aspen approach"
        extends binaryMixture_AspenApproach(
          final a_12=3.4578,
          final b_12=-586.0809,
          final c_12=0.3,
          final d_12=0,
          final e_12=0,
          final f_12=0,
          final a_21=-0.8009,
          final b_21=246.18,
          final c_21=0.3,
          final d_21=0,
          final e_21=0,
          final f_21=0);

        annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
              Text(
                extent={{-60,-80},{60,-100}},
                lineColor={0,0,0},
                lineThickness=1,
                textStyle={TextStyle.Bold},
                textString="H2O / EtOH")}),                            Diagram(
              coordinateSystem(preserveAspectRatio=false)));
      end binaryMixture_AspenApproach_WaterEthanol;
    end ParametrizedModels;
  end NRTL;

  package Wilson "Package containing activity models based on the Wilson approach"
  extends Internals.ClassTypes.ModelPackage;
    model binaryMixture_AspenApproach
      "Aspen approach for temperature-dependent parameters of a binary mixture"
      extends BaseClasses.partialActivityModel(
        final no_components = 2);

      //
      // Definition of parameters
      //
      parameter Real a_12 = -0.0503
        "First parameter for interaction of component 1 and 2"
        annotation(Dialog(tab="GE Model", group="Component 1 - Component 2"));
      parameter Real b_12 = -69.6372
        "Second parameter for interaction of component 1 and 2"
        annotation(Dialog(tab="GE Model", group="Component 1 - Component 2"));
      parameter Real c_12 = 0
        "Third parameter for interaction of component 1 and 2"
        annotation(Dialog(tab="GE Model", group="Component 1 - Component 2"));
      parameter Real d_12 = 0
        "Fourth parameter for interaction of component 1 and 2"
        annotation(Dialog(tab="GE Model", group="Component 1 - Component 2"));
      parameter Real e_12 = 0
        "fifth parameter for interaction of component 1 and 2"
        annotation(Dialog(tab="GE Model", group="Component 1 - Component 2"));

      parameter Real a_21 = -2.5035
        "First parameter for interaction of component 2 and 1"
        annotation(Dialog(tab="GE Model", group="Component 2 - Component 1"));
      parameter Real b_21 = 346.1512
        "Second parameter for interaction of component 2 and 1"
        annotation(Dialog(tab="GE Model", group="Component 2 - Component 1"));
      parameter Real c_21 = 0
        "Third parameter for interaction of component 2 and 1"
        annotation(Dialog(tab="GE Model", group="Component 2 - Component 1"));
      parameter Real d_21 = 0
        "Fourth parameter for interaction of component 2 and 1"
        annotation(Dialog(tab="GE Model", group="Component 2 - Component 1"));
      parameter Real e_21 = 0
        "Fifth parameter for interaction of component 2 and 1"
        annotation(Dialog(tab="GE Model", group="Component 2 - Component 1"));

      //
      // Definition of variables
      //
      Real A_12
        "Temperature dependence of component1 - component2";
      Real A_21
        "Temperature dependence of component2 - component1";

    equation
      //
      // Calculation of temperature dependent variables
      //
      A_12 = exp(a_12 + b_12 / T + c_12 * log(T) + d_12 * T + e_12 / T^2)
        "Temperature dependence of component1 - component2";
      A_21 = exp(a_21 + b_21 / T + c_21 * log(T) + d_21 * T + e_21 / T^2)
        "Temperature dependence of component2 - component1";

      //
      // Calculation of activity coefficients
      //
      gamma[1] = exp(-log(max(x_m[1]+A_12*(1-x_m[1]), 1E-12)) +
        (1-x_m[1])*(A_12/(x_m[1]+A_12*(1-x_m[1])) - A_21/((1-x_m[1])+A_21*x_m[1])))
        "Activity coefficient of first component";
      gamma[2] = exp(-log(max((1-x_m[1])+A_21*x_m[1], 1E-12)) -
        x_m[1]*(A_12/(x_m[1]+A_12*(1-x_m[1])) - A_21/((1-x_m[1])+A_21*x_m[1])))
        "Activity coefficient of second component";

      annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
            Text(
              extent={{-60,100},{60,80}},
              lineColor={0,0,0},
              lineThickness=1,
              textStyle={TextStyle.Bold},
              textString="Wilson")}),                                Diagram(
            coordinateSystem(preserveAspectRatio=false)));
    end binaryMixture_AspenApproach;

    package ParametrizedModels "Package containing parametrized Wilson models"
    extends Internals.ClassTypes.RecordPackage;
      model binaryMixture_AspenApproach_WaterEthanol
        "Calculates activity coefficients of the binary mixture 'Water/Ethanol' according to Aspen approach"
        extends binaryMixture_AspenApproach(
          final a_12 = -0.0503,
          final b_12 = -69.6372,
          final c_12 = 0,
          final d_12 = 0,
          final e_12 = 0,
          final a_21 = -2.5035,
          final b_21 = 346.1512,
          final c_21 = 0,
          final d_21 = 0,
          final e_21 = 0);

        annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
              Text(
                extent={{-60,-80},{60,-100}},
                lineColor={0,0,0},
                lineThickness=1,
                textStyle={TextStyle.Bold},
                textString="H2O / EtOH")}),                            Diagram(
              coordinateSystem(preserveAspectRatio=false)));
      end binaryMixture_AspenApproach_WaterEthanol;
    end ParametrizedModels;
  end Wilson;

  model idealActivities
    "Ideal VLE, i.e., all activity coefficients are equal to 1"
    extends BaseClasses.partialActivityModel;

  equation
    gamma[:] = fill(1, no_components);

    annotation (Icon(graphics={
          Text(
            extent={{-60,100},{60,80}},
            lineColor={0,0,0},
            lineThickness=1,
            textStyle={TextStyle.Bold},
            textString="Ideal VLE")}));
  end idealActivities;

  package Tester "Package containing test models"
  extends Internals.ClassTypes.ApplicationPackage;
    package AuxillaryModels "Package containing auxillary models required for test models"
    extends Internals.ClassTypes.InternalPackage;
      model VLEPressures_Tx
        "Calculates equilibrium pressure p and molar vapor composition y_m at given T and x_m"

        //
        // Definition of model inputs
        //
        final parameter Integer no_components = 2
          "Number of components";
        parameter Modelica.SIunits.MolarMass[no_components] M_i=
          {0.01801528, 0.04607}
          "Molar masses of all components";
        parameter Modelica.SIunits.Temperature T = 273.15
          "Fixed temperature";

        //
        // Definition of media models
        //
        parameter TILMedia.VLEFluidTypes.TILMedia_Water vleFluidType1
          "Type record of the VLE fluid or VLE fluid mixture";
        parameter TILMedia.VLEFluidTypes.TILMedia_Ethanol vleFluidType2
          "Type record of the VLE fluid or VLE fluid mixture";

        replaceable model ActivityModel =
          Wilson.ParametrizedModels.binaryMixture_AspenApproach_WaterEthanol
          constrainedby BaseClasses.partialActivityModel
          "Model to calculate activity coefficients"
          annotation(Dialog(tab="General", group="Vapor-Liquid-Equilibrium"),
                     __Dymola_choicesAllMatching=true);

        //
        // Definition of parameters required to create plots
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

        parameter Modelica.SIunits.Density d_l_1=
          TILMedia.VLEFluidFunctions.bubbleDensity_Txi(T=T,
            vleFluidType=vleFluidType1)
          "Saturated liquid density of first component";
        parameter Modelica.SIunits.Density d_l_2=
          TILMedia.VLEFluidFunctions.bubbleDensity_Txi(T=T,
            vleFluidType=vleFluidType2)
          "Saturated liquid density of second component";
        parameter Modelica.SIunits.Density d_v_1=
          TILMedia.VLEFluidFunctions.dewDensity_Txi(T=T,
            vleFluidType=vleFluidType1)
          "Saturated vapor density of first component";
        parameter Modelica.SIunits.Density d_v_2=
          TILMedia.VLEFluidFunctions.dewDensity_Txi(T=T,
            vleFluidType=vleFluidType2)
          "Saturated vapor density of second component";

        parameter Modelica.SIunits.SpecificEnthalpy h_l_1=
          TILMedia.VLEFluidFunctions.bubbleSpecificEnthalpy_Txi(T=T,
            vleFluidType=vleFluidType1)
          "Saturated liquid specific enthalpy of first component";
        parameter Modelica.SIunits.SpecificEnthalpy h_l_2=
          TILMedia.VLEFluidFunctions.bubbleSpecificEnthalpy_Txi(T=T,
            vleFluidType=vleFluidType2)
          "Saturated liquid specific enthalpy of second component";
        parameter Modelica.SIunits.SpecificEnthalpy h_v_1=
          TILMedia.VLEFluidFunctions.dewSpecificEnthalpy_Txi(T=T,
            vleFluidType=vleFluidType1)
          "Saturated vapor specific enthalpy of first component";
        parameter Modelica.SIunits.SpecificEnthalpy h_v_2=
          TILMedia.VLEFluidFunctions.dewSpecificEnthalpy_Txi(T=T,
            vleFluidType=vleFluidType2)
          "Saturated vapor specific enthalpy of second component";

        parameter Modelica.SIunits.Pressure[no_components] p_sat={p_sat1,p_sat2}
          "Saturation pressures";

        //
        // Activity model
        //
      public
        ActivityModel activityModel(
          final T=T,
          final x_m=x_m)
          "Model to calculate activity coefficients"
          annotation (Placement(transformation(extent={{-60,-10},{-40,10}})));

        //
        // Definition of variables to calculate mole fraction at VLE
        //
        Modelica.SIunits.Pressure p(displayUnit="Pa")
          "Current equilibrium pressure";

        Modelica.SIunits.MoleFraction[no_components] x_m
          "Liquid molar fractions of all components";
        Modelica.SIunits.MoleFraction[no_components] y_m
          "Vapor molar fractions of all components";

        Modelica.SIunits.Density d_l= 1/ (x_m[1] / d_l_1 + x_m[2] / d_l_2)
          "Saturated liquid density";
        Modelica.SIunits.Density d_v= 1/ (y_m[1] / d_v_1 + y_m[2] / d_v_2)
          "Saturated liquid density";
        Modelica.SIunits.Density d_v_idGm= 1/ (Modelica.Constants.R * T / p)
          "Saturated vapor density: Ideal mixture!";

        Modelica.SIunits.SpecificEnthalpy h_l= (x_m[1] * h_l_1 * M_i[1] +
          x_m[2] * h_l_2 * M_i[2]) / sum(x_m .* M_i)
          "Saturated liquid specific enthalpy";
        Modelica.SIunits.SpecificEnthalpy h_v= (y_m[1] * h_v_1 * M_i[1] +
          y_m[2] * h_v_2 * M_i[2]) / sum(y_m .* M_i)
          "Saturated vapor specific enthalpy";

        Modelica.SIunits.SpecificEnthalpy delta_h_l_0= abs(h_l_2 - h_l)
          "Saturated liquid specific enthalpy: Time 0 -> Pure second component";
        Modelica.SIunits.SpecificEnthalpy delta_h_v_0= abs(h_v_2 - h_v)
          "Saturated vapor specific enthalpy: Time 0 -> Pure second component";

        //
        // Reference data
        //
        Modelica.Blocks.Sources.CombiTimeTable referenceData(table=table,
          extrapolation=Modelica.Blocks.Types.Extrapolation.HoldLastPoint)
          "Table containing reference data: x_1, p_l, y_1, p_v"
          annotation (Placement(transformation(extent={{-30,-10},{-10,10}})));
        Modelica.Blocks.Tables.CombiTable1Ds inter_p_liq(table=table[:, 2:5])
          "Table to interpolate saturated liquid pressure"
          annotation (Placement(transformation(extent={{10,10},{30,30}})));
        Modelica.Blocks.Tables.CombiTable1Ds inter_p_vap(table=table[:, 6:9])
          "Table to interpolate saturated vapor pressure"
          annotation (Placement(transformation(extent={{10,-10},{30,-30}})));

        Modelica.SIunits.Pressure p_liq_RefProp(displayUnit="Pa")=
          inter_p_liq.y[1]
          "Liquid pressure according to reference data";
        Modelica.SIunits.Pressure p_vap_RefProp(displayUnit="Pa")=
          inter_p_vap.y[1]
          "Vapor pressure according to reference data";

        Modelica.SIunits.Density d_l_RefProp=
          inter_p_liq.y[2]
          "Saturated liquid density according to reference data";
        Modelica.SIunits.Density d_v_RefProp=
          inter_p_vap.y[2]
          "Satured vapor density according to reference data";

        Modelica.SIunits.SpecificEnthalpy h_l_RefProp=
          1000*inter_p_liq.y[3]
          "Saturated liquid specific enthalpy according to reference data";
        Modelica.SIunits.SpecificEnthalpy h_v_RefProp=
          1000*inter_p_vap.y[3]
          "Saturated vapor specific enthalpy according to reference data";
        Modelica.SIunits.SpecificEnthalpy delta_h_l_RefProp_0=
          abs(table[1,5]*1000-h_l_RefProp)
          "Saturated liquid specific enthalpy according to referene data:
     Time 0 -> Pure second component";
        Modelica.SIunits.SpecificEnthalpy delta_h_v_RefProp_0=
          abs(table[1,9]*1000-h_v_RefProp)
          "Saturated vapor specific enthalpy according to referene data:
     Time 0 -> Pure second component";

        Modelica.SIunits.Pressure der_diff_p_liq(displayUnit="Pa")=
          abs(inter_p_liq.y[1]-p)
          "Difference between liquid pressures";
        Modelica.SIunits.Pressure der_diff_p_vap(displayUnit="Pa")=
          abs(inter_p_vap.y[1]-p)
          "Difference between vapor pressures";

        Real diff_p_liq(start=0, fixed=true)
          "Integrated difference between liquid pressures";
        Real diff_p_vap(start=0, fixed=true)
          "Integrated difference between vapor pressures";
        Real diff_total = diff_p_liq + diff_p_vap
          "Integrated total pressure difference";

        parameter Real table[:,:]=[0,0,1601.7,806.34,-201.32,0,1601.7,0.032547,744.62;
            1,0.01,1599.8,807.72,-201.16,0.01,1599.5,0.032304,751.53; 2,0.02,1597.7,809.07,
            -200.99,0.02,1597.1,0.032058,758.53; 3,0.03,1595.7,810.41,-200.8,0.03,1594.7,
            0.031812,765.61; 4,0.04,1593.5,811.73,-200.6,0.04,1592.1,0.031563,772.78;
            5,0.05,1591.3,813.03,-200.38,0.05,1589.4,0.031312,780.04; 6,0.06,1589,814.3,
            -200.14,0.06,1586.6,0.031059,787.4; 7,0.07,1586.7,815.55,-199.9,0.07,1583.5,
            0.030803,794.84; 8,0.08,1584.2,816.78,-199.64,0.08,1580.3,0.030545,802.39;
            9,0.09,1581.7,817.98,-199.36,0.09,1576.8,0.030282,810.02; 10,0.1,1579.1,819.16,
            -199.07,0.1,1573.2,0.030017,817.76; 11,0.11,1576.4,820.32,-198.76,0.11,1569.2,
            0.029747,825.6; 12,0.12,1573.6,821.46,-198.44,0.12,1565,0.029473,833.54; 13,
            0.13,1570.8,822.58,-198.1,0.13,1560.5,0.029195,841.59; 14,0.14,1567.8,823.68,
            -197.74,0.14,1555.7,0.028912,849.75; 15,0.15,1564.8,824.76,-197.37,0.15,1550.5,
            0.028623,858.01; 16,0.16,1561.7,825.82,-196.99,0.16,1545,0.02833,866.39; 17,
            0.17,1558.5,826.87,-196.59,0.17,1539.1,0.02803,874.88; 18,0.18,1555.2,827.9,
            -196.17,0.18,1532.7,0.027725,883.48; 19,0.19,1551.8,828.93,-195.73,0.19,1526,
            0.027414,892.21; 20,0.2,1548.4,829.94,-195.28,0.2,1518.8,0.027096,901.05;
            21,0.21,1544.9,830.95,-194.81,0.21,1511.1,0.026772,910.02; 22,0.22,1541.3,
            831.96,-194.32,0.22,1503,0.026441,919.11; 23,0.23,1537.6,832.97,-193.81,0.23,
            1494.4,0.026104,928.34; 24,0.24,1533.8,833.99,-193.28,0.24,1485.2,0.025761,
            937.69; 25,0.25,1530,835.02,-192.74,0.25,1475.6,0.02541,947.18; 26,0.26,1526.1,
            836.06,-192.17,0.26,1465.4,0.025053,956.81; 27,0.27,1522.1,837.12,-191.58,
            0.27,1454.6,0.024689,966.58; 28,0.28,1518,838.2,-190.97,0.28,1443.3,0.024317,
            976.49; 29,0.29,1513.9,839.31,-190.34,0.29,1431.3,0.023938,986.55; 30,0.3,
            1509.7,840.45,-189.69,0.3,1418.6,0.02355,996.76; 31,0.31,1505.4,841.63,-189.02,
            0.31,1405.3,0.023154,1007.1; 32,0.32,1501,842.84,-188.32,0.32,1391.1,0.022749,
            1017.6; 33,0.33,1496.6,844.09,-187.61,0.33,1376.2,0.022334,1028.3; 34,0.34,
            1492.1,845.39,-186.87,0.34,1360.5,0.02191,1039.2; 35,0.35,1487.6,846.74,-186.11,
            0.35,1343.9,0.021477,1050.2; 36,0.36,1483,848.13,-185.33,0.36,1326.7,0.021037,
            1061.4; 37,0.37,1478.3,849.58,-184.52,0.37,1308.8,0.020592,1072.7; 38,0.38,
            1473.6,851.07,-183.7,0.38,1290.6,0.020145,1084.3; 39,0.39,1468.9,852.62,-182.85,
            0.39,1272.2,0.019699,1096; 40,0.4,1464.1,854.23,-181.99,0.4,1253.6,0.019257,
            1107.9; 41,0.41,1459.3,855.89,-181.1,0.41,1235.1,0.018819,1120; 42,0.42,1454.4,
            857.6,-180.19,0.42,1216.8,0.018389,1132.3; 43,0.43,1449.5,859.37,-179.26,0.43,
            1198.6,0.017965,1144.8; 44,0.44,1444.6,861.2,-178.31,0.44,1180.7,0.017551,
            1157.5; 45,0.45,1439.7,863.08,-177.35,0.45,1163.1,0.017144,1170.4; 46,0.46,
            1434.7,865.02,-176.36,0.46,1145.8,0.016747,1183.6; 47,0.47,1429.7,867.02,-175.35,
            0.47,1128.8,0.01636,1197; 48,0.48,1424.8,869.08,-174.33,0.48,1112.2,0.015981,
            1210.6; 49,0.49,1419.8,871.19,-173.28,0.49,1095.9,0.015612,1224.4; 50,0.5,
            1414.8,873.35,-172.22,0.5,1080.1,0.015252,1238.5; 51,0.51,1409.7,875.57,-171.14,
            0.51,1064.5,0.014901,1252.8; 52,0.52,1404.7,877.83,-170.04,0.52,1049.4,0.014558,
            1267.4; 53,0.53,1399.7,880.14,-168.91,0.53,1034.6,0.014225,1282.2; 54,0.54,
            1394.6,882.5,-167.77,0.54,1020.1,0.0139,1297.3; 55,0.55,1389.6,884.89,-166.6,
            0.55,1006,0.013583,1312.7; 56,0.56,1384.5,887.32,-165.41,0.56,992.2,0.013274,
            1328.4; 57,0.57,1379.4,889.79,-164.19,0.57,978.75,0.012973,1344.4; 58,0.58,
            1374.2,892.28,-162.95,0.58,965.62,0.012679,1360.6; 59,0.59,1369,894.79,-161.67,
            0.59,952.81,0.012393,1377.2; 60,0.6,1363.8,897.32,-160.37,0.6,940.3,0.012114,
            1394.1; 61,0.61,1358.4,899.86,-159.03,0.61,928.08,0.011842,1411.3; 62,0.62,
            1353,902.41,-157.65,0.62,916.15,0.011576,1428.9; 63,0.63,1347.4,904.98,-156.23,
            0.63,904.51,0.011317,1446.8; 64,0.64,1341.7,907.54,-154.77,0.64,893.13,0.011064,
            1465; 65,0.65,1335.8,910.1,-153.26,0.65,882.02,0.010818,1483.6; 66,0.66,1329.7,
            912.67,-151.71,0.66,871.16,0.010577,1502.7; 67,0.67,1323.3,915.22,-150.1,0.67,
            860.56,0.010341,1522.1; 68,0.68,1316.7,917.77,-148.43,0.68,850.19,0.010112,
            1541.9; 69,0.69,1309.7,920.32,-146.69,0.69,840.05,0.0098872,1562.1; 70,0.7,
            1302.4,922.85,-144.89,0.7,830.15,0.0096679,1582.7; 71,0.71,1294.7,925.37,-143.01,
            0.71,820.46,0.0094535,1603.8; 72,0.72,1286.5,927.87,-141.05,0.72,810.98,0.0092441,
            1625.3; 73,0.73,1277.7,930.37,-139,0.73,801.71,0.0090392,1647.4; 74,0.74,1268.4,
            932.84,-136.86,0.74,792.65,0.008839,1669.9; 75,0.75,1258.5,935.31,-134.62,
            0.75,783.77,0.0086431,1692.9; 76,0.76,1247.9,937.76,-132.26,0.76,775.09,0.0084515,
            1716.4; 77,0.77,1236.5,940.2,-129.79,0.77,766.59,0.008264,1740.5; 78,0.78,
            1224.2,942.62,-127.18,0.78,758.26,0.0080804,1765.1; 79,0.79,1211.1,945.03,
            -124.43,0.79,750.11,0.0079008,1790.3; 80,0.8,1197,947.43,-121.53,0.8,742.12,
            0.007725,1816.1; 81,0.81,1181.8,949.81,-118.46,0.81,734.3,0.0075527,1842.5;
            82,0.82,1165.5,952.19,-115.21,0.82,726.64,0.0073841,1869.6; 83,0.83,1148,954.57,
            -111.76,0.83,719.13,0.0072188,1897.3; 84,0.84,1129.3,956.94,-108.1,0.84,711.77,
            0.0070569,1925.8; 85,0.85,1109.2,959.31,-104.22,0.85,704.55,0.0068983,1954.9;
            86,0.86,1087.6,961.68,-100.08,0.86,697.47,0.0067428,1984.8; 87,0.87,1064.6,
            964.06,-95.671,0.87,690.53,0.0065903,2015.5; 88,0.88,1040.1,966.46,-90.971,
            0.88,683.73,0.0064409,2046.9; 89,0.89,1014,968.88,-85.952,0.89,677.05,0.0062943,
            2079.2; 90,0.9,986.25,971.32,-80.588,0.9,670.5,0.0061505,2112.4; 91,0.91,956.83,
            973.79,-74.85,0.91,664.07,0.0060094,2146.5; 92,0.92,925.69,976.31,-68.706,
            0.92,657.76,0.005871,2181.5; 93,0.93,892.81,978.89,-62.12,0.93,651.57,0.0057352,
            2217.5; 94,0.94,858.17,981.53,-55.056,0.94,645.49,0.0056019,2254.5; 95,0.95,
            821.74,984.25,-47.471,0.95,639.52,0.005471,2292.6; 96,0.96,783.5,987.07,-39.323,
            0.96,633.65,0.0053426,2331.8; 97,0.97,743.41,990.01,-30.56,0.97,627.89,0.0052164,
            2372.2; 98,0.98,701.41,993.09,-21.132,0.98,622.23,0.0050925,2413.8; 99,0.99,
            657.39,996.34,-10.98,0.99,616.67,0.0049708,2456.7; 100,1,611.15,999.86,0.09555,
            1,611.15,0.0048508,2500.9]
          "Table matrix containing reference data, e.g., from RefProp";

      equation
        //
        // Binding equations
        //
        x_m[1] = 0+time/100;

        x_m[2] = 1-x_m[1];
        y_m[2] = 1-y_m[1];

        //
        // Apply Roult's Law to calculate mole fractions at VLE
        //
        p = sum(x_m .* activityModel.gamma .* p_sat);
        1/p = sum(y_m ./ (activityModel.gamma .* p_sat));

        //
        // Interpolate reference data
        //
        der(diff_p_liq) = der_diff_p_liq;
        der(diff_p_vap) = der_diff_p_vap;

        inter_p_vap.u = y_m[1];
        inter_p_liq.u = x_m[1];

        //
        // Annotations
        //
        annotation (
          Icon(coordinateSystem(preserveAspectRatio=false), graphics={
              Line(
                points={{-80,-80},{80,-80}},
                color={0,0,0},
                thickness=1,
                arrow={Arrow.None,Arrow.Filled}),
              Line(
                points={{-80,-80},{-80,80}},
                color={0,0,0},
                thickness=1,
                arrow={Arrow.None,Arrow.Filled}),
              Text(
                extent={{-60,-10},{60,10}},
                lineColor={0,0,0},
                lineThickness=1,
                textString="Pressure",
                origin={-90,0},
                rotation=90),
              Text(
                extent={{-60,-10},{60,10}},
                lineColor={0,0,0},
                lineThickness=1,
                origin={0,-90},
                rotation=0,
                textString="Mole Fractions"),
              Line(
                points={{4,34}},
                color={0,0,0},
                thickness=1,
                arrow={Arrow.None,Arrow.Filled}),
              Line(
                points={{-80,40},{-64,42},{-32,40},{2,26},{52,-16},{80,-60}},
                thickness=1,
                color={0,0,0},
                smooth=Smooth.Bezier),
              Line(
                points={{-80,40},{-62,42},{-46,38},{-36,30},{-30,26},{-18,2},{0,-28},
                    {22,-46},{56,-54},{80,-60}},
                color={0,0,0},
                thickness=1,
                smooth=Smooth.Bezier),
              Text(
                extent={{-60,80},{60,60}},
                lineColor={0,0,0},
                lineThickness=1,
                textString="@ T = %T",
                textStyle={TextStyle.Bold})}),
          Diagram(coordinateSystem(preserveAspectRatio=false)),
          experiment(StopTime=100, __Dymola_NumberOfIntervals=100));
      end VLEPressures_Tx;
    end AuxillaryModels;

    model WilsonAspen_WaterEthanol "Compares VLE of water/ethanol mixture calculated using Wilson approach with
  RefProp VLE data"
      extends Modelica.Icons.Example;

      //
      // Definition of media models
      //
      parameter TILMedia.VLEFluidTypes.TILMedia_Water vleFluidType1
        "Type record of the VLE fluid or VLE fluid mixture";
      parameter TILMedia.VLEFluidTypes.TILMedia_Ethanol vleFluidType2
        "Type record of the VLE fluid or VLE fluid mixture";

      replaceable model ActivityModel =
        Wilson.ParametrizedModels.binaryMixture_AspenApproach_WaterEthanol
        constrainedby BaseClasses.partialActivityModel
        "Model to calculate activity coefficients"
        annotation(Dialog(tab="General", group="Vapor-Liquid-Equilibrium"),
                   __Dymola_choicesAllMatching=true);

      //
      // Definition of variables
      //
      Real total_error = data_m20.diff_total+data_m10.diff_total+data_0.diff_total+
        data_10.diff_total+data_20.diff_total+data_30.diff_total+
        data_40.diff_total+data_50.diff_total+data_60.diff_total+
        data_70.diff_total+data_80.diff_total+data_90.diff_total+
        data_100.diff_total;

      //
      // Check with reference data
      //
      AuxillaryModels.VLEPressures_Tx
        data_m20(
        T=253.15,
        vleFluidType1=vleFluidType1,
        vleFluidType2=vleFluidType2,
        redeclare model ActivityModel = ActivityModel,
        table=[0,0,345.89,823.28,-245.27,0,345.89,0.0075747,718.87; 1,0.01,344.87,824.81,
            -245.62,0.01,344.63,0.0075013,725.73; 2,0.02,344.04,826.33,-245.96,0.02,
            343.37,0.007428,732.69; 3,0.03,343.12,827.82,-246.28,0.03,342.1,0.0073549,
            739.72; 4,0.04,342.18,829.29,-246.58,0.04,340.82,0.0072818,746.85; 5,0.05,
            341.25,830.74,-246.86,0.05,339.51,0.0072085,754.07; 6,0.06,340.31,832.17,
            -247.13,0.06,338.18,0.0071351,761.37; 7,0.07,339.36,833.58,-247.38,0.07,
            336.82,0.0070615,768.77; 8,0.08,338.41,834.97,-247.61,0.08,335.42,0.0069874,
            776.27; 9,0.09,337.46,836.34,-247.82,0.09,333.98,0.0069129,783.86; 10,0.1,
            336.49,837.69,-248.01,0.1,332.5,0.0068379,791.55; 11,0.11,335.52,839.02,
            -248.18,0.11,330.97,0.0067623,799.34; 12,0.12,334.54,840.33,-248.33,0.12,
            329.39,0.006686,807.23; 13,0.13,333.56,841.62,-248.47,0.13,327.75,0.0066089,
            815.22; 14,0.14,332.57,842.9,-248.58,0.14,326.05,0.0065311,823.33; 15,0.15,
            331.58,844.17,-248.67,0.15,324.28,0.0064525,831.54; 16,0.16,330.56,845.42,
            -248.74,0.16,322.45,0.0063729,839.86; 17,0.17,329.56,846.67,-248.79,0.17,
            320.54,0.0062925,848.3; 18,0.18,328.53,847.91,-248.82,0.18,318.56,0.0062111,
            856.85; 19,0.19,327.5,849.15,-248.82,0.19,316.5,0.0061287,865.52; 20,0.2,
            326.47,850.39,-248.8,0.2,314.36,0.0060454,874.3; 21,0.21,325.42,851.63,-248.76,
            0.21,312.14,0.005961,883.22; 22,0.22,324.36,852.88,-248.69,0.22,309.84,0.0058756,
            892.25; 23,0.23,323.29,854.13,-248.61,0.23,307.44,0.0057892,901.42; 24,0.24,
            322.22,855.41,-248.49,0.24,304.95,0.0057015,910.71; 25,0.25,321.14,856.7,
            -248.36,0.25,302.36,0.0056127,920.14; 26,0.26,320.04,858.01,-248.2,0.26,
            299.65,0.0055225,929.71; 27,0.27,318.95,859.35,-248.01,0.27,296.83,0.0054309,
            939.41; 28,0.28,317.84,860.72,-247.81,0.28,293.88,0.0053377,949.26; 29,0.29,
            316.72,862.12,-247.57,0.29,290.8,0.0052429,959.25; 30,0.3,315.59,863.56,
            -247.32,0.3,287.57,0.0051462,969.4; 31,0.31,314.46,865.03,-247.04,0.31,284.18,
            0.0050478,979.69; 32,0.32,313.32,866.55,-246.74,0.32,280.66,0.0049477,990.14;
            33,0.33,312.17,868.1,-246.42,0.33,277,0.0048463,1000.7; 34,0.34,311.01,869.69,
            -246.07,0.34,273.23,0.0047439,1011.5; 35,0.35,309.85,871.33,-245.7,0.35,
            269.39,0.0046413,1022.5; 36,0.36,308.69,873.01,-245.32,0.36,265.5,0.0045389,
            1033.6; 37,0.37,307.52,874.74,-244.91,0.37,261.6,0.0044372,1044.9; 38,0.38,
            306.35,876.5,-244.48,0.38,257.71,0.0043368,1056.3; 39,0.39,305.18,878.31,
            -244.03,0.39,253.84,0.0042379,1068; 40,0.4,304.01,880.15,-243.57,0.4,250.02,
            0.0041408,1079.8; 41,0.41,302.84,882.04,-243.08,0.41,246.26,0.0040456,1091.8;
            42,0.42,301.66,883.96,-242.58,0.42,242.56,0.0039525,1104; 43,0.43,300.49,
            885.92,-242.05,0.43,238.94,0.0038615,1116.5; 44,0.44,299.33,887.91,-241.51,
            0.44,235.38,0.0037727,1129.1; 45,0.45,298.16,889.93,-240.96,0.45,231.91,
            0.003686,1141.9; 46,0.46,297,891.99,-240.38,0.46,228.51,0.0036015,1155;
            47,0.47,295.84,894.07,-239.79,0.47,225.19,0.0035192,1168.3; 48,0.48,294.68,
            896.18,-239.18,0.48,221.95,0.0034389,1181.8; 49,0.49,293.52,898.31,-238.55,
            0.49,218.79,0.0033608,1195.5; 50,0.5,292.36,900.46,-237.9,0.5,215.7,0.0032846,
            1209.5; 51,0.51,291.21,902.63,-237.24,0.51,212.69,0.0032104,1223.8; 52,0.52,
            290.05,904.81,-236.55,0.52,209.76,0.0031381,1238.3; 53,0.53,288.89,907.01,
            -235.84,0.53,206.9,0.0030677,1253; 54,0.54,287.73,909.22,-235.11,0.54,204.11,
            0.0029991,1268; 55,0.55,286.56,911.44,-234.36,0.55,201.38,0.0029322,1283.3;
            56,0.56,285.38,913.66,-233.58,0.56,198.73,0.0028671,1298.9; 57,0.57,284.18,
            915.88,-232.77,0.57,196.14,0.0028036,1314.7; 58,0.58,282.97,918.11,-231.94,
            0.58,193.61,0.0027416,1330.9; 59,0.59,281.75,920.33,-231.08,0.59,191.15,
            0.0026812,1347.4; 60,0.6,280.49,922.55,-230.18,0.6,188.74,0.0026223,1364.2;
            61,0.61,279.21,924.76,-229.24,0.61,186.39,0.0025648,1381.3; 62,0.62,277.89,
            926.96,-228.27,0.62,184.1,0.0025087,1398.7; 63,0.63,276.53,929.14,-227.26,
            0.63,181.86,0.002454,1416.5; 64,0.64,275.12,931.31,-226.2,0.64,179.68,0.0024006,
            1434.6; 65,0.65,273.65,933.47,-225.1,0.65,177.54,0.0023484,1453.2; 66,0.66,
            272.12,935.6,-223.94,0.66,175.46,0.0022974,1472; 67,0.67,270.52,937.72,-222.72,
            0.67,173.42,0.0022476,1491.3; 68,0.68,268.84,939.81,-221.45,0.68,171.43,
            0.002199,1511; 69,0.69,267.06,941.87,-220.11,0.69,169.49,0.0021514,1531.1;
            70,0.7,265.18,943.91,-218.69,0.7,167.58,0.0021049,1551.6; 71,0.71,263.19,
            945.92,-217.2,0.71,165.72,0.0020594,1572.6; 72,0.72,261.08,947.9,-215.63,
            0.72,163.9,0.002015,1594; 73,0.73,258.83,949.85,-213.97,0.73,162.12,0.0019715,
            1615.8; 74,0.74,256.44,951.77,-212.21,0.74,160.38,0.0019289,1638.2; 75,0.75,
            253.88,953.65,-210.35,0.75,158.68,0.0018873,1661.1; 76,0.76,251.16,955.5,
            -208.37,0.76,157.01,0.0018465,1684.5; 77,0.77,248.25,957.32,-206.27,0.77,
            155.38,0.0018066,1708.4; 78,0.78,245.15,959.09,-204.04,0.78,153.78,0.0017675,
            1732.8; 79,0.79,241.85,960.84,-201.67,0.79,152.21,0.0017292,1757.9; 80,0.8,
            238.32,962.54,-199.15,0.8,150.67,0.0016916,1783.5; 81,0.81,234.58,964.21,
            -196.46,0.81,149.17,0.0016549,1809.8; 82,0.82,230.6,965.85,-193.59,0.82,
            147.7,0.0016188,1836.7; 83,0.83,226.38,967.45,-190.53,0.83,146.25,0.0015835,
            1864.3; 84,0.84,221.91,969.01,-187.27,0.84,144.84,0.0015489,1892.5; 85,0.85,
            217.2,970.55,-183.77,0.85,143.45,0.0015149,1921.5; 86,0.86,212.24,972.05,
            -180.04,0.86,142.09,0.0014816,1951.2; 87,0.87,207.03,973.52,-176.04,0.87,
            140.75,0.0014489,1981.6; 88,0.88,201.59,974.97,-171.76,0.88,139.44,0.0014168,
            2012.9; 89,0.89,195.92,976.4,-167.17,0.89,138.15,0.0013853,2045; 90,0.9,
            190.03,977.81,-162.24,0.9,136.89,0.0013544,2078; 91,0.91,183.95,979.21,-156.95,
            0.91,135.65,0.0013241,2111.8; 92,0.92,177.69,980.6,-151.25,0.92,134.44,0.0012943,
            2146.7; 93,0.93,171.29,982.01,-145.13,0.93,133.24,0.001265,2182.4; 94,0.94,
            164.77,983.43,-138.52,0.94,132.07,0.0012363,2219.2; 95,0.95,158.17,984.89,
            -131.4,0.95,130.92,0.0012081,2257.1; 96,0.96,151.54,986.4,-123.69,0.96,129.79,
            0.0011803,2296.1; 97,0.97,144.9,987.99,-115.35,0.97,128.68,0.0011531,2336.2;
            98,0.99,131.82,991.5,-96.466,0.99,126.51,0.0010999,2420.2; 99,1,126.51,1085.6,
            104.36,1,126.51,0.00088379,2464.1; 100,1.001,126.51,1085.6,104.36,1.001,
            126.51,0.00088379,2464.1]) "Reference data at -20 °C"
        annotation (Placement(transformation(extent={{-80,60},{-60,80}})));

      AuxillaryModels.VLEPressures_Tx
        data_m10(
        T=263.15,
        vleFluidType1=vleFluidType1,
        vleFluidType2=vleFluidType2,
        redeclare model ActivityModel = ActivityModel,
        table=[0,0,768.93,814.8,-223.58,0,768.93,0.016207,731.63; 1,0.01,767.48,816.25,
            -223.67,0.01,767.14,0.01607,738.52; 2,0.02,766.01,817.68,-223.75,0.02,765.31,
            0.015934,745.49; 3,0.03,764.53,819.1,-223.8,0.03,763.44,0.015797,752.55;
            4,0.04,763.02,820.48,-223.85,0.04,761.51,0.015659,759.7; 5,0.05,761.49,821.85,
            -223.87,0.05,759.52,0.01552,766.94; 6,0.06,759.94,823.2,-223.88,0.06,757.47,
            0.015381,774.27; 7,0.07,758.36,824.52,-223.87,0.07,755.33,0.01524,781.7;
            8,0.08,756.76,825.82,-223.85,0.08,753.1,0.015099,789.21; 9,0.09,755.13,827.1,
            -223.81,0.09,750.77,0.014956,796.83; 10,0.1,753.47,828.36,-223.76,0.1,748.33,
            0.014811,804.54; 11,0.11,751.79,829.59,-223.68,0.11,745.77,0.014664,812.36;
            12,0.12,750.05,830.81,-223.59,0.12,743.07,0.014516,820.28; 13,0.13,748.32,
            832,-223.49,0.13,740.24,0.014365,828.3; 14,0.14,746.54,833.18,-223.36,0.14,
            737.26,0.014213,836.43; 15,0.15,744.74,834.34,-223.22,0.15,734.12,0.014058,
            844.67; 16,0.16,742.91,835.49,-223.06,0.16,730.8,0.0139,853.02; 17,0.17,
            741.05,836.62,-222.88,0.17,727.31,0.013741,861.48; 18,0.18,739.16,837.75,
            -222.68,0.18,723.63,0.013578,870.06; 19,0.19,737.24,838.86,-222.46,0.19,
            719.76,0.013413,878.76; 20,0.2,735.29,839.98,-222.22,0.2,715.68,0.013245,
            887.57; 21,0.21,733.31,841.09,-221.96,0.21,711.4,0.013074,896.52; 22,0.22,
            731.3,842.2,-221.68,0.22,706.9,0.012901,905.58; 23,0.23,729.27,843.32,-221.38,
            0.23,702.19,0.012725,914.78; 24,0.24,727.2,844.45,-221.06,0.24,697.24,0.012545,
            924.1; 25,0.25,725.11,845.59,-220.72,0.25,692.06,0.012363,933.56; 26,0.26,
            722.98,846.75,-220.35,0.26,686.62,0.012178,943.16; 27,0.27,720.82,847.94,
            -219.97,0.27,680.91,0.011989,952.9; 28,0.28,718.64,849.15,-219.56,0.28,674.92,
            0.011797,962.78; 29,0.29,716.42,850.39,-219.13,0.29,668.63,0.011601,972.8;
            30,0.3,714.18,851.67,-218.67,0.3,662,0.011401,982.98; 31,0.31,711.91,852.98,
            -218.2,0.31,655.03,0.011197,993.31; 32,0.32,709.62,854.33,-217.7,0.32,647.69,
            0.010988,1003.8; 33,0.33,707.3,855.73,-217.18,0.33,639.98,0.010775,1014.4;
            34,0.34,704.96,857.16,-216.64,0.34,631.93,0.010558,1025.2; 35,0.35,702.6,
            858.65,-216.07,0.35,623.59,0.010339,1036.2; 36,0.36,700.21,860.18,-215.49,
            0.36,615.03,0.010118,1047.4; 37,0.37,697.81,861.76,-214.88,0.37,606.31,0.0098964,
            1058.7; 38,0.38,695.4,863.39,-214.26,0.38,597.53,0.0096762,1070.2; 39,0.39,
            692.97,865.07,-213.61,0.39,588.73,0.0094581,1081.9; 40,0.4,690.53,866.79,
            -212.95,0.4,579.97,0.0092429,1093.8; 41,0.41,688.07,868.57,-212.26,0.41,
            571.3,0.0090313,1105.8; 42,0.42,685.62,870.39,-211.56,0.42,562.74,0.0088236,
            1118.1; 43,0.43,683.15,872.25,-210.84,0.43,554.31,0.0086202,1130.5; 44,0.44,
            680.68,874.17,-210.1,0.44,546.02,0.0084213,1143.2; 45,0.45,678.21,876.13,
            -209.34,0.45,537.9,0.0082269,1156.1; 46,0.46,675.74,878.13,-208.57,0.46,
            529.95,0.0080372,1169.2; 47,0.47,673.26,880.17,-207.78,0.47,522.17,0.0078522,
            1182.5; 48,0.48,670.79,882.26,-206.97,0.48,514.56,0.0076717,1196.1; 49,0.49,
            668.31,884.38,-206.14,0.49,507.13,0.0074957,1209.9; 50,0.5,665.84,886.54,
            -205.29,0.5,499.87,0.0073243,1223.9; 51,0.51,663.36,888.73,-204.43,0.51,
            492.79,0.0071572,1238.2; 52,0.52,660.89,890.95,-203.55,0.52,485.87,0.0069943,
            1252.7; 53,0.53,658.4,893.21,-202.64,0.53,479.12,0.0068357,1267.5; 54,0.54,
            655.91,895.49,-201.72,0.54,472.54,0.006681,1282.6; 55,0.55,653.41,897.79,
            -200.77,0.55,466.11,0.0065303,1297.9; 56,0.56,650.9,900.11,-199.8,0.56,459.84,
            0.0063835,1313.6; 57,0.57,648.36,902.45,-198.81,0.57,453.72,0.0062403,1329.5;
            58,0.58,645.8,904.8,-197.78,0.58,447.75,0.0061007,1345.7; 59,0.59,643.2,
            907.16,-196.73,0.59,441.92,0.0059646,1362.2; 60,0.6,640.56,909.53,-195.65,
            0.6,436.24,0.0058318,1379; 61,0.61,637.87,911.9,-194.53,0.61,430.68,0.0057023,
            1396.2; 62,0.62,635.11,914.27,-193.38,0.62,425.26,0.005576,1413.7; 63,0.63,
            632.28,916.64,-192.18,0.63,419.97,0.0054527,1431.6; 64,0.64,629.36,919,-190.95,
            0.64,414.8,0.0053323,1449.8; 65,0.65,626.34,921.36,-189.66,0.65,409.75,0.0052148,
            1468.3; 66,0.66,623.19,923.71,-188.33,0.66,404.82,0.0051001,1487.3; 67,0.67,
            619.9,926.04,-186.94,0.67,400,0.004988,1506.6; 68,0.68,616.46,928.36,-185.49,
            0.68,395.29,0.0048785,1526.4; 69,0.69,612.84,930.67,-183.98,0.69,390.68,
            0.0047715,1546.5; 70,0.7,609.01,932.96,-182.39,0.7,386.18,0.004667,1567.1;
            71,0.71,604.96,935.22,-180.73,0.71,381.77,0.0045648,1588.1; 72,0.72,600.66,
            937.47,-178.99,0.72,377.46,0.0044648,1609.6; 73,0.73,596.08,939.7,-177.16,
            0.73,373.25,0.0043671,1631.6; 74,0.74,591.2,941.9,-175.23,0.74,369.13,0.0042715,
            1654; 75,0.75,585.98,944.08,-173.2,0.75,365.09,0.004178,1676.9; 76,0.76,
            580.41,946.24,-171.06,0.76,361.14,0.0040864,1700.4; 77,0.77,574.44,948.38,
            -168.8,0.77,357.27,0.0039968,1724.4; 78,0.78,568.05,950.49,-166.4,0.78,353.49,
            0.0039091,1748.9; 79,0.79,561.2,952.58,-163.86,0.79,349.78,0.0038232,1774.1;
            80,0.8,553.88,954.64,-161.16,0.8,346.14,0.0037391,1799.8; 81,0.81,546.04,
            956.69,-158.3,0.81,342.58,0.0036567,1826.1; 82,0.82,537.67,958.72,-155.26,
            0.82,339.09,0.0035759,1853.1; 83,0.83,528.73,960.73,-152.02,0.83,335.67,
            0.0034968,1880.8; 84,0.84,519.2,962.72,-148.56,0.84,332.32,0.0034192,1909.1;
            85,0.85,509.07,964.7,-144.88,0.85,329.03,0.0033432,1938.2; 86,0.86,498.31,
            966.68,-140.94,0.86,325.81,0.0032687,1968; 87,0.87,486.91,968.65,-136.73,
            0.87,322.65,0.0031955,1998.5; 88,0.88,474.87,970.62,-132.22,0.88,319.54,
            0.0031238,2029.9; 89,0.89,462.18,972.59,-127.4,0.89,316.5,0.0030535,2062.1;
            90,0.9,448.86,974.58,-122.22,0.9,313.51,0.0029844,2095.2; 91,0.91,434.91,
            976.59,-116.66,0.91,310.58,0.0029167,2129.2; 92,0.92,420.36,978.63,-110.69,
            0.92,307.7,0.0028502,2164.1; 93,0.93,405.22,980.72,-104.26,0.93,304.88,0.0027849,
            2200; 94,0.94,389.54,982.86,-97.338,0.94,302.1,0.0027208,2236.9; 95,0.95,
            373.36,985.08,-89.876,0.95,299.37,0.0026579,2274.9; 96,0.96,356.72,987.38,
            -81.823,0.96,296.7,0.002596,2314; 97,0.97,339.66,989.81,-73.122,0.97,294.07,
            0.0025353,2354.2; 98,0.98,322.24,992.38,-63.711,0.98,291.48,0.0024756,2395.7;
            99,0.99,304.5,995.12,-53.519,0.99,288.94,0.002417,2438.4; 100,1,259.87,1051.3,
            65.839,1,259.87,0.0021405,2482.6]) "Reference data at -10 °C"
        annotation (Placement(transformation(extent={{-40,60},{-20,80}})));

      AuxillaryModels.VLEPressures_Tx
        data_0(
        T=273.15,
        vleFluidType1=vleFluidType1,
        vleFluidType2=vleFluidType2,
        redeclare model ActivityModel = ActivityModel,
        table=[0,0,1601.7,806.34,-201.32,0,1601.7,0.032547,744.62; 1,0.01,1599.8,807.72,
            -201.16,0.01,1599.5,0.032304,751.53; 2,0.02,1597.7,809.07,-200.99,0.02,1597.1,
            0.032058,758.53; 3,0.03,1595.7,810.41,-200.8,0.03,1594.7,0.031812,765.61;
            4,0.04,1593.5,811.73,-200.6,0.04,1592.1,0.031563,772.78; 5,0.05,1591.3,813.03,
            -200.38,0.05,1589.4,0.031312,780.04; 6,0.06,1589,814.3,-200.14,0.06,1586.6,
            0.031059,787.4; 7,0.07,1586.7,815.55,-199.9,0.07,1583.5,0.030803,794.84;
            8,0.08,1584.2,816.78,-199.64,0.08,1580.3,0.030545,802.39; 9,0.09,1581.7,
            817.98,-199.36,0.09,1576.8,0.030282,810.02; 10,0.1,1579.1,819.16,-199.07,
            0.1,1573.2,0.030017,817.76; 11,0.11,1576.4,820.32,-198.76,0.11,1569.2,0.029747,
            825.6; 12,0.12,1573.6,821.46,-198.44,0.12,1565,0.029473,833.54; 13,0.13,
            1570.8,822.58,-198.1,0.13,1560.5,0.029195,841.59; 14,0.14,1567.8,823.68,
            -197.74,0.14,1555.7,0.028912,849.75; 15,0.15,1564.8,824.76,-197.37,0.15,
            1550.5,0.028623,858.01; 16,0.16,1561.7,825.82,-196.99,0.16,1545,0.02833,
            866.39; 17,0.17,1558.5,826.87,-196.59,0.17,1539.1,0.02803,874.88; 18,0.18,
            1555.2,827.9,-196.17,0.18,1532.7,0.027725,883.48; 19,0.19,1551.8,828.93,
            -195.73,0.19,1526,0.027414,892.21; 20,0.2,1548.4,829.94,-195.28,0.2,1518.8,
            0.027096,901.05; 21,0.21,1544.9,830.95,-194.81,0.21,1511.1,0.026772,910.02;
            22,0.22,1541.3,831.96,-194.32,0.22,1503,0.026441,919.11; 23,0.23,1537.6,
            832.97,-193.81,0.23,1494.4,0.026104,928.34; 24,0.24,1533.8,833.99,-193.28,
            0.24,1485.2,0.025761,937.69; 25,0.25,1530,835.02,-192.74,0.25,1475.6,0.02541,
            947.18; 26,0.26,1526.1,836.06,-192.17,0.26,1465.4,0.025053,956.81; 27,0.27,
            1522.1,837.12,-191.58,0.27,1454.6,0.024689,966.58; 28,0.28,1518,838.2,-190.97,
            0.28,1443.3,0.024317,976.49; 29,0.29,1513.9,839.31,-190.34,0.29,1431.3,0.023938,
            986.55; 30,0.3,1509.7,840.45,-189.69,0.3,1418.6,0.02355,996.76; 31,0.31,
            1505.4,841.63,-189.02,0.31,1405.3,0.023154,1007.1; 32,0.32,1501,842.84,-188.32,
            0.32,1391.1,0.022749,1017.6; 33,0.33,1496.6,844.09,-187.61,0.33,1376.2,0.022334,
            1028.3; 34,0.34,1492.1,845.39,-186.87,0.34,1360.5,0.02191,1039.2; 35,0.35,
            1487.6,846.74,-186.11,0.35,1343.9,0.021477,1050.2; 36,0.36,1483,848.13,-185.33,
            0.36,1326.7,0.021037,1061.4; 37,0.37,1478.3,849.58,-184.52,0.37,1308.8,0.020592,
            1072.7; 38,0.38,1473.6,851.07,-183.7,0.38,1290.6,0.020145,1084.3; 39,0.39,
            1468.9,852.62,-182.85,0.39,1272.2,0.019699,1096; 40,0.4,1464.1,854.23,-181.99,
            0.4,1253.6,0.019257,1107.9; 41,0.41,1459.3,855.89,-181.1,0.41,1235.1,0.018819,
            1120; 42,0.42,1454.4,857.6,-180.19,0.42,1216.8,0.018389,1132.3; 43,0.43,
            1449.5,859.37,-179.26,0.43,1198.6,0.017965,1144.8; 44,0.44,1444.6,861.2,
            -178.31,0.44,1180.7,0.017551,1157.5; 45,0.45,1439.7,863.08,-177.35,0.45,
            1163.1,0.017144,1170.4; 46,0.46,1434.7,865.02,-176.36,0.46,1145.8,0.016747,
            1183.6; 47,0.47,1429.7,867.02,-175.35,0.47,1128.8,0.01636,1197; 48,0.48,
            1424.8,869.08,-174.33,0.48,1112.2,0.015981,1210.6; 49,0.49,1419.8,871.19,
            -173.28,0.49,1095.9,0.015612,1224.4; 50,0.5,1414.8,873.35,-172.22,0.5,1080.1,
            0.015252,1238.5; 51,0.51,1409.7,875.57,-171.14,0.51,1064.5,0.014901,1252.8;
            52,0.52,1404.7,877.83,-170.04,0.52,1049.4,0.014558,1267.4; 53,0.53,1399.7,
            880.14,-168.91,0.53,1034.6,0.014225,1282.2; 54,0.54,1394.6,882.5,-167.77,
            0.54,1020.1,0.0139,1297.3; 55,0.55,1389.6,884.89,-166.6,0.55,1006,0.013583,
            1312.7; 56,0.56,1384.5,887.32,-165.41,0.56,992.2,0.013274,1328.4; 57,0.57,
            1379.4,889.79,-164.19,0.57,978.75,0.012973,1344.4; 58,0.58,1374.2,892.28,
            -162.95,0.58,965.62,0.012679,1360.6; 59,0.59,1369,894.79,-161.67,0.59,952.81,
            0.012393,1377.2; 60,0.6,1363.8,897.32,-160.37,0.6,940.3,0.012114,1394.1;
            61,0.61,1358.4,899.86,-159.03,0.61,928.08,0.011842,1411.3; 62,0.62,1353,
            902.41,-157.65,0.62,916.15,0.011576,1428.9; 63,0.63,1347.4,904.98,-156.23,
            0.63,904.51,0.011317,1446.8; 64,0.64,1341.7,907.54,-154.77,0.64,893.13,0.011064,
            1465; 65,0.65,1335.8,910.1,-153.26,0.65,882.02,0.010818,1483.6; 66,0.66,
            1329.7,912.67,-151.71,0.66,871.16,0.010577,1502.7; 67,0.67,1323.3,915.22,
            -150.1,0.67,860.56,0.010341,1522.1; 68,0.68,1316.7,917.77,-148.43,0.68,850.19,
            0.010112,1541.9; 69,0.69,1309.7,920.32,-146.69,0.69,840.05,0.0098872,1562.1;
            70,0.7,1302.4,922.85,-144.89,0.7,830.15,0.0096679,1582.7; 71,0.71,1294.7,
            925.37,-143.01,0.71,820.46,0.0094535,1603.8; 72,0.72,1286.5,927.87,-141.05,
            0.72,810.98,0.0092441,1625.3; 73,0.73,1277.7,930.37,-139,0.73,801.71,0.0090392,
            1647.4; 74,0.74,1268.4,932.84,-136.86,0.74,792.65,0.008839,1669.9; 75,0.75,
            1258.5,935.31,-134.62,0.75,783.77,0.0086431,1692.9; 76,0.76,1247.9,937.76,
            -132.26,0.76,775.09,0.0084515,1716.4; 77,0.77,1236.5,940.2,-129.79,0.77,
            766.59,0.008264,1740.5; 78,0.78,1224.2,942.62,-127.18,0.78,758.26,0.0080804,
            1765.1; 79,0.79,1211.1,945.03,-124.43,0.79,750.11,0.0079008,1790.3; 80,0.8,
            1197,947.43,-121.53,0.8,742.12,0.007725,1816.1; 81,0.81,1181.8,949.81,-118.46,
            0.81,734.3,0.0075527,1842.5; 82,0.82,1165.5,952.19,-115.21,0.82,726.64,0.0073841,
            1869.6; 83,0.83,1148,954.57,-111.76,0.83,719.13,0.0072188,1897.3; 84,0.84,
            1129.3,956.94,-108.1,0.84,711.77,0.0070569,1925.8; 85,0.85,1109.2,959.31,
            -104.22,0.85,704.55,0.0068983,1954.9; 86,0.86,1087.6,961.68,-100.08,0.86,
            697.47,0.0067428,1984.8; 87,0.87,1064.6,964.06,-95.671,0.87,690.53,0.0065903,
            2015.5; 88,0.88,1040.1,966.46,-90.971,0.88,683.73,0.0064409,2046.9; 89,0.89,
            1014,968.88,-85.952,0.89,677.05,0.0062943,2079.2; 90,0.9,986.25,971.32,-80.588,
            0.9,670.5,0.0061505,2112.4; 91,0.91,956.83,973.79,-74.85,0.91,664.07,0.0060094,
            2146.5; 92,0.92,925.69,976.31,-68.706,0.92,657.76,0.005871,2181.5; 93,0.93,
            892.81,978.89,-62.12,0.93,651.57,0.0057352,2217.5; 94,0.94,858.17,981.53,
            -55.056,0.94,645.49,0.0056019,2254.5; 95,0.95,821.74,984.25,-47.471,0.95,
            639.52,0.005471,2292.6; 96,0.96,783.5,987.07,-39.323,0.96,633.65,0.0053426,
            2331.8; 97,0.97,743.41,990.01,-30.56,0.97,627.89,0.0052164,2372.2; 98,0.98,
            701.41,993.09,-21.132,0.98,622.23,0.0050925,2413.8; 99,0.99,657.39,996.34,
            -10.98,0.99,616.67,0.0049708,2456.7; 100,1,611.15,999.86,0.09555,1,611.15,
            0.0048508,2500.9]) "Reference data at 0 °C"
        annotation (Placement(transformation(extent={{20,60},{40,80}})));

      AuxillaryModels.VLEPressures_Tx
        data_10(
        T=283.15,
        vleFluidType1=vleFluidType1,
        vleFluidType2=vleFluidType2,
        redeclare model ActivityModel = ActivityModel,
        table=[0,0,3148.5,797.86,-178.42,0,3148.5,0.061788,757.82; 1,0.01,3146.4,799.17,
            -178.03,0.01,3146.2,0.061366,764.75; 2,0.02,3144.1,800.47,-177.62,0.02,3143.7,
            0.060942,771.77; 3,0.03,3141.7,801.74,-177.2,0.03,3141.1,0.060513,778.87;
            4,0.04,3139.2,803,-176.77,0.04,3138.1,0.060081,786.06; 5,0.05,3136.4,804.23,
            -176.32,0.05,3134.9,0.059644,793.34; 6,0.06,3133.5,805.44,-175.86,0.06,3131.4,
            0.059201,800.72; 7,0.07,3130.3,806.63,-175.39,0.07,3127.6,0.058753,808.19;
            8,0.08,3127,807.79,-174.9,0.08,3123.3,0.058299,815.75; 9,0.09,3123.5,808.94,
            -174.4,0.09,3118.7,0.057839,823.41; 10,0.1,3119.7,810.06,-173.88,0.1,3113.6,
            0.057371,831.17; 11,0.11,3115.8,811.16,-173.35,0.11,3108,0.056896,839.03;
            12,0.12,3111.6,812.24,-172.8,0.12,3101.9,0.056412,847; 13,0.13,3107.2,813.3,
            -172.25,0.13,3095.2,0.05592,855.07; 14,0.14,3102.7,814.33,-171.67,0.14,3087.9,
            0.055418,863.25; 15,0.15,3097.9,815.35,-171.09,0.15,3080,0.054906,871.54;
            16,0.16,3092.9,816.35,-170.49,0.16,3071.3,0.054384,879.94; 17,0.17,3087.7,
            817.33,-169.87,0.17,3061.9,0.05385,888.45; 18,0.18,3082.3,818.3,-169.24,
            0.18,3051.7,0.053305,897.08; 19,0.19,3076.7,819.26,-168.59,0.19,3040.7,0.052748,
            905.83; 20,0.2,3071,820.21,-167.93,0.2,3028.8,0.052178,914.71; 21,0.21,3065,
            821.14,-167.25,0.21,3015.9,0.051595,923.7; 22,0.22,3058.8,822.08,-166.55,
            0.22,3002.1,0.050999,932.82; 23,0.23,3052.5,823.01,-165.84,0.23,2987.3,0.05039,
            942.07; 24,0.24,3046,823.95,-165.11,0.24,2971.5,0.049766,951.46; 25,0.25,
            3039.3,824.89,-164.36,0.25,2954.6,0.049129,960.98; 26,0.26,3032.4,825.85,
            -163.6,0.26,2936.6,0.048478,970.63; 27,0.27,3025.4,826.81,-162.81,0.27,2917.5,
            0.047813,980.43; 28,0.28,3018.2,827.8,-162.01,0.28,2897.2,0.047133,990.37;
            29,0.29,3010.8,828.81,-161.18,0.29,2875.7,0.046438,1000.5; 30,0.3,3003.3,
            829.85,-160.34,0.3,2852.9,0.045728,1010.7; 31,0.31,2995.6,830.92,-159.47,
            0.31,2828.8,0.045002,1021.1; 32,0.32,2987.8,832.03,-158.58,0.32,2803.2,0.044258,
            1031.6; 33,0.33,2979.8,833.17,-157.67,0.33,2776,0.043497,1042.4; 34,0.34,
            2971.6,834.35,-156.74,0.34,2747.3,0.042717,1053.2; 35,0.35,2963.3,835.58,
            -155.78,0.35,2716.8,0.041917,1064.3; 36,0.36,2954.9,836.86,-154.8,0.36,2684.7,
            0.0411,1075.5; 37,0.37,2946.4,838.19,-153.8,0.37,2651,0.040266,1086.9; 38,
            0.38,2937.7,839.57,-152.78,0.38,2616.1,0.039422,1098.5; 39,0.39,2928.9,841.01,
            -151.73,0.39,2580.2,0.038571,1110.2; 40,0.4,2920,842.5,-150.67,0.4,2543.7,
            0.037721,1122.2; 41,0.41,2911,844.05,-149.57,0.41,2506.9,0.036875,1134.3;
            42,0.42,2901.9,845.66,-148.46,0.42,2470.2,0.036039,1146.7; 43,0.43,2892.7,
            847.34,-147.32,0.43,2433.6,0.035213,1159.2; 44,0.44,2883.4,849.08,-146.16,
            0.44,2397.4,0.034402,1172; 45,0.45,2874.1,850.89,-144.98,0.45,2361.6,0.033605,
            1184.9; 46,0.46,2864.7,852.76,-143.78,0.46,2326.4,0.032825,1198.1; 47,0.47,
            2855.2,854.71,-142.55,0.47,2291.8,0.032062,1211.5; 48,0.48,2845.7,856.72,
            -141.3,0.48,2257.8,0.031317,1225.2; 49,0.49,2836.1,858.81,-140.03,0.49,2224.5,
            0.030589,1239; 50,0.5,2826.5,860.98,-138.74,0.5,2192,0.029879,1253.2; 51,
            0.51,2816.9,863.21,-137.43,0.51,2160.1,0.029186,1267.5; 52,0.52,2807.3,865.51,
            -136.09,0.52,2128.9,0.02851,1282.2; 53,0.53,2797.6,867.87,-134.73,0.53,2098.5,
            0.027851,1297; 54,0.54,2787.9,870.3,-133.35,0.54,2068.8,0.027209,1312.2;
            55,0.55,2778.1,872.79,-131.94,0.55,2039.7,0.026583,1327.6; 56,0.56,2768.4,
            875.32,-130.51,0.56,2011.3,0.025972,1343.4; 57,0.57,2758.6,877.9,-129.04,
            0.57,1983.6,0.025377,1359.4; 58,0.58,2748.7,880.52,-127.55,0.58,1956.6,0.024797,
            1375.7; 59,0.59,2738.8,883.18,-126.03,0.59,1930.2,0.024232,1392.3; 60,0.6,
            2728.8,885.86,-124.48,0.6,1904.4,0.023681,1409.2; 61,0.61,2718.7,888.57,
            -122.88,0.61,1879.3,0.023143,1426.5; 62,0.62,2708.4,891.3,-121.26,0.62,1854.7,
            0.022619,1444.1; 63,0.63,2697.9,894.04,-119.59,0.63,1830.7,0.022107,1462.1;
            64,0.64,2687.2,896.79,-117.87,0.64,1807.3,0.021608,1480.4; 65,0.65,2676.2,
            899.55,-116.11,0.65,1784.4,0.021121,1499.1; 66,0.66,2664.9,902.31,-114.3,
            0.66,1762,0.020646,1518.1; 67,0.67,2653.1,905.07,-112.44,0.67,1740.2,0.020182,
            1537.6; 68,0.68,2640.9,907.83,-110.52,0.68,1718.8,0.019729,1557.5; 69,0.69,
            2628.2,910.59,-108.53,0.69,1697.9,0.019287,1577.7; 70,0.7,2614.9,913.34,
            -106.48,0.7,1677.5,0.018855,1598.4; 71,0.71,2600.8,916.09,-104.35,0.71,1657.6,
            0.018433,1619.6; 72,0.72,2586,918.83,-102.15,0.72,1638.1,0.01802,1641.2;
            73,0.73,2570.2,921.57,-99.859,0.73,1619,0.017617,1663.3; 74,0.74,2553.4,
            924.29,-97.475,0.74,1600.4,0.017223,1685.8; 75,0.75,2535.5,927.01,-94.991,
            0.75,1582.1,0.016837,1708.9; 76,0.76,2516.4,929.72,-92.399,0.76,1564.3,0.016461,
            1732.5; 77,0.77,2495.8,932.43,-89.689,0.77,1546.8,0.016092,1756.7; 78,0.78,
            2473.8,935.13,-86.853,0.78,1529.7,0.015731,1781.4; 79,0.79,2450,937.82,-83.879,
            0.79,1512.9,0.015378,1806.6; 80,0.8,2424.4,940.51,-80.756,0.8,1496.5,0.015033,
            1832.5; 81,0.81,2396.9,943.19,-77.471,0.81,1480.4,0.014695,1859; 82,0.82,
            2367.1,945.88,-74.012,0.82,1464.7,0.014364,1886.2; 83,0.83,2335,948.56,-70.364,
            0.83,1449.3,0.01404,1914; 84,0.84,2300.4,951.25,-66.511,0.84,1434.2,0.013722,
            1942.5; 85,0.85,2263.1,953.95,-62.437,0.85,1419.4,0.013411,1971.7; 86,0.86,
            2222.9,956.66,-58.123,0.86,1404.8,0.013106,2001.7; 87,0.87,2179.5,959.38,
            -53.549,0.87,1390.6,0.012808,2032.4; 88,0.88,2132.9,962.12,-48.695,0.88,
            1376.7,0.012515,2064; 89,0.89,2082.7,964.89,-43.536,0.89,1363,0.012228,2096.4;
            90,0.9,2028.9,967.68,-38.049,0.9,1349.5,0.011946,2129.6; 91,0.91,1971.1,
            970.52,-32.206,0.91,1336.4,0.01167,2163.8; 92,0.92,1909.1,973.4,-25.978,
            0.92,1323.4,0.011399,2198.9; 93,0.93,1842.7,976.33,-19.334,0.93,1310.8,0.011134,
            2235; 94,0.94,1771.7,979.34,-12.241,0.94,1298.3,0.010873,2272.2; 95,0.95,
            1695.8,982.42,-4.6608,0.95,1286.1,0.010617,2310.4; 96,0.96,1614.7,985.6,
            3.4445,0.96,1274.1,0.010366,2349.7; 97,0.97,1527.9,988.89,12.118,0.97,1262.3,
            0.01012,2390.2; 98,0.98,1435,992.31,21.405,0.98,1250.7,0.009878,2431.9;
            99,0.99,1335.4,995.89,31.355,0.99,1239.4,0.0096404,2474.9; 100,1,1228.2,
            999.65,42.021,1,1228.2,0.0094071,2519.2]) "Reference data at 10 °C"
        annotation (Placement(transformation(extent={{60,60},{80,80}})));

      AuxillaryModels.VLEPressures_Tx
        data_20(
        T=293.15,
        vleFluidType1=vleFluidType1,
        vleFluidType2=vleFluidType2,
        redeclare model ActivityModel = ActivityModel,
        table=[0,0,5875.9,789.34,-154.82,0,5875.9,0.11156,771.18; 1,0.01,5874.7,790.59,
            -154.22,0.01,5874.7,0.11086,778.13; 2,0.02,5873.1,791.83,-153.59,0.02,5873,
            0.11014,785.17; 3,0.03,5871.2,793.05,-152.96,0.03,5870.9,0.10942,792.29;
            4,0.04,5868.8,794.24,-152.31,0.04,5868.4,0.1087,799.5; 5,0.05,5866.1,795.42,
            -151.65,0.05,5865.3,0.10796,806.8; 6,0.06,5863,796.58,-150.97,0.06,5861.7,
            0.10721,814.2; 7,0.07,5859.5,797.72,-150.28,0.07,5857.5,0.10645,821.69;
            8,0.08,5855.5,798.83,-149.58,0.08,5852.6,0.10568,829.27; 9,0.09,5851,799.93,
            -148.86,0.09,5847,0.1049,836.95; 10,0.1,5846.1,801,-148.14,0.1,5840.5,0.10411,
            844.74; 11,0.11,5840.8,802.05,-147.39,0.11,5833.2,0.1033,852.62; 12,0.12,
            5835,803.08,-146.64,0.12,5825,0.10248,860.61; 13,0.13,5828.8,804.1,-145.87,
            0.13,5815.7,0.10164,868.7; 14,0.14,5822.1,805.09,-145.09,0.14,5805.4,0.10079,
            876.9; 15,0.15,5815,806.06,-144.3,0.15,5793.9,0.099913,885.21; 16,0.16,5807.4,
            807.02,-143.49,0.16,5781.1,0.099021,893.64; 17,0.17,5799.4,807.95,-142.67,
            0.17,5766.9,0.09811,902.17; 18,0.18,5790.9,808.88,-141.83,0.18,5751.4,0.097177,
            910.83; 19,0.19,5782.1,809.79,-140.98,0.19,5734.3,0.096222,919.6; 20,0.2,
            5772.8,810.69,-140.12,0.2,5715.6,0.095244,928.5; 21,0.21,5763.2,811.58,-139.24,
            0.21,5695.1,0.094242,937.52; 22,0.22,5753.1,812.47,-138.34,0.22,5672.9,0.093215,
            946.67; 23,0.23,5742.7,813.35,-137.43,0.23,5648.9,0.092163,955.95; 24,0.24,
            5731.9,814.24,-136.5,0.24,5622.9,0.091086,965.36; 25,0.25,5720.7,815.13,
            -135.56,0.25,5594.9,0.089982,974.9; 26,0.26,5709.2,816.02,-134.6,0.26,5564.8,
            0.088852,984.59; 27,0.27,5697.3,816.93,-133.62,0.27,5532.6,0.087695,994.41;
            28,0.28,5685.1,817.86,-132.62,0.28,5498.2,0.086511,1004.4; 29,0.29,5672.5,
            818.81,-131.6,0.29,5461.5,0.085299,1014.5; 30,0.3,5659.6,819.78,-130.56,
            0.3,5422.5,0.084059,1024.8; 31,0.31,5646.4,820.78,-129.51,0.31,5380.9,0.082789,
            1035.2; 32,0.32,5632.9,821.81,-128.43,0.32,5336.7,0.081489,1045.8; 33,0.33,
            5619,822.88,-127.32,0.33,5289.8,0.080158,1056.5; 34,0.34,5604.9,823.98,-126.2,
            0.34,5240,0.078794,1067.4; 35,0.35,5590.4,825.13,-125.05,0.35,5187,0.077394,
            1078.5; 36,0.36,5575.7,826.33,-123.88,0.36,5130.8,0.075959,1089.8; 37,0.37,
            5560.7,827.57,-122.69,0.37,5071.3,0.074488,1101.2; 38,0.38,5545.4,828.86,
            -121.47,0.38,5008.7,0.072987,1112.8; 39,0.39,5529.9,830.21,-120.23,0.39,
            4943.6,0.071463,1124.6; 40,0.4,5514.1,831.62,-118.96,0.4,4876.5,0.069926,
            1136.6; 41,0.41,5498.1,833.09,-117.67,0.41,4808.2,0.068387,1148.8; 42,0.42,
            5481.9,834.62,-116.35,0.42,4739.2,0.066855,1161.1; 43,0.43,5465.4,836.21,
            -115,0.43,4670,0.065337,1173.7; 44,0.44,5448.8,837.88,-113.64,0.44,4601.1,
            0.063839,1186.5; 45,0.45,5432,839.62,-112.24,0.45,4532.8,0.062365,1199.5;
            46,0.46,5415,841.43,-110.82,0.46,4465.3,0.060917,1212.7; 47,0.47,5397.8,
            843.33,-109.38,0.47,4398.8,0.059499,1226.2; 48,0.48,5380.6,845.31,-107.9,
            0.48,4333.4,0.058112,1239.9; 49,0.49,5363.2,847.37,-106.41,0.49,4269.2,0.056755,
            1253.8; 50,0.5,5345.7,849.52,-104.88,0.5,4206.3,0.055431,1268; 51,0.51,5328.1,
            851.76,-103.33,0.51,4144.6,0.054138,1282.4; 52,0.52,5310.4,854.08,-101.76,
            0.52,4084.3,0.052876,1297; 53,0.53,5292.7,856.49,-100.16,0.53,4025.3,0.051646,
            1312; 54,0.54,5274.9,858.97,-98.525,0.54,3967.7,0.050446,1327.2; 55,0.55,
            5257,861.52,-96.866,0.55,3911.3,0.049277,1342.7; 56,0.56,5239.1,864.14,-95.178,
            0.56,3856.3,0.048137,1358.4; 57,0.57,5221.2,866.82,-93.459,0.57,3802.5,0.047025,
            1374.5; 58,0.58,5203.1,869.55,-91.708,0.58,3750.1,0.045942,1390.8; 59,0.59,
            5185,872.32,-89.924,0.59,3698.8,0.044886,1407.5; 60,0.6,5166.7,875.13,-88.105,
            0.6,3648.8,0.043856,1424.5; 61,0.61,5148.3,877.97,-86.249,0.61,3599.9,0.042852,
            1441.8; 62,0.62,5129.7,880.84,-84.354,0.62,3552.2,0.041873,1459.5; 63,0.63,
            5110.7,883.73,-82.417,0.63,3505.6,0.040918,1477.5; 64,0.64,5091.4,886.63,
            -80.436,0.64,3460.1,0.039987,1495.9; 65,0.65,5071.7,889.55,-78.409,0.65,
            3415.7,0.039079,1514.6; 66,0.66,5051.5,892.48,-76.331,0.66,3372.3,0.038192,
            1533.7; 67,0.67,5030.7,895.42,-74.199,0.67,3329.8,0.037327,1553.2; 68,0.68,
            5009.1,898.36,-72.01,0.68,3288.4,0.036482,1573.1; 69,0.69,4986.7,901.3,-69.76,
            0.69,3247.9,0.035658,1593.5; 70,0.7,4963.2,904.24,-67.443,0.7,3208.4,0.034852,
            1614.2; 71,0.71,4938.7,907.19,-65.055,0.71,3169.7,0.034066,1635.4; 72,0.72,
            4912.8,910.13,-62.591,0.72,3131.9,0.033298,1657.1; 73,0.73,4885.5,913.07,
            -60.044,0.73,3094.9,0.032547,1679.2; 74,0.74,4856.5,916.01,-57.407,0.74,
            3058.7,0.031813,1701.9; 75,0.75,4825.6,918.95,-54.675,0.75,3023.4,0.031096,
            1725; 76,0.76,4792.5,921.89,-51.839,0.76,2988.8,0.030395,1748.7; 77,0.77,
            4757.2,924.83,-48.89,0.77,2954.9,0.02971,1772.9; 78,0.78,4719.2,927.76,-45.821,
            0.78,2921.8,0.029039,1797.6; 79,0.79,4678.2,930.7,-42.62,0.79,2889.3,0.028383,
            1823; 80,0.8,4634.1,933.63,-39.278,0.8,2857.6,0.027742,1848.9; 81,0.81,4586.4,
            936.57,-35.783,0.81,2826.5,0.027113,1875.5; 82,0.82,4534.8,939.52,-32.122,
            0.82,2796,0.026499,1902.7; 83,0.83,4479,942.47,-28.283,0.83,2766.2,0.025897,
            1930.6; 84,0.84,4418.4,945.42,-24.25,0.84,2737,0.025307,1959.2; 85,0.85,
            4352.8,948.39,-20.009,0.85,2708.3,0.02473,1988.5; 86,0.86,4281.6,951.38,
            -15.542,0.86,2680.3,0.024164,2018.5; 87,0.87,4204.4,954.38,-10.831,0.87,
            2652.8,0.02361,2049.4; 88,0.88,4120.7,957.4,-5.8563,0.88,2625.8,0.023068,
            2081; 89,0.89,4029.9,960.45,-0.59756,0.89,2599.4,0.022535,2113.5; 90,0.9,
            3931.4,963.53,4.9682,0.9,2573.4,0.022014,2146.8; 91,0.91,3824.6,966.65,10.865,
            0.91,2548,0.021502,2181.1; 92,0.92,3708.8,969.81,17.12,0.92,2523,0.021001,
            2216.3; 93,0.93,3583.3,973.03,23.761,0.93,2498.6,0.020509,2252.5; 94,0.94,
            3447.2,976.31,30.818,0.94,2474.5,0.020026,2289.7; 95,0.95,3299.5,979.67,
            38.324,0.95,2450.9,0.019553,2328; 96,0.96,3139.2,983.11,46.315,0.96,2427.8,
            0.019088,2367.5; 97,0.97,2964.8,986.66,54.827,0.97,2405.1,0.018632,2408.1;
            98,0.98,2774.9,990.34,63.901,0.98,2382.8,0.018185,2449.9; 99,0.99,2567.2,
            994.16,73.581,0.99,2360.8,0.017745,2493; 100,1,2339.3,998.16,83.914,1,2339.3,
            0.017314,2537.4]) "Reference data at 20 °C"
        annotation (Placement(transformation(extent={{-80,20},{-60,40}})));

      AuxillaryModels.VLEPressures_Tx
        data_30(
        T=303.15,
        vleFluidType1=vleFluidType1,
        vleFluidType2=vleFluidType2,
        redeclare model ActivityModel = ActivityModel,
        table=[0,0,10467,780.73,-130.47,0,10467,0.19263,784.67; 1,0.01,10469,781.93,
            -129.66,0.01,10469,0.19148,791.64; 2,0.02,10470,783.12,-128.84,0.02,10470,
            0.19031,798.69; 3,0.03,10470,784.29,-128,0.03,10470,0.18913,805.83; 4,0.04,
            10469,785.44,-127.15,0.04,10469,0.18794,813.06; 5,0.05,10468,786.57,-126.28,
            0.05,10467,0.18673,820.38; 6,0.06,10465,787.68,-125.41,0.06,10465,0.18551,
            827.79; 7,0.07,10462,788.77,-124.52,0.07,10461,0.18426,835.3; 8,0.08,10458,
            789.84,-123.61,0.08,10457,0.183,842.9; 9,0.09,10453,790.9,-122.7,0.09,10451,
            0.18172,850.6; 10,0.1,10448,791.93,-121.77,0.1,10443,0.18041,858.41; 11,
            0.11,10441,792.95,-120.83,0.11,10435,0.17908,866.31; 12,0.12,10434,793.94,
            -119.88,0.12,10424,0.17773,874.32; 13,0.13,10425,794.92,-118.91,0.13,10412,
            0.17635,882.43; 14,0.14,10416,795.88,-117.93,0.14,10398,0.17494,890.66;
            15,0.15,10406,796.82,-116.94,0.15,10382,0.1735,898.99; 16,0.16,10395,797.75,
            -115.93,0.16,10364,0.17203,907.43; 17,0.17,10383,798.66,-114.92,0.17,10344,
            0.17053,915.99; 18,0.18,10370,799.55,-113.89,0.18,10321,0.16899,924.67;
            19,0.19,10357,800.44,-112.84,0.19,10296,0.16741,933.47; 20,0.2,10343,801.31,
            -111.78,0.2,10268,0.1658,942.39; 21,0.21,10328,802.18,-110.71,0.21,10237,
            0.16414,951.43; 22,0.22,10312,803.04,-109.62,0.22,10202,0.16244,960.61;
            23,0.23,10295,803.9,-108.52,0.23,10165,0.1607,969.91; 24,0.24,10278,804.76,
            -107.4,0.24,10124,0.15891,979.35; 25,0.25,10260,805.62,-106.27,0.25,10080,
            0.15708,988.92; 26,0.26,10241,806.49,-105.12,0.26,10032,0.1552,998.63; 27,
            0.27,10222,807.37,-103.95,0.27,9980.2,0.15327,1008.5; 28,0.28,10202,808.27,
            -102.76,0.28,9924.4,0.15129,1018.5; 29,0.29,10181,809.18,-101.55,0.29,9864.6,
            0.14926,1028.6; 30,0.3,10160,810.12,-100.33,0.3,9800.5,0.14719,1038.9; 31,
            0.31,10138,811.08,-99.082,0.31,9732.1,0.14506,1049.4; 32,0.32,10116,812.07,
            -97.815,0.32,9659.2,0.14288,1060; 33,0.33,10093,813.1,-96.526,0.33,9581.4,
            0.14065,1070.8; 34,0.34,10069,814.17,-95.214,0.34,9498.6,0.13836,1081.7;
            35,0.35,10045,815.27,-93.879,0.35,9410.5,0.13602,1092.8; 36,0.36,10020,816.42,
            -92.519,0.36,9316.7,0.13361,1104.1; 37,0.37,9994.7,817.61,-91.135,0.37,9216.9,
            0.13114,1115.6; 38,0.38,9968.9,818.86,-89.725,0.38,9111.2,0.1286,1127.2;
            39,0.39,9942.6,820.16,-88.289,0.39,8999.9,0.12601,1139; 40,0.4,9915.8,821.51,
            -86.827,0.4,8883.9,0.12339,1151.1; 41,0.41,9888.5,822.93,-85.337,0.41,8764.3,
            0.12073,1163.3; 42,0.42,9860.8,824.41,-83.82,0.42,8642.3,0.11808,1175.7;
            43,0.43,9832.7,825.96,-82.275,0.43,8519,0.11543,1188.3; 44,0.44,9804.1,827.57,
            -80.701,0.44,8395.4,0.11281,1201.1; 45,0.45,9775.2,829.27,-79.098,0.45,8272.1,
            0.11022,1214.2; 46,0.46,9745.9,831.05,-77.466,0.46,8149.7,0.10767,1227.5;
            47,0.47,9716.3,832.91,-75.805,0.47,8028.8,0.10516,1240.9; 48,0.48,9686.3,
            834.85,-74.114,0.48,7909.5,0.10271,1254.7; 49,0.49,9656.1,836.9,-72.393,
            0.49,7792.2,0.10031,1268.6; 50,0.5,9625.6,839.03,-70.641,0.5,7677,0.097959,
            1282.8; 51,0.51,9594.9,841.26,-68.859,0.51,7564,0.095666,1297.3; 52,0.52,
            9564,843.59,-67.045,0.52,7453.4,0.093427,1312; 53,0.53,9533,846,-65.201,
            0.53,7345.1,0.091243,1327; 54,0.54,9501.8,848.51,-63.324,0.54,7239.1,0.089112,
            1342.2; 55,0.55,9470.4,851.1,-61.414,0.55,7135.5,0.087035,1357.7; 56,0.56,
            9439,853.76,-59.472,0.56,7034.3,0.085009,1373.6; 57,0.57,9407.4,856.5,-57.495,
            0.57,6935.5,0.083035,1389.7; 58,0.58,9375.7,859.29,-55.484,0.58,6838.9,0.08111,
            1406.1; 59,0.59,9343.9,862.14,-53.436,0.59,6744.5,0.079234,1422.8; 60,0.6,
            9311.8,865.03,-51.351,0.6,6652.4,0.077405,1439.8; 61,0.61,9279.5,867.97,
            -49.227,0.61,6562.5,0.075621,1457.2; 62,0.62,9246.8,870.94,-47.063,0.62,
            6474.7,0.073883,1474.9; 63,0.63,9213.8,873.93,-44.856,0.63,6388.9,0.072187,
            1493; 64,0.64,9180.2,876.95,-42.603,0.64,6305.2,0.070534,1511.4; 65,0.65,
            9145.9,880,-40.304,0.65,6223.4,0.068921,1530.2; 66,0.66,9110.9,883.05,-37.955,
            0.66,6143.5,0.067347,1549.3; 67,0.67,9075,886.12,-35.552,0.67,6065.4,0.065812,
            1568.9; 68,0.68,9037.9,889.2,-33.093,0.68,5989.2,0.064314,1588.8; 69,0.69,
            8999.6,892.29,-30.574,0.69,5914.7,0.062851,1609.2; 70,0.7,8959.7,895.39,
            -27.991,0.7,5841.9,0.061423,1630.1; 71,0.71,8918,898.5,-25.339,0.71,5770.8,
            0.060029,1651.3; 72,0.72,8874.3,901.61,-22.614,0.72,5701.2,0.058667,1673;
            73,0.73,8828.3,904.72,-19.809,0.73,5633.3,0.057337,1695.2; 74,0.74,8779.7,
            907.84,-16.92,0.74,5566.8,0.056037,1717.9; 75,0.75,8728,910.96,-13.939,0.75,
            5501.8,0.054767,1741.1; 76,0.76,8672.9,914.09,-10.86,0.76,5438.2,0.053526,
            1764.8; 77,0.77,8614,917.22,-7.6751,0.77,5375.9,0.052312,1789.1; 78,0.78,
            8550.9,920.35,-4.3762,0.78,5315.1,0.051125,1813.9; 79,0.79,8482.9,923.49,
            -0.95449,0.79,5255.5,0.049964,1839.4; 80,0.8,8409.5,926.64,2.5999,0.8,5197.2,
            0.048828,1865.4; 81,0.81,8330.2,929.79,6.2973,0.81,5140.1,0.047717,1892;
            82,0.82,8244.3,932.95,10.149,0.82,5084.2,0.04663,1919.3; 83,0.83,8151,936.12,
            14.167,0.83,5029.4,0.045566,1947.2; 84,0.84,8049.6,939.3,18.365,0.84,4975.8,
            0.044524,1975.9; 85,0.85,7939.2,942.5,22.757,0.85,4923.2,0.043503,2005.3;
            86,0.86,7818.9,945.71,27.358,0.86,4871.8,0.042504,2035.4; 87,0.87,7687.7,
            948.94,32.185,0.87,4821.3,0.041525,2066.3; 88,0.88,7544.4,952.2,37.256,0.88,
            4771.8,0.040566,2098; 89,0.89,7388,955.48,42.589,0.89,4723.3,0.039626,2130.6;
            90,0.9,7216.9,958.79,48.205,0.9,4675.8,0.038705,2164; 91,0.91,7029.8,962.15,
            54.126,0.91,4629.2,0.037803,2198.4; 92,0.92,6825,965.54,60.377,0.92,4583.5,
            0.036917,2233.7; 93,0.93,6600.7,968.99,66.982,0.93,4538.6,0.036049,2269.9;
            94,0.94,6354.7,972.5,73.969,0.94,4494.6,0.035198,2307.3; 95,0.95,6084.5,
            976.08,81.369,0.95,4451.4,0.034363,2345.7; 96,0.96,5787.4,979.75,89.211,
            0.96,4409,0.033543,2385.2; 97,0.97,5459.8,983.51,97.531,0.97,4367.4,0.032739,
            2425.9; 98,0.98,5097.6,987.4,106.37,0.98,4326.5,0.03195,2467.8; 99,0.99,
            4695.5,991.42,115.75,0.99,4286.4,0.031176,2511; 100,1,4247,995.61,125.73,
            1,4247,0.030415,2555.5]) "Reference data at 30 °C"
        annotation (Placement(transformation(extent={{-40,20},{-20,40}})));

      AuxillaryModels.VLEPressures_Tx
        data_40(
        T=313.15,
        vleFluidType1=vleFluidType1,
        vleFluidType2=vleFluidType2,
        redeclare model ActivityModel = ActivityModel,
        table=[0,0,17880,772.01,-105.3,0,17880,0.31954,798.22; 1,0.01,17887,773.16,-104.3,
            0.01,17887,0.31771,805.2; 2,0.02,17894,774.3,-103.29,0.02,17893,0.31586,
            812.27; 3,0.03,17898,775.42,-102.26,0.03,17898,0.31398,819.43; 4,0.04,17902,
            776.52,-101.22,0.04,17902,0.31208,826.67; 5,0.05,17904,777.61,-100.17,0.05,
            17904,0.31015,834.01; 6,0.06,17905,778.69,-99.106,0.06,17905,0.30819,841.44;
            7,0.07,17904,779.74,-98.028,0.07,17903,0.30621,848.96; 8,0.08,17901,780.78,
            -96.937,0.08,17900,0.30419,856.59; 9,0.09,17897,781.8,-95.834,0.09,17895,
            0.30214,864.31; 10,0.1,17891,782.8,-94.718,0.1,17888,0.30006,872.13; 11,
            0.11,17884,783.79,-93.59,0.11,17879,0.29793,880.05; 12,0.12,17875,784.76,
            -92.45,0.12,17867,0.29577,888.08; 13,0.13,17864,785.71,-91.297,0.13,17852,
            0.29356,896.21; 14,0.14,17852,786.65,-90.131,0.14,17834,0.29131,904.45;
            15,0.15,17838,787.57,-88.953,0.15,17813,0.28901,912.81; 16,0.16,17823,788.48,
            -87.762,0.16,17788,0.28666,921.27; 17,0.17,17806,789.37,-86.558,0.17,17760,
            0.28426,929.85; 18,0.18,17788,790.25,-85.342,0.18,17728,0.28179,938.55;
            19,0.19,17768,791.13,-84.112,0.19,17692,0.27927,947.37; 20,0.2,17747,791.99,
            -82.868,0.2,17651,0.27669,956.32; 21,0.21,17724,792.85,-81.611,0.21,17605,
            0.27404,965.38; 22,0.22,17700,793.7,-80.339,0.22,17555,0.27132,974.58; 23,
            0.23,17674,794.55,-79.052,0.23,17498,0.26853,983.91; 24,0.24,17648,795.41,
            -77.75,0.24,17437,0.26567,993.37; 25,0.25,17620,796.27,-76.432,0.25,17369,
            0.26273,1003; 26,0.26,17590,797.13,-75.097,0.26,17296,0.25971,1012.7; 27,
            0.27,17560,798.01,-73.745,0.27,17215,0.25661,1022.6; 28,0.28,17528,798.9,
            -72.375,0.28,17129,0.25344,1032.6; 29,0.29,17495,799.81,-70.987,0.29,17035,
            0.25017,1042.8; 30,0.3,17461,800.74,-69.578,0.3,16934,0.24683,1053.1; 31,
            0.31,17426,801.7,-68.149,0.31,16826,0.2434,1063.6; 32,0.32,17390,802.68,
            -66.699,0.32,16710,0.23988,1074.2; 33,0.33,17353,803.7,-65.227,0.33,16586,
            0.23628,1085; 34,0.34,17315,804.75,-63.731,0.34,16453,0.23258,1096; 35,0.35,
            17275,805.85,-62.212,0.35,16312,0.22879,1107.1; 36,0.36,17235,806.98,-60.668,
            0.36,16161,0.22489,1118.5; 37,0.37,17194,808.16,-59.098,0.37,16001,0.2209,
            1130; 38,0.38,17152,809.4,-57.501,0.38,15830,0.2168,1141.6; 39,0.39,17109,
            810.68,-55.877,0.39,15649,0.2126,1153.5; 40,0.4,17065,812.02,-54.225,0.4,
            15459,0.20831,1165.6; 41,0.41,17020,813.42,-52.543,0.41,15261,0.20396,1177.8;
            42,0.42,16975,814.88,-50.832,0.42,15057,0.19957,1190.3; 43,0.43,16929,816.41,
            -49.091,0.43,14848,0.19518,1202.9; 44,0.44,16881,818.01,-47.318,0.44,14638,
            0.1908,1215.8; 45,0.45,16834,819.69,-45.514,0.45,14426,0.18646,1228.9; 46,
            0.46,16785,821.44,-43.677,0.46,14216,0.18217,1242.2; 47,0.47,16736,823.29,
            -41.807,0.47,14007,0.17795,1255.7; 48,0.48,16686,825.22,-39.903,0.48,13800,
            0.17381,1269.5; 49,0.49,16636,827.24,-37.966,0.49,13596,0.16974,1283.5;
            50,0.5,16585,829.36,-35.994,0.5,13395,0.16577,1297.7; 51,0.51,16534,831.58,
            -33.987,0.51,13198,0.16188,1312.2; 52,0.52,16482,833.9,-31.944,0.52,13005,
            0.15809,1327; 53,0.53,16429,836.31,-29.866,0.53,12815,0.15438,1342; 54,0.54,
            16377,838.81,-27.751,0.54,12630,0.15076,1357.3; 55,0.55,16324,841.4,-25.6,
            0.55,12449,0.14723,1372.9; 56,0.56,16271,844.08,-23.411,0.56,12271,0.14379,
            1388.7; 57,0.57,16218,846.82,-21.185,0.57,12098,0.14044,1404.9; 58,0.58,
            16164,849.64,-18.921,0.58,11929,0.13717,1421.3; 59,0.59,16110,852.52,-16.618,
            0.59,11763,0.13398,1438.1; 60,0.6,16055,855.46,-14.274,0.6,11602,0.13088,
            1455.2; 61,0.61,16001,858.44,-11.889,0.61,11444,0.12785,1472.6; 62,0.62,
            15945,861.47,-9.4623,0.62,11290,0.12489,1490.3; 63,0.63,15889,864.53,-6.9911,
            0.63,11139,0.12201,1508.4; 64,0.64,15832,867.63,-4.474,0.64,10992,0.11921,
            1526.9; 65,0.65,15775,870.75,-1.9092,0.65,10849,0.11647,1545.7; 66,0.66,
            15716,873.89,0.70585,0.66,10709,0.1138,1565; 67,0.67,15655,877.06,3.3736,
            0.67,10572,0.11119,1584.6; 68,0.68,15593,880.25,6.0968,0.68,10438,0.10865,
            1604.6; 69,0.69,15529,883.45,8.8789,0.69,10307,0.10616,1625; 70,0.7,15463,
            886.66,11.723,0.7,10179,0.10374,1645.9; 71,0.71,15394,889.89,14.634,0.71,
            10055,0.10137,1667.2; 72,0.72,15322,893.13,17.615,0.72,9932.6,0.099065,1689;
            73,0.73,15246,896.38,20.671,0.73,9813.3,0.096809,1711.2; 74,0.74,15167,899.64,
            23.808,0.74,9696.7,0.094605,1734; 75,0.75,15082,902.91,27.031,0.75,9582.7,
            0.092451,1757.2; 76,0.76,14993,906.2,30.346,0.76,9471.1,0.090346,1781; 77,
            0.77,14897,909.48,33.76,0.77,9362,0.088289,1805.3; 78,0.78,14795,912.78,
            37.281,0.78,9255.3,0.086278,1830.2; 79,0.79,14685,916.09,40.916,0.79,9150.9,
            0.084311,1855.7; 80,0.8,14567,919.41,44.674,0.8,9048.6,0.082387,1881.8;
            81,0.81,14439,922.74,48.564,0.81,8948.6,0.080505,1908.5; 82,0.82,14300,926.09,
            52.597,0.82,8850.6,0.078664,1935.8; 83,0.83,14150,929.44,56.784,0.83,8754.6,
            0.076862,1963.8; 84,0.84,13986,932.82,61.136,0.84,8660.7,0.075098,1992.6;
            85,0.85,13807,936.2,65.666,0.85,8568.6,0.073371,2022; 86,0.86,13611,939.61,
            70.388,0.86,8478.5,0.07168,2052.2; 87,0.87,13396,943.04,75.317,0.87,8390.1,
            0.070023,2083.2; 88,0.88,13161,946.49,80.47,0.88,8303.5,0.068401,2115; 89,
            0.89,12903,949.97,85.862,0.89,8218.6,0.066811,2147.6; 90,0.9,12619,953.48,
            91.514,0.9,8135.3,0.065253,2181.1; 91,0.91,12306,957.03,97.444,0.91,8053.7,
            0.063727,2215.5; 92,0.92,11960,960.62,103.68,0.92,7973.7,0.06223,2250.9;
            93,0.93,11579,964.27,110.23,0.93,7895.1,0.060762,2287.3; 94,0.94,11157,967.97,
            117.14,0.94,7818.1,0.059323,2324.7; 95,0.95,10688,971.75,124.41,0.95,7742.5,
            0.057912,2363.2; 96,0.96,10168,975.6,132.1,0.96,7668.3,0.056527,2402.8;
            97,0.97,9588,979.55,140.22,0.97,7595.5,0.055168,2443.6; 98,0.98,8939,983.62,
            148.81,0.98,7524,0.053835,2485.6; 99,0.99,8209.4,987.82,157.9,0.99,7453.9,
            0.052527,2528.9; 100,1,7384.9,992.18,167.53,1,7384.9,0.051242,2573.5])
        "Reference data at 40 °C"
        annotation (Placement(transformation(extent={{20,20},{40,40}})));

      AuxillaryModels.VLEPressures_Tx
        data_50(
        T=323.15,
        vleFluidType1=vleFluidType1,
        vleFluidType2=vleFluidType2,
        redeclare model ActivityModel = ActivityModel,
        table=[0,0,29407,763.11,-79.257,0,29407,0.51141,811.77; 1,0.01,29425,764.22,
            -78.082,0.01,29424,0.50856,818.76; 2,0.02,29441,765.31,-76.893,0.02,29440,
            0.50567,825.85; 3,0.03,29455,766.39,-75.691,0.03,29453,0.50275,833.02; 4,
            0.04,29466,767.46,-74.475,0.04,29465,0.49979,840.28; 5,0.05,29475,768.51,
            -73.247,0.05,29474,0.49679,847.63; 6,0.06,29481,769.55,-72.006,0.06,29481,
            0.49375,855.08; 7,0.07,29485,770.57,-70.752,0.07,29485,0.49066,862.62; 8,
            0.08,29486,771.58,-69.486,0.08,29486,0.48752,870.26; 9,0.09,29484,772.58,
            -68.207,0.09,29484,0.48432,877.99; 10,0.1,29480,773.56,-66.916,0.1,29479,
            0.48108,885.83; 11,0.11,29473,774.52,-65.612,0.11,29470,0.47777,893.77;
            12,0.12,29463,775.47,-64.296,0.12,29457,0.4744,901.82; 13,0.13,29450,776.41,
            -62.968,0.13,29439,0.47096,909.97; 14,0.14,29435,777.33,-61.627,0.14,29417,
            0.46746,918.23; 15,0.15,29417,778.24,-60.273,0.15,29390,0.46388,926.6; 16,
            0.16,29396,779.14,-58.907,0.16,29358,0.46022,935.09; 17,0.17,29373,780.03,
            -57.528,0.17,29320,0.45648,943.69; 18,0.18,29347,780.91,-56.136,0.18,29276,
            0.45265,952.41; 19,0.19,29318,781.78,-54.73,0.19,29225,0.44873,961.25; 20,
            0.2,29288,782.64,-53.311,0.2,29167,0.44471,970.21; 21,0.21,29254,783.51,
            -51.878,0.21,29102,0.4406,979.3; 22,0.22,29218,784.37,-50.431,0.22,29029,
            0.43637,988.52; 23,0.23,29180,785.23,-48.969,0.23,28947,0.43204,997.87;
            24,0.24,29140,786.09,-47.491,0.24,28857,0.42759,1007.4; 25,0.25,29097,786.96,
            -45.997,0.25,28757,0.42303,1017; 26,0.26,29053,787.84,-44.487,0.26,28648,
            0.41833,1026.7; 27,0.27,29006,788.73,-42.959,0.27,28528,0.41352,1036.6;
            28,0.28,28957,789.64,-41.413,0.28,28397,0.40857,1046.7; 29,0.29,28906,790.57,
            -39.848,0.29,28255,0.4035,1056.9; 30,0.3,28854,791.51,-38.264,0.3,28102,
            0.39829,1067.2; 31,0.31,28799,792.49,-36.658,0.31,27936,0.39293,1077.7;
            32,0.32,28743,793.49,-35.031,0.32,27758,0.38744,1088.4; 33,0.33,28684,794.52,
            -33.381,0.33,27567,0.38181,1099.3; 34,0.34,28625,795.59,-31.708,0.34,27362,
            0.37603,1110.3; 35,0.35,28563,796.7,-30.01,0.35,27143,0.3701,1121.4; 36,
            0.36,28499,797.85,-28.286,0.36,26909,0.36402,1132.8; 37,0.37,28434,799.04,
            -26.536,0.37,26660,0.35777,1144.3; 38,0.38,28368,800.28,-24.758,0.38,26394,
            0.35137,1156; 39,0.39,28300,801.58,-22.951,0.39,26112,0.3448,1167.9; 40,
            0.4,28230,802.93,-21.115,0.4,25813,0.33807,1180; 41,0.41,28160,804.34,-19.248,
            0.41,25500,0.33123,1192.3; 42,0.42,28087,805.81,-17.35,0.42,25174,0.32428,
            1204.8; 43,0.43,28013,807.34,-15.419,0.43,24839,0.31729,1217.5; 44,0.44,
            27939,808.95,-13.455,0.44,24498,0.31029,1230.4; 45,0.45,27862,810.63,-11.456,
            0.45,24153,0.30332,1243.5; 46,0.46,27785,812.39,-9.4223,0.46,23807,0.29642,
            1256.9; 47,0.47,27706,814.23,-7.3527,0.47,23462,0.2896,1270.5; 48,0.48,27626,
            816.16,-5.2464,0.48,23119,0.28289,1284.3; 49,0.49,27545,818.17,-3.1027,0.49,
            22780,0.2763,1298.3; 50,0.5,27463,820.28,-0.92097,0.5,22446,0.26984,1312.6;
            51,0.51,27380,822.48,1.2994,0.51,22118,0.26352,1327.1; 52,0.52,27297,824.78,
            3.5589,0.52,21795,0.25734,1341.9; 53,0.53,27212,827.17,5.8579,0.53,21478,
            0.2513,1357; 54,0.54,27127,829.66,8.197,0.54,21167,0.24541,1372.3; 55,0.55,
            27041,832.23,10.576,0.55,20863,0.23965,1388; 56,0.56,26954,834.89,12.997,
            0.56,20566,0.23404,1403.8; 57,0.57,26867,837.62,15.458,0.57,20275,0.22857,
            1420; 58,0.58,26779,840.43,17.961,0.58,19991,0.22323,1436.5; 59,0.59,26690,
            843.31,20.506,0.59,19713,0.21803,1453.4; 60,0.6,26601,846.25,23.094,0.6,
            19441,0.21296,1470.5; 61,0.61,26511,849.25,25.726,0.61,19176,0.20801,1487.9;
            62,0.62,26420,852.3,28.402,0.62,18917,0.20319,1505.7; 63,0.63,26328,855.39,
            31.124,0.63,18664,0.19849,1523.9; 64,0.64,26234,858.52,33.893,0.64,18417,
            0.1939,1542.4; 65,0.65,26139,861.69,36.711,0.65,18175,0.18943,1561.3; 66,
            0.66,26042,864.89,39.58,0.66,17940,0.18507,1580.5; 67,0.67,25944,868.12,
            42.501,0.67,17709,0.18082,1600.2; 68,0.68,25842,871.38,45.477,0.68,17484,
            0.17667,1620.3; 69,0.69,25738,874.66,48.511,0.69,17264,0.17262,1640.8; 70,
            0.7,25630,877.96,51.606,0.7,17050,0.16866,1661.7; 71,0.71,25518,881.28,54.764,
            0.71,16840,0.1648,1683; 72,0.72,25402,884.62,57.991,0.72,16634,0.16104,1704.9;
            73,0.73,25280,887.98,61.289,0.73,16434,0.15736,1727.2; 74,0.74,25152,891.35,
            64.663,0.74,16238,0.15376,1750; 75,0.75,25017,894.74,68.119,0.75,16046,0.15025,
            1773.3; 76,0.76,24875,898.15,71.661,0.76,15858,0.14682,1797.1; 77,0.77,24723,
            901.56,75.295,0.77,15675,0.14346,1821.5; 78,0.78,24561,905,79.029,0.78,15495,
            0.14018,1846.4; 79,0.79,24388,908.45,82.868,0.79,15320,0.13698,1872; 80,
            0.8,24201,911.91,86.821,0.8,15148,0.13384,1898.1; 81,0.81,24000,915.39,90.895,
            0.81,14980,0.13078,1924.9; 82,0.82,23782,918.89,95.101,0.82,14815,0.12778,
            1952.3; 83,0.83,23545,922.4,99.447,0.83,14654,0.12484,1980.4; 84,0.84,23287,
            925.93,103.94,0.84,14496,0.12197,2009.1; 85,0.85,23005,929.48,108.6,0.85,
            14341,0.11916,2038.6; 86,0.86,22696,933.05,113.44,0.86,14189,0.1164,2068.9;
            87,0.87,22357,936.65,118.46,0.87,14041,0.1137,2099.9; 88,0.88,21984,940.27,
            123.69,0.88,13895,0.11106,2131.8; 89,0.89,21573,943.92,129.13,0.89,13752,
            0.10848,2164.5; 90,0.9,21118,947.61,134.82,0.9,13613,0.10594,2198.1; 91,
            0.91,20615,951.33,140.75,0.91,13475,0.10345,2232.6; 92,0.92,20057,955.1,
            146.96,0.92,13341,0.10102,2268; 93,0.93,19436,958.91,153.46,0.93,13209,0.098631,
            2304.5; 94,0.94,18744,962.79,160.28,0.94,13080,0.09629,2341.9; 95,0.95,17971,
            966.74,167.44,0.95,12953,0.093993,2380.5; 96,0.96,17104,970.77,174.96,0.96,
            12828,0.091741,2420.2; 97,0.97,16129,974.89,182.89,0.97,12706,0.089531,2461.1;
            98,0.98,15028,979.12,191.24,0.98,12586,0.087363,2503.2; 99,0.99,13779,983.48,
            200.04,0.99,12468,0.085235,2546.6; 100,1,12352,988,209.34,1,12352,0.083147,
            2591.3]) "Reference data at 50 °C"
        annotation (Placement(transformation(extent={{60,20},{80,40}})));

      AuxillaryModels.VLEPressures_Tx
        data_60(
        T=333.15,
        vleFluidType1=vleFluidType1,
        vleFluidType2=vleFluidType2,
        redeclare model ActivityModel = ActivityModel,
        table=[0,0,46734,753.99,-52.284,0,46734,0.79258,825.24; 1,0.01,46770,755.06,
            -50.945,0.01,46767,0.78823,832.25; 2,0.02,46801,756.11,-49.592,0.02,46798,
            0.78384,839.35; 3,0.03,46830,757.16,-48.226,0.03,46825,0.7794,846.53; 4,
            0.04,46854,758.19,-46.846,0.04,46850,0.77489,853.81; 5,0.05,46874,759.21,
            -45.454,0.05,46871,0.77032,861.17; 6,0.06,46891,760.22,-44.049,0.06,46888,
            0.76569,868.63; 7,0.07,46903,761.21,-42.632,0.07,46901,0.76098,876.19; 8,
            0.08,46910,762.2,-41.201,0.08,46910,0.7562,883.84; 9,0.09,46914,763.17,-39.759,
            0.09,46914,0.75134,891.59; 10,0.1,46913,764.13,-38.303,0.1,46913,0.7464,
            899.45; 11,0.11,46907,765.08,-36.836,0.11,46906,0.74137,907.4; 12,0.12,46897,
            766.02,-35.355,0.12,46893,0.73625,915.46; 13,0.13,46883,766.94,-33.863,0.13,
            46874,0.73102,923.63; 14,0.14,46864,767.86,-32.357,0.14,46847,0.7257,931.91;
            15,0.15,46841,768.76,-30.839,0.15,46814,0.72026,940.3; 16,0.16,46814,769.66,
            -29.309,0.16,46772,0.7147,948.8; 17,0.17,46782,770.55,-27.765,0.17,46722,
            0.70903,957.42; 18,0.18,46746,771.44,-26.208,0.18,46662,0.70322,966.16;
            19,0.19,46706,772.32,-24.637,0.19,46593,0.69728,975.02; 20,0.2,46662,773.19,
            -23.053,0.2,46513,0.6912,984.01; 21,0.21,46614,774.07,-21.454,0.21,46421,
            0.68496,993.11; 22,0.22,46562,774.95,-19.841,0.22,46318,0.67857,1002.4;
            23,0.23,46506,775.83,-18.213,0.23,46202,0.67201,1011.7; 24,0.24,46447,776.71,
            -16.569,0.24,46073,0.66529,1021.2; 25,0.25,46384,777.61,-14.908,0.25,45930,
            0.65838,1030.9; 26,0.26,46317,778.51,-13.231,0.26,45771,0.65129,1040.7;
            27,0.27,46247,779.43,-11.536,0.27,45597,0.64401,1050.6; 28,0.28,46174,780.37,
            -9.8224,0.28,45406,0.63653,1060.7; 29,0.29,46098,781.33,-8.0894,0.29,45197,
            0.62885,1070.9; 30,0.3,46018,782.31,-6.3362,0.3,44971,0.62096,1081.3; 31,
            0.31,45935,783.31,-4.5618,0.31,44725,0.61286,1091.8; 32,0.32,45849,784.35,
            -2.7651,0.32,44460,0.60454,1102.5; 33,0.33,45761,785.41,-0.94527,0.33,44175,
            0.596,1113.4; 34,0.34,45669,786.52,0.89886,0.34,43868,0.58723,1124.4; 35,
            0.35,45575,787.66,2.7683,0.35,43539,0.57824,1135.6; 36,0.36,45478,788.84,
            4.6643,0.36,43187,0.569,1147; 37,0.37,45378,790.06,6.5877,0.37,42810,0.55953,
            1158.5; 38,0.38,45277,791.34,8.5398,0.38,42410,0.54981,1170.3; 39,0.39,45172,
            792.66,10.522,0.39,41983,0.53985,1182.2; 40,0.4,45065,794.04,12.534,0.4,
            41531,0.52965,1194.4; 41,0.41,44956,795.47,14.579,0.41,41055,0.51924,1206.7;
            42,0.42,44844,796.97,16.657,0.42,40557,0.50866,1219.2; 43,0.43,44730,798.53,
            18.769,0.43,40041,0.49795,1232; 44,0.44,44614,800.16,20.916,0.44,39511,0.48719,
            1244.9; 45,0.45,44496,801.85,23.099,0.45,38972,0.47643,1258.1; 46,0.46,44376,
            803.62,25.32,0.46,38428,0.46572,1271.5; 47,0.47,44254,805.47,27.579,0.47,
            37883,0.45512,1285.1; 48,0.48,44130,807.4,29.876,0.48,37339,0.44466,1298.9;
            49,0.49,44004,809.42,32.214,0.49,36800,0.43436,1313; 50,0.5,43876,811.52,
            34.593,0.5,36266,0.42425,1327.4; 51,0.51,43747,813.71,37.013,0.51,35740,
            0.41434,1342; 52,0.52,43616,815.99,39.475,0.52,35222,0.40464,1356.8; 53,
            0.53,43483,818.36,41.979,0.53,34713,0.39516,1371.9; 54,0.54,43349,820.81,
            44.527,0.54,34213,0.38589,1387.3; 55,0.55,43213,823.36,47.119,0.55,33723,
            0.37684,1402.9; 56,0.56,43077,825.99,49.754,0.56,33244,0.36801,1418.9; 57,
            0.57,42938,828.7,52.433,0.57,32775,0.35939,1435.1; 58,0.58,42799,831.49,
            55.158,0.58,32315,0.35099,1451.7; 59,0.59,42658,834.34,57.927,0.59,31867,
            0.34279,1468.5; 60,0.6,42516,837.27,60.742,0.6,31428,0.3348,1485.7; 61,0.61,
            42372,840.26,63.603,0.61,30999,0.32701,1503.2; 62,0.62,42226,843.3,66.511,
            0.62,30580,0.31941,1521.1; 63,0.63,42079,846.4,69.467,0.63,30171,0.312,1539.3;
            64,0.64,41929,849.54,72.472,0.64,29771,0.30478,1557.8; 65,0.65,41777,852.73,
            75.526,0.65,29380,0.29773,1576.7; 66,0.66,41622,855.96,78.633,0.66,28998,
            0.29086,1596.1; 67,0.67,41464,859.22,81.792,0.67,28625,0.28416,1615.8; 68,
            0.68,41302,862.52,85.006,0.68,28261,0.27762,1635.9; 69,0.69,41135,865.85,
            88.278,0.69,27905,0.27123,1656.4; 70,0.7,40963,869.21,91.608,0.7,27557,0.265,
            1677.4; 71,0.71,40786,872.6,95.002,0.71,27217,0.25892,1698.8; 72,0.72,40601,
            876.01,98.46,0.72,26884,0.25299,1720.7; 73,0.73,40409,879.44,101.99,0.73,
            26559,0.24719,1743; 74,0.74,40208,882.9,105.59,0.74,26242,0.24153,1765.9;
            75,0.75,39996,886.39,109.26,0.75,25931,0.236,1789.2; 76,0.76,39773,889.89,
            113.02,0.76,25627,0.23059,1813.1; 77,0.77,39537,893.41,116.87,0.77,25330,
            0.22531,1837.6; 78,0.78,39285,896.96,120.8,0.78,25039,0.22015,1862.6; 79,
            0.79,39017,900.52,124.84,0.79,24754,0.2151,1888.1; 80,0.8,38729,904.1,128.97,
            0.8,24476,0.21017,1914.3; 81,0.81,38418,907.71,133.22,0.81,24203,0.20534,
            1941.1; 82,0.82,38083,911.33,137.59,0.82,23936,0.20062,1968.6; 83,0.83,37719,
            914.98,142.09,0.83,23675,0.196,1996.7; 84,0.84,37322,918.64,146.73,0.84,
            23419,0.19147,2025.6; 85,0.85,36889,922.33,151.51,0.85,23168,0.18705,2055.1;
            86,0.86,36415,926.05,156.46,0.86,22923,0.18271,2085.5; 87,0.87,35894,929.79,
            161.57,0.87,22682,0.17847,2116.6; 88,0.88,35320,933.56,166.87,0.88,22446,
            0.17432,2148.5; 89,0.89,34685,937.36,172.36,0.89,22215,0.17025,2181.2; 90,
            0.9,33982,941.2,178.07,0.9,21988,0.16626,2214.9; 91,0.91,33200,945.08,184.01,
            0.91,21766,0.16235,2249.5; 92,0.92,32330,949,190.19,0.92,21548,0.15852,2285;
            93,0.93,31357,952.98,196.64,0.93,21334,0.15476,2321.5; 94,0.94,30268,957.02,
            203.38,0.94,21125,0.15108,2359; 95,0.95,29044,961.12,210.43,0.95,20919,0.14747,
            2397.7; 96,0.96,27663,965.31,217.8,0.96,20717,0.14393,2437.4; 97,0.97,26100,
            969.59,225.54,0.97,20519,0.14046,2478.4; 98,0.98,24321,973.98,233.66,0.98,
            20325,0.13705,2520.5; 99,0.99,22287,978.49,242.2,0.99,20134,0.13371,2564;
            100,1,19946,983.16,251.18,1,19946,0.13043,2608.8])
        "Reference data at 60 °C"
        annotation (Placement(transformation(extent={{-80,-40},{-60,-20}})));

      AuxillaryModels.VLEPressures_Tx
        data_70(
        T=343.15,
        vleFluidType1=vleFluidType1,
        vleFluidType2=vleFluidType2,
        redeclare model ActivityModel = ActivityModel,
        table=[0,0,71994,744.59,-24.332,0,71994,1.1933,838.57; 1,0.01,72054,745.62,-22.84,
            0.01,72050,1.1869,845.59; 2,0.02,72110,746.64,-21.334,0.02,72103,1.1803,
            852.69; 3,0.03,72160,747.65,-19.815,0.03,72151,1.1737,859.89; 4,0.04,72204,
            748.65,-18.283,0.04,72195,1.167,867.18; 5,0.05,72242,749.64,-16.739,0.05,
            72233,1.1601,874.56; 6,0.06,72273,750.63,-15.181,0.06,72267,1.1532,882.03;
            7,0.07,72298,751.6,-13.611,0.07,72294,1.1462,889.6; 8,0.08,72317,752.56,
            -12.029,0.08,72314,1.1391,897.26; 9,0.09,72329,753.52,-10.433,0.09,72328,
            1.1319,905.03; 10,0.1,72334,754.46,-8.8253,0.1,72334,1.1245,912.9; 11,0.11,
            72332,755.4,-7.2048,0.11,72331,1.117,920.87; 12,0.12,72323,756.33,-5.5717,
            0.12,72320,1.1094,928.94; 13,0.13,72308,757.25,-3.9259,0.13,72300,1.1016,
            937.13; 14,0.14,72285,758.17,-2.2674,0.14,72269,1.0937,945.42; 15,0.15,72256,
            759.07,-0.59606,0.15,72228,1.0856,953.83; 16,0.16,72221,759.98,1.0884,0.16,
            72175,1.0774,962.35; 17,0.17,72178,760.87,2.7861,0.17,72109,1.069,970.98;
            18,0.18,72129,761.77,4.4973,0.18,72030,1.0604,979.74; 19,0.19,72074,762.67,
            6.2223,0.19,71936,1.0516,988.62; 20,0.2,72012,763.56,7.9615,0.2,71827,1.0425,
            997.62; 21,0.21,71944,764.46,9.7152,0.21,71702,1.0333,1006.7; 22,0.22,71870,
            765.36,11.484,0.22,71559,1.0239,1016; 23,0.23,71790,766.27,13.268,0.23,71398,
            1.0142,1025.4; 24,0.24,71704,767.19,15.069,0.24,71216,1.0043,1034.9; 25,
            0.25,71613,768.11,16.886,0.25,71014,0.99406,1044.6; 26,0.26,71516,769.06,
            18.721,0.26,70790,0.98361,1054.4; 27,0.27,71413,770.01,20.574,0.27,70543,
            0.97287,1064.3; 28,0.28,71306,770.99,22.446,0.28,70271,0.96184,1074.4; 29,
            0.29,71193,771.99,24.338,0.29,69972,0.95051,1084.7; 30,0.3,71075,773.01,
            26.25,0.3,69647,0.93888,1095.1; 31,0.31,70953,774.06,28.185,0.31,69293,0.92693,
            1105.7; 32,0.32,70826,775.14,30.142,0.32,68909,0.91465,1116.4; 33,0.33,70694,
            776.25,32.123,0.33,68495,0.90205,1127.3; 34,0.34,70558,777.4,34.129,0.34,
            68048,0.8891,1138.3; 35,0.35,70417,778.58,36.162,0.35,67567,0.87581,1149.6;
            36,0.36,70272,779.81,38.221,0.36,67052,0.86217,1161; 37,0.37,70123,781.08,
            40.309,0.37,66501,0.84817,1172.6; 38,0.38,69971,782.39,42.426,0.38,65913,
            0.83382,1184.4; 39,0.39,69814,783.76,44.575,0.39,65287,0.81912,1196.3; 40,
            0.4,69654,785.18,46.755,0.4,64623,0.80407,1208.5; 41,0.41,69490,786.65,48.968,
            0.41,63922,0.7887,1220.9; 42,0.42,69322,788.18,51.215,0.42,63187,0.77305,
            1233.5; 43,0.43,69151,789.77,53.498,0.43,62421,0.75719,1246.2; 44,0.44,68976,
            791.42,55.817,0.44,61630,0.74119,1259.2; 45,0.45,68798,793.15,58.175,0.45,
            60820,0.72513,1272.4; 46,0.46,68617,794.94,60.571,0.46,59998,0.7091,1285.9;
            47,0.47,68432,796.8,63.007,0.47,59170,0.69317,1299.5; 48,0.48,68245,798.74,
            65.484,0.48,58340,0.6774,1313.4; 49,0.49,68054,800.76,68.002,0.49,57513,
            0.66184,1327.6; 50,0.5,67860,802.86,70.564,0.5,56693,0.64654,1342; 51,0.51,
            67664,805.04,73.169,0.51,55881,0.63151,1356.6; 52,0.52,67465,807.31,75.818,
            0.52,55080,0.61678,1371.5; 53,0.53,67263,809.66,78.513,0.53,54292,0.60236,
            1386.6; 54,0.54,67058,812.09,81.253,0.54,53517,0.58826,1402.1; 55,0.55,66851,
            814.61,84.039,0.55,52757,0.57448,1417.8; 56,0.56,66641,817.21,86.872,0.56,
            52011,0.56102,1433.8; 57,0.57,66428,819.88,89.751,0.57,51280,0.54789,1450.1;
            58,0.58,66213,822.64,92.678,0.58,50565,0.53507,1466.6; 59,0.59,65996,825.47,
            95.653,0.59,49865,0.52257,1483.5; 60,0.6,65776,828.37,98.676,0.6,49180,0.51037,
            1500.8; 61,0.61,65552,831.33,101.75,0.61,48511,0.49848,1518.3; 62,0.62,65326,
            834.36,104.87,0.62,47856,0.48688,1536.2; 63,0.63,65097,837.44,108.04,0.63,
            47216,0.47557,1554.5; 64,0.64,64863,840.58,111.26,0.64,46591,0.46453,1573.1;
            65,0.65,64626,843.76,114.53,0.65,45980,0.45377,1592; 66,0.66,64384,847,117.86,
            0.66,45383,0.44328,1611.4; 67,0.67,64136,850.28,121.24,0.67,44799,0.43304,
            1631.2; 68,0.68,63883,853.6,124.67,0.68,44229,0.42305,1651.3; 69,0.69,63623,
            856.96,128.17,0.69,43672,0.4133,1671.9; 70,0.7,63355,860.35,131.72,0.7,43127,
            0.40379,1692.9; 71,0.71,63079,863.78,135.33,0.71,42594,0.3945,1714.4; 72,
            0.72,62792,867.25,139.01,0.72,42074,0.38544,1736.3; 73,0.73,62494,870.74,
            142.75,0.73,41565,0.37658,1758.7; 74,0.74,62183,874.26,146.56,0.74,41067,
            0.36794,1781.6; 75,0.75,61857,877.81,150.44,0.75,40580,0.35949,1805; 76,
            0.76,61514,881.39,154.41,0.76,40104,0.35124,1829; 77,0.77,61152,885,158.45,
            0.77,39638,0.34318,1853.4; 78,0.78,60768,888.63,162.58,0.78,39183,0.33529,
            1878.5; 79,0.79,60359,892.29,166.79,0.79,38737,0.32759,1904.1; 80,0.8,59921,
            895.97,171.11,0.8,38300,0.32005,1930.4; 81,0.81,59452,899.68,175.53,0.81,
            37873,0.31269,1957.2; 82,0.82,58945,903.41,180.05,0.82,37455,0.30548,1984.7;
            83,0.83,58397,907.17,184.7,0.83,37045,0.29843,2012.9; 84,0.84,57801,910.95,
            189.47,0.84,36644,0.29153,2041.8; 85,0.85,57151,914.77,194.37,0.85,36251,
            0.28477,2071.5; 86,0.86,56439,918.61,199.42,0.86,35866,0.27816,2101.8; 87,
            0.87,55657,922.48,204.62,0.87,35489,0.27169,2133; 88,0.88,54796,926.38,209.99,
            0.88,35119,0.26535,2165; 89,0.89,53843,930.32,215.53,0.89,34757,0.25914,
            2197.8; 90,0.9,52786,934.3,221.27,0.9,34401,0.25306,2231.5; 91,0.91,51609,
            938.32,227.22,0.91,34053,0.2471,2266.1; 92,0.92,50296,942.38,233.38,0.92,
            33712,0.24126,2301.7; 93,0.93,48824,946.5,239.79,0.93,33377,0.23553,2338.3;
            94,0.94,47169,950.69,246.45,0.94,33048,0.22992,2375.9; 95,0.95,45303,954.94,
            253.39,0.95,32726,0.22442,2414.6; 96,0.96,43188,959.28,260.63,0.96,32409,
            0.21902,2454.4; 97,0.97,40781,963.71,268.19,0.97,32099,0.21372,2495.4; 98,
            0.98,38029,968.25,276.1,0.98,31794,0.20853,2537.7; 99,0.99,34864,972.92,
            284.38,0.99,31495,0.20343,2581.2; 100,1,31201,977.73,293.07,1,31201,0.19843,
            2626.1]) "Reference data at 70 °C"
        annotation (Placement(transformation(extent={{-40,-40},{-20,-20}})));

      AuxillaryModels.VLEPressures_Tx
        data_80(
        T=353.15,
        vleFluidType1=vleFluidType1,
        vleFluidType2=vleFluidType2,
        redeclare model ActivityModel = ActivityModel,
        table=[0,0,107810,734.85,4.648,0,107810,1.7507,851.66; 1,0.01,107900,735.84,
            6.2826,0.01,107890,1.7412,858.69; 2,0.02,107990,736.83,7.9301,0.02,107980,
            1.7316,865.81; 3,0.03,108070,737.81,9.5906,0.03,108060,1.7219,873.01; 4,
            0.04,108140,738.78,11.264,0.04,108130,1.7121,880.31; 5,0.05,108200,739.75,
            12.95,0.05,108190,1.7021,887.7; 6,0.06,108260,740.71,14.649,0.06,108250,
            1.692,895.18; 7,0.07,108300,741.66,16.361,0.07,108290,1.6818,902.76; 8,0.08,
            108340,742.61,18.085,0.08,108330,1.6714,910.44; 9,0.09,108360,743.55,19.821,
            0.09,108360,1.6608,918.22; 10,0.1,108380,744.49,21.571,0.1,108370,1.6501,
            926.09; 11,0.11,108380,745.42,23.333,0.11,108380,1.6392,934.08; 12,0.12,
            108370,746.35,25.108,0.12,108370,1.628,942.17; 13,0.13,108360,747.27,26.895,
            0.13,108350,1.6167,950.36; 14,0.14,108330,748.18,28.696,0.14,108320,1.6052,
            958.67; 15,0.15,108290,749.1,30.51,0.15,108270,1.5934,967.09; 16,0.16,108250,
            750.01,32.337,0.16,108200,1.5814,975.63; 17,0.17,108190,750.92,34.177,0.17,
            108110,1.5692,984.28; 18,0.18,108130,751.84,36.032,0.18,108010,1.5567,993.05;
            19,0.19,108050,752.75,37.9,0.19,107880,1.5439,1001.9; 20,0.2,107970,753.67,
            39.784,0.2,107740,1.5309,1011; 21,0.21,107870,754.6,41.682,0.21,107570,1.5175,
            1020.1; 22,0.22,107770,755.53,43.595,0.22,107370,1.5038,1029.4; 23,0.23,
            107650,756.47,45.525,0.23,107150,1.4898,1038.8; 24,0.24,107530,757.42,47.471,
            0.24,106900,1.4755,1048.3; 25,0.25,107400,758.39,49.435,0.25,106620,1.4607,
            1058; 26,0.26,107260,759.38,51.417,0.26,106310,1.4456,1067.9; 27,0.27,107120,
            760.38,53.417,0.27,105970,1.4301,1077.8; 28,0.28,106960,761.4,55.437,0.28,
            105590,1.4142,1088; 29,0.29,106800,762.45,57.478,0.29,105170,1.3979,1098.2;
            30,0.3,106630,763.52,59.54,0.3,104720,1.3811,1108.7; 31,0.31,106450,764.62,
            61.625,0.31,104220,1.3639,1119.3; 32,0.32,106270,765.75,63.733,0.32,103680,
            1.3462,1130; 33,0.33,106080,766.91,65.865,0.33,103090,1.3281,1140.9; 34,
            0.34,105880,768.11,68.023,0.34,102460,1.3094,1152; 35,0.35,105670,769.35,
            70.208,0.35,101770,1.2902,1163.3; 36,0.36,105460,770.63,72.421,0.36,101040,
            1.2706,1174.7; 37,0.37,105240,771.95,74.663,0.37,100250,1.2504,1186.4; 38,
            0.38,105020,773.32,76.936,0.38,99412,1.2297,1198.2; 39,0.39,104790,774.73,
            79.24,0.39,98517,1.2085,1210.2; 40,0.4,104560,776.19,81.576,0.4,97567,1.1868,
            1222.4; 41,0.41,104320,777.71,83.947,0.41,96564,1.1647,1234.8; 42,0.42,104070,
            779.28,86.353,0.42,95509,1.1422,1247.4; 43,0.43,103820,780.91,88.796,0.43,
            94407,1.1193,1260.2; 44,0.44,103560,782.6,91.276,0.44,93265,1.0962,1273.3;
            45,0.45,103300,784.35,93.795,0.45,92091,1.0729,1286.5; 46,0.46,103030,786.17,
            96.354,0.46,90892,1.0496,1300; 47,0.47,102760,788.06,98.954,0.47,89678,1.0264,
            1313.7; 48,0.48,102480,790.01,101.6,0.48,88456,1.0033,1327.7; 49,0.49,102200,
            792.04,104.28,0.49,87232,0.98055,1341.9; 50,0.5,101920,794.14,107.01,0.5,
            86014,0.95807,1356.3; 51,0.51,101620,796.32,109.79,0.51,84805,0.93595,1371;
            52,0.52,101330,798.58,112.61,0.52,83609,0.91424,1385.9; 53,0.53,101030,800.91,
            115.48,0.53,82428,0.89295,1401.1; 54,0.54,100720,803.33,118.39,0.54,81265,
            0.87211,1416.6; 55,0.55,100420,805.82,121.36,0.55,80122,0.85173,1432.4;
            56,0.56,100100,808.39,124.37,0.56,79000,0.83181,1448.4; 57,0.57,99784,811.04,
            127.43,0.57,77898,0.81235,1464.7; 58,0.58,99461,813.76,130.54,0.58,76819,
            0.79336,1481.4; 59,0.59,99134,816.56,133.7,0.59,75762,0.77482,1498.3; 60,
            0.6,98802,819.43,136.92,0.6,74727,0.75673,1515.6; 61,0.61,98465,822.36,140.18,
            0.61,73714,0.73908,1533.2; 62,0.62,98122,825.36,143.49,0.62,72724,0.72187,
            1551.2; 63,0.63,97774,828.43,146.86,0.63,71755,0.70508,1569.5; 64,0.64,97419,
            831.55,150.28,0.64,70807,0.6887,1588.1; 65,0.65,97058,834.72,153.75,0.65,
            69881,0.67272,1607.1; 66,0.66,96689,837.95,157.28,0.66,68976,0.65713,1626.5;
            67,0.67,96312,841.23,160.86,0.67,68090,0.64193,1646.3; 68,0.68,95925,844.56,
            164.5,0.68,67225,0.62709,1666.5; 69,0.69,95528,847.93,168.19,0.69,66379,
            0.61261,1687.2; 70,0.7,95120,851.35,171.95,0.7,65552,0.59848,1708.2; 71,
            0.71,94698,854.8,175.76,0.71,64743,0.58469,1729.8; 72,0.72,94262,858.3,179.64,
            0.72,63952,0.57122,1751.7; 73,0.73,93809,861.83,183.58,0.73,63179,0.55807,
            1774.2; 74,0.74,93337,865.4,187.59,0.74,62422,0.54523,1797.1; 75,0.75,92844,
            869,191.67,0.75,61682,0.53269,1820.6; 76,0.76,92326,872.64,195.82,0.76,60959,
            0.52043,1844.6; 77,0.77,91780,876.31,200.04,0.77,60251,0.50846,1869.1; 78,
            0.78,91204,880.01,204.35,0.78,59558,0.49676,1894.2; 79,0.79,90591,883.74,
            208.75,0.79,58880,0.48531,1919.9; 80,0.8,89938,887.51,213.23,0.8,58216,0.47413,
            1946.2; 81,0.81,89239,891.3,217.81,0.81,57566,0.46319,1973.1; 82,0.82,88488,
            895.13,222.48,0.82,56930,0.45249,2000.7; 83,0.83,87677,898.98,227.27,0.83,
            56307,0.44202,2028.9; 84,0.84,86798,902.87,232.16,0.84,55696,0.43178,2057.8;
            85,0.85,85841,906.79,237.18,0.85,55099,0.42176,2087.5; 86,0.86,84795,910.74,
            242.33,0.86,54513,0.41194,2117.9; 87,0.87,83649,914.73,247.62,0.87,53939,
            0.40234,2149.1; 88,0.88,82386,918.75,253.06,0.88,53377,0.39293,2181.2; 89,
            0.89,80990,922.81,258.66,0.89,52825,0.38372,2214.1; 90,0.9,79442,926.92,
            264.42,0.9,52285,0.37469,2247.8; 91,0.91,77718,931.07,270.38,0.91,51755,
            0.36585,2282.5; 92,0.92,75791,935.27,276.53,0.92,51235,0.35718,2318.1; 93,
            0.93,73629,939.53,282.9,0.93,50725,0.34869,2354.8; 94,0.94,71195,943.85,
            289.49,0.94,50225,0.34037,2392.4; 95,0.95,68441,948.25,296.34,0.95,49735,
            0.3322,2431.2; 96,0.96,65313,952.73,303.45,0.96,49253,0.3242,2471.1; 97,
            0.97,61742,957.3,310.85,0.97,48781,0.31635,2512.1; 98,0.98,57644,961.99,
            318.56,0.98,48317,0.30864,2554.5; 99,0.99,52914,966.8,326.61,0.99,47862,
            0.30109,2598.1; 100,1,47414,971.77,335.01,1,47414,0.29367,2643])
        "Reference data at 80 °C"
        annotation (Placement(transformation(extent={{20,-40},{40,-20}})));

      AuxillaryModels.VLEPressures_Tx
        data_90(
        T=363.15,
        vleFluidType1=vleFluidType1,
        vleFluidType2=vleFluidType2,
        redeclare model ActivityModel = ActivityModel,
        table=[0,0,157310,724.68,34.708,0,157310,2.5091,864.44; 1,0.01,157450,725.64,
            36.474,0.01,157440,2.4955,871.48; 2,0.02,157580,726.6,38.253,0.02,157570,
            2.4817,878.6; 3,0.03,157710,727.56,40.044,0.03,157680,2.4678,885.81; 4,0.04,
            157810,728.51,41.848,0.04,157790,2.4536,893.12; 5,0.05,157910,729.45,43.665,
            0.05,157890,2.4393,900.52; 6,0.06,157990,730.4,45.494,0.06,157970,2.4248,
            908.01; 7,0.07,158060,731.34,47.336,0.07,158050,2.4101,915.6; 8,0.08,158120,
            732.27,49.191,0.08,158110,2.3952,923.28; 9,0.09,158160,733.2,51.058,0.09,
            158150,2.3801,931.07; 10,0.1,158190,734.13,52.937,0.1,158190,2.3647,938.96;
            11,0.11,158200,735.06,54.83,0.11,158200,2.349,946.95; 12,0.12,158200,735.99,
            56.735,0.12,158200,2.3331,955.05; 13,0.13,158180,736.91,58.654,0.13,158180,
            2.3169,963.26; 14,0.14,158150,737.84,60.585,0.14,158140,2.3004,971.58; 15,
            0.15,158110,738.76,62.53,0.15,158080,2.2837,980.02; 16,0.16,158050,739.69,
            64.488,0.16,157990,2.2665,988.56; 17,0.17,157970,740.62,66.46,0.17,157880,
            2.2491,997.23; 18,0.18,157880,741.56,68.447,0.18,157740,2.2313,1006; 19,
            0.19,157780,742.5,70.448,0.19,157580,2.2131,1014.9; 20,0.2,157670,743.45,
            72.464,0.2,157380,2.1945,1024; 21,0.21,157540,744.4,74.495,0.21,157160,2.1755,
            1033.1; 22,0.22,157390,745.37,76.543,0.22,156900,2.1561,1042.4; 23,0.23,
            157240,746.35,78.607,0.23,156600,2.1362,1051.8; 24,0.24,157070,747.35,80.688,
            0.24,156260,2.1159,1061.4; 25,0.25,156880,748.36,82.787,0.25,155880,2.095,
            1071.1; 26,0.26,156690,749.39,84.904,0.26,155460,2.0737,1081; 27,0.27,156480,
            750.44,87.041,0.27,154990,2.0517,1091; 28,0.28,156260,751.52,89.198,0.28,
            154470,2.0293,1101.1; 29,0.29,156030,752.62,91.377,0.29,153900,2.0062,1111.4;
            30,0.3,155790,753.75,93.577,0.3,153280,1.9825,1121.9; 31,0.31,155540,754.9,
            95.801,0.31,152590,1.9582,1132.5; 32,0.32,155280,756.09,98.048,0.32,151850,
            1.9332,1143.3; 33,0.33,155010,757.31,100.32,0.33,151040,1.9076,1154.2; 34,
            0.34,154720,758.57,102.62,0.34,150160,1.8813,1165.3; 35,0.35,154430,759.86,
            104.95,0.35,149210,1.8542,1176.6; 36,0.36,154130,761.2,107.3,0.36,148190,
            1.8265,1188.1; 37,0.37,153820,762.58,109.69,0.37,147090,1.798,1199.8; 38,
            0.38,153500,764,112.1,0.38,145920,1.7688,1211.6; 39,0.39,153170,765.46,114.55,
            0.39,144670,1.739,1223.7; 40,0.4,152830,766.98,117.03,0.4,143360,1.7086,
            1235.9; 41,0.41,152490,768.54,119.55,0.41,141940,1.6772,1248.4; 42,0.42,
            152130,770.16,122.1,0.42,140470,1.6455,1261; 43,0.43,151770,771.83,124.69,
            0.43,138930,1.6133,1273.9; 44,0.44,151400,773.56,127.32,0.44,137320,1.5807,
            1287; 45,0.45,151030,775.35,129.99,0.45,135670,1.5478,1300.3; 46,0.46,150640,
            777.2,132.7,0.46,133980,1.5148,1313.8; 47,0.47,150250,779.11,135.45,0.47,
            132250,1.4818,1327.6; 48,0.48,149850,781.09,138.24,0.48,130510,1.4491,1341.6;
            49,0.49,149440,783.13,141.08,0.49,128750,1.4165,1355.8; 50,0.5,149030,785.24,
            143.97,0.5,127000,1.3844,1370.3; 51,0.51,148610,787.43,146.9,0.51,125260,
            1.3527,1385; 52,0.52,148180,789.68,149.87,0.52,123520,1.3215,1400; 53,0.53,
            147750,792.01,152.9,0.53,121810,1.2909,1415.3; 54,0.54,147300,794.41,155.97,
            0.54,120120,1.2609,1430.8; 55,0.55,146850,796.88,159.1,0.55,118450,1.2316,
            1446.6; 56,0.56,146400,799.43,162.27,0.56,116810,1.2028,1462.7; 57,0.57,
            145930,802.06,165.5,0.57,115200,1.1747,1479.1; 58,0.58,145460,804.75,168.78,
            0.58,113620,1.1473,1495.8; 59,0.59,144980,807.52,172.11,0.59,112070,1.1205,
            1512.8; 60,0.6,144490,810.36,175.49,0.6,110550,1.0944,1530.1; 61,0.61,143990,
            813.27,178.93,0.61,109060,1.0688,1547.8; 62,0.62,143480,816.24,182.41,0.62,
            107600,1.0439,1565.8; 63,0.63,142970,819.28,185.96,0.63,106180,1.0196,1584.1;
            64,0.64,142440,822.38,189.55,0.64,104780,0.9959,1602.8; 65,0.65,141910,825.54,
            193.21,0.65,103420,0.97276,1621.9; 66,0.66,141360,828.75,196.91,0.66,102080,
            0.95019,1641.4; 67,0.67,140790,832.02,200.68,0.67,100770,0.92817,1661.2;
            68,0.68,140220,835.35,204.5,0.68,99498,0.90667,1681.5; 69,0.69,139630,838.72,
            208.38,0.69,98249,0.8857,1702.2; 70,0.7,139020,842.14,212.32,0.7,97027,0.86523,
            1723.3; 71,0.71,138390,845.61,216.32,0.71,95832,0.84525,1744.8; 72,0.72,
            137740,849.13,220.38,0.72,94664,0.82574,1766.9; 73,0.73,137060,852.69,224.5,
            0.73,93521,0.80669,1789.4; 74,0.74,136360,856.29,228.69,0.74,92403,0.78808,
            1812.3; 75,0.75,135630,859.93,232.95,0.75,91309,0.76991,1835.8; 76,0.76,
            134860,863.61,237.28,0.76,90238,0.75216,1859.9; 77,0.77,134050,867.33,241.68,
            0.77,89191,0.73481,1884.5; 78,0.78,133200,871.09,246.16,0.78,88166,0.71786,
            1909.6; 79,0.79,132300,874.88,250.71,0.79,87162,0.70129,1935.3; 80,0.8,131340,
            878.72,255.35,0.8,86180,0.68509,1961.7; 81,0.81,130320,882.58,260.08,0.81,
            85218,0.66924,1988.6; 82,0.82,129230,886.49,264.9,0.82,84276,0.65375,2016.2;
            83,0.83,128050,890.43,269.82,0.83,83354,0.63859,2044.5; 84,0.84,126770,894.4,
            274.84,0.84,82450,0.62376,2073.5; 85,0.85,125390,898.42,279.97,0.85,81565,
            0.60924,2103.2; 86,0.86,123880,902.47,285.22,0.86,80698,0.59504,2133.7;
            87,0.87,122230,906.56,290.59,0.87,79848,0.58113,2165; 88,0.88,120420,910.69,
            296.1,0.88,79015,0.56751,2197.1; 89,0.89,118420,914.87,301.74,0.89,78198,
            0.55418,2230; 90,0.9,116210,919.09,307.55,0.9,77398,0.54111,2263.8; 91,0.91,
            113740,923.36,313.51,0.91,76613,0.52832,2298.5; 92,0.92,110990,927.69,319.66,
            0.92,75843,0.51578,2334.2; 93,0.93,107900,932.07,325.99,0.93,75088,0.50349,
            2370.9; 94,0.94,104410,936.53,332.53,0.94,74347,0.49144,2408.6; 95,0.95,
            100470,941.06,339.29,0.95,73620,0.47963,2447.4; 96,0.96,95985,945.68,346.29,
            0.96,72906,0.46805,2487.4; 97,0.97,90857,950.4,353.54,0.97,72206,0.45669,
            2528.5; 98,0.98,84960,955.23,361.07,0.98,71519,0.44555,2570.9; 99,0.99,78135,
            960.19,368.9,0.99,70844,0.43462,2614.5; 100,1,70182,965.3,377.04,1,70182,
            0.4239,2659.5]) "Reference data at 90 °C"
        annotation (Placement(transformation(extent={{60,-40},{80,-20}})));

      AuxillaryModels.VLEPressures_Tx
        data_100(
        T=373.15,
        vleFluidType1=vleFluidType1,
        vleFluidType2=vleFluidType2,
        redeclare model ActivityModel = ActivityModel,
        table=[0,0,224170,714.02,65.904,0,224170,3.5214,876.83; 1,0.01,224380,714.95,
            67.79,0.01,224360,3.5021,883.86; 2,0.02,224570,715.88,69.69,0.02,224540,
            3.4826,890.99; 3,0.03,224740,716.82,71.601,0.03,224710,3.4629,898.21; 4,
            0.04,224900,717.75,73.525,0.04,224860,3.443,905.52; 5,0.05,225040,718.68,
            75.461,0.05,225000,3.4228,912.92; 6,0.06,225160,719.61,77.41,0.06,225130,
            3.4023,920.42; 7,0.07,225260,720.53,79.371,0.07,225240,3.3816,928.01; 8,
            0.08,225350,721.46,81.345,0.08,225330,3.3606,935.71; 9,0.09,225410,722.39,
            83.331,0.09,225400,3.3392,943.5; 10,0.1,225460,723.32,85.33,0.1,225450,3.3175,
            951.4; 11,0.11,225480,724.25,87.341,0.11,225480,3.2955,959.4; 12,0.12,225490,
            725.18,89.366,0.12,225490,3.2732,967.51; 13,0.13,225470,726.11,91.403,0.13,
            225470,3.2504,975.73; 14,0.14,225430,727.05,93.454,0.14,225420,3.2273,984.06;
            15,0.15,225380,727.99,95.518,0.15,225340,3.2037,992.51; 16,0.16,225300,728.94,
            97.597,0.16,225240,3.1797,1001.1; 17,0.17,225200,729.89,99.689,0.17,225090,
            3.1552,1009.7; 18,0.18,225090,730.86,101.8,0.18,224920,3.1303,1018.5; 19,
            0.19,224950,731.83,103.92,0.19,224700,3.1049,1027.5; 20,0.2,224790,732.81,
            106.05,0.2,224450,3.0789,1036.5; 21,0.21,224620,733.8,108.21,0.21,224150,
            3.0524,1045.7; 22,0.22,224420,734.81,110.38,0.22,223800,3.0253,1055; 23,
            0.23,224210,735.84,112.56,0.23,223410,2.9976,1064.4; 24,0.24,223970,736.88,
            114.77,0.24,222960,2.9692,1074; 25,0.25,223720,737.94,116.99,0.25,222460,
            2.9402,1083.8; 26,0.26,223460,739.02,119.23,0.26,221890,2.9105,1093.6; 27,
            0.27,223170,740.13,121.49,0.27,221260,2.8801,1103.6; 28,0.28,222870,741.26,
            123.78,0.28,220570,2.8489,1113.8; 29,0.29,222550,742.42,126.08,0.29,219800,
            2.8169,1124.1; 30,0.3,222210,743.61,128.41,0.3,218960,2.784,1134.6; 31,0.31,
            221860,744.82,130.76,0.31,218040,2.7503,1145.2; 32,0.32,221500,746.07,133.13,
            0.32,217030,2.7158,1156.1; 33,0.33,221120,747.35,135.53,0.33,215930,2.6803,
            1167; 34,0.34,220720,748.67,137.96,0.34,214740,2.6438,1178.2; 35,0.35,220310,
            750.03,140.42,0.35,213460,2.6064,1189.5; 36,0.36,219890,751.43,142.9,0.36,
            212070,2.568,1201; 37,0.37,219450,752.86,145.42,0.37,210580,2.5286,1212.7;
            38,0.38,219000,754.34,147.97,0.38,208980,2.4882,1224.6; 39,0.39,218540,755.87,
            150.55,0.39,207280,2.4469,1236.7; 40,0.4,218070,757.44,153.16,0.4,205470,
            2.4047,1249; 41,0.41,217580,759.06,155.81,0.41,203550,2.3617,1261.5; 42,
            0.42,217080,760.72,158.5,0.42,201540,2.3178,1274.2; 43,0.43,216570,762.44,
            161.22,0.43,199430,2.2733,1287.1; 44,0.44,216050,764.22,163.99,0.44,197230,
            2.2282,1300.2; 45,0.45,215520,766.04,166.79,0.45,194960,2.1828,1313.6; 46,
            0.46,214980,767.93,169.63,0.46,192630,2.1371,1327.2; 47,0.47,214430,769.87,
            172.52,0.47,190250,2.0914,1341; 48,0.48,213860,771.87,175.45,0.48,187830,
            2.0458,1355; 49,0.49,213290,773.94,178.43,0.49,185390,2.0005,1369.3; 50,
            0.5,212700,776.06,181.45,0.5,182940,1.9556,1383.9; 51,0.51,212100,778.26,
            184.52,0.51,180490,1.9113,1398.7; 52,0.52,211500,780.52,187.64,0.52,178050,
            1.8676,1413.7; 53,0.53,210880,782.85,190.81,0.53,175630,1.8246,1429; 54,
            0.54,210250,785.24,194.03,0.54,173240,1.7825,1444.6; 55,0.55,209600,787.71,
            197.3,0.55,170870,1.7411,1460.5; 56,0.56,208950,790.24,200.62,0.56,168540,
            1.7006,1476.7; 57,0.57,208290,792.85,203.99,0.57,166250,1.661,1493.1; 58,
            0.58,207610,795.52,207.42,0.58,163990,1.6223,1509.9; 59,0.59,206920,798.27,
            210.9,0.59,161780,1.5844,1526.9; 60,0.6,206210,801.08,214.43,0.6,159610,
            1.5475,1544.3; 61,0.61,205500,803.96,218.02,0.61,157480,1.5114,1562; 62,
            0.62,204770,806.91,221.67,0.62,155390,1.4761,1580; 63,0.63,204020,809.93,
            225.37,0.63,153340,1.4417,1598.4; 64,0.64,203260,813,229.12,0.64,151340,
            1.4082,1617.2; 65,0.65,202480,816.14,232.94,0.65,149380,1.3754,1636.3; 66,
            0.66,201680,819.34,236.81,0.66,147460,1.3434,1655.8; 67,0.67,200860,822.6,
            240.74,0.67,145580,1.3122,1675.7; 68,0.68,200020,825.92,244.72,0.68,143750,
            1.2818,1696; 69,0.69,199160,829.29,248.77,0.69,141950,1.2521,1716.8; 70,
            0.7,198270,832.71,252.87,0.7,140190,1.2231,1737.9; 71,0.71,197350,836.18,
            257.04,0.71,138470,1.1948,1759.5; 72,0.72,196400,839.71,261.27,0.72,136780,
            1.1671,1781.6; 73,0.73,195410,843.29,265.56,0.73,135140,1.1401,1804.2; 74,
            0.74,194390,846.91,269.92,0.74,133520,1.1138,1827.2; 75,0.75,193320,850.58,
            274.34,0.75,131940,1.088,1850.7; 76,0.76,192200,854.29,278.83,0.76,130400,
            1.0629,1874.8; 77,0.77,191030,858.05,283.39,0.77,128890,1.0383,1899.4; 78,
            0.78,189800,861.85,288.02,0.78,127410,1.0143,1924.6; 79,0.79,188490,865.7,
            292.73,0.79,125960,0.99082,1950.4; 80,0.8,187110,869.59,297.52,0.8,124540,
            0.96787,1976.8; 81,0.81,185640,873.52,302.39,0.81,123150,0.94542,2003.8;
            82,0.82,184070,877.49,307.34,0.82,121790,0.92348,2031.5; 83,0.83,182390,
            881.51,312.38,0.83,120460,0.90201,2059.8; 84,0.84,180580,885.56,317.52,0.84,
            119160,0.88101,2088.8; 85,0.85,178610,889.66,322.76,0.85,117880,0.86045,
            2118.6; 86,0.86,176480,893.8,328.1,0.86,116620,0.84034,2149.1; 87,0.87,174150,
            897.99,333.55,0.87,115390,0.82065,2180.4; 88,0.88,171600,902.22,339.13,0.88,
            114190,0.80137,2212.5; 89,0.89,168790,906.5,344.83,0.89,113010,0.78249,2245.5;
            90,0.9,165690,910.83,350.67,0.9,111850,0.764,2279.4; 91,0.91,162240,915.21,
            356.66,0.91,110720,0.74589,2314.1; 92,0.92,158390,919.66,362.8,0.92,109600,
            0.72814,2349.9; 93,0.93,154080,924.17,369.1,0.93,108510,0.71075,2386.6;
            94,0.94,149220,928.75,375.59,0.94,107440,0.69371,2424.4; 95,0.95,143720,
            933.42,382.28,0.95,106390,0.677,2463.2; 96,0.96,137470,938.17,389.17,0.96,
            105360,0.66062,2503.2; 97,0.97,130320,943.02,396.29,0.97,104350,0.64455,
            2544.4; 98,0.98,122080,947.99,403.65,0.98,103350,0.62879,2586.8; 99,0.99,
            112550,953.09,411.27,0.99,102380,0.61334,2630.5; 100,1,101420,958.35,419.17,
            1,101420,0.59817,2675.6]) "Reference data at 100 °C"
        annotation (Placement(transformation(extent={{-10,-80},{10,-60}})));

      annotation (
        Icon(coordinateSystem(preserveAspectRatio=false)),
        Diagram(coordinateSystem(preserveAspectRatio=false)),
        experiment(StopTime=100, __Dymola_NumberOfIntervals=100));
    end WilsonAspen_WaterEthanol;

    model NRTLAspen_WaterEthanol "Compares VLE of water/ethanol mixture calculated using NRTL approach with
  RefProp VLE data"
      extends WilsonAspen_WaterEthanol(redeclare final model ActivityModel =
        NRTL.ParametrizedModels.binaryMixture_AspenApproach_WaterEthanol);

      annotation (experiment(StopTime=100));
    end NRTLAspen_WaterEthanol;
  end Tester;
end ActivityCoefficient;
