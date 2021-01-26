within TransHeat.Components.HeatExchangers.Recooler.BaseClasses;
partial record partialParametrizationRecord
  "Base record for all parametrization records"
  extends Internals.ClassTypes.Record;

  parameter Real gamma = 11.52
    "Factor for external heat transfer coefficient";
  parameter Real delta = 303.09
    "Factor for internal heat transfer coefficient";

  parameter Modelica.SIunits.MassFlowRate m_flow_nom=
    28.78 / 3600 * 1000
    "Nominal mass flow rate of liquid medium that shall be cooled";
  parameter Modelica.SIunits.Pressure pressureDrop_nom=
    0.77*10^5
    "Nominal pressure drop of liquid medium at nominal mass flow rate";

  parameter Modelica.SIunits.VolumeFlowRate V_flow_air_max = 88368/3600
    "Maximumn air flow rate";
  parameter Modelica.SIunits.Power  P_fan_max = 16.2*10^3
    "Maximum power consumption of the fan units";

end partialParametrizationRecord;
