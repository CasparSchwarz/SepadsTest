within TransHeat.Media.VLE.GibbsExcess.ActivityCoefficient.NRTL.ParametrizedModels;
model AspenApproach_WaterEthanol
  "Calculates activity coefficients of the binary mixture 'Water/Ethanol' 
   according to Aspen approach"
  extends AspenApproach_N2(
    final a_12=3.4578,
    final b_12=-586.0809,
    final c_12=0.3,
    final d_12=0,
    final e_12=0,
    final f_12=0,
    final a_21=-0.8009,
    final b_21=246.18,
    final c_21=0.3,
    final d_21=0,
    final e_21=0,
    final f_21=0);

  //
  // Annotations
  //
  annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
        Text(
          extent={{-60,-80},{60,-100}},
          lineColor={0,0,0},
          lineThickness=1,
          textStyle={TextStyle.Bold},
          textString="H2O / EtOH")}),                            Diagram(
        coordinateSystem(preserveAspectRatio=false)));
end AspenApproach_WaterEthanol;
