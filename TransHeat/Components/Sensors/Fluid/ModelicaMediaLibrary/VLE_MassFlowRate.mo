within TransHeat.Components.Sensors.Fluid.ModelicaMediaLibrary;
model VLE_MassFlowRate
  "Sensor measuring mass flow rate at design inlet (port A)"
  extends BaseClasses.partialFlowSensor(
    final type_Media=Internals.Types.MediaModel.Modelica_VLE,
    redeclare Connectors.ModelicaMediaLibrary.VLEPort_a port_a(redeclare final
        package Medium = Medium),
    redeclare Connectors.ModelicaMediaLibrary.VLEPort_b port_b(redeclare final
        package Medium = Medium));

  //
  // Definition of parameters
  //
  replaceable package Medium = Modelica.Media.Water.StandardWater
    constrainedby Modelica.Media.Interfaces.PartialMedium
    "Medium model"
    annotation (Dialog(tab="Media", group="Medium Model"),
                evaluate=true,
                HideResult=true,
                choicesAllMatching=true);

equation
  //
  // Get sensor value
  //
  value = port_a.m_flow
    "Mass flow rate at design inlet";

  //
  // Annotations
  //
  annotation (Icon(graphics={Text(
          extent={{-60,60},{60,-20}},
          lineColor={0,0,0},
          lineThickness=1,
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid,
          textString=".
m"), Line(points={{-40,-30},{38,-30}},
          color={0,0,0},
          thickness=1,
          arrow={Arrow.None,Arrow.Filled})}));
end VLE_MassFlowRate;
