within TransHeat.Media.WorkingPair.MultiComponent.BaseClasses;
partial model PartialMultiWPair
  "Base model for all working pairs models describing multi component adsorption"
  extends TransHeat.Media.WorkingPair.BaseClasses.PartialWorkingPair(
    final type_WPair=Internals.Types.WPairModel.MultiAdsorption);

  //
  // Definition of parameters
  //
  parameter Integer no_components = 2
    "Number of components"
    annotation (Dialog(tab = "General", group = "Adsorpt"),
                Evaluate=true,
                HideResult = true);
  parameter Modelica.SIunits.MolarMass[no_components] M_adsorpt=
    {0.018015267,0.04606844}
    "Molar mass of adsorpts / sorptives"
    annotation (Dialog(tab = "General", group = "Adsorpt"),
                Evaluate=true,
                HideResult = true);
protected
  final parameter Modelica.SIunits.SpecificHeatCapacity[no_components] R_adsorpt=
    Modelica.Constants.R ./ M_adsorpt
    "Specific gas constants of adsorpts / sorptives"
    annotation (Dialog(tab = "General", group = "Adsorpt"),
                Evaluate=true,
                HideResult = true);

public
  parameter Boolean use_singleAdsorptionEnthalpy = false
    " = true, if partial pressure of components and single component adsorption
    isotherms are used to calculate the specific adsorption enthalpies"
    annotation (Dialog(tab="Advanced",group="Adsorption Enthalpy",
                enable = calculate_caloric_properties),
                Evaluate=true,
                HideResult = true);

  parameter Modelica.SIunits.SpecificHeatCapacity[no_components]
    cp_adsorpt_fixed = {4180, 2570}
    "Constant heat capacities of adsorpts"
    annotation (Dialog(tab="Advanced",group="Adsorpt",
                enable = (type_SpecHeatCapacityAdsorpt==
                Internals.Types.SpecificHeatCapacityAdsorpt.Constant) and
                calculate_caloric_properties),
                HideResult = true);

  parameter Modelica.SIunits.Pressure[no_components] p_min=
    fill(10, no_components)
    "Minimal pressures used as states variables for *_pT media models"
    annotation (Dialog(tab = "Advanced", group = "Numerics",
                enable = (type_SpecEnthalpySorptive==
                Internals.Types.SpecificEnthalpySorptive.Media_pT) and
                calculate_caloric_properties
                and use_stateLimiter),
                HideResult = true);

  //
  // Definition of inputs
  //
  input Real[no_components] x_adsorpt(final unit="kg/kg")
    "Loadings of adsorpts (i.e., equilirium loadings in kg_adsorpt_i/kg_sorbent)"
    annotation (Dialog(tab = "General", group = "Inputs"));

  //
  // Definition of outputs
  //
  output Modelica.SIunits.Pressure[no_components] p_adsorpt(
    start=fill(50,no_components))
    "Pressures of adsorpts (i.e., equilibrium pressures of adsorpts)"
    annotation (Dialog(tab = "General", group = "Outputs", enable = false));

  output Real[no_components+1] du_avg_dT_x(unit="J/(kg.K)")=if
    calculate_caloric_properties then
    cat(1, {c_sorbent},  x_adsorpt.*cp_adsorpt) else fill(-1, no_components+1)
    "Partial derivatives of average internal energies (i.e., sorbent and all
     x_adsorpt*u_avg_adsorpt (i.e., no_components)) wrt. temperature T_adsorpt 
     at constant loadings x_adsorpt"
    annotation (Dialog(tab = "General", group = "Outputs", enable = false),
                HideResult = not calculate_caloric_properties);

  output Modelica.SIunits.SpecificInternalEnergy[no_components+1,no_components]
    du_avg_dx_T
    "Partial derivatives of average internal energies (i.e., sorbent and all
     x_adsorpt*u_avg_adsorpt (i.e., no_components)) wrt. loadings x_adsorpt at 
     constant temperature T_adsorpt"
    annotation (Dialog(tab = "General", group = "Outputs", enable = false),
                HideResult = not calculate_caloric_properties);

  output Modelica.SIunits.SpecificEnthalpy[no_components] h_sorptive
    "Specific enthalpies of sorptives"
    annotation (Dialog(tab = "General", group = "Outputs", enable = false),
                HideResult = not calculate_caloric_properties);

  //
  // Definition of parameters
  //
  parameter Modelica.SIunits.Pressure[no_components] pInitial=
    fill(5000, no_components)
    "Initial values for pressures of adsorpts"
    annotation (Dialog(tab = "Initialisation", group = "Initial Values",
                enable = use_pInitial),
                HideResult = true);

  //
  // Definition of variables
  //
  Modelica.SIunits.SpecificVolume[no_components] v_adsorpt(each final min=-1)
    "Specific volumes of adsorpts"
    annotation (HideResult = not calculate_caloric_properties or
                not use_SpecVolumeAdsorpt);
  Modelica.SIunits.SpecificEnthalpy[no_components] h_adsorpt
    "Specific enthalpies of adsorpts"
    annotation (HideResult = not calculate_caloric_properties);
  Modelica.SIunits.SpecificInternalEnergy[no_components] u_adsorpt
    "Internal energies of adsorpts"
    annotation (HideResult = not calculate_caloric_properties);

  Modelica.SIunits.SpecificHeatCapacity[no_components] cp_adsorpt
    "Specific heat capacities of adsorpts"
    annotation (HideResult = not calculate_caloric_properties);

  Modelica.SIunits.SpecificEnthalpy[no_components] dh_ads
    "Adsorption enthalpies"
    annotation (HideResult = not calculate_caloric_properties);
protected
  Modelica.SIunits.SpecificEnthalpy[no_components] dh_bond
    "Bonding enthalpies"
    annotation (HideResult = true);

initial equation
  //
  // Check if start values are required
  //
  if use_pInitial then
    p_adsorpt = pInitial;
  end if;

equation
  //
  // Calculate partial derivatives of average internal energy
  //
  if calculate_caloric_properties then
    du_avg_dx_T[1,:] = fill(0, no_components)
      "Partial derivative of u_sorbent wrt. to loadings of x_adsorpt is zero";
  else
    du_avg_dx_T[1,:] = fill(-1, no_components)
      "Partial derivative of u_sorbent wrt. to loadings of x_adsorpt is not
       needed";
  end if;

  //
  // Annotations
  //
  annotation (Icon(graphics={             Text(
          extent={{-80,106},{80,-34}},
          lineColor={0,0,0},
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid,
          textStyle={TextStyle.Bold},
          textString="Multi")}), Documentation(revisions="<html>
<ul>
  <li>
  December 15, 2020, by Mirko Engelpracht:<br/>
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
end PartialMultiWPair;
