within TransHeat.Media.VLE.GibbsExcess.FlashCalculation.TIL_VLE;
model Flash_phz
  "Model performing flash calculation based on states p, h_m, and z_m"
  extends BaseClasses.partialFlash_N2_TIL_VLE;

  //
  // Definition of inputs
  //
  input Modelica.SIunits.Pressure p
    "Equilibrium pressure"
    annotation(Dialog(tab="General", group="Inputs"));
  input Modelica.SIunits.MolarEnthalpy h_avg_m
    "Average molar enthalpy of whole system"
    annotation(Dialog(tab="General", group="Inputs"));

  //
  // Definition parameters describing initialisation
  //
  parameter Modelica.SIunits.Temperature T_start = 293.15
    "Start value for equilibrium temperature"
    annotation (Dialog(tab="Initialisation", group="Start Values"),
                Evaluate=true,
                HideResult = true);
  parameter Modelica.SIunits.MolarVolume v_avg_m_start = 0.001
    "Start values for average molar volume of whole system"
    annotation (Dialog(tab="Initialisation", group="Start Values"),
                Evaluate=true,
                HideResult = true);
  parameter Modelica.SIunits.MolarInternalEnergy u_avg_m_start = 2500
    "Start value for average internal energy of whole system"
    annotation (Dialog(tab="Initialisation", group="Start Values"),
                Evaluate=true,
                HideResult = true);

  //
  // Definition of outputs
  //
  output Modelica.SIunits.Temperature T(start=T_start)
    "Equilibrium temperature"
    annotation(Dialog(tab="Outputs", group="Overall system", enable=false));
  output Modelica.SIunits.MolarVolume v_avg_m(start=v_avg_m_start)
    "Average molar volume of whole system"
    annotation(Dialog(tab="Outputs", group="Overall system", enable=false));

  output Modelica.SIunits.MolarInternalEnergy u_avg_m(start=u_avg_m_start)
    "Average molar internal energy of whole system"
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
          textString="@ p = %p
@ h_m = %h_m")}),                                                    Diagram(
        coordinateSystem(preserveAspectRatio=false)));
end Flash_phz;
