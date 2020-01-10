within TransHeat.Components.Valves.Obsolete.ExternalValve;
function detectThreshold_signalSlighterThreshold
  "Checks if inout signal is slighter than threshold."

  input Real input_signal "Signal to which the threshold will apply";
  input DetectThreshold detectThreshold;
  output Real outputSignal "Input a if input signal is slighter equal than threshold";

external"C" outputSignal = detectThreshold_signalSlighterThreshold(input_signal, detectThreshold)
    annotation (Include = "#include \"detectThreshold.c\"",
                IncludeDirectory=
        "modelica://TransHeat/Projects/TransHeat_2018/Resources/Include/");

end detectThreshold_signalSlighterThreshold;
