within TransHeat.Media.VLE.GibbsExcess.FlashCalculation.Flashes;
model Flash_pTz
  "Model performing flash calculation based on p, T, and z_m"
  extends BaseClasses.partialBinaryFlash;

  //
  // Definition of inputs
  //
  input Modelica.SIunits.Pressure p(start = 4000)
    "Equilibrium pressure"
    annotation(Dialog(tab="General", group="Inputs"));
  input Modelica.SIunits.Temperature T(start=293.15)
    "Equilibrium temperature"
    annotation(Dialog(tab="General", group="Inputs"));

  //
  // Definition of outputs
  //
  output Modelica.SIunits.MolarVolume v_avg_m
    "Average molar volume of whole system"
    annotation(Dialog(tab="Outputs", group="Overall system", enable=false));
  output Modelica.SIunits.MolarInternalEnergy u_avg_m
    "Average molar internal energy of whole system"
    annotation(Dialog(tab="Outputs", group="Overall system", enable=false));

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
          textString="@ p = %p
@ T = %T")}),                                                    Diagram(
        coordinateSystem(preserveAspectRatio=false)));
end Flash_pTz;
