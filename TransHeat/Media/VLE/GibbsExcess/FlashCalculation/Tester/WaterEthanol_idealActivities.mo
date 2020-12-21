within TransHeat.Media.VLE.GibbsExcess.FlashCalculation.Tester;
model WaterEthanol_idealActivities
  "Test model for all flash models using ideal activities"
  extends Modelica.Icons.Example;

  //
  // Definition of mixture
  //
  final parameter Integer no_components = 2
    "Number of components"
    annotation(Dialog(tab="General", group="Mixture"));

  parameter TILMedia.VLEFluidTypes.TILMedia_Water vleFluidType1
    "Type record of the VLE fluid or VLE fluid mixture"
    annotation(Dialog(tab="General", group="Mixture"));
  parameter TILMedia.VLEFluidTypes.TILMedia_Ethanol vleFluidType2
    "Type record of the VLE fluid or VLE fluid mixture"
    annotation(Dialog(tab="General", group="Mixture"));

  parameter Modelica.SIunits.MolarMass[no_components] M=
    {0.01801528, 0.04607}
    "Molar masses of all components"
    annotation(Dialog(tab="General", group="Mixture"));

  replaceable model ActivityModel =
    GibbsExcess.ActivityCoefficient.idealActivities
    constrainedby
    GibbsExcess.ActivityCoefficient.BaseClasses.partialActivityModel
    "Model to calculate activity coefficients"
    annotation(Dialog(tab="General", group="Vapor-Liquid-Equilibrium"),
               __Dymola_choicesAllMatching=true);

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
  parameter Modelica.SIunits.Pressure p_sat1=
    TILMedia.VLEFluidFunctions.bubblePressure_Txi(T=T,
      vleFluidType=vleFluidType1)
    "Saturation temperature of first component";
  parameter Modelica.SIunits.Pressure p_sat2=
    TILMedia.VLEFluidFunctions.bubblePressure_Txi(T=T,
      vleFluidType=vleFluidType2)
    "Saturation temperature of second component";

  parameter Modelica.SIunits.Pressure[no_components] p_sat={p_sat1,p_sat2}
    "Saturation pressures";

  Modelica.SIunits.Pressure p = 1.075*min(p_sat) +
    (0.925*max(p_sat)-1.075*min(p_sat))/100 * time
     "Current pressure";

  // Definition of flash models
  //
public
  TransHeat.Media.VLE.GibbsExcess.FlashCalculation.Flashes.Flash_pTz Flash_pTz(
    vleFluidType1=vleFluidType1,
    vleFluidType2=vleFluidType2,
    redeclare model ActivityModel = ActivityModel,
    M=M,
    debug_assertations=true,
    T=T,
    z_m={0.75,0.25},
    p=p) "Flash calculation for given p, T, and z_m"
    annotation (Placement(transformation(extent={{-80,-20},{-20,40}})));

  TransHeat.Media.VLE.GibbsExcess.FlashCalculation.Flashes.Flash_uvz Flash_uvz(
    vleFluidType1=vleFluidType1,
    vleFluidType2=vleFluidType2,
    redeclare model ActivityModel = ActivityModel,
    M=M,
    debug_assertations=true,
    z_m={0.75,0.25},
    v_avg_m=Flash_pTz.v_avg_m,
    u_avg_m=Flash_pTz.u_avg_m,
    p_start=min(p_sat),
    T_start=T) "Flash calculation for given u_m, v_m, and z_m"
    annotation (Placement(transformation(extent={{20,-20},{80,40}})));

  annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(
        coordinateSystem(preserveAspectRatio=false)),
    experiment(StopTime=100, __Dymola_NumberOfIntervals=100));
end WaterEthanol_idealActivities;
