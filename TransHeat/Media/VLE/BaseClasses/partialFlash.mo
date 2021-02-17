within TransHeat.Media.VLE.BaseClasses;
partial model partialFlash
  "Base model for all flash models"

  //
  // Definition of inputs
  //
  input Modelica.SIunits.MoleFraction[no_components] z_m(start={0.5, 0.5})
    "Overall molar composition"
    annotation(Dialog(tab="General", group="Inputs"));

  //
  // Definition of parameters describing the mixture
  //
  parameter Integer no_components = 2
    "Number of components"
    annotation (Dialog(tab="General", group="Mixture"),
                Evaluate=true,
                HideResult = true);
  parameter Modelica.SIunits.MolarMass[no_components] M=
    {0.01801528, 0.04607}
    "Molar masses of all components"
    annotation (Dialog(tab="General", group="Mixture"),
                Evaluate=true,
                HideResult = true);

  //
  // Definition of advanced parameters
  //
  parameter Boolean MolarVaporVolume_Ideal = false
    " = true, if ideal gas law is used to calculate average molar volume of
     vapor phase; otherwise, ideal mixing rule (i.e., x_m .* v_vap_m) is used"
    annotation (Dialog(tab="Advanced", group="Molar Volumes"),
                Evaluate=true,
                HideResult = true,
                choices(choice=false "Ideal mixing rule",
                        choice=true "Ideal gas law"));

  parameter Boolean debug_assertations = false
    "For debugging: Throw assertions"
    annotation (Dialog(tab="Advanced", group="Debug"),
                Evaluate=true,
                HideResult = true);

  //
  // Definition of constants
  //
protected
  constant Internals.Types.MediaModel type_Media=
    Internals.Types.MediaModel.Modelica_VLE
    "Type required to check consistency of media models"
    annotation (HideResult=true);

  //
  // Definition of further variables required to rearange in- and outputs
  //
protected
  Modelica.SIunits.Pressure p_
    "Equilibrium pressure"
    annotation (HideResult = true);
  Modelica.SIunits.Temperature T_
    "Equilibrium temperature"
    annotation (HideResult = true);
  Modelica.SIunits.MolarVolume v_avg_m_
    "Average molar volume of whole system"
    annotation (HideResult = true);

  Modelica.SIunits.MolarEnthalpy h_avg_m_
    "Average molar enthalpy of whole system"
    annotation (HideResult = true);
  Modelica.SIunits.MolarInternalEnergy u_avg_m_
    "Average molar internal energy of whole system"
    annotation (HideResult = true);

  //
  // Definition of further variables used for assertions
  //
public
  Modelica.SIunits.MoleFraction check_x_m = sum(x_m)
    "Sum of liquid molar fractions"
    annotation (HideResult = not debug_assertations);
  Modelica.SIunits.MoleFraction check_y_m = sum(y_m)
    "Sum of vapor molar fractions"
    annotation (HideResult = not debug_assertations);

  //
  // Definition of outputs
  //
