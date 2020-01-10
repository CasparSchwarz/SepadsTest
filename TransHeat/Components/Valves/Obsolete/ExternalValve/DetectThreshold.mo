within TransHeat.Components.Valves.Obsolete.ExternalValve;
class DetectThreshold
  "Function that checks if input signal is greater than threshold. If yes,
  function returns input value a otherwise input values b."
  extends ExternalObject;

  function constructor
    input Real threshold
      "Threshold to compare input signal with";
    input Real input_to_check
      "Input signal that shall be compared with threshold";
    input Real input_a
      "Input a";
    input Real input_b
      "Input b";
    input Real output_initialise
      "Output at initialisation";
    output DetectThreshold detectThreshold;
  external"C" detectThreshold = initialiseDetectThreshold(threshold,input_to_check,input_a,input_b,output_initialise)
      annotation (Include = "#include \"detectThreshold.c\"",
                  IncludeDirectory=
          "modelica://TransHeat/Projects/TransHeat_2018/Resources/Include/");
  end constructor;

  function destructor
    input DetectThreshold detectThreshold;
  external"C" closeDetectThreshold(detectThreshold)
      annotation (Include = "#include \"detectThreshold.c\"",
                  IncludeDirectory=
          "modelica://TransHeat/Projects/TransHeat_2018/Resources/Include/");
  end destructor;

end DetectThreshold;
