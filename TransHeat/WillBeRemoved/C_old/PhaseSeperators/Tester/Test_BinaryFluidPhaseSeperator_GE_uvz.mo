within TransHeat.WillBeRemoved.C_old.PhaseSeperators.Tester;
model Test_BinaryFluidPhaseSeperator_GE_uvz
  "Tester for phase seperator of binary mixturing using GE model and depending on u_m, v_m, and z_m"
  extends BaseClasses.partialTester_binaryFluid_GE(
     redeclare final model PhaseSeperator =
        Seperators.BinaryFluid_GE_uvz,
      phaseSeperator(
      z_i_start=z_i_start,
      v_m_start=v_m_start,
      u_m_start=u_m_start));

  // Start parameters
  //
  parameter Modelica.SIunits.MoleFraction z_i_start[no_components - 1]={0.78}
    "Start values for overall molar composition of independent components";
  parameter Modelica.SIunits.MolarVolume v_m_start=0.0001
    "Start value for molar volume";
  parameter Modelica.SIunits.MolarInternalEnergy u_m_start=5000
    "Start value for molar internal energy";

  // Annotations
  //
  annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(
        coordinateSystem(preserveAspectRatio=false)),
    experiment(StopTime=100000));
end Test_BinaryFluidPhaseSeperator_GE_uvz;
