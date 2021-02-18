within TransHeat.Components.PhaseSeperators.TILMediaLibrary.VerificationWithAspen;
model verify_binaryPhaseSeperator_GE_liquidPort_inflowing
  "Model to compare results for inflowing liquid of phase seperator of binary mixturing using GE model and depending on u_m, v_m, and z_m"
  extends
    TILMediaLibrary.Tester.test_binaryPhaseSeperator_GE_liquidPort_inflowing(
    v_m_start=0.000100255, u_m_start=5003);

  //
  // Definition of models and variables for comparison
  //
  Modelica.Blocks.Sources.CombiTimeTable aspenData(
    tableOnFile=true,
    tableName="tab1",
    fileName=ModelicaServices.ExternalReferences.loadResource(
      "modelica://TransHeat/Resources/Varifications/compare_phaseSeperator_Liq_inflow.txt"),
    columns=2:14,
    extrapolation=Modelica.Blocks.Types.Extrapolation.HoldLastPoint)
    "Table containing reference data"
    annotation (Placement(transformation(extent={{-60,-10},{-40,10}})));

  Modelica.SIunits.Pressure p_Aspen = aspenData.y[1]
    "Pressure calculated by Aspen model";
  Modelica.SIunits.Temperature T_Aspen = aspenData.y[2]
    "Pressure calculated by Aspen model";

  Modelica.SIunits.MoleFraction x_w_Aspen = aspenData.y[3]
    "Molar fraction of water in liquid phase calculated by Aspen model";
  Modelica.SIunits.MoleFraction x_e_Aspen = aspenData.y[4]
    "Molar fraction of ethanol in liquid phase calculated by Aspen model";
  Modelica.SIunits.MoleFraction y_w_Aspen = aspenData.y[5]
    "Molar fraction of water in vapor phase calculated by Aspen model";
  Modelica.SIunits.MoleFraction y_e_Aspen = aspenData.y[6]
    "Molar fraction of ethanol in vapor phase calculated by Aspen model";

  Modelica.SIunits.MolarVolume v_m_Aspen = aspenData.y[7]
    "Molar volume calculated by Aspen model";
  Modelica.SIunits.MolarVolume v_m_vap_Aspen = aspenData.y[8]
    "Molar volume in vapor phase calculated by Aspen model";
  Modelica.SIunits.MolarVolume v_m_liq_Aspen = aspenData.y[9]
    "Molar volume in liquid phase calculated by Aspen model";

  Modelica.SIunits.AmountOfSubstance n_Aspen = aspenData.y[10]
    "Total amount of substances calculated by Aspen model";
  Modelica.SIunits.AmountOfSubstance n_vap_Aspen = aspenData.y[11]
    "Total amount of substances in vapor phase calculated by Aspen model";
  Modelica.SIunits.AmountOfSubstance n_liq_Aspen = aspenData.y[12]
    "Total amount of substances in liquid phase calculated by Aspen model";

  Real fillingLevel_Aspen(min=0, max=1) = aspenData.y[13]
    "Relative filling level calculated with Aspen model";

  Real delta_p = phaseSeperator.p-aspenData.y[1]
    "Difference in pressure";
  Real delta_T = phaseSeperator.T-aspenData.y[2]
    "Difference in pressure";

  Modelica.SIunits.MoleFraction delta_x_w=
    phaseSeperator.flash_calculation.x_m[1] - aspenData.y[3]
    "Difference in molar fraction of water in liquid phase";
  Modelica.SIunits.MoleFraction delta_x_e=
    (1 - phaseSeperator.flash_calculation.x_m[1]) - aspenData.y[4]
    "Difference in molar fraction of ethanol in liquid phase";
  Modelica.SIunits.MoleFraction delta_y_wn=
    phaseSeperator.flash_calculation.y_m[1] - aspenData.y[5]
    "Difference in molar fraction of water in vapor phase";
  Modelica.SIunits.MoleFraction delta_y_e=
    (1 - phaseSeperator.flash_calculation.y_m[1]) - aspenData.y[6]
    "Difference in molar fraction of ethanol in vapor phase";

  Modelica.SIunits.MolarVolume delta_v_m=
    phaseSeperator.v_m - aspenData.y[7]
    "Difference in molar volume";
  Modelica.SIunits.MolarVolume delta_v_m_vap=
    phaseSeperator.flash_calculation.v_vap_avg_m - aspenData.y[8]
    "Difference in molar volume in vapor phase";
  Modelica.SIunits.MolarVolume delta_v_m_liq=
    phaseSeperator.flash_calculation.v_liq_avg_m - aspenData.y[9]
    "Difference in molar volume in liquid phase";

  Modelica.SIunits.AmountOfSubstance delta_n=
    phaseSeperator.n - aspenData.y[10]
    "Difference in total amount of substances";
  Modelica.SIunits.AmountOfSubstance delta_n_vap=
    phaseSeperator.n_vap - aspenData.y[11]
    "Difference in total amount of substances in vapor phase";
  Modelica.SIunits.AmountOfSubstance delta_n_liq=
    phaseSeperator.n_liq - aspenData.y[12]
    "Difference in total amount of substances in liquid phase";

  Real delta_fillingLevel(min=0, max=1)=
    phaseSeperator.l_liq_rel - aspenData.y[13]
    "Difference in relative filling level";

  //
  // Annotations
  //
  annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(
        coordinateSystem(preserveAspectRatio=false)),
    experiment(StopTime=100000),
    Documentation(revisions="<html>
<ul>
  <li>
  January 13, 2021, by Mirko Engelpracht:<br/>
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
end verify_binaryPhaseSeperator_GE_liquidPort_inflowing;
