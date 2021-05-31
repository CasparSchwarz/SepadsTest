within TransHeat.Components.PhaseSeperators.TILMediaLibrary;
model BinaryPhaseSeperator_GE
  "Phase seperator of a binary mixture using a GE modell, using the TILMedia
   library, and depending on states u_m, v_m, and z_m"
  extends BaseClasses.PartialBinaryPhaseSeperator_GE(
    final type_Media=Internals.Types.MediaModel.TIL_VLE,
    v_m(stateSelect=StateSelect.always),
    u_m(stateSelect=StateSelect.always),
    redeclare replaceable model ActivityModel =
      Media.VLE.GibbsExcess.ActivityCoefficient.Wilson.ParametrizedModels.AspenApproach_WaterEthanol,
    redeclare final model FlashCalculation =
      Media.VLE.GibbsExcess.FlashCalculation.TIL_VLE.Flash_uvz,
    redeclare final Connectors.TILMediaLibrary.VLEPort_a vaporPorts_comp1(
        each final vleFluidType=vleFluidType1),
    redeclare final Connectors.TILMediaLibrary.VLEPort_a vaporPorts_comp2(
        each final vleFluidType=vleFluidType2),
    flash_calculation(
      final K_start=K_start,
      final q_start=q_start,
      final vleFluidType1=vleFluidType1,
      final vleFluidType2=vleFluidType2,
      redeclare final model ActivityModel = ActivityModel,
      final v_avg_m=v_m,
      final u_avg_m=u_m,
      final p_start=pInitial,
      final T_start=TInitial));

  //
  // Definition of parameters
  //
  replaceable parameter TILMedia.VLEFluidTypes.TILMedia_Water vleFluidType1
    "Type record of the VLE fluid of component 1"
    annotation (Dialog(tab = "Media", group = "Media Model"),
                choicesAllMatching=true,
                Evaluate=true,
                Hide=true);
  replaceable parameter TILMedia.VLEFluidTypes.TILMedia_Ethanol vleFluidType2
    "Type record of the VLE fluid of component 2"
    annotation (Dialog(tab = "Media", group = "Media Model"),
                choicesAllMatching=true,
                Evaluate=true,
                Hide=true);

  //
  // Definition of parameters describing advanced options
  //
  parameter Boolean debug_flash_ptz = false
    "For debugging: Perform flash calculation based on p, T, and z_m with
    properties gained from flash calculation based on u_m, v_m, and z_m"
    annotation (Dialog(tab="Advanced", group="Debugginh"),
                Evaluate=true,
                HideResult=true);

  //
  // Instanziation of models
  //
  Media.VLE.GibbsExcess.FlashCalculation.TIL_VLE.Flash_pTz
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

initial equation
  if type_overallMassBalance ==
    Internals.Types.BalanceEquations.Transient_FixedInitial then
    v_m = v_mInitial
      "Fixed initial value";

  elseif type_overallMassBalance ==
    Internals.Types.BalanceEquations.Transient_SteadyStateInitial then
    der(v_m) = 0
      "Steady-state initialisation of overall mass balance";

  end if;

  if type_energyBalance ==
    Internals.Types.BalanceEquations.Transient_FixedInitial then
    u_m = u_mInitial
      "Fixed initial value";

  elseif type_energyBalance ==
    Internals.Types.BalanceEquations.Transient_SteadyStateInitial then
    der(u_m) = 0
      "Steady-state initialisation of energy balance";

  end if;

equation
  //
  // Pass through values from flash calculation
  //
  p = flash_calculation.p
    "Equilibrium pressure";
  T = flash_calculation.T
    "Equilibrium temperature";

  h_m = flash_calculation.h_avg_m
    "Molar enthalpy of fluid in phase seperator";

  //
  // Mass balance
  //
  if type_overallMassBalance <>
    Internals.Types.BalanceEquations.SteadyState_FreeInitial then
    der(v_m) = -v_m^2 /V * der_n
      "Transient balance of overall amount of substances";

  end if;

  //
  // Belance equations for energy
  //
  if type_energyBalance <>
    Internals.Types.BalanceEquations.SteadyState_FreeInitial then
    der_U = n * der(u_m) + u_m * der_n
      "Transient energy balance";

  end if;

  //
  // Annotations
  //
  annotation (Documentation(revisions="<html>
<ul>
  <li>
  January 13, 2021, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>", info="<html>
<p>
A short introduction.
</p>
<h4>Main equations</h4>
<p>
xxx
</p>
<h4>Assumptions and limitations</h4>
<p>
xxx
</p>
<h4>Typical use and important parameters</h4>
<p>
xxx
</p>
<h4>Options</h4>
<p>
xxx
</p>
<h4>Dynamics</h4>
<p>
Describe which states and dynamics are present in the model
and which parameters may be used to influence them.
This need not be added in partial classes.
</p>
<h4>Validation</h4>
<p>
Describe whether the validation was done using
analytical validation, comparative model validation
or empirical validation.
</p>
<h4>Implementation</h4>
<p>
xxx
</p>
<h4>References</h4>
<p>
xxx
</p>
</html>"));
end BinaryPhaseSeperator_GE;
