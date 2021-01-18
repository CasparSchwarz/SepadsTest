within TransHeat.Media.VLE.GibbsExcess.FlashCalculation.TIL_VLE;
model Flash_uvz
  "Model performing flash calculation based on states u_m, v_m, and z_m"
  extends BaseClasses.partialFlash_N2_TIL_VLE;

  //
  // Definition of inputs
  //
  input Modelica.SIunits.MolarVolume v_avg_m
    "Average molar volume of whole system"
    annotation(Dialog(tab="General", group="Inputs"));
  input Modelica.SIunits.MolarInternalEnergy u_avg_m
    "Average molar internal energy of whole system"
    annotation(Dialog(tab="General", group="Inputs"));

  //
  // Definition parameters describing initialisation
  //
  parameter Modelica.SIunits.Pressure p_start = 4000
    "Start value for equilibrium pressure"
    annotation (Dialog(tab="Initialisation", group="Start Values"),
                Evaluate=true,
                HideResult = true);
  parameter Modelica.SIunits.Temperature T_start = 293.15
    "Start value for equilibrium temperature"
    annotation (Dialog(tab="Initialisation", group="Start Values"),
                Evaluate=true,
                HideResult = true);

  //
  // Definition of outputs
  //
  output Modelica.SIunits.Pressure p(start = p_start)
    "Equilibrium pressure"
    annotation(Dialog(tab="Outputs", group="Overall system", enable=false));
  output Modelica.SIunits.Temperature T(start = T_start)
    "Equilibrium temperature"
    annotation(Dialog(tab="Outputs", group="Overall system", enable=false));

  output Modelica.SIunits.MolarEnthalpy h_avg_m
    "Average molar enthalpy of whole system"
    annotation(Dialog(tab="Outputs", group="Overall system", enable=false));

equation
  //
  // Binding equations
  //
  p_ = p
    "Equilibrium pressure";
  T_ = T
    "Equilibrium temperature";
  v_avg_m = v_avg_m_
    "Average molar volume of whole system";

  h_avg_m = h_avg_m_
    "Average molar enthalpy of whole system";
  u_avg_m = u_avg_m_
    "Average molar internal energy of whole system";

  //
  // Annotations
  //
  annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={Text(
          extent={{-80,-80},{80,-100}},
          lineColor={0,0,0},
          lineThickness=1,
          textStyle={TextStyle.Bold},
          textString="@ u = %u_avg_m
@ v = %v_avg_m")}),                                                    Diagram(
        coordinateSystem(preserveAspectRatio=false)));
end Flash_uvz;
