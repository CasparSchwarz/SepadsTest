within TransHeat.Media.WorkingPair.MultiComponent.MediaModels;
model MultiMediaModel_Surface_N2_TIL_VLE
  "Media model required by adsorption equilibrium models of multi-component 
   adsorption (i.e., 2 components) based on the surface approach and using the
   TILMedia library to calculate fluid properties"
  extends BaseClasses.partialMultiMediaModel_Surface;

  //
  // Definition of parameters
  //
  final parameter Integer no_components_ = if use_du_avgi_dxj_diag then
    no_components else 1
    "Number of components"
    annotation (Dialog(tab = "General", group = "Adsorpt"),
                HideResult = true);
  final parameter Integer no_integral_ = if use_SpecVolumeAdsorpt then (
    if (type_SpecHeatCapacityAdsorpt<>
    TransHeat.Internals.Types.SpecificHeatCapacityAdsorpt.SatLiq or
    type_SpecEnthalpySorptive==
    TransHeat.Internals.Types.SpecificEnthalpySorptive.Media_pT) then
    no_integral else 1)
    else (if (type_SpecEnthalpySorptive==
    TransHeat.Internals.Types.SpecificEnthalpySorptive.Media_pT) then
    no_integral else 1)
    "Number of grid points for numerical integration (i.e., we use upper sums
     for reasons onf simplicity)"
    annotation (Dialog(tab = "Advanced", group = "Derivatives",
                enable=use_du_avgi_dxj),
                Evaluate=true,
                HideResult = true);

  replaceable parameter TILMedia.VLEFluidTypes.TILMedia_Water vleType_comp1
    constrainedby TILMedia.VLEFluidTypes.BaseVLEFluid
    "VLE type of component 1"
    annotation (Dialog(tab = "Media", group = "Media Model"),
                choicesAllMatching=true,
                Evaluate=true,
                HideResult=true);
  replaceable parameter TILMedia.VLEFluidTypes.TILMedia_Ethanol vleType_comp2
    constrainedby TILMedia.VLEFluidTypes.BaseVLEFluid
    "VLE type of component 2"
    annotation (Dialog(tab = "Media", group = "Media Model"),
                choicesAllMatching=true,
                Evaluate=true,
                HideResult=true);

  //
  // Definition of media models
  //
  SingleComponent.MediaModels.SingleMediaModel_Surface_TIL_VLE
    mediaModel_comp1(
      final T_adsorpt=T_adsorpt,
      final p_adsorpt=p_adsorpt[1],
      final calculate_caloric_properties=calculate_caloric_properties,
      final vleType=vleType_comp1,
      final type_AdsorptionEnthalpy=type_AdsorptionEnthalpy,
      final type_SpecEnthalpySorptive=type_SpecEnthalpySorptive,
      final type_SpecEnthalpyAdsorpt=type_SpecEnthalpyAdsorpt,
      final type_SpecHeatCapacityAdsorpt=type_SpecHeatCapacityAdsorpt,
      final use_SpecVolumeAdsorpt=use_SpecVolumeAdsorpt,
      final type_SpecVolumeAdsorpt=type_SpecVolumeAdsorpt,
      final cp_adsorpt_fixed=cp_adsorpt_fixed[1],
      final avoid_events=avoid_events)
    "Model calculating fluid properties of first component"
    annotation (Placement(transformation(extent={{-50,-20},{-10,20}})));

  SingleComponent.MediaModels.SingleMediaModel_Surface_TIL_VLE
    mediaModel_comp2(
      final T_adsorpt=T_adsorpt,
      final p_adsorpt=p_adsorpt[2],
      final calculate_caloric_properties=calculate_caloric_properties,
      final vleType=vleType_comp2,
      final type_AdsorptionEnthalpy=type_AdsorptionEnthalpy,
      final type_SpecEnthalpySorptive=type_SpecEnthalpySorptive,
      final type_SpecEnthalpyAdsorpt=type_SpecEnthalpyAdsorpt,
      final type_SpecHeatCapacityAdsorpt=type_SpecHeatCapacityAdsorpt,
      final use_SpecVolumeAdsorpt=use_SpecVolumeAdsorpt,
      final type_SpecVolumeAdsorpt=type_SpecVolumeAdsorpt,
      final cp_adsorpt_fixed=cp_adsorpt_fixed[2],
      final avoid_events=avoid_events)
    "Model calculating fluid properties of second component"
    annotation (Placement(transformation(extent={{10,-20},{50,20}})));

  SingleComponent.MediaModels.SingleMediaModel_Surface_TIL_VLE[no_integral_,no_components]
    mediaModel_comp1_pxj(
      each final T_adsorpt=T_adsorpt,
      final p_adsorpt= if no_integral_==no_integral then p_adsorpt_pxj[:,:,1]
        else p_adsorpt_pxj[1:1,:,1],
      each final calculate_caloric_properties=calculate_caloric_properties and
        use_du_avgi_dxj,
      each final vleType=vleType_comp1,
      each final type_AdsorptionEnthalpy=type_AdsorptionEnthalpy,
      each final type_SpecEnthalpySorptive=type_SpecEnthalpySorptive,
      each final type_SpecEnthalpyAdsorpt=type_SpecEnthalpyAdsorpt,
      each final type_SpecHeatCapacityAdsorpt=
        TransHeat.Internals.Types.SpecificHeatCapacityAdsorpt.Constant,
      each final use_SpecVolumeAdsorpt=use_SpecVolumeAdsorpt,
      each final type_SpecVolumeAdsorpt=type_SpecVolumeAdsorpt,
      each final cp_adsorpt_fixed=-1,
      each final avoid_events=avoid_events)
    "Model calculating fluid properties of first component at x_adsorpt_j + dx_j"
    annotation (Placement(transformation(extent={{-92,20},{-52,60}})),
                HideResult = true);

  SingleComponent.MediaModels.SingleMediaModel_Surface_TIL_VLE[no_integral_,no_components]
    mediaModel_comp1_mxj(
    each final T_adsorpt=T_adsorpt,
    final p_adsorpt= if no_integral_==no_integral then p_adsorpt_mxj[:, :, 1]
        else p_adsorpt_mxj[1:1,:,1],
    each final calculate_caloric_properties=calculate_caloric_properties and
        use_du_avgi_dxj,
    each final vleType=vleType_comp1,
    each final type_AdsorptionEnthalpy=type_AdsorptionEnthalpy,
    each final type_SpecEnthalpySorptive=type_SpecEnthalpySorptive,
    each final type_SpecEnthalpyAdsorpt=type_SpecEnthalpyAdsorpt,
    each final type_SpecHeatCapacityAdsorpt=
      TransHeat.Internals.Types.SpecificHeatCapacityAdsorpt.Constant,
    each final use_SpecVolumeAdsorpt=use_SpecVolumeAdsorpt,
    each final type_SpecVolumeAdsorpt=type_SpecVolumeAdsorpt,
    each final cp_adsorpt_fixed=-1,
    each final avoid_events=avoid_events)
    "Model calculating fluid properties of first component at x_adsorpt_j - dx_j"
    annotation (Placement(transformation(extent={{-92,-60},{-52,-20}})),
                HideResult = true);

  SingleComponent.MediaModels.SingleMediaModel_Surface_TIL_VLE[no_integral_,no_components]
    mediaModel_comp2_pxj(
      each final T_adsorpt=T_adsorpt,
      final p_adsorpt= if no_integral_==no_integral then p_adsorpt_pxj[:,:,2]
        else p_adsorpt_pxj[1:1,:,2],
      each final calculate_caloric_properties=calculate_caloric_properties and
        use_du_avgi_dxj,
      each final vleType=vleType_comp2,
      each final type_AdsorptionEnthalpy=type_AdsorptionEnthalpy,
      each final type_SpecEnthalpySorptive=type_SpecEnthalpySorptive,
      each final type_SpecEnthalpyAdsorpt=type_SpecEnthalpyAdsorpt,
      each final type_SpecHeatCapacityAdsorpt=
        TransHeat.Internals.Types.SpecificHeatCapacityAdsorpt.Constant,
      each final use_SpecVolumeAdsorpt=use_SpecVolumeAdsorpt,
      each final type_SpecVolumeAdsorpt=type_SpecVolumeAdsorpt,
      each final cp_adsorpt_fixed=-1,
      each final avoid_events=avoid_events)
    "Model calculating fluid properties of second component at x_adsorpt_j + dx_j"
    annotation (Placement(transformation(extent={{50,20},{90,60}})),
                HideResult = true);

  SingleComponent.MediaModels.SingleMediaModel_Surface_TIL_VLE[no_integral_,no_components]
    mediaModel_comp2_mxj(
    each final T_adsorpt=T_adsorpt,
    final p_adsorpt= if no_integral_==no_integral then p_adsorpt_mxj[:, :, 2]
        else p_adsorpt_mxj[1:1,:,2],
    each final calculate_caloric_properties=calculate_caloric_properties and
        use_du_avgi_dxj,
    each final vleType=vleType_comp2,
    each final type_AdsorptionEnthalpy=type_AdsorptionEnthalpy,
    each final type_SpecEnthalpySorptive=type_SpecEnthalpySorptive,
    each final type_SpecEnthalpyAdsorpt=type_SpecEnthalpyAdsorpt,
    each final type_SpecHeatCapacityAdsorpt=
      TransHeat.Internals.Types.SpecificHeatCapacityAdsorpt.Constant,
    each final use_SpecVolumeAdsorpt=use_SpecVolumeAdsorpt,
    each final type_SpecVolumeAdsorpt=type_SpecVolumeAdsorpt,
    each final cp_adsorpt_fixed=-1,
    each final avoid_events=avoid_events)
    "Model calculating fluid properties of second component at x_adsorpt_j - dx_j"
    annotation (Placement(transformation(extent={{50,-60},{90,-20}})),
                HideResult = true);

