within TransHeat.Media.VLE.GibbsExcess.ActivityCoefficient.Ideal;
model idealActivities_N2
  "Ideal VLE, i.e., all activity coefficients are equal to 1"
  extends BaseClasses.partialActivityModel(
    final no_components = 2);

equation
  gamma[:] = fill(1, no_components);

  //
  // Annotations
  //
  annotation (Icon(graphics={
        Text(
          extent={{-60,100},{60,80}},
          lineColor={0,0,0},
          lineThickness=1,
          textStyle={TextStyle.Bold},
          textString="Ideal VLE")}));
end idealActivities_N2;
