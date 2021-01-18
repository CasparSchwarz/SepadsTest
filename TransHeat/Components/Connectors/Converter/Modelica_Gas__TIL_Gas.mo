within TransHeat.Components.Connectors.Converter;
model Modelica_Gas__TIL_Gas
  "Converter between fluid ports: Modelica gas medium to TIL gas medium"
  extends BaseClasses.partialConverter(
    redeclare final ModelicaMediaLibrary.GasPort_a port_mediaLibraryA(
      final no_components=no_components,
      redeclare final package Medium = Medium_LibraryA),
    redeclare final TILMediaLibrary.GasPort_a port_mediaLibraryB(
      final no_components=no_components,
      final gasType=Medium_LibraryB));

  //
  // Definition of parameters
  //
  replaceable package Medium_LibraryA =
    Modelica.Media.IdealGases.SingleGases.H2O
    constrainedby Modelica.Media.Interfaces.PartialMedium
    "Medium model A (i.e., Modelica gas medium)"
    annotation (Dialog(tab="General", group="Medium"),
                evaluate=true,
                HideResult=true,
                choicesAllMatching=true);

  replaceable parameter Media.TILMediaDefinition.Gas.TILMedia_H2O Medium_LibraryB
    constrainedby TILMedia.GasTypes.BaseGas
    "Medium model B (i.e., TIL gas medium)"
    annotation (Dialog(tab="General", group="Medium"),
                evaluate=true,
                HideResult=true,
                choicesAllMatching=true);

  //
  // Definition of media models
  //
  Medium_LibraryA.ThermodynamicState mediumA_ph = Medium_LibraryA.setState_phX(
    p=port_mediaLibraryA.p,
    h=inStream(port_mediaLibraryA.h_outflow),
    X=if no_components==1 then {1} else
      cat(1,
          inStream(port_mediaLibraryA.xi_outflow),
          {1-sum(inStream(port_mediaLibraryA.xi_outflow))}))
    "Thermodynamic state according to instreaming properties at port port_mediaLibraryA"
    annotation (Placement(transformation(extent={{-40,16},{-20,36}})));

  TILMedia.Gas_pT mediumB_pT(
    final gasType=Medium_LibraryB,
    final p=Medium_LibraryA.pressure(mediumA_ph),
    final T=Medium_LibraryA.temperature(mediumA_ph),
    final xi=inStream(port_mediaLibraryA.xi_outflow))
    "Thermodynamic state according to outstreaming properties at port port_mediaLibraryB"
    annotation (Placement(transformation(extent={{20,16},{40,36}})));



  TILMedia.Gas_ph mediumB_ph(
    final gasType=Medium_LibraryB,
    final p=port_mediaLibraryB.p,
    final h=inStream(port_mediaLibraryB.h_outflow),
    final xi=inStream(port_mediaLibraryB.xi_outflow))
    "Thermodynamic state according to instreaming properties at port port_mediaLibraryB"
    annotation (Placement(transformation(extent={{20,-36},{40,-16}})));

  Medium_LibraryA.ThermodynamicState mediumA_pT = Medium_LibraryA.setState_pTX(
    p=mediumB_ph.p,
    T=mediumB_ph.T,
    X=if no_components==1 then {1} else
      cat(1,
          mediumB_ph.xi,
          {1-sum(mediumB_ph.xi)}))
    "Thermodynamic state according to outstreaming properties at port port_mediaLibraryA"
    annotation (Placement(transformation(extent={{-40,-16},{-20,-36}})));

equation
  //
  // Energy balance
  //
  port_mediaLibraryA.h_outflow = Medium_LibraryA.specificEnthalpy(mediumA_pT)
    "No change in energy in converter model";
  port_mediaLibraryB.h_outflow = mediumB_pT.h
    "No change in energy in converter model";

  //
  // Annotations
  //
  annotation (Diagram(graphics={Text(
          extent={{-18,28},{18,24}},
          lineColor={0,0,0},
          lineThickness=0.5,
          fillPattern=FillPattern.Sphere,
          fillColor={228,228,228},
          textString="Use p and T"), Text(
          extent={{-18,-24},{18,-28}},
          lineColor={0,0,0},
          lineThickness=0.5,
          fillPattern=FillPattern.Sphere,
          fillColor={228,228,228},
          textString="Use p and T")}));
end Modelica_Gas__TIL_Gas;
