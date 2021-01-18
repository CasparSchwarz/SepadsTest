within TransHeat.Components.Connectors.ModelicaMediaLibrary;
connector VLEPort_a
  "Connector for VLE media basend on the Modelica.Media library at design inlet"
  extends BaseClasses.partialMediaConnector_Modelica(
    final type_Media=Internals.Types.MediaModel.Modelica_VLE);

  //
  // Annotations
  //
  annotation (defaultComponentName="port_a",
              Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,
            -100},{100,100}}), graphics={Ellipse(
          extent={{-40,40},{40,-40}},
          lineColor={0,140,72},
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid), Text(extent={{-150,110},{150,50}},
            textString="%name")}),
       Icon(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},{
            100,100}}), graphics={        Ellipse(
          extent={{-100,100},{100,-100}},
          lineColor={0,140,72},
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid,
          lineThickness=1)}));
end VLEPort_a;
