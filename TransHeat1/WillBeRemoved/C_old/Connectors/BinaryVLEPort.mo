within TransHeat.WillBeRemoved.C_old.Connectors;
connector BinaryVLEPort "Fluid port for binary VLE mixtures"

  //
  // Definition of parameters
  //
  parameter Integer no_components = 2
    "Number of components";

  //
  // Definition of connector variables
  //
  Modelica.SIunits.AbsolutePressure p
    "Thermodynamic pressure in the connection point";

  flow Modelica.SIunits.MassFlowRate m_flow
    "Mass flow rate from the connection point into the component";

  stream Modelica.SIunits.SpecificEnthalpy h_outflow
    "Specific thermodynamic enthalpy close to the connection point if m_flow < 0";
  stream Modelica.SIunits.MassFraction xi_outflow[no_components - 1]
    "Independent mixture mass fractions m_i/m close to the connection point if m_flow < 0";

  annotation (Diagram(graphics={
        Ellipse(
          extent={{-40,40},{40,-40}},
          lineColor={153,204,0},
          fillColor={153,204,0},
          fillPattern=FillPattern.Solid),
        Text(
          extent={{-100,100},{100,60}},
          lineColor={153,204,0},
          textString="%name")}),
    Documentation(info="<html>
</html>"),
    Icon(graphics={Ellipse(
          extent={{-80,80},{80,-80}},
          lineColor={0,140,72},
          lineThickness=0.5,
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid)}));
end BinaryVLEPort;
