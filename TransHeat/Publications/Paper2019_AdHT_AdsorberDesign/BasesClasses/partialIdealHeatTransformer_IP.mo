within TransHeat.Publications.Paper2019_AdHT_AdsorberDesign.BasesClasses;
partial model PartialIdealHeatTransformer_IP "Base model for alle ideal, one-bed adsorption heat transformer models used 
   to optimize ideal Pareto Frontiers"
  extends PartialIdealHeatTransformer;

  //
  // Definition of variables
  //
  Real aux = Q_flow_E * COP_min * fin_pich
    "Auxillary variable to see COP_min and fin_pich in MoBA MUSCOD";

  Modelica.SIunits.Energy Q_A(start=0, fixed=true)
    "Adsorber energy";
  Modelica.SIunits.Energy Q_C(start=0, fixed=true)
    "Condenser energy";
  Modelica.SIunits.Energy Q_E(start=0, fixed=true)
    "Evaporator energy";

  Modelica.SIunits.Energy Q_A_use(start=0, fixed=true)
    "Useful adsorber energy";
  Modelica.SIunits.Energy Q_A_input(start=0, fixed=true)
    "Input adsorber energy";

  Real COP(unit="J/J", start=0) = -Q_A_use /
    (Q_E+Q_A_input+Modelica.Constants.small)
    "Coefficient of performance";
  Real COP_num(unit="J/J", start=0, fixed=true)
    "Numerical calculated coefficient of performance";

  Real SHP_sor(unit="W/kg", start=0) = -Q_A_use /
    ((Modelica.Constants.small + time) * (geometryModel.m_sor))
    "Specific heating power";
  Real SHP_sor_hx(unit="W/kg", start=0) = -Q_A_use /
    ((Modelica.Constants.small + time) * (geometryModel.m_sor + geometryModel.m_hx))
    "Specific heating power";
  Real SHP_sor_hx_fl(unit="W/kg", start=0) = -Q_A_use /
    ((Modelica.Constants.small + time) * (geometryModel.m_sor +
    geometryModel.m_hx + geometryModel.m_hx_fluid))
    "Specific heating power";
  Real SHP_sor_num(unit="W/kg", start=0, fixed=true)
    "Numerical calculated specific heating power";
  Real SHP_sor_hx_num(unit="W/kg", start=0, fixed=true)
    "Numerical calculated specific heating power";
  Real SHP_sor_hx_fl_num(unit="W/kg", start=0, fixed=true)
    "Numerical calculated specific heating power";

  //
  // Definition of outputs
  //
  output Modelica.SIunits.HeatFlowRate Q_flow_A=
    adsorberBed.liquidHeatExchanger.DH_flow
    "Adsorber heat flow rate is assumed to be differential enthalpy flow rate"
    annotation(Dialog(tab="General",group="Outputs",enable=false));
  output Modelica.SIunits.HeatFlowRate Q_flow_E=
    sensor_m_flow_evap.value*(h_evp_v-h_evp_l) +
    sensor_m_flow_cond.value*(h_evp_l-h_cond_l)
    "Evaporator heat flow rate"
    annotation(Dialog(tab="General",group="Outputs",enable=false));
  output Modelica.SIunits.HeatFlowRate Q_flow_C=
    sensor_m_flow_cond.value*(sensor_specificEnthalpy_cond.value-h_cond_l)
    "Condenser heat flow rate"
    annotation(Dialog(tab="General",group="Outputs",enable=false));

  output Modelica.SIunits.HeatFlowRate Q_flow_A_use=if
    noEvent((adsorberBed.liquidHeatExchanger.DH_flow < 0)
    and (openEvaporator >= 1)) then Q_flow_A else 0
    "Adsorber heat flow rate is assumed to be differential enthalpy flow rate"
    annotation(Dialog(tab="General",group="Outputs",enable=false));
  output Modelica.SIunits.HeatFlowRate Q_flow_A_input=if
    noEvent((adsorberBed.liquidHeatExchanger.DH_flow > 0)
    and (openCondenser >= 1)) then Q_flow_A else 0
    "Adsorber heat flow rate is assumed to be differential enthalpy flow rate"
    annotation(Dialog(tab="General",group="Outputs",enable=false));

equation
  //
  // Calculation of energies:
  // Depends on adsorption heat transformer phase
  // Numerical expressions of characteristic numbers are necessary to see
  // characteristic numbers in MUSCOD
  //
  der(Q_E) = Q_flow_E;
  der(Q_A) = Q_flow_A;
  der(Q_C) = Q_flow_C;

  der(Q_A_use) = Q_flow_A_use;
  der(Q_A_input) = Q_flow_A_input;

  der(COP_num) = -1/(Q_E+Q_A_input+Modelica.Constants.small) *
    (Q_flow_A_use - Q_A_use/(Q_E+Q_A_input+Modelica.Constants.small) *
    (Q_flow_E + Q_flow_A_input));

  der(SHP_sor_num) = -Q_flow_A_use /
    ((Modelica.Constants.small+time) * (geometryModel.m_sor)) + Q_A_use /
    ((Modelica.Constants.small+time)^2 * (geometryModel.m_sor)) * der(time);
  der(SHP_sor_hx_num) = -Q_flow_A_use /
    ((Modelica.Constants.small+time) * (geometryModel.m_sor + geometryModel.m_hx)) + Q_A_use /
    ((Modelica.Constants.small+time)^2 * (geometryModel.m_sor + geometryModel.m_hx)) * der(time);
  der(SHP_sor_hx_fl_num) = -Q_flow_A_use /
    ((Modelica.Constants.small+time) * (geometryModel.m_sor + geometryModel.m_hx + geometryModel.m_hx_fluid)) + Q_A_use /
    ((Modelica.Constants.small+time)^2 * (geometryModel.m_sor + geometryModel.m_hx + geometryModel.m_hx_fluid)) * der(time);

  //
  // Annotations
  //
  annotation (Documentation(revisions="<html>
<ul>
  <li>
  January 28, 2021, by Mirko Engelpracht:<br/>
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
end PartialIdealHeatTransformer_IP;
