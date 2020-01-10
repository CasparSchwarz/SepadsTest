within TransHeat.Components.Valves.Obsolete.ExternalValve.Tester;
model test_AdsorberDesign
  "Checks function for cycle of adsorber design."
  extends Modelica.Icons.Example;

  //
  // Definition of parameters
  //
  parameter Real threshold_V_flow = 50;
  parameter Real threshold_use_phase = 300;

  parameter Real input_to_check_V_flow_initialise = 0;
  parameter Real input_V_flow_a = Modelica.Constants.small;
  parameter Real input_V_flow_b = 10/60000;
  parameter Real output_V_flow_initialise = Modelica.Constants.small;

  parameter Real input_to_check_T_initialise = 0;
  parameter Real input_T_a = 273.15+110;
  parameter Real input_T_b = 273.15+90;
  parameter Real output_T_initialise = 273.15+110;

  parameter Real input_to_check_valveEvap = 0;
  parameter Real input_valveEvap_a = 1;
  parameter Real input_valveEvap_b = 0;
  parameter Real output_valveEvap_initialise = 1;

  parameter Real input_to_check_valveCond = 0;
  parameter Real input_valveCond_a = 0;
  parameter Real input_valveCond_b = 1;
  parameter Real output_valveCond_initialise = 0;

  //
  // Initialise external objects
  //
  ExternalValve.DetectThreshold detectThreshold_V_flow=
      ExternalValve.DetectThreshold(
          threshold_V_flow,
          input_to_check_V_flow_initialise,
          input_V_flow_a,
          input_V_flow_b,
          output_V_flow_initialise);

  ExternalValve.DetectThreshold detectThreshold_T=
      ExternalValve.DetectThreshold(
          threshold_V_flow + threshold_use_phase,
          input_to_check_T_initialise,
          input_T_a,
          input_T_b,
          output_T_initialise);

  ExternalValve.DetectThreshold detectThreshold_valveEvap=
      ExternalValve.DetectThreshold(
          threshold_V_flow + threshold_use_phase,
          input_to_check_valveEvap,
          input_valveEvap_a,
          input_valveEvap_b,
          output_valveEvap_initialise);

  ExternalValve.DetectThreshold detectThreshold_valveCond=
      ExternalValve.DetectThreshold(
          threshold_V_flow + threshold_use_phase,
          input_to_check_valveCond,
          input_valveCond_a,
          input_valveCond_b,
          output_valveCond_initialise);

  //
  // Definition of variables
  //
  output Real output_signal_V_flow
    "Returned signal volume flow rate";
  output Real output_signal_T
    "Returned signal adsorber temperature";
  output Real output_signal_valveEvap
    "Returned signal evaporator valve";
  output Real output_signal_valveCond
    "Returned signal condenser valve";

equation
  //
  // Check for threshold
  //
  output_signal_V_flow =
    ExternalValve.detectThreshold_signalSlighterThreshold(time,
    detectThreshold_V_flow);
  output_signal_T = ExternalValve.detectThreshold_signalSlighterThreshold(
    time, detectThreshold_T);
  output_signal_valveEvap =
    ExternalValve.detectThreshold_signalSlighterThreshold(time,
    detectThreshold_valveEvap);
  output_signal_valveCond =
    ExternalValve.detectThreshold_signalSlighterThreshold(time,
    detectThreshold_valveCond);

  annotation (experiment(StopTime=600));
end test_AdsorberDesign;
