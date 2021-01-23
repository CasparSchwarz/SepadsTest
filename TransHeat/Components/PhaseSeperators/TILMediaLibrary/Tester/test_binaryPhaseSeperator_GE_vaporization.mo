within TransHeat.Components.PhaseSeperators.TILMediaLibrary.Tester;
model test_binaryPhaseSeperator_GE_vaporization
  "Tester for phase seperator of binary mixturing using GE model and depending on u_m, v_m, and z_m: Heat Port"
  extends test_binaryPhaseSeperator_GE_condensation(
    rampHeatSource(height=-3));

  //
  // Annotations
  //
  annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(
        coordinateSystem(preserveAspectRatio=false)),
    experiment(StopTime=100000));
end test_binaryPhaseSeperator_GE_vaporization;