equation
  //
  // Assertion to check for invalid parameter selections
  //
  assert(no_components==2,
    "Error in multicomponent working pair model: This model is only valid for
     two components!");

  //
  // Passing through properties from the media models
  //
  h_sorptive[1] = mediaModel_comp1.h_sorptive
    "Specific enthalpies of sorptives: Depends on calculation approach";
  h_sorptive[2] = mediaModel_comp2.h_sorptive
    "Specific enthalpies of sorptives: Depends on calculation approach";

  v_adsorpt[1] = mediaModel_comp1.v_adsorpt
    "Specific volumes of adsorpts: Depends on calculation approach";
  v_adsorpt[2] = mediaModel_comp2.v_adsorpt
    "Specific volumes of adsorpts: Depends on calculation approach";

  cp_adsorpt[1] = mediaModel_comp1.cp_adsorpt
    "Specific heat capacities of adsorpts: Depends on calculation approach";
  cp_adsorpt[2] = mediaModel_comp2.cp_adsorpt
    "Specific heat capacities of adsorpts: Depends on calculation approach";

  if no_integral_==no_integral then
    //
    // Specific enthalpy and volume will change with pressure
    //
    h_sorptive_pxj[:,:,1] =mediaModel_comp1_pxj.h_sorptive
      "Specific enthalpies of sorptives at x_adsorpt_j + dx_j: 
       Depends on calculation approach";
    v_adsorpt_pxj[:,:,1] =mediaModel_comp1_pxj.v_adsorpt
      "Specific volumes of adsorpts at x_adsorpt_j + dx_j: 
       Depends on calculation approach";
    h_sorptive_mxj[:,:,1] =mediaModel_comp1_mxj.h_sorptive
      "Specific enthalpies of sorptives at x_adsorpt_j - dx_j: 
       Depends on calculation approach";
    v_adsorpt_mxj[:,:,1] =mediaModel_comp1_mxj.v_adsorpt
      "Specific volumes of adsorpts at x_adsorpt_j + dx_j: 
       Depends on calculation approach";

    h_sorptive_pxj[:,:,2] =mediaModel_comp2_pxj.h_sorptive
      "Specific enthalpies of sorptives at x_adsorpt_j + dx_j: 
       Depends on calculation approach";
    v_adsorpt_pxj[:,:,2] =mediaModel_comp2_pxj.v_adsorpt
      "Specific volumes of adsorpts at x_adsorpt_j + dx_j:
       Depends on calculation approach";
    h_sorptive_mxj[:,:,2] =mediaModel_comp2_mxj.h_sorptive
      "Specific enthalpies of sorptives at x_adsorpt_j - dx_j: 
       Depends on calculation approach";
    v_adsorpt_mxj[:,:,2] =mediaModel_comp2_mxj.v_adsorpt
      "Specific volumes of adsorpts at x_adsorpt_j + dx_j:
       Depends on calculation approach";

  else
    //
    // Specific enthalpy and volume will not change with pressure
    //
    for ind_parDer in 1:no_components loop
      h_sorptive_pxj[:,ind_parDer,1] =
        fill(mediaModel_comp1_pxj[1,ind_parDer].h_sorptive, no_integral)
        "Specific enthalpies of sorptives at x_adsorpt_j + dx_j: 
         Depends on calculation approach";
      v_adsorpt_pxj[:,ind_parDer,1] =
        fill(mediaModel_comp1_pxj[1,ind_parDer].v_adsorpt, no_integral)
        "Specific volumes of adsorpts at x_adsorpt_j + dx_j: 
         Depends on calculation approach";
      h_sorptive_mxj[:,ind_parDer,1] =
        fill(mediaModel_comp1_mxj[1,ind_parDer].h_sorptive, no_integral)
        "Specific enthalpies of sorptives at x_adsorpt_j - dx_j: 
         Depends on calculation approach";
      v_adsorpt_mxj[:,ind_parDer,1] =
        fill(mediaModel_comp1_mxj[1,ind_parDer].v_adsorpt, no_integral)
        "Specific volumes of adsorpts at x_adsorpt_j + dx_j: 
         Depends on calculation approach";

      h_sorptive_pxj[:,ind_parDer,2] =
        fill(mediaModel_comp2_pxj[1,ind_parDer].h_sorptive, no_integral)
        "Specific enthalpies of sorptives at x_adsorpt_j + dx_j: 
         Depends on calculation approach";
      v_adsorpt_pxj[:,ind_parDer,2] =
        fill(mediaModel_comp2_pxj[1,ind_parDer].v_adsorpt, no_integral)
        "Specific volumes of adsorpts at x_adsorpt_j + dx_j:
         Depends on calculation approach";
      h_sorptive_mxj[:,ind_parDer,2] =
        fill(mediaModel_comp2_mxj[1,ind_parDer].h_sorptive, no_integral)
        "Specific enthalpies of sorptives at x_adsorpt_j - dx_j: 
         Depends on calculation approach";
      v_adsorpt_mxj[:,ind_parDer,2] =
        fill(mediaModel_comp2_mxj[1,ind_parDer].v_adsorpt, no_integral)
        "Specific volumes of adsorpts at x_adsorpt_j + dx_j:
         Depends on calculation approach";
    end for;
  end if;

  //
  // Annotations
  //
  annotation (Icon(graphics={
        Text(
          extent={{-40,-80},{40,-100}},
          lineColor={0,0,0},
          lineThickness=0.5,
          fillColor={215,215,215},
          fillPattern=FillPattern.Solid,
          textStyle={TextStyle.Bold},
          textString="TILMedia | VLE")}), Documentation(revisions="<html>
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
end MultiMediaModel_Surface_N2_TIL_VLE;
