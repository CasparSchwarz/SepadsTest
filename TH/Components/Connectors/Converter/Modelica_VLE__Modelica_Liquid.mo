within TransHeat.Components.Connectors.Converter;
model Modelica_VLE__Modelica_Liquid
  "Converter between fluid ports: Modelica VLE medium to Modelica liquid medium"
  extends BaseClasses.partialConverter(
    redeclare final ModelicaMediaLibrary.VLEPort_a port_mediaLibraryA(
      final no_components=no_components,
      redeclare final package Medium = Medium_LibraryA),
    redeclare final ModelicaMediaLibrary.LiquidPort_a port_mediaLibraryB(
      final no_components=no_components,
      redeclare final package Medium = Medium_LibraryB));

  //
  // Definition of parameters
  //
  replaceable package Medium_LibraryA =
    Modelica.Media.Water.StandardWater
    constrainedby Modelica.Media.Interfaces.PartialMedium
    "Medium model A (i.e., VLE medium)"
    annotation (Dialog(tab="General", group="Medium"),
                evaluate=true,
                HideResult=true,
                choicesAllMatching=true);

  replaceable package Medium_LibraryB =
    Modelica.Media.Water.ConstantPropertyLiquidWater
    constrainedby Modelica.Media.Interfaces.PartialMedium
    "Medium model B (i.e., liquid medium)"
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

  Medium_LibraryB.ThermodynamicState mediumB_pT = Medium_LibraryB.setState_pTX(
    p=Medium_LibraryA.pressure(mediumA_ph),
    T=Medium_LibraryA.temperature(mediumA_ph),
    X=if no_components==1 then {1} else
      cat(1,
          inStream(port_mediaLibraryA.xi_outflow),
          {1-sum(inStream(port_mediaLibraryA.xi_outflow))}))
    "Thermodynamic state according to outstreaming properties at port port_mediaLibraryB"
    annotation (Placement(transformation(extent={{20,16},{40,36}})));



  Medium_LibraryB.ThermodynamicState mediumB_ph = Medium_LibraryB.setState_phX(
    p=port_mediaLibraryB.p,
    h=inStream(port_mediaLibraryB.h_outflow),
    X=if no_components==1 then {1} else
      cat(1,
          inStream(port_mediaLibraryB.xi_outflow),
          {1-sum(inStream(port_mediaLibraryB.xi_outflow))}))
    "Thermodynamic state according to instreaming properties at port port_mediaLibraryB"
    annotation (Placement(transformation(extent={{20,-16},{40,-36}})));

  Medium_LibraryA.ThermodynamicState mediumA_pT = Medium_LibraryA.setState_pTX(
    p=Medium_LibraryB.pressure(mediumB_ph),
    T=Medium_LibraryB.temperature(mediumB_ph),
    X=if no_components==1 then {1} else
      cat(1,
          inStream(port_mediaLibraryB.xi_outflow),
          {1-sum(inStream(port_mediaLibraryB.xi_outflow))}))
    "Thermodynamic state according to outstreaming properties at port port_mediaLibraryA"
    annotation (Placement(transformation(extent={{-40,-16},{-20,-36}})));

equation
  //
  // Energy balance
  //
  port_mediaLibraryA.h_outflow = Medium_LibraryA.specificEnthalpy(mediumA_pT)
    "No change in energy in converter model";
  port_mediaLibraryB.h_outflow = Medium_LibraryB.specificEnthalpy(mediumB_pT)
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
end Modelica_VLE__Modelica_Liquid;