public
  output Modelica.SIunits.MoleFraction[no_components] x_m
    "Liquid molar fractions of all components"
    annotation(Dialog(tab="Outputs", group="Compositions", enable=false));
  output Modelica.SIunits.MoleFraction[no_components] y_m
    "Vapor molar fractions of all components"
    annotation(Dialog(tab="Outputs", group="Compositions", enable=false));

  output Modelica.SIunits.MolarVolume[no_components] v_liq_m
    "Molar volumes of components in liquid phase"
    annotation(Dialog(tab="Outputs", group="Thermal properties", enable=false));
  output Modelica.SIunits.MolarVolume v_liq_avg_m
    "Average molar volume of liquid phase"
    annotation(Dialog(tab="Outputs", group="Thermal properties", enable=false));

  output Modelica.SIunits.MolarVolume[no_components] v_vap_m
    "Molar volumes of components in vapor phase"
    annotation(Dialog(tab="Outputs", group="Thermal properties", enable=false));
  output Modelica.SIunits.MolarVolume v_vap_avg_m
    "Average molar volume of vapor phase"
    annotation(Dialog(tab="Outputs", group="Thermal properties", enable=false));

  output Modelica.SIunits.MolarEnthalpy[no_components] h_liq_m
    "Molar enthalpies of components in liquid phase"
    annotation(Dialog(tab="Outputs", group="Caloric properties", enable=false));
  output Modelica.SIunits.MolarEnthalpy h_liq_avg_m
    "Average molar enthalpy of liquid phase"
    annotation(Dialog(tab="Outputs", group="Caloric properties", enable=false));

  output Modelica.SIunits.MolarEnthalpy[no_components] h_vap_m
    "Molar enthalpies of components in vapor phase"
    annotation(Dialog(tab="Outputs", group="Caloric properties", enable=false));
  output Modelica.SIunits.MolarEnthalpy h_vap_avg_m
    "Average molar enthalpy of vapor phase"
    annotation(Dialog(tab="Outputs", group="Caloric properties", enable=false));

  output Modelica.SIunits.MolarInternalEnergy[no_components] u_liq_m
    "Molar internal energies of components in liquid phase"
    annotation(Dialog(tab="Outputs", group="Caloric properties", enable=false));
  output Modelica.SIunits.MolarInternalEnergy u_liq_avg_m
    "Average molar internal energy of liquid phase"
    annotation(Dialog(tab="Outputs", group="Caloric properties", enable=false));

  output Modelica.SIunits.MolarInternalEnergy[no_components] u_vap_m
    "Molar internal energies of components in vapor phase"
    annotation(Dialog(tab="Outputs", group="Caloric properties", enable=false));
  output Modelica.SIunits.MolarInternalEnergy u_vap_avg_m
    "Average molar internal energies in vapor phase"
    annotation(Dialog(tab="Outputs", group="Caloric properties", enable=false));

  output Modelica.SIunits.MolarMass M_avg
    "Average molar mass of whole system"
    annotation(Dialog(tab="Outputs", group="Overall system", enable=false));
  output Real q(min=0, nominal=0.5, max=1)
    "Vaporized fraction of total amount of substances"
    annotation(Dialog(tab="Outputs", group="Overall system", enable=false));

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
  // Calculate thermal properties of liquid and vapor phases
  //
  v_liq_avg_m = sum(x_m .* v_liq_m)
    "Average molar volume in liquid phase";
  v_vap_avg_m = if MolarVaporVolume_Ideal then
    Modelica.Constants.R * T_ / p_ else sum(y_m .* v_vap_m)
    "Average molar volume in vapor phase";

  //
  // Calculate caloric properties of liquid and vapor phases
  //
  h_liq_avg_m = sum(x_m .* h_liq_m)
    "Average molar enthalpies in liquid phase";
  h_vap_avg_m = sum(y_m .* h_vap_m)
    "Average molar enthalpies in vapor phase";

  u_liq_avg_m = sum(x_m .* u_liq_m)
    "Average molar internal energy in liquid phase";
  u_vap_avg_m = sum(y_m .* u_vap_m)
    "Average molar internal energy in vapor phase";

  //
  // Calculate average values of whole system
  //
  M_avg = sum(z_m .* M)
    "Average molar mass of whole system";

  v_avg_m_ = (1-q) * v_liq_avg_m + q * v_vap_avg_m
    "Average molar volume of whole system";

  h_avg_m_ = (1-q) * h_liq_avg_m + q * h_vap_avg_m
    "Average molar enthalpy of whole system";
  u_avg_m_ = (1-q) * u_liq_avg_m + q * u_vap_avg_m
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
          lineColor={0,140,72},
          lineThickness=1,
          fillColor={0,140,72},
          fillPattern=FillPattern.Sphere),
        Ellipse(
          extent={{-46,-14},{-34,-26}},
          lineColor={238,46,47},
          lineThickness=1,
          fillColor={238,46,47},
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
          lineColor={238,46,47},
          lineThickness=1,
          fillColor={238,46,47},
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
          lineColor={238,46,47},
          lineThickness=1,
          fillColor={238,46,47},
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
          lineColor={0,140,72},
          lineThickness=1,
          fillColor={0,140,72},
          fillPattern=FillPattern.Sphere),
        Ellipse(
          extent={{-14,-24},{-2,-36}},
          lineColor={28,108,200},
          lineThickness=1,
          fillColor={28,108,200},
          fillPattern=FillPattern.Sphere),
        Ellipse(
          extent={{0,-48},{12,-60}},
          lineColor={0,140,72},
          lineThickness=1,
          fillColor={0,140,72},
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
          lineColor={238,46,47},
          lineThickness=1,
          fillColor={238,46,47},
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
          lineColor={238,46,47},
          lineThickness=1,
          fillColor={238,46,47},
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
          lineColor={0,140,72},
          lineThickness=1,
          fillColor={0,140,72},
          fillPattern=FillPattern.Sphere),
        Ellipse(
          extent={{66,6},{78,-6}},
          lineColor={28,108,200},
          lineThickness=1,
          fillColor={28,108,200},
          fillPattern=FillPattern.Sphere),
        Ellipse(
          extent={{50,8},{62,-4}},
          lineColor={238,46,47},
          lineThickness=1,
          fillColor={238,46,47},
          fillPattern=FillPattern.Sphere),
        Ellipse(
          extent={{38,0},{50,-12}},
          lineColor={0,140,72},
          lineThickness=1,
          fillColor={0,140,72},
          fillPattern=FillPattern.Sphere),
        Ellipse(
          extent={{14,8},{26,-4}},
          lineColor={28,108,200},
          lineThickness=1,
          fillColor={28,108,200},
          fillPattern=FillPattern.Sphere),
        Ellipse(
          extent={{30,10},{42,-2}},
          lineColor={238,46,47},
          lineThickness=1,
          fillColor={238,46,47},
          fillPattern=FillPattern.Sphere),
        Ellipse(
          extent={{22,-14},{34,-26}},
          lineColor={0,140,72},
          lineThickness=1,
          fillColor={0,140,72},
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
          lineColor={238,46,47},
          lineThickness=1,
          fillColor={238,46,47},
          fillPattern=FillPattern.Sphere),
        Ellipse(
          extent={{-4,-2},{8,-14}},
          lineColor={0,140,72},
          lineThickness=1,
          fillColor={0,140,72},
          fillPattern=FillPattern.Sphere),
        Ellipse(
          extent={{-12,8},{0,-4}},
          lineColor={28,108,200},
          lineThickness=1,
          fillColor={28,108,200},
          fillPattern=FillPattern.Sphere),
        Ellipse(
          extent={{-56,40},{-44,28}},
          lineColor={0,140,72},
          lineThickness=1,
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-18,82},{-6,70}},
          lineColor={238,46,47},
          lineThickness=1,
          fillColor={238,46,47},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-10,38},{2,26}},
          lineColor={28,108,200},
          lineThickness=1,
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{30,50},{42,38}},
          lineColor={238,46,47},
          lineThickness=1,
          fillColor={238,46,47},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{42,34},{54,22}},
          lineColor={28,108,200},
          lineThickness=1,
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid)}),                      Diagram(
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
end partialFlash;
