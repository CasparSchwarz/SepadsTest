within TransHeat.Media.VLE.GibbsExcess.ActivityCoefficient;
model idealActivities
  "Ideal VLE, i.e., all activity coefficients are equal to 1"
  extends BaseClasses.partialActivityModel;

equation
  gamma[:] = fill(1, no_components);

  annotation (Icon(graphics={
        Text(
          extent={{-60,100},{60,80}},
          lineColor={0,0,0},
          lineThickness=1,
          textStyle={TextStyle.Bold},
          textString="Ideal VLE")}));
end idealActivities;
