within TransHeat.Publications.HPC2021_AdHT_RecoverySchemes.MUSCOD.ModelicaMediaLibrary;
model TwoBedAdHT_MR
  "Model of a two-bed adsorption heat transformer with mass recovery and eight phases"
  extends TwoBedAdHT(AdHT(final allow_massRecovery=true, redeclare final model
        MassTransfer_massRecovery =
          Components.MassTransfers.TransportPhenomena.LoadingDriven.Glueckauf (
          m_sorbent=m_sorbent,
          r_sorbent=geometryModel.r_sorbent,
          D=(D_ads + D_des)/2)));

  //
  // Definition of inputs
  //
  input Real massRecovery(start=0)
    "Status of valve between adsorebrs"
    annotation (Dialog(tab="General", group="Inputs"));

  //
  // Definition of boundaries
  //
protected
  Modelica.Blocks.Sources.RealExpression massRecoveryInput(y=massRecovery)
    "Status of mass recovery valve" annotation (Placement(transformation(
        extent={{-10,10},{10,-10}},
        rotation=90,
        origin={0,-80})));

equation
  //
  // Connections of signals
  //
  connect(massRecoveryInput.y, AdHT.statusValveMassRecovery_adsorberBedOne)
    annotation (Line(points={{0,-69},{0,-40},{-3,-40},{-3,-33}}, color={0,0,127}));
  connect(AdHT.statusValveMassRecovery_adsorberBedTwo, AdHT.statusValveMassRecovery_adsorberBedOne)
    annotation (Line(points={{3,-33},{3,-40},{-3,-40},{-3,-33}}, color={0,0,127}));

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
end TwoBedAdHT_MR;
