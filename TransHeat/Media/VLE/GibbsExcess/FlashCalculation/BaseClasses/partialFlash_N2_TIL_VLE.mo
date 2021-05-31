within TransHeat.Media.VLE.GibbsExcess.FlashCalculation.BaseClasses;
partial model PartialFlash_N2_TIL_VLE "Base model for all binary flash models using the TILMedia library for fluid  
  property calculations"

  //
  // Definition parameters describing initialisation
  //
  parameter Real K_start[no_components] = fill(1, no_components)
    "Start values for K-values"
    annotation (Dialog(tab="Initialisation", group="Start Values"),
                Evaluate=true,
                HideResult = true);
  parameter Real q_start = 0.01
    "Start value for vaporized fraction"
    annotation (Dialog(tab="Initialisation", group="Start Values"),
                Evaluate=true,
                HideResult = true);

  //
  // Definition of parameters describing media models
  //
  extends TransHeat.Media.VLE.BaseClasses.PartialFlash(
    final type_Media=Internals.Types.MediaModel.TIL_VLE,
    q(start=q_start));

  parameter TILMedia.VLEFluidTypes.TILMedia_Water vleFluidType1
    "VLE type of component 1"
    annotation (Dialog(tab="General", group="Mixture"),
                choicesAllMatching=true,
                Evaluate=true,
                HideResult=true);
  parameter TILMedia.VLEFluidTypes.TILMedia_Ethanol vleFluidType2
    "VLE type of component 2"
    annotation (Dialog(tab="General", group="Mixture"),
                choicesAllMatching=true,
                Evaluate=true,
                HideResult=true);

  replaceable model ActivityModel =
    ActivityCoefficient.Ideal.IdealActivities_N2
    constrainedby ActivityCoefficient.BaseClasses.PartialActivityModel
    "Model to calculate activity coefficients"
    annotation (Dialog(tab="General", group="Vapor-Liquid-Equilibrium"),
                choicesAllMatching=true,
                Evaluate=true,
                HideResult=true);

  //
  // Definition of variables
  //
  Real[no_components] K(min={1E-12, 1E-12}, nominal={1.5,1.5}, start=K_start)
    "K-values according to Raoult's Law";

protected
  Modelica.SIunits.Pressure[no_components] p_sat=
    {component1_liq.VLE.p_l, component2_liq.VLE.p_l}
    "Saturation pressures"
    annotation (HideResult=true);

  Modelica.SIunits.SpecificVolume[no_components] v_liq=
    {1/component1_liq.VLE.d_l, 1/component2_liq.VLE.d_l}
    "Specific volumes of components in liquid phase"
    annotation (HideResult=true);
  Modelica.SIunits.SpecificVolume[no_components] v_vap=
    {1/component1_liq.VLE.d_v, 1/component2_liq.VLE.d_v}
    "Specific volumes of components in vapor phase"
    annotation (HideResult=true);

  Modelica.SIunits.SpecificEnthalpy[no_components] h_liq=
    {component1_liq.VLE.h_l, component2_liq.VLE.h_l}
    "Specific enthalpies of components in liquid phase"
    annotation (HideResult=true);
  Modelica.SIunits.SpecificEnthalpy[no_components] h_vap=
    {component1_liq.VLE.h_v, component2_liq.VLE.h_v}
    "Specific enthalpies of components in vapor phase"
    annotation (HideResult=true);

  Modelica.SIunits.SpecificInternalEnergy[no_components] u_liq=
    h_liq .- p_sat.*v_liq
    "Specific internal energies of components in liquid phase"
    annotation (HideResult=true);
  Modelica.SIunits.SpecificInternalEnergy[no_components] u_vap=
    h_vap .- p_sat.*v_vap
    "Specific internal energies of components in vapor phase"
    annotation (HideResult=true);

  //
  // Definition of media models
  //
public
  TILMedia.VLEFluid_dT component1_liq(
    final vleFluidType=vleFluidType1,
    final computeSurfaceTension=false,
    final deactivateDensityDerivatives=true,
    final T=T_,
    final d=component1_liq.VLE.d_l)
    "Properties at bubble point of first component"
    annotation (Placement(transformation(extent={{-50,-20},{-30,0}})));

  TILMedia.VLEFluid_dT component2_liq(
    final vleFluidType=vleFluidType2,
    final computeSurfaceTension=false,
    final deactivateDensityDerivatives=true,
    final T=T_,
    final d=component2_liq.VLE.d_l)
    "Properties at bubble point of first component"
    annotation (Placement(transformation(extent={{30,-20},{50,0}})));

  //
  // Definition of activity model
  //
  ActivityModel activityModel(
    final T=T_,
    final x_m=x_m)
    "Model to calculate activity coefficients"
    annotation (Placement(transformation(extent={{-16,-16},{16,16}})));

equation
  //
  // Assertion to check for invalid parameter selections
  //
  assert(no_components==2,
    "Error in flash model: This model is only valid for two components!");

  //
  // Use Rachford-Rice approach to calculate equilibrium compositions
  //
  K = activityModel.gamma .* p_sat ./ p_
    "Calculate K-values";

  if no_components == 2 then
    //
    // Equation can be solved explecitely
    //
    q * (K[1] - 1) * (K[2] - 1) = ((1 - K[1]) * z_m[1] + (1 - K[2]) * z_m[2])
      "Fraction q that is vaporized";

  else
    //
    // Equation must be solved numerically
    //
    0 = sum(z_m .* (K .- 1) ./ (1 .+ q .* (K .- 1)))
      "Rachefor-Rice equation to calculate fraction q that is vaporized";

  end if;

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

  //
  // Calculate caloric properties
  //
  h_liq_m = h_liq .* M
    "Molar enthalpies in liquid phase";
  h_vap_m = h_vap .* M
    "Molar enthalpies in vapor phase";

  u_liq_m = u_liq .* M
    "Molar internal energies in liquid phase";
  u_vap_m = u_vap .* M
    "Molar onternal energies in vapor phase";

  //
  // Annotations
  //
  annotation (Documentation(revisions="<html>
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
end PartialFlash_N2_TIL_VLE;
