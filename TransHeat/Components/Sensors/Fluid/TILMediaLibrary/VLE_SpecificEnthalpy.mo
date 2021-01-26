within TransHeat.Components.Sensors.Fluid.TILMediaLibrary;
model VLE_SpecificEnthalpy
  "Sensor measuring specific enthalpy at desig inlet (port A)"
  extends BaseClasses.partialFlowSensor(
    final type_Media=Internals.Types.MediaModel.TIL_VLE,
    redeclare Connectors.TILMediaLibrary.VLEPort_a port_a(final
        vleFluidType=Medium),
    redeclare Connectors.TILMediaLibrary.VLEPort_b port_b(final
        vleFluidType=Medium));

  //
  // Definition of parameters
  //
  parameter Boolean allowFlowReversal = false
    " = true, if flow reversal is allowed"
    annotation (Dialog(tab="General", group="General"),
                Evaluate=true,
                HideResult=true);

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
  if allowFlowReversal then
    value = TransHeat.Internals.Numerics.regStep_noEvent(
      port_a.m_flow, port_b.h_outflow, port_a.h_outflow, 1e-4)
    "Specific enthalpy at actual inlet";

  else
    value = port_b.h_outflow
      "Specific enthalpy at design inlet";

  end if;

  //
  // Annotations
  //
  annotation (Icon(graphics={Text(
          extent={{-60,50},{60,-30}},
          lineColor={0,0,0},
          lineThickness=1,
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid,
          textString="h"),
     Line(points={{-40,-30},{38,-30}},
          color={0,0,0},
          thickness=1,
          arrow={Arrow.None,Arrow.Filled})}));
end VLE_SpecificEnthalpy;
