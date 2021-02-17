within TransHeat.Components.Controller.PhaseTimeController.AdsorptionHeatTransformer;
model TwoBedlAdsorptionHeatTransformer_MR_8Phases_PHgPD_CycleCount
  "Phase time controller for two-bed adsorption heat transformer with mass recovery with greater pre-heating time than pre-desorption time"

  //
  // Definition of parameters
  //
  parameter Modelica.SIunits.Temperature T_low = 273.15 + 25
    "Fixed value for low temperature"
    annotation (Dialog(tab="General", group="Settings"));
  parameter Modelica.SIunits.Temperature T_medium = 273.15 + 85
    "Fixed value for medium temperature"
    annotation (Dialog(tab="General", group="Settings"));
  parameter Modelica.SIunits.Temperature T_hot = 273.15 + 115
    "Fixed value for hot temperature"
    annotation (Dialog(tab="General", group="Settings"));

  parameter Modelica.SIunits.Time t_ph_pc = 25
    "Time for adsorption-based pre-heating (ADS1) and pre-desorption (ADS2)"
    annotation (Dialog(tab="General", group="Control"));
  parameter Modelica.SIunits.Time t_ph_des = 25
    "Time for adsorption-based pre-heating (ADS1) and desorption (ADS2)"
     annotation (Dialog(tab="General", group="Control"));
  parameter Modelica.SIunits.Time t_use_des = 450
    "Time for heat generation (ADS1) and desorption (ADS2)"
     annotation (Dialog(tab="General", group="Control"));
  parameter Modelica.SIunits.Time t_MR_A1tA2 = 5.72308326
    "Time for mass recovery from adsorber 1 to adsorber 2"
     annotation (Dialog(tab="General", group="Control"));

  parameter Modelica.SIunits.Time t_pc_ph = 25
    "Time for pre-desorption (ADS1) and adsorption-based pre-heating (ADS2)"
    annotation (Dialog(tab="General", group="Control"));
  parameter Modelica.SIunits.Time t_des_ph = 25
    "Time for desorption (ADS1) and adsorption-based pre-heating (ADS2)"
    annotation (Dialog(tab="General", group="Control"));
  parameter Modelica.SIunits.Time t_des_use = 450
    "Time for desorption (ADS1) and heat generation (ADS2)"
    annotation (Dialog(tab="General", group="Control"));
  parameter Modelica.SIunits.Time t_MR_A2tA1 = 5.72308326
    "Time for mass recovery from adsorber 2 to adsorber 1"
     annotation (Dialog(tab="General", group="Control"));

  final parameter Modelica.SIunits.Time t_cycle = t_ph_pc+t_ph_des+t_use_des+
    t_MR_A1tA2+t_pc_ph+t_des_ph+t_des_use+t_MR_A2tA1
    "Cycle time"
    annotation (Dialog(tab="General", group="Control"));

  //
  // Definition of variables
  //
  Integer phase(start=0, fixed=true)
    "Integer indicating phase:
     0->Pre-heating&pre-desorption | 1->Pre-heating&desorption | 
     2->Use&desorption | 3->MR from adsorber 1 to adsorber 2 |
     4->Pre-desorption&pre-heating | 5->Desorption&pre-heating | 
     6->Desorption&use | 7->MR from adsorber 2 to adsorber 1";
  Integer cou(start=0, fixed=true)
    "Integer indicating cycle number";

  //
  // Definition of outputs
  //
  output Real openEvaporator_ads1
    "Status of valve between evaporator and adsorber 1"
    annotation(Dialog(tab="General",group="Outputs",enable=false));
  output Real openCondenser_ads1
    "Status of valve between adsorber 1 and condenser"
    annotation(Dialog(tab="General",group="Outputs",enable=false));
  output Real V_flow_A1
    "Volume flow of adsorber 1 heat exchanger"
    annotation(Dialog(tab="General",group="Outputs",enable=false));
  output Real T_A1
    "Inlet temperature of adsorber 1 heat exchanger"
    annotation(Dialog(tab="General",group="Outputs",enable=false));
  output Real openEvaporator_ads2
    "Status of valve between evaporator and adsorber 2"
    annotation(Dialog(tab="General",group="Outputs",enable=false));
  output Real openCondenser_ads2
    "Status of valve between adsorber 2 and condenser"
    annotation(Dialog(tab="General",group="Outputs",enable=false));
  output Real V_flow_A2
    "Volume flow of adsorber 2 heat exchanger"
    annotation(Dialog(tab="General",group="Outputs",enable=false));
  output Real T_A2
    "Inlet temperature of adsorber 2 heat exchanger"
    annotation(Dialog(tab="General",group="Outputs",enable=false));
  output Real openMassRecoveryValves
    "Status of valves between adsorber 1 and andsorber 2"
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
      "Pre-heating & pre-desorption";
    cycle := if cou >= 1 then cycle+1 else cycle
      "Increase cycle number";
  end when;

  when time > cou*t_cycle + t_ph_pc then
    phase := 1
      "Pre-heating & desorption";
  end when;

  when time > cou*t_cycle + t_ph_pc + t_ph_des then
    phase := 2
      "Use & desorption";
  end when;

  when time > cou*t_cycle + t_ph_pc + t_ph_des + t_use_des then
    phase := 3
      "MR from adsorber 1 to adsorber 2";
  end when;

  when time > cou*t_cycle + t_ph_pc + t_ph_des + t_use_des + t_MR_A1tA2 then
    phase := 4
      "Pre-desorption & pre-heating";
  end when;

  when time > cou*t_cycle + t_ph_pc + t_ph_des + t_use_des + t_MR_A1tA2 + t_pc_ph then
    phase := 5
      "Desorption & pre-heating";
  end when;

  when time > cou*t_cycle + t_ph_pc + t_ph_des + t_use_des + t_MR_A1tA2 + t_pc_ph + t_des_ph then
    phase := 6
      "Desorption & use";
  end when;

  when time > cou*t_cycle + t_ph_pc + t_ph_des + t_use_des + t_MR_A1tA2 + t_pc_ph + t_des_ph + t_des_use then
    phase := 7
      "MR from adsorber 2 to adsorber 1";
    cou := cou+1
      "Increase cycle number";
  end when;

