within TransHeat.Media.VLE.GibbsExcess.FlashCalculation.TIL_VLE.Tester;
model test_WaterEthanol_IdealActivities
  "Test model for all flash models using ideal activities"
  extends Modelica.Icons.Example;

  //
  // Definition of parameters
  //
  final parameter Integer no_components = 2
    "Number of components"
    annotation (Dialog(tab="General", group="Mixture"),
                Evaluate=true,
                HideResult=true);
  parameter Modelica.SIunits.MolarMass[no_components] M=
    {0.01801528, 0.04607}
    "Molar masses of all components"
    annotation (Dialog(tab="General", group="Mixture"),
                Evaluate=true,
                HideResult = true);

  parameter TILMedia.VLEFluidTypes.TILMedia_Water vleFluidType1
    "VLE type of component 1"
    annotation (Dialog(tab="General", group="Mixture"),
                choicesAllMatching=true,
                Evaluate=true,
                HideResult=true);
  parameter TILMedia.VLEFluidTypes.TILMedia_Ethanol vleFluidType2
    "VLE type of component 2"
    annotation (Dialog(tab="General", group="Mixture"),
                choicesAllMatching=true,
                Evaluate=true,
                HideResult=true);

  replaceable model ActivityModel =
    ActivityCoefficient.Ideal.idealActivities_N2
    constrainedby
    GibbsExcess.ActivityCoefficient.BaseClasses.partialActivityModel
    "Model to calculate activity coefficients"
    annotation (Dialog(tab="General", group="Vapor-Liquid-Equilibrium"),
                choicesAllMatching=true,
                Evaluate=true,
                HideResult=true);

  //
  // Definition of input conditions
  //
  parameter Modelica.SIunits.Temperature T = 273.15
    "Fixed temperature"
    annotation(Dialog(tab="General", group="Input conditions"));

  //
  // Definition of parameters and variables to dynamically change the pressure
  //
protected
  final parameter Modelica.SIunits.Pressure p_sat1=
    TILMedia.VLEFluidFunctions.bubblePressure_Txi(
      T=T,
      vleFluidType=vleFluidType1)
    "Saturation temperature of first component"
    annotation (HideResult = true);
  final parameter Modelica.SIunits.Pressure p_sat2=
    TILMedia.VLEFluidFunctions.bubblePressure_Txi(
      T=T,
      vleFluidType=vleFluidType2)
    "Saturation temperature of second component"
    annotation (HideResult = true);

  final parameter Modelica.SIunits.Pressure[no_components] p_sat={p_sat1,p_sat2}
    "Saturation pressures"
    annotation (HideResult = true);

  //
  // Definition of variables
  //
public
  Modelica.SIunits.Pressure p = 1.075*min(p_sat) +
    (0.925*max(p_sat)-1.075*min(p_sat))/100 * time
     "Current pressure";

  //
  // Definition of flash models
  //
  TransHeat.Media.VLE.GibbsExcess.FlashCalculation.TIL_VLE.Flash_pTz Flash_pTz(
    final no_components=no_components,
    final vleFluidType1=vleFluidType1,
    final vleFluidType2=vleFluidType2,
    redeclare final model ActivityModel = ActivityModel,
    final M=M,
    final debug_assertations=true,
    final T=T,
    final z_m={0.75,0.25},
    final p=p) "Flash calculation for given p, T, and z_m"
    annotation (Placement(transformation(extent={{-20,40},{20,80}})));

  TransHeat.Media.VLE.GibbsExcess.FlashCalculation.TIL_VLE.Flash_phz Flash_phz(
    final no_components=no_components,
    final vleFluidType1=vleFluidType1,
    final vleFluidType2=vleFluidType2,
    redeclare final model ActivityModel = ActivityModel,
    final M=M,
    final debug_assertations=true,
    final z_m={0.75,0.25},
    final p=p,
    final h_avg_m=Flash_pTz.h_avg_m,
    T_start=T) "Flash calculation for given u_m, v_m, and z_m"
    annotation (Placement(transformation(extent={{-20,-20},{20,20}})));

  TransHeat.Media.VLE.GibbsExcess.FlashCalculation.TIL_VLE.Flash_uvz Flash_uvz(
    final no_components=no_components,
    final vleFluidType1=vleFluidType1,
    final vleFluidType2=vleFluidType2,
    redeclare final model ActivityModel = ActivityModel,
    final M=M,
    final debug_assertations=true,
    final z_m={0.75,0.25},
    final v_avg_m=Flash_pTz.v_avg_m,
    final u_avg_m=Flash_pTz.u_avg_m,
    p_start=min(p_sat),
    T_start=T) "Flash calculation for given u_m, v_m, and z_m"
    annotation (Placement(transformation(extent={{-20,-80},{20,-40}})));

  //
  // Annotations
  //
  annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(
        coordinateSystem(preserveAspectRatio=false)),
    experiment(StopTime=100, __Dymola_NumberOfIntervals=100),
    Documentation(revisions="<html>
<ul>
  <li>
  December 21, 2020, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>", info="<html>
<p>
A short introduction.
</p>
<h4>Main equations</h4>
<p>
Most important equations (e.g., mass and energy balances).
</p>
<h4>Assumptions and limitations</h4>
<p>
Main assumptions and limitations (e.g., ideal mixture).
</p>
<h4>Typical use</h4>
<p>
Typical use of model (e.g., to calculate mass transfer within sorbent).
</p>
<h4>Important parameters and options</h4>
<p>
Main parameters and options of the model (e.g., description of most important flags).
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
<h4>References</h4>
<p>
xxx
</p>
</html>"));
end test_WaterEthanol_IdealActivities;
