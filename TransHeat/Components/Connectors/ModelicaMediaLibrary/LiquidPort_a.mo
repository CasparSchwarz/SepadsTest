within TransHeat.Components.Connectors.ModelicaMediaLibrary;
connector LiquidPort_a
  "Connector for liquid media basend on the Modelica.Media library at design inlet"
  extends BaseClasses.partialMediaConnector_Modelica(
    final type_Media=Internals.Types.MediaModel.Modelica_IL);

  //
  // Annotations
  //
  annotation (defaultComponentName="port_a",
              Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,
            -100},{100,100}}), graphics={Ellipse(
          extent={{-40,40},{40,-40}},
          lineColor={28,108,200},
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid), Text(extent={{-150,110},{150,50}},
            textString="%name")}),
       Icon(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},{
            100,100}}), graphics={        Ellipse(
          extent={{-100,100},{100,-100}},
          lineColor={28,108,200},
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid,
          lineThickness=1)}));
end LiquidPort_a;
