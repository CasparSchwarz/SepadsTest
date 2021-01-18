within TransHeat.Media.VLE.GibbsExcess.ActivityCoefficient.Wilson.ParametrizedModels;
model AspenApproach_WaterEthanol
  "Calculates activity coefficients of the binary mixture 'Water/Ethanol' 
   according to Aspen approach"
  extends binaryMixture_N2(
    final a_12 = -0.0503,
    final b_12 = -69.6372,
    final c_12 = 0,
    final d_12 = 0,
    final e_12 = 0,
    final a_21 = -2.5035,
    final b_21 = 346.1512,
    final c_21 = 0,
    final d_21 = 0,
    final e_21 = 0);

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