equation
  //
  // Define outputs depending on phase
  //
  if phase==0 then
    //
    // Pre-heating & pre-desorption
    //
    openEvaporator_ads1 = 1;
    openCondenser_ads1 = 0;
    V_flow_A1 = 0;
    T_A1 = T_medium;

    openEvaporator_ads2 = 0;
    openCondenser_ads2 = 1;
    V_flow_A2 = 0;
    T_A2 = T_medium;

    openMassRecoveryValves = 0;

  elseif phase==1 then
    //
    // Pre-heating & desorption
    //
    openEvaporator_ads1 = 1;
    openCondenser_ads1 = 0;
    V_flow_A1 = 0;
    T_A1 = T_medium;

    openEvaporator_ads2 = 0;
    openCondenser_ads2 = 1;
    V_flow_A2 = 1;
    T_A2 = T_medium;

    openMassRecoveryValves = 0;

  elseif phase==2 then
    //
    // Use & desorption
    //
    openEvaporator_ads1 = 1;
    openCondenser_ads1 = 0;
    V_flow_A1 = 1;
    T_A1 = T_hot;

    openEvaporator_ads2 = 0;
    openCondenser_ads2 = 1;
    V_flow_A2 = 1;
    T_A2 = T_medium;

    openMassRecoveryValves = 0;

  elseif phase==3 then
    //
    // MR from adsorber 1 to adsorber 2
    //
    openEvaporator_ads1 = 0;
    openCondenser_ads1 = 0;
    V_flow_A1 = 0;
    T_A1 = T_medium;

    openEvaporator_ads2 = 0;
    openCondenser_ads2 = 0;
    V_flow_A2 = 0;
    T_A2 = T_medium;

    openMassRecoveryValves = 1;

  elseif phase==4 then
    //
    // Pre-desorption & pre-heating
    //
    openEvaporator_ads1 = 0;
    openCondenser_ads1 = 1;
    V_flow_A1 = 0;
    T_A1 = T_medium;

    openEvaporator_ads2 = 1;
    openCondenser_ads2 = 0;
    V_flow_A2 = 0;
    T_A2 = T_medium;

    openMassRecoveryValves = 0;

  elseif phase==5 then
    //
    // Desorption & pre-heating
    //
    openEvaporator_ads1 = 0;
    openCondenser_ads1 = 1;
    V_flow_A1 = 1;
    T_A1 = T_medium;

    openEvaporator_ads2 = 1;
    openCondenser_ads2 = 0;
    V_flow_A2 = 0;
    T_A2 = T_medium;

    openMassRecoveryValves = 0;

  elseif phase==6 then
    //
    // Desorption & Use
    //
    openEvaporator_ads1 = 0;
    openCondenser_ads1 = 1;
    V_flow_A1 = 1;
    T_A1 = T_medium;

    openEvaporator_ads2 = 1;
    openCondenser_ads2 = 0;
    V_flow_A2 = 1;
    T_A2 = T_hot;

    openMassRecoveryValves = 0;

  else
    //
    // MR from adsorber 2 to adsorber 1
    //
    openEvaporator_ads1 = 0;
    openCondenser_ads1 = 0;
    V_flow_A1 = 0;
    T_A1 = T_medium;

    openEvaporator_ads2 = 0;
    openCondenser_ads2 = 0;
    V_flow_A2 = 0;
    T_A2 = T_medium;

    openMassRecoveryValves = 1;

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
          preserveAspectRatio=false)),
    Documentation(revisions="<html>
<ul>
  <li>
  January 20, 2021, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>", info="<html>
<p>
A short introduction.
</p>
<h4>Main equations</h4>
<p>
xxx
</p>
<h4>Assumptions and limitations</h4>
<p>
xxx
</p>
<h4>Typical use and important parameters</h4>
<p>
xxx
</p>
<h4>Options</h4>
<p>
xxx
</p>
<h4>Dynamics</h4>
<p>
Describe which states and dynamics are present in the model
and which parameters may be used to influence them.
This need not be added in partial classes.
</p>
<h4>Validation</h4>
<p>
Describe whether the validation was done using
analytical validation, comparative model validation
or empirical validation.
</p>
<h4>Implementation</h4>
<p>
xxx
</p>
<h4>References</h4>
<p>
xxx
</p>
</html>"));
end TwoBedlAdsorptionHeatTransformer_MR_8Phases_PHgPD_CycleCount;
