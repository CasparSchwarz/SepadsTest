within TransHeat.Media.VLE.GibbsExcess.ActivityCoefficient.Wilson;
model binaryMixture_N2
  "Aspen approach for temperature-dependent parameters of a binary mixture"
  extends BaseClasses.partialActivityModel(
    final no_components = 2);

  //
  // Definition of parameters
  //
  parameter Real a_12 = -0.0503
    "First parameter for interaction of component 1 and 2"
    annotation(Dialog(tab="GE Model", group="Component 1 - Component 2"),
                Evaluate=true,
                HideResult=true);
  parameter Real b_12 = -69.6372
    "Second parameter for interaction of component 1 and 2"
    annotation(Dialog(tab="GE Model", group="Component 1 - Component 2"),
                Evaluate=true,
                HideResult=true);
  parameter Real c_12 = 0
    "Third parameter for interaction of component 1 and 2"
    annotation(Dialog(tab="GE Model", group="Component 1 - Component 2"),
                Evaluate=true,
                HideResult=true);
  parameter Real d_12 = 0
    "Fourth parameter for interaction of component 1 and 2"
    annotation(Dialog(tab="GE Model", group="Component 1 - Component 2"),
                Evaluate=true,
                HideResult=true);
  parameter Real e_12 = 0
    "fifth parameter for interaction of component 1 and 2"
    annotation(Dialog(tab="GE Model", group="Component 1 - Component 2"),
                Evaluate=true,
                HideResult=true);

  parameter Real a_21 = -2.5035
    "First parameter for interaction of component 2 and 1"
    annotation(Dialog(tab="GE Model", group="Component 2 - Component 1"),
                Evaluate=true,
                HideResult=true);
  parameter Real b_21 = 346.1512
    "Second parameter for interaction of component 2 and 1"
    annotation(Dialog(tab="GE Model", group="Component 2 - Component 1"),
                Evaluate=true,
                HideResult=true);
  parameter Real c_21 = 0
    "Third parameter for interaction of component 2 and 1"
    annotation(Dialog(tab="GE Model", group="Component 2 - Component 1"),
                Evaluate=true,
                HideResult=true);
  parameter Real d_21 = 0
    "Fourth parameter for interaction of component 2 and 1"
    annotation(Dialog(tab="GE Model", group="Component 2 - Component 1"),
                Evaluate=true,
                HideResult=true);
  parameter Real e_21 = 0
    "Fifth parameter for interaction of component 2 and 1"
    annotation(Dialog(tab="GE Model", group="Component 2 - Component 1"),
                Evaluate=true,
                HideResult=true);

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

  //
  // Annotations
  //
  annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
        Text(
          extent={{-60,100},{60,80}},
          lineColor={0,0,0},
          lineThickness=1,
          textStyle={TextStyle.Bold},
          textString="Wilson")}),                                Diagram(
        coordinateSystem(preserveAspectRatio=false)));
end binaryMixture_N2;
