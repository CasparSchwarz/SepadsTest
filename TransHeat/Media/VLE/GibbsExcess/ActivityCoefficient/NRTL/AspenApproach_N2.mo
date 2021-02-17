within TransHeat.Media.VLE.GibbsExcess.ActivityCoefficient.NRTL;
model AspenApproach_N2
  "Aspen approach for temperature-dependent parameters of a binary mixture"
  extends BaseClasses.partialActivityModel(
    final no_components = 2);

  //
  // Definition of parameters
  //
  parameter Real a_12 = 3.4578
    "First parameter for interaction of component 1 and 2"
    annotation(Dialog(tab="GE Model", group="Component 1 - Component 2"),
                Evaluate=true,
                HideResult=true);
  parameter Real b_12 = -586.0809
    "Second parameter for interaction of component 1 and 2"
    annotation(Dialog(tab="GE Model", group="Component 1 - Component 2"),
                Evaluate=true,
                HideResult=true);
  parameter Real c_12 = 0.3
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
    "Fifth parameter for interaction of component 1 and 2"
    annotation(Dialog(tab="GE Model", group="Component 1 - Component 2"),
                Evaluate=true,
                HideResult=true);
  parameter Real f_12 = 0
    "Sixth parameter for interaction of component 1 and 2"
    annotation(Dialog(tab="GE Model", group="Component 1 - Component 2"),
                Evaluate=true,
                HideResult=true);

  parameter Real a_21 = -0.8009
    "First parameter for interaction of component 2 and 1"
    annotation(Dialog(tab="GE Model", group="Component 2 - Component 1"),
                Evaluate=true,
                HideResult=true);
  parameter Real b_21 = 246.18
    "Second parameter for interaction of component 2 and 1"
    annotation(Dialog(tab="GE Model", group="Component 2 - Component 1"),
                Evaluate=true,
                HideResult=true);
  parameter Real c_21 = 0.3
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
  parameter Real f_21 = 0
    "Sixth parameter for interaction of component 2 and 1"
    annotation(Dialog(tab="GE Model", group="Component 2 - Component 1"),
                Evaluate=true,
                HideResult=true);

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

  //
  // Annotations
  //
  annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
        Text(
          extent={{-60,100},{60,80}},
          lineColor={0,0,0},
          lineThickness=1,
          textStyle={TextStyle.Bold},
          textString="NRTL")}),                                  Diagram(
        coordinateSystem(preserveAspectRatio=false)),
    Documentation(revisions="<html>
<ul>
  <li>
  December 21, 2020, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>", info="<html>
<p>
A short introduction.
</p>
<h4>Main equations</h4>
<p>
Most important equations (e.g., mass and energy balances).
</p>
<h4>Assumptions and limitations</h4>
<p>
Main assumptions and limitations (e.g., ideal mixture).
</p>
<h4>Typical use</h4>
<p>
Typical use of model (e.g., to calculate mass transfer within sorbent).
</p>
<h4>Important parameters and options</h4>
<p>
Main parameters and options of the model (e.g., description of most important flags).
</p>
<h4>Dynamics</h4>
<p>
Describe which states and dynamics are present in the model
and which parameters may be used to influence them.
This need not be added in partial classes.
</p>
<h4>Validation</h4>
<p>
Describe whether the validation was done using
analytical validation, comparative model validation
or empirical validation.
</p>
<h4>References</h4>
<p>
xxx
</p>
</html>"));
end AspenApproach_N2;
