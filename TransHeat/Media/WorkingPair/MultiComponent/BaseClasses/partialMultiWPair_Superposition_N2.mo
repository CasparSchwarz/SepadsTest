within TransHeat.Media.WorkingPair.MultiComponent.BaseClasses;
partial model PartialMultiWPair_Superposition_N2 "Base model for all working pairs models describing multi component adsorption
   based on the superposition approach; here, two components are considered"
  extends PartialMultiWPair(
    final use_singleAdsorptionEnthalpy=true);

  //
  // Definition of parameters
  //
  replaceable model WorkingPair_comp1 =
   SingleComponent.BaseClasses.PartialSingleWPair
   constrainedby SingleComponent.BaseClasses.PartialSingleWPair
   "Working pair model of component 1"
   annotation (Dialog(tab="General", group="Equilibrium Model"),
               choicesAllMatching=true,
               Evaluate=true,
               Hide=true);

  replaceable model WorkingPair_comp2 =
   SingleComponent.BaseClasses.PartialSingleWPair
   constrainedby SingleComponent.BaseClasses.PartialSingleWPair
   "Working pair model of component 2"
   annotation (Dialog(tab="General", group="Equilibrium Model"),
               choicesAllMatching=true,
               Evaluate=true,
               Hide=true);

  //
  // Instanziation of models
  //
  WorkingPair_comp1 workingPair_comp1(
    final T_adsorpt=T_adsorpt,
    final x_adsorpt=x_adsorpt[1],
    final type_isotherm=type_isotherm,
    final c_sorbent=c_sorbent,
    final calculate_caloric_properties=calculate_caloric_properties,
    final use_pInitial=use_pInitial,
    final pInitial=pInitial[1],
    final type_SpecEnthalpySorptive=type_SpecEnthalpySorptive,
    final type_SpecHeatCapacityAdsorpt=type_SpecHeatCapacityAdsorpt,
    final cp_adsorpt_fixed=cp_adsorpt_fixed[1])
    "Superposition: Properties of component 1"
    annotation (Placement(transformation(extent={{-60,-20},{-20,20}})));

  WorkingPair_comp2 workingPair_comp2(
    final T_adsorpt=T_adsorpt,
    final x_adsorpt=x_adsorpt[2],
    final type_isotherm=type_isotherm,
    final c_sorbent=c_sorbent,
    final calculate_caloric_properties=calculate_caloric_properties,
    final use_pInitial=use_pInitial,
    final pInitial=pInitial[2],
    final type_SpecEnthalpySorptive=type_SpecEnthalpySorptive,
    final type_SpecHeatCapacityAdsorpt=type_SpecHeatCapacityAdsorpt,
    final cp_adsorpt_fixed=cp_adsorpt_fixed[2])
    "Superposition: Properties of component 2"
    annotation (Placement(transformation(extent={{20,-20},{60,20}})));

equation
  //
  // Assertion to check for invalid parameter selections
  //
  assert(no_components==2,
    "Error in multicomponent working pair model: This model is only valid for
     two components!");

  //
  // Passing through properties from the working pair models
  //
  h_sorptive[1] = workingPair_comp1.h_sorptive
    "Specific enthalpy of sorptive of first component";
  h_sorptive[2] = workingPair_comp2.h_sorptive
    "Specific enthalpy of sorptive of second component";

  p_adsorpt[1] = workingPair_comp1.p_adsorpt
    "Equilibrium pressure of first component";
  p_adsorpt[2] = workingPair_comp2.p_adsorpt
    "Equilibrium pressure of second component";

  v_adsorpt[1] = workingPair_comp1.v_adsorpt
    "Specific volume of adsorpt of first component";
  v_adsorpt[2] = workingPair_comp2.v_adsorpt
    "Specific volume of adsorpt of second component";

  h_adsorpt[1] = workingPair_comp1.h_adsorpt
    "Specific enthalpy of adsorpt of first component";
  h_adsorpt[2] = workingPair_comp2.h_adsorpt
    "Specific enthalpy of adsorpt of second component";

  u_adsorpt[1] = workingPair_comp1.u_adsorpt
    "Specific inner energy of adsorpt of first component";
  u_adsorpt[2] = workingPair_comp2.u_adsorpt
    "Specific inner energy of adsorpt of second component";

  cp_adsorpt[1] = workingPair_comp1.cp_adsorpt
    "Specific heat capacity of adsorpt of first component";
  cp_adsorpt[2] = workingPair_comp2.cp_adsorpt
    "Specific heat capacity of adsorpt of second component";

  dh_ads[1] = workingPair_comp1.dh_ads
    "Specific adsorption enthalpy of first component";
  dh_ads[2] = workingPair_comp2.dh_ads
    "Specific adsorption enthalpy of second component";

  dh_bond[1] = workingPair_comp1.dh_bond
    "Specific bonding enthalpy of first component";
  dh_bond[2] = workingPair_comp2.dh_bond
    "Specific bonding enthalpy of second component";

  //
  // Calculate partial derivatives of average internal energy
  //
  if calculate_caloric_properties then
    du_avg_dx_T[2,1] = workingPair_comp1.du_avg_dx_T[2]
      "Partial derivative of x_adsorpt*u_avg_adsorpt wrt. to loading of
       x_adsorpt itself is u_adsorpt";
    du_avg_dx_T[2,2] = 0
      "Partial derivative of x_adsorpt*u_avg_adsorpt wrt. to other loadings of 
       x_adsorpt is zero";

    du_avg_dx_T[3,1] = 0
      "Partial derivative of x_adsorpt*u_avg_adsorpt wrt. to other loadings of 
       x_adsorpt is zero";
    du_avg_dx_T[3,2] = workingPair_comp2.du_avg_dx_T[2]
      "Partial derivative of x_adsorpt*u_avg_adsorpt wrt. to loading of
       x_adsorpt itself is u_adsorpt";

  else
    du_avg_dx_T[2,:] = fill(-1, no_components)
      "Partial derivative of x_adsorpt*u_avg_adsorpt wrt. to loadings of 
       x_adsorpt is notneeded";
    du_avg_dx_T[3,:] = fill(-1, no_components)
      "Partial derivative of x_adsorpt*u_avg_adsorpt wrt. to loadings of 
       x_adsorpt is notneeded";

  end if;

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
end PartialMultiWPair_Superposition_N2;
