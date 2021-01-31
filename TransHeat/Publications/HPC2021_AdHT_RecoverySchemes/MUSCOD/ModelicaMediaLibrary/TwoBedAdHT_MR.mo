within TransHeat.Publications.HPC2021_AdHT_RecoverySchemes.MUSCOD.ModelicaMediaLibrary;
model TwoBedAdHT_MR
  "Model of a two-bed adsorption heat transformer with mass recovery and eight phases"
  extends TwoBedAdHT(AdHT(
    final allow_massRecovery=true,
    redeclare final model MassTransfer_massRecovery =
          Components.MassTransfers.TransportPhenomena.LoadingDriven.dx_Glueckauf
          (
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
end TwoBedAdHT_MR;
