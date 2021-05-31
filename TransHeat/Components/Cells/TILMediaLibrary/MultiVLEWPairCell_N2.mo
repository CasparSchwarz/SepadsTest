within TransHeat.Components.Cells.TILMediaLibrary;
model MultiVLEWPairCell_N2
  "Model of a homogenoeus working pair cell describing binary component adsorption
   and using a VLE fluid"
  extends BaseClasses.PartialMultiWPairCell(
    final type_Media=Internals.Types.MediaModel.TIL_VLE,
    redeclare replaceable model MultiWPair =
      Media.WorkingPair.MultiComponent.TIL_VLE.H2O_EtOH_Silicagel_LambertEtAl_Superposition,
    redeclare final Connectors.TILMediaLibrary.VLEPort_a port_a(
      final vleFluidType=vleTypes),
    redeclare final Connectors.TILMediaLibrary.VLEPort_b port_b(
      final vleFluidType=vleTypes));

  //
  // Definition of parameters
  //
  replaceable parameter TILMedia.VLEFluidTypes.TILMedia_Water Medium_1
    constrainedby TILMedia.VLEFluidTypes.BaseVLEFluid
    "VLE medium 2: Must be identical with medium 2 used in MultiWPair"
    annotation (Dialog(tab = "Media", group = "Media Model"),
                choicesAllMatching=true,
                Evaluate=true,
                Hide=true);
  replaceable parameter TILMedia.VLEFluidTypes.TILMedia_Ethanol Medium_2
    constrainedby TILMedia.VLEFluidTypes.BaseVLEFluid
    "VLE medium 1: Must be identical with medium 1 used in MultiWPair"
    annotation (Dialog(tab = "Media", group = "Media Model"),
                choicesAllMatching=true,
                Evaluate=true,
                Hide=true);

  final parameter  TILMedia.VLEFluidTypes.BaseVLEFluid[no_components] vleTypes=
    {Medium_1, Medium_2}
    "VLE media"
    annotation (Dialog(tab = "Media", group = "Media Model"),
                choicesAllMatching=true,
                Evaluate=true,
                Hide=true);

equation
  //
  // Assertion to check for invalid parameter selections
  //
  assert(no_components==2,
    "Error in multicomponent working pair cell: This model is only valid for
     two components!");

  //
  // Annotations
  //
  annotation (Icon(graphics={
        Ellipse(
          extent={{-74,88},{-62,76}},
          lineColor={0,140,72},
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-48,88},{-36,76}},
          lineColor={0,140,72},
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-42,72},{-30,60}},
          lineColor={0,140,72},
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-22,66},{-10,54}},
          lineColor={0,140,72},
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-28,52},{-16,40}},
          lineColor={217,67,180},
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-8,46},{4,34}},
          lineColor={0,140,72},
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{26,60},{38,48}},
          lineColor={0,140,72},
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{14,44},{26,32}},
          lineColor={0,140,72},
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{44,44},{56,32}},
          lineColor={0,140,72},
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{62,46},{74,34}},
          lineColor={0,140,72},
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{48,56},{60,44}},
          lineColor={217,67,180},
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{28,46},{40,34}},
          lineColor={217,67,180},
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{12,66},{24,54}},
          lineColor={217,67,180},
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{32,72},{44,60}},
          lineColor={0,140,72},
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{14,82},{26,70}},
          lineColor={0,140,72},
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{0,84},{12,72}},
          lineColor={0,140,72},
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-14,88},{-2,76}},
          lineColor={217,67,180},
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-28,84},{-16,72}},
          lineColor={0,140,72},
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-42,58},{-30,46}},
          lineColor={0,140,72},
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-58,76},{-46,64}},
          lineColor={217,67,180},
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-60,-44},{-48,-56}},
          lineColor={0,140,72},
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-76,-32},{-64,-44}},
          lineColor={217,67,180},
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-50,-32},{-38,-44}},
          lineColor={0,140,72},
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-44,-48},{-32,-60}},
          lineColor={0,140,72},
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-44,-62},{-32,-74}},
          lineColor={217,67,180},
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-30,-68},{-18,-80}},
          lineColor={0,140,72},
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-24,-54},{-12,-66}},
          lineColor={0,140,72},
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-30,-36},{-18,-48}},
          lineColor={217,67,180},
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-16,-32},{-4,-44}},
          lineColor={0,140,72},
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-2,-36},{10,-48}},
          lineColor={0,140,72},
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{12,-38},{24,-50}},
          lineColor={0,140,72},
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{10,-54},{22,-66}},
          lineColor={217,67,180},
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-10,-74},{2,-86}},
          lineColor={0,140,72},
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{12,-76},{24,-88}},
          lineColor={217,67,180},
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{24,-60},{36,-72}},
          lineColor={0,140,72},
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{30,-48},{42,-60}},
          lineColor={0,140,72},
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{26,-74},{38,-86}},
          lineColor={0,140,72},
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{42,-76},{54,-88}},
          lineColor={0,140,72},
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{46,-64},{58,-76}},
          lineColor={0,140,72},
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{60,-74},{72,-86}},
          lineColor={217,67,180},
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid)}), Documentation(revisions="<html>
<ul>
  <li>
  January 12, 2021, by Mirko Engelpracht:<br/>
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
end MultiVLEWPairCell_N2;
