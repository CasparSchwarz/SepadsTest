within TransHeat.Components.Controller.PhaseTimeController.AdsorptionHeatTransformer;
model IdealAdsorptionHeatTransformer_CycleCount
  "Phase time controller for ideal adsorption heat transformer"

  //
  // Definition of parameters
  //
  parameter Modelica.SIunits.Temperature T_low = 273.15 + 35
    "Fixed value for low temperature"
    annotation (Dialog(tab="General", group="Settings"));
  parameter Modelica.SIunits.Temperature T_medium = 273.15 + 90
    "Fixed value for medium temperature"
    annotation (Dialog(tab="General", group="Settings"));
  parameter Modelica.SIunits.Temperature T_hot = 273.15 + 110
    "Fixed value for hot temperature"
    annotation (Dialog(tab="General", group="Settings"));
  parameter Modelica.SIunits.MassFlowRate m_flow_ads = 0.158352
    "Mass flow of adsorber heat exchanger during adsorption"
    annotation (Dialog(tab="General", group="Settings"));
  parameter Modelica.SIunits.MassFlowRate m_flow_des = 0.160948
    "Mass flow of adsorber heat exchanger during desorption"
    annotation (Dialog(tab="General", group="Settings"));

  parameter Modelica.SIunits.Time t_ph = 5
    "Adsorption-based pre-heating time"
    annotation (Dialog(tab="General", group="Control"));
  parameter Modelica.SIunits.Time t_use = 400
    "Use time"
    annotation (Dialog(tab="General", group="Control"));
  parameter Modelica.SIunits.Time t_des = 600
    "Desorption"
    annotation (Dialog(tab="General", group="Control"));
  parameter Modelica.SIunits.Time t_pc = 5
    "Pre-cooling time for desorption without heat supply"
    annotation (Dialog(tab="General", group="Control"));
  final parameter Modelica.SIunits.Time t_cycle = t_ph+t_use+t_pc+t_des
    "Cycle time"
    annotation (Dialog(tab="General", group="Control"));

  //
  // Definition of variables
  //
  Integer phase(start=0, fixed=true)
    "Integer indicating phase: 0->Pre-heating | 1->Use phase | 2->Pre-cooling | 3->Desorption";
  Integer cou(start=0, fixed=true)
    "Integer indicating cycle number";

  //
  // Definition of outputs
  //
  output Boolean openEvaporator
    "Status of valve between evaporator and adsorber"
    annotation(Dialog(tab="General",group="Outputs",enable=false));
  output Boolean openCondenser
    "Status of valve between adsorber and condenser"
    annotation(Dialog(tab="General",group="Outputs",enable=false));
  output Real m_flow_A
    "Volume flow of adsorber heat exchanger"
    annotation(Dialog(tab="General",group="Outputs",enable=false));
  output Real T_A
    "Inlet temperature of adsorber heat exchanger"
    annotation(Dialog(tab="General",group="Outputs",enable=false));
  output Real cycle(start=0, fixed=true)
    "Actual cycle"
    annotation(Dialog(tab="General",group="Outputs",enable=false));

algorithm
  //
  // Identify current phase and cycle
  //
  when time > cou*t_cycle then
    phase := 0
      "Pre-heating";
    cycle := if cou >= 1 then cycle+1 else cycle
      "Increase cycle number";
  end when;

  when time > cou*t_cycle + t_ph then
    phase := 1
      "Use phase";
  end when;

  when time > cou*t_cycle + t_ph + t_use then
    phase := 2
      "Pre-cooling";
  end when;

  when time > cou*t_cycle + t_ph + t_use + t_pc then
    phase := 3
      "Desorption";
    cou := cou+1
      "Increase cycle number";
  end when;

equation
  //
  // Define outputs depending on phase
  //
  if phase==0 then
    //
    // Pre-heating
    //
    openEvaporator = true;
    openCondenser = false;
    m_flow_A = -0;
    T_A = T_medium;

  elseif phase==1 then
    //
    // Use phase
    //
    openEvaporator = true;
    openCondenser = false;
    m_flow_A = -m_flow_ads;
    T_A = T_hot;

  elseif phase==2 then
    //
    // Pre-cooling
    //
    openEvaporator = false;
    openCondenser = true;
    m_flow_A = -0;
    T_A = T_medium;

  else
    //
    // Desorption
    //
    openEvaporator = false;
    openCondenser = true;
    m_flow_A = -m_flow_des;
    T_A = T_medium;

  end if;

  //
  // Annotations
  //
  annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
      Rectangle(
        origin={0.0,35.1488},
        fillColor={255,255,255},
        extent={{-30.0,-20.1488},{30.0,20.1488}}),
      Rectangle(
        origin={0.0,-34.8512},
        fillColor={255,255,255},
        extent={{-30.0,-20.1488},{30.0,20.1488}}),
      Line(
        origin={-51.25,0.0},
        points={{21.25,-35.0},{-13.75,-35.0},{-13.75,35.0},{6.25,35.0}}),
      Polygon(
        origin={-40.0,35.0},
        pattern=LinePattern.None,
        fillPattern=FillPattern.Solid,
        points={{10.0,0.0},{-5.0,5.0},{-5.0,-5.0}}),
      Line(
        origin={51.25,0.0},
        points={{-21.25,35.0},{13.75,35.0},{13.75,-35.0},{-6.25,-35.0}}),
      Polygon(
        origin={40.0,-35.0},
        pattern=LinePattern.None,
        fillPattern=FillPattern.Solid,
        points={{-10.0,0.0},{5.0,5.0},{5.0,-5.0}})}), Diagram(coordinateSystem(
          preserveAspectRatio=false)));
end IdealAdsorptionHeatTransformer_CycleCount;
