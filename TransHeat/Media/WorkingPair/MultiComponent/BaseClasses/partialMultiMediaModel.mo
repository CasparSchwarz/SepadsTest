within TransHeat.Media.WorkingPair.MultiComponent.BaseClasses;
partial model PartialMultiMediaModel "Base model for all models calculating fluid properties required by 
   adsorption equilibrium models of multi-component adsorption"
  extends TransHeat.Media.WorkingPair.BaseClasses.PartialMediaModel;

  //
  // Definition of parameters
  //
  parameter Integer no_components = 2
    "Number of components"
    annotation (Dialog(tab = "General", group = "Adsorpt"),
                HideResult = true);

  parameter Modelica.SIunits.SpecificHeatCapacity[no_components]
    cp_adsorpt_fixed = {4180, 2570}
    "Constant heat capacities of adsorpts"
    annotation (Dialog(tab="Advanced",group="Adsorpt",
                enable = (type_SpecHeatCapacityAdsorpt==
                Internals.Types.SpecificHeatCapacityAdsorpt.Constant) and
                calculate_caloric_properties),
                Evaluate=true,
                HideResult = true);

  parameter Boolean use_du_avgi_dxj = true
    " = true, if partial derivatives of average internal energies (i.e.,
     x_adsorpt_i*u_avg_adsorpt_i) wrt. loadings x_adsorpt_j at constant
     temperature T_adsorpt are calculated (i.e., numerically)"
    annotation (Dialog(tab = "Advanced", group = "Derivatives"),
                Evaluate=true,
                HideResult = true);
  parameter Boolean use_du_avgi_dxj_diag = false
    " = true, if partial derivatives of average internal energies (i.e.,
     x_adsorpt_i*u_avg_adsorpt_i) wrt. loadings x_adsorpt_j at constant
     temperature T_adsorpt at diagonale of matrix are calculated numerically"
    annotation (Dialog(tab = "Advanced", group = "Derivatives",
                enable=use_du_avgi_dxj),
                Evaluate=true,
                HideResult = true);
  parameter Integer no_integral = 25
    "Number of grid points for numerical integration (i.e., we use upper sums
     for reasons onf simplicity)"
    annotation (Dialog(tab = "Advanced", group = "Derivatives",
                enable=use_du_avgi_dxj),
                Evaluate=true,
                HideResult = true);

  //
  // Definition of inputs
  //
  input Modelica.SIunits.Pressure[no_components] p_adsorpt
    "Pressures of adsorpts (i.e., equilibrium pressures)"
    annotation (Dialog(tab = "General", group = "Inputs"));

  input Modelica.SIunits.Pressure[no_integral,no_components,no_components] p_adsorpt_pxj
    "Equilibrium pressures at x_adsorpt_j + dx_j"
    annotation (Dialog(tab = "General", group = "Inputs"));
  input Modelica.SIunits.Pressure[no_integral,no_components,no_components] p_adsorpt_mxj
    "Equilibrium pressures at x_adsorpt_j - dx_j"
    annotation (Dialog(tab = "General", group = "Inputs"));

  //
  // Definition of outputs
  //
  output Modelica.SIunits.SpecificEnthalpy[no_components] h_sorptive
    "Specific enthalpies of sorptives: Depends on calculation approach"
    annotation (Dialog(tab = "General", group = "Outputs", enable=false));
  output Modelica.SIunits.SpecificVolume[no_components] v_adsorpt(
    each final min=-1)
    "Specific volumes of adsorpts: Depends on calculation approach"
    annotation (Dialog(tab = "General", group = "Outputs", enable=false));
  output Modelica.SIunits.SpecificHeatCapacity[no_components] cp_adsorpt
    "Specific heat capacities of adsorpts: Depends on calculation approach"
    annotation (Dialog(tab = "General", group = "Outputs", enable=false));

  output Modelica.SIunits.SpecificEnthalpy[no_integral,no_components,no_components] h_sorptive_pxj
    "Specific enthalpies of sorptives at x_adsorpt_j + dx_j: Depends on calculation approach"
    annotation (Dialog(tab = "General", group = "Outputs", enable=false));
  output Modelica.SIunits.SpecificVolume[no_integral,no_components,no_components] v_adsorpt_pxj(
    each final min=-1)
    "Specific volumes of adsorpts at x_adsorpt_j + dx_j: Depends on calculation approach"
    annotation (Dialog(tab = "General", group = "Outputs", enable=false));
  output Modelica.SIunits.SpecificEnthalpy[no_integral,no_components,no_components] h_sorptive_mxj
    "Specific enthalpies of sorptives at x_adsorpt_j - dx_j: Depends on calculation approach"
    annotation (Dialog(tab = "General", group = "Outputs", enable=false));
  output Modelica.SIunits.SpecificVolume[no_integral,no_components,no_components] v_adsorpt_mxj(
    each final min=-1)
    "Specific volumes of adsorpts at x_adsorpt_j - dx_j: Depends on calculation approach"
    annotation (Dialog(tab = "General", group = "Outputs", enable=false));

  //
  // Annotations
  //
  annotation (Documentation(revisions="<html>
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
end PartialMultiMediaModel;
