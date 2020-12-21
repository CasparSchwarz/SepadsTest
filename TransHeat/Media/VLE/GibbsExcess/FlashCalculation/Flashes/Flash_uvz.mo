within TransHeat.Media.VLE.GibbsExcess.FlashCalculation.Flashes;
model Flash_uvz
  "Model performing flash calculation based on u_m, v_m, and z_m"
  extends BaseClasses.partialBinaryFlash;

  //
  // Definition of inputs
  //
  input Modelica.SIunits.MolarVolume v_avg_m(start = 0.08399997)
    "Average molar volume of whole system"
    annotation(Dialog(tab="General", group="Inputs"));
  input Modelica.SIunits.MolarInternalEnergy u_avg_m(start = 12059.5)
    "Average molar internal energy of whole system"
    annotation(Dialog(tab="General", group="Inputs"));

  //
  // Definition of outputs
  //
  output Modelica.SIunits.Pressure p(start = p_start)
    "Equilibrium pressure"
    annotation(Dialog(tab="Outputs", group="Overall system", enable=false));
  output Modelica.SIunits.Temperature T(start = T_start)
    "Equilibrium temperature"
    annotation(Dialog(tab="Outputs", group="Overall system", enable=false));

  //
  // Definition of advanced parameters
  //
  parameter Modelica.SIunits.Pressure p_start = 4000
    "Start value for equilibrium pressure"
    annotation(Dialog(tab="Advanced", group="Numerics"),
               HideResult = true);
  parameter Modelica.SIunits.Temperature T_start = 293.15
    "Start value for equilibrium temperature"
    annotation(Dialog(tab="Advanced", group="Numerics"),
               HideResult = true);

equation
  //
  // Binding equations
  //
  p_internal = p
    "Equilibrium pressure";
  T_internal = T
    "Equilibrium temperature";
  v_avg_m = v_avg_m_internal
    "Average molar volume of whole system";

  u_avg_m = u_avg_m_internal
    "Average molar internal energy of whole system";

  annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={Text(
          extent={{-80,-80},{80,-100}},
          lineColor={0,0,0},
          lineThickness=1,
          textStyle={TextStyle.Bold},
          textString="@ u = %u_avg_m
@ v = %v_avg_m")}),                                                    Diagram(
        coordinateSystem(preserveAspectRatio=false)));
end Flash_uvz;
