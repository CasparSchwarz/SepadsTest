within TransHeat.WillBeRemoved.C_old.PhaseSeperators.Tester;
model Test_BinaryFluidPhaseSeperator_GE_uvz_vaporization
  "Tester for phase seperator of binary mixturing using GE model and depending on u_m, v_m, and z_m: Heat Port"
  extends Test_BinaryFluidPhaseSeperator_GE_uvz_condensation(
    rampHeatSource(height=-3));

  //
  // Annotations
  //
  annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(
        coordinateSystem(preserveAspectRatio=false)),
    experiment(StopTime=100000));
end Test_BinaryFluidPhaseSeperator_GE_uvz_vaporization;
