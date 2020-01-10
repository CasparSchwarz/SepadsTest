within TransHeat.Applications.ModelDantas.DACComponents;
model COP_chiller
  "Model for calculating the COP of a chiller depending on high and low 
  temperature as well as exergetic efficiency"

  //
  // Definition of parameters
  //
  parameter Modelica.SIunits.TemperatureDifference dT = 3
    "Pinch temperature of the heat exchangers of the vapor compression chiller"
    annotation(Dialog(tab="General", group="Heat Exchangers"));
  parameter Real eta_exergy(min=0, max=1) = 0.25
    "Exergetic efficiency of the vapor compression chiller"
    annotation(Dialog(tab="General", group="Heat Exchangers"));

  //
  // Definition of conectors
  //

  Modelica.Blocks.Interfaces.RealInput T_high
    "High temperature, i.e. temperature of the condenser"
    annotation (Placement(transformation(
          extent={{-20,-20},{20,20}},
          rotation=0,
          origin={-100,50})));

  Modelica.Blocks.Interfaces.RealInput T_low
    "Low temperature, i.e. temperature of the evaporator"
    annotation (Placement(transformation(
                extent={{-20,-20},{20,20}},
                rotation=0,
                origin={-100,-50})));

  Modelica.Blocks.Interfaces.RealOutput COP
    "Efficiency COP of the vapor compression chiller"
    annotation (Placement(transformation(
                extent={{-19,-19},{19,19}},
                rotation=0,
                origin={99,-1}), iconTransformation(
                extent={{-10,-10},{10,10}},
                rotation=0,
                origin={90,0})));

equation
  //
  // Calculation of the COP
  //
  COP = (T_high+dT)/(T_high+dT-T_low+dT)*eta_exergy;

  annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
        Line(
          points={{-80,80},{-80,-80}},
          color={0,0,0},
          thickness=0.5,
          arrow={Arrow.Filled,Arrow.None}),
        Line(
          points={{80,-80},{-80,-80}},
          color={0,0,0},
          thickness=0.5,
          arrow={Arrow.Filled,Arrow.None}),
        Line(
          points={{-80,-80},{-76,0},{-70,20},{-66,22},{-62,20},{-54,-20},{-50,-26},
              {-46,-28},{-44,-26},{-40,-20},{-36,-10},{-32,-6},{-28,-6},{-22,-12},
              {-16,-32},{-10,-38},{-6,-38},{-2,-32},{6,-6},{18,60},{22,70},{26,72},
              {32,72},{36,70},{46,54},{52,36},{56,28},{62,22},{68,20},{76,22},{80,
              30}},
          color={0,0,0},
          thickness=0.5),
        Text(
          extent={{-80,-80},{80,-100}},
          lineColor={0,0,0},
          lineThickness=0.5,
          fillColor={0,0,0},
          fillPattern=FillPattern.Solid,
          textString="Temperatures"),
        Text(
          extent={{-80,10},{80,-10}},
          lineColor={0,0,0},
          lineThickness=0.5,
          fillColor={0,0,0},
          fillPattern=FillPattern.Solid,
          origin={-90,0},
          rotation=90,
          textString="COP")}),                                   Diagram(
        coordinateSystem(preserveAspectRatio=false)));
end COP_chiller;
