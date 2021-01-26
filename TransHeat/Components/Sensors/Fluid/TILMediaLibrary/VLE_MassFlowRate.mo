within TransHeat.Components.Sensors.Fluid.TILMediaLibrary;
model VLE_MassFlowRate
  "Sensor measuring mass flow rate at design inlet (port A)"
  extends BaseClasses.partialFlowSensor(
    final type_Media=Internals.Types.MediaModel.TIL_VLE,
    redeclare Connectors.TILMediaLibrary.VLEPort_a port_a(final
        vleFluidType=Medium),
    redeclare Connectors.TILMediaLibrary.VLEPort_b port_b(final
        vleFluidType=Medium));

  //
  // Definition of parameters
  //
  replaceable parameter TILMedia.VLEFluidTypes.TILMedia_Water Medium
    constrainedby TILMedia.VLEFluidTypes.BaseVLEFluid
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
