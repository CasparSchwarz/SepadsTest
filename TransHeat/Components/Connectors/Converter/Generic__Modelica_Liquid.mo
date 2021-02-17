within TransHeat.Components.Connectors.Converter;
model Generic__Modelica_Liquid
  "Converter between fluid ports: Generic medium to Modelica liquid medium"
  extends BaseClasses.partialGenericConverter(
    redeclare final GenericMediaLibrary.Port_a port_mediaLibraryA(
      final no_components=no_components),
    redeclare final ModelicaMediaLibrary.LiquidPort_a port_mediaLibraryB(
      final no_components=no_components,
      redeclare final package Medium = Medium_Library));

  //
  // Definition of parameters
  //
  replaceable package Medium_Library =
    Modelica.Media.Water.ConstantPropertyLiquidWater
    constrainedby Modelica.Media.Interfaces.PartialMedium
    "Medium model (i.e., Modelica liquid medium)"
    annotation (Dialog(tab="General", group="Medium"),
                evaluate=true,
                HideResult=true,
                choicesAllMatching=true);

  //
  // Annotation
  //
  annotation (Diagram(graphics={Rectangle(
          extent={{-60,20},{60,-20}},
          lineColor={0,0,0},
          lineThickness=0.5,
          fillPattern=FillPattern.Solid,
          fillColor={255,255,255}), Text(
          extent={{-50,20},{50,-20}},
          lineColor={0,0,0},
          lineThickness=0.5,
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid,
          textString="Conversion not necessary!")}), Documentation(revisions="<html>
<ul>
  <li>
  January 11, 2021, by Mirko Engelpracht:<br/>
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
end Generic__Modelica_Liquid;
