within TransHeat.Media.WorkingPair.MultiComponent.BaseClasses;
partial model partialMultiMediaModel_Surface
  "Base model for all models calculating fluid properties required by 
   adsorption equilibrium models of multi-component adsorption based on the 
   surface approach"
  extends partialMultiMediaModel(
    type_SpecEnthalpyAdsorpt=
      Internals.Types.SpecificEnthalpyAdsorpt.AdsEnthalpy,
    type_AdsorptionEnthalpy=
      Internals.Types.AdsorptionEnthalpy.ClausiusClapeyron);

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
end partialMultiMediaModel_Surface;
