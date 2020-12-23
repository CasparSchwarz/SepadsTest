within TransHeat.WillBeRemoved.C_old.PhaseSeperators.Seperators;
model BinaryFluid_GE_uvz
  "Phase seperator of a binary mixture using a GE modell and depending on states u_m, v_m, and z_m"
  extends BaseClasses.partialBinaryFluid_GE(
    final v_m(
      start=v_m_start,
      fixed=true,
      stateSelect=StateSelect.prefer),
    final u_m(
      start=u_m_start,
      fixed=true,
      stateSelect=StateSelect.prefer),
    redeclare final model FlashCalculation =
        Media.VLE.GibbsExcess.FlashCalculation.TIL_VLE.Flash_uvz,
    flash_calculation(
      final v_avg_m=v_m,
      final u_avg_m=u_m,
      final p_start=p_guess,
      final T_start=T_guess));

  //
  // Definition of advanced parameters
  //
  parameter Modelica.SIunits.MolarVolume v_m_start = 0.2666245
    "Start value for molar volume"
    annotation(Dialog(tab="Advanced", group="Start values"));
  parameter Modelica.SIunits.MolarInternalEnergy u_m_start = 23660.6
    "Start value for molar internal energy"
    annotation(Dialog(tab="Advanced", group="Start values"));

  parameter Modelica.SIunits.Pressure p_guess = 5000
    "Guess value for pressure at initialization"
    annotation(Dialog(tab="Advanced", group="Guess values"));
  parameter Modelica.SIunits.Temperature T_guess = 303.15
    "Guess value for pressure at initialization"
    annotation(Dialog(tab="Advanced", group="Guess values"));

  parameter Boolean debug_flash_ptz = false
    "For debugging: Perform flash calculation based on p, T, and z_m with
    properties gained from flash calculation based on u_m, v_m, and z_m"
    annotation(Dialog(tab="Advanced", group="Debug"));

  //
  // Instanziation of models
  //
  TransHeat.Media.VLE.GibbsExcess.FlashCalculation.TIL_VLE.Flash_pTz
    debug_flash_pTz(
    final vleFluidType1=vleFluidType1,
    final vleFluidType2=vleFluidType2,
    redeclare final model ActivityModel = ActivityModel,
    final M=M,
    final p=flash_calculation.p,
    final T=flash_calculation.T,
    final z_m=z_m,
    final K_start=K_start,
    final q_start=q_start) if debug_flash_ptz
    "Model to perform flash calculation based on p, T, and z_m"
    annotation (Placement(transformation(extent={{-16,-54},{16,-22}})));

equation
  //
  // Set variables that depend on the flash model
  //
  p = flash_calculation.p
    "Equilibrium pressure";
  T = flash_calculation.T
      "Equilibrium temperature";

end BinaryFluid_GE_uvz;
