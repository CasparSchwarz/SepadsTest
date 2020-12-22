within TransHeat.WillBeRemoved.C_old.Connectors.Converter;
model BinaryVLEToVLEPorts "This model changes binary VLE ports with 1 component
  per port to VLE ports with 1 component per port"

  //
  // Definition of parameters
  //
  parameter Integer no_components = 2
    "Number of components"
    annotation(Dialog(tab = "General", group = "Mixture"));

  parameter TILMedia.VLEFluidTypes.BaseVLEFluid[no_components]
    vleTypes = {sim.vleFluidType1, sim.vleFluidType2}
    "VLE types"
    annotation(Dialog(tab = "General", group = "Mixture"));

  //
  // Definition of system information manager
  //
protected
  outer TIL.SystemInformationManager sim
    "System information manager"
     annotation(Placement(transformation(extent={{80,80},{100,100}},
                                                                   rotation=0)));

  //
  // Definition of connectors
  //
public
  BinaryVLEPort[no_components] binaryVLEPorts(
    each final no_components=1)
    "Binary VLE ports"
    annotation (Placement(transformation(extent={{-110,-10},{-90,10}})));

  TIL.Connectors.VLEFluidPort[no_components] VLEPorts(
    final vleFluidType=vleTypes,
    each final h_limit=-1e6)
    "VLE port1"
    annotation (Placement(transformation(extent={{90,-10},{110,10}})));

equation
  for i in 1:no_components loop
    //
    // Momentum balances
    //
    0 = binaryVLEPorts[i].p - VLEPorts[i].p
      "No pressure drop";

    //
    // Energy balances
    //
    binaryVLEPorts[i].h_outflow = inStream(VLEPorts[i].h_outflow)
      "No change of energy";
    VLEPorts[i].h_outflow = inStream(binaryVLEPorts[i].h_outflow)
      "No change of energy";

    //
    // Mass balances
    //
    0 = binaryVLEPorts[i].m_flow + VLEPorts[i].m_flow
      "No change of mass";

    binaryVLEPorts[i].xi_outflow = inStream(VLEPorts[i].xi_outflow)
      "No change of transported substandes";
    VLEPorts[i].xi_outflow = inStream(binaryVLEPorts[i].xi_outflow)
      "No change of transported substandes";

  end for;

  //
  // Annotations
  //
  annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
        Rectangle(
          extent={{-100,60},{100,-60}},
          lineColor={0,0,0},
          fillColor={215,215,215},
          fillPattern=FillPattern.Sphere),
        Line(
          points={{82,0},{-80,0}},
          color={0,0,0},
          arrow={Arrow.Filled,Arrow.Filled},
          thickness=1)}),                                        Diagram(
        coordinateSystem(preserveAspectRatio=false)));
end BinaryVLEToVLEPorts;
