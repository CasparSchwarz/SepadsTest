within TransHeat.Components.Fittings;
package SplitterJunctions "Package containing splitter and junction models"
  extends Internals.ClassTypes.ComponentPackage;
  package BaseClasses "Package containing base models for splitter and junctions"
    extends Internals.ClassTypes.PartialPackage;
    partial model partialSplitterJunction
      "Spliter and junction model for VLE fluids"

      //
      // Definition of parameters
      //
      parameter Integer n=2
        "Number of ports"
        annotation(Dialog(tab="General", group="General"));

      //
      // Definition of system information manager
      //
    protected
      outer TIL.SystemInformationManager sim
        "System information manager"
         annotation(Placement(transformation(extent={{40,80},{60,100}}, rotation=0)));

      annotation (Icon(coordinateSystem(preserveAspectRatio=false, extent={{-60,
                -100},{60,100}}),                                   graphics={
            Rectangle(
              extent={{-60,100},{60,-100}},
              lineColor={0,0,0},
              lineThickness=0.5,
              fillColor={255,255,255},
              fillPattern=FillPattern.Solid),
            Line(
              points={{-40,80},{-20,80}},
              color={0,0,0},
              thickness=0.5),
            Line(
              points={{-40,40},{-20,40}},
              color={0,0,0},
              thickness=0.5),
            Line(
              points={{-40,0},{-20,0}},
              color={0,0,0},
              thickness=0.5),
            Line(
              points={{-40,-80},{-20,-80}},
              color={0,0,0},
              thickness=0.5),
            Line(
              points={{-20,80},{20,0},{-20,-80}},
              color={0,0,0},
              thickness=0.5),
            Line(
              points={{20,0},{40,0}},
              color={0,0,0},
              thickness=0.5),
            Line(
              points={{-40,-40},{-20,-40}},
              color={0,0,0},
              thickness=0.5)}), Diagram(
            coordinateSystem(preserveAspectRatio=false, extent={{-60,-100},{60,100}})));
    end partialSplitterJunction;
  end BaseClasses;

  model VLESplitterJunction
    "Splitter and junction model for VLE fluids"
    extends BaseClasses.partialSplitterJunction;

    //
    // Definition of parameters
    //
    parameter TILMedia.VLEFluidTypes.BaseVLEFluid
      vleType = sim.vleFluidType1
      "VLE type"
      annotation(Dialog(tab = "SIM", group = "SIM"),choices(
                 choice = sim.liquidType1 "Liquid 1 as defined in SIM",
                 choice = sim.liquidType2 "Liquid 2 as defined in SIM",
                 choice = sim.liquidType3 "Liquid 3 as defined in SIM"));

    //
    // Definition of connectors
    //
    TIL.Connectors.VLEFluidPort vLeFluidPortB[n](
      each final vleFluidType = vleType,
      each final h_limit = -1e6)
      "VLE fluid ports B"
      annotation (Placement(transformation(extent={{-70,-10},{-50,10}})));
    TIL.Connectors.VLEFluidPort vLeFluidPortA(
      final vleFluidType = vleType,
      final h_limit = -1e6)
      "VLE port A"
      annotation (Placement(transformation(extent={{50,-10},{70,10}})));

  equation
    //
    // Momentum balance
    //
    vLeFluidPortB.p = vLeFluidPortA.p * ones(n)
      "Conservation of pressure";

    //
    // Mass balance
    //
    0 = vLeFluidPortA.m_flow + sum(vLeFluidPortB.m_flow)
      "Mass balance";

    //
    // Energy balance
    //
    vLeFluidPortB.h_outflow = inStream(vLeFluidPortA.h_outflow) * ones(n)
      "Trivial equation: flow direction A->B";

    0 = vLeFluidPortA.m_flow*vLeFluidPortA.h_outflow +
      vLeFluidPortB.m_flow*inStream(vLeFluidPortB.h_outflow)
      "Calculating mixing enthalpy: flow direction B->A";

  end VLESplitterJunction;

  package Tester "Package containing test models"
    extends Internals.ClassTypes.ApplicationPackage;
    model Test_VLESplitterJunction
      "Model to test splitter and junction model for VLE fluids"
      extends Modelica.Icons.Example;

      //
      // Definition of system information manager
      //
      inner TIL.SystemInformationManager sim(redeclare
          TILMedia.VLEFluidTypes.TILMedia_Water vleFluidType1)
        "System Information Manager"
        annotation (Placement(transformation(extent={{80,80},{100,100}})));

      //
      // Definition of models
      //
      VLESplitterJunction vLESplitterJunction_AB(
        n=5)
        "Splitter and junction model for flow direction A->B"
        annotation (Placement(transformation(extent={{6,40},{-6,60}})));
      VLESplitterJunction vLESplitterJunction_BA(
        n=5)
        "Splitter and junction mode for flow direction B->A"
        annotation (Placement(transformation(extent={{-6,-20},{6,-40}})));

      //
      // Definition of boundaries
      //
    protected
      WillBeRemoved.VLEBoundary vLeBoundary_AB_A(p=1e5)
        "Boundar A for flow direction A->B"
        annotation (Placement(transformation(extent={{-50,40},{-30,60}})));
      WillBeRemoved.VLEBoundary vLeBoundary_AB_B[5](each boundaryType=Internals.Types.Boundary.MassFlow,
          each m_flow=0.001) "Boundar B for flow direction A->B"
        annotation (Placement(transformation(extent={{50,40},{30,60}})));
      WillBeRemoved.VLEBoundary vLeBoundary_BA_B(p=1e5)
        "Boundar B for flow direction B->A"
        annotation (Placement(transformation(extent={{30,-40},{50,-20}})));
      WillBeRemoved.VLEBoundary vLeBoundary_BA_A[5](
        each boundaryType=Internals.Types.Boundary.MassFlow,
        each m_flow=-0.001,
        h={100e3,200e3,300e3,400e3,500e3}) "Boundar A for flow direction B->A"
        annotation (Placement(transformation(extent={{-50,-40},{-30,-20}})));

    equation
      //
      // Connections
      //
      connect(vLeBoundary_AB_A.port, vLESplitterJunction_AB.vLeFluidPortA)
        annotation (Line(
          points={{-40,50},{-6,50}},
          color={153,204,0},
          thickness=0.5));
      connect(vLESplitterJunction_AB.vLeFluidPortB, vLeBoundary_AB_B.port)
        annotation (Line(
          points={{6,50},{40,50}},
          color={153,204,0},
          thickness=0.5));
      connect(vLeBoundary_BA_B.port, vLESplitterJunction_BA.vLeFluidPortA)
        annotation (Line(
          points={{40,-30},{6,-30}},
          color={153,204,0},
          thickness=0.5));
      connect(vLESplitterJunction_BA.vLeFluidPortB, vLeBoundary_BA_A.port)
        annotation (Line(
          points={{-6,-30},{-40,-30}},
          color={153,204,0},
          thickness=0.5));

      //
      // Annotations
      //
      annotation (experiment(StopTime=500));
    end Test_VLESplitterJunction;
  end Tester;
end SplitterJunctions;
