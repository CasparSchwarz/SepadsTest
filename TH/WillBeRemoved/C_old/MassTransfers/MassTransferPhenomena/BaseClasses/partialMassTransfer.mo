within TransHeat.WillBeRemoved.C_old.MassTransfers.MassTransferPhenomena.BaseClasses;
partial model partialMassTransfer
  "Base model for all mass transfer models"

  //
  // Definition of parameters
  //
  parameter Boolean calculate_FluidProperties = false
    "= true, if fluid properties are required"
    annotation(Dialog(tab="General", group="General"));

  //
  // Definition of variables
  //
  Real beta
    "Mass transfer coefficient";

  annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
          Ellipse(
          extent={{-100,100},{100,-100}},
          lineColor={0,0,0},
          lineThickness=0.5,
          fillColor={0,255,255},
          fillPattern=FillPattern.Solid)}),                      Diagram(
        coordinateSystem(preserveAspectRatio=false)));
end partialMassTransfer;
