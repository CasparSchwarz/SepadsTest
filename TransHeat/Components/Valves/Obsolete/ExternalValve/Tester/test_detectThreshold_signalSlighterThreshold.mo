within TransHeat.Components.Valves.Obsolete.ExternalValve.Tester;
model test_detectThreshold_signalSlighterThreshold
  "Checks function detectThreshold_signalSlighterThreshold."
  extends Modelica.Icons.Example;

  //
  // Definition of parameters
  //
  parameter Real threshold = 300;
  parameter Real input_a = Modelica.Constants.small;
  parameter Real input_b = 10/60000;
  parameter Real input_to_check_initialise = 0;
  parameter Real output_initialise = Modelica.Constants.small;

  //
  // Initialise external object
  //
  ExternalValve.DetectThreshold detectThreshold=
      ExternalValve.DetectThreshold(
          threshold,
          input_to_check_initialise,
          input_a,
          input_b,
          output_initialise);

  //
  // Definition of variables
  //
  Real output_signal
    "Returned signal";

equation
  //
  // Check for threshold
  //
  output_signal = ExternalValve.detectThreshold_signalSlighterThreshold(
    time, detectThreshold);

  annotation (experiment(StopTime=600));
end test_detectThreshold_signalSlighterThreshold;
