within TransHeat.Media.WorkingPair.SingleComponent.BaseClasses;
partial model partialSingleMediaModel_Surface
  "Base model for all models calculating fluid properties required by 
   adsorption equilibrium models of single component adsorption based on the 
   surface approach"
  extends partialSingleMediaModel(
    type_SpecEnthalpyAdsorpt=
      Internals.Types.SpecificEnthalpyAdsorpt.AdsEnthalpy,
    type_AdsorptionEnthalpy=
      Internals.Types.AdsorptionEnthalpy.ClausiusClapeyron);

  //
  // Definition of internal variables
  //
protected
  Modelica.Blocks.Interfaces.RealInput v_adsorpt_dummy(final unit="m3/kg")=
    -1 if not calculate_caloric_properties or not use_SpecVolumeAdsorpt
    "Specific volume of sorptive: Dummy value if caloric properties are not
     required"
    annotation (HideResult = true);

equation
  //
  // Connections for conditional removed variables / models
  //
  connect(v_adsorpt, v_adsorpt_dummy);

  //
  // Annotations
  //
  annotation (Icon(graphics={
        Text(
          extent={{-52,-68},{48,-88}},
          lineColor={0,0,0},
          lineThickness=0.5,
          fillColor={215,215,215},
          fillPattern=FillPattern.Solid,
          textStyle={TextStyle.Bold},
          textString="Surface Approach")}));
end partialSingleMediaModel_Surface;
