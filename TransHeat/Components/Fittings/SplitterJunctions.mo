within TransHeat.Components.Fittings;
package SplitterJunctions "Package containing splitter and junction models"
  extends Internals.ClassTypes.ComponentPackage;
  package BaseClasses "Package containing base models for splitter and junctions"
    extends Internals.ClassTypes.PartialPackage;
    partial model partialSplitterJunction
      "Spliter and junction model"

      //
      // Definition of parameters
      //
      parameter Integer no_ports_b = 2
        "Number of ports (i.e., port_b)"
        annotation (Dialog(tab="General", group="Port Setup"),
                    Evaluate=true,
                    HideResult=true);

      parameter Integer no_components = 1
        "Number of components"
        annotation (Dialog(tab="General", group="Medium Model"),
                    evaluate=true,
                    HideResult=true);

      //
      // Definition of constants
      //
    protected
      constant Internals.Types.MediaModel type_Media=
        Internals.Types.MediaModel.Modelica_VLE
        "Type required to check consistency of media models"
        annotation (HideResult=true);

      //
      // Connectors
      //
    public
      replaceable Connectors.BaseClasses.partialMediaConnector port_a(
        final  no_components=no_components) "Single port"
        annotation (Placement(transformation(extent={{50,-10},{70,10}})));
      replaceable Connectors.BaseClasses.partialMediaConnector[no_ports_b] port_b(
        each final no_components=no_components) "Multiple ports"
        annotation (Placement(transformation(extent={{-70,-10},{-50,10}})));

    equation
      //
      // Momentum balance
      //
      port_b.p = port_a.p * ones(no_ports_b)
        "Conservation of pressure";

      //
      // Mass balance
      //
      0 = port_a.m_flow + sum(port_b.m_flow)
        "Mass balance";

      //
      // Energy balance
      //
      port_b.h_outflow = inStream(port_a.h_outflow) * ones(no_ports_b)
        "Trivial equation: Flow direction A->B";

      port_a.h_outflow = sum({max(port_b[i].m_flow,1e-10) *
        inStream(port_b.h_outflow) for i in 1:no_ports_b}) /
        sum({max(port_b[i].m_flow,1e-10) for i in 1:no_ports_b})
        "Calculating mixing enthalpy: Flow direction B->A";

      //
      // Annotations
      //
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

  package ModelicaMediaLibrary
    "Package containing splitter and junction models using the Modelica.Media library"
    extends Internals.ClassTypes.ModelPackage;
    model VLESplitterJunction
      "Splitter and junction model for VLE fluids"
      extends BaseClasses.partialSplitterJunction(
        final type_Media=Internals.Types.MediaModel.Modelica_VLE,
        redeclare final Connectors.ModelicaMediaLibrary.VLEPort_a port_a(
          redeclare final package Medium = Medium),
        redeclare final Connectors.ModelicaMediaLibrary.VLEPort_b port_b(
          redeclare each final package Medium = Medium));

      //
      // Definition of parameters describing the medium
      //
      replaceable package Medium = Modelica.Media.Water.StandardWater
        constrainedby Modelica.Media.Interfaces.PartialMedium
        "Medium model"
        annotation (Dialog(tab="General", group="Medium Model"),
                    evaluate=true,
                    HideResult=true,
                    choicesAllMatching=true);

    end VLESplitterJunction;

    package Tester "Package containing test models"
      extends Internals.ClassTypes.ApplicationPackage;
      model test_VLESplitterJunction
        "Model to test splitter and junction model for VLE fluids"
        extends Modelica.Icons.Example;

        //
        // Definition of system information manager
        //

        //
        // Definition of models
        //
        VLESplitterJunction vLESplitterJunction_AB(no_ports_b=5)
          "Splitter and junction model for flow direction A->B"
          annotation (Placement(transformation(extent={{6,40},{-6,60}})));
        VLESplitterJunction vLESplitterJunction_BA(no_ports_b=5)
          "Splitter and junction mode for flow direction B->A"
          annotation (Placement(transformation(extent={{-6,-20},{6,-40}})));

        //
        // Definition of boundaries
        //
      protected
        Boundaries.ModelicaMediaLibrary.VLEBoundary
                                  vLeBoundary_AB_A(
          boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.Pressure,
          boundaryType_S=TransHeat.Internals.Types.BoundaryStream.SpecificEnthalpy,
          p=100000)
          "Boundar A for flow direction A->B"
          annotation (Placement(transformation(extent={{-50,40},{-30,60}})));
        Boundaries.ModelicaMediaLibrary.VLEBoundary
                                  vLeBoundary_AB_B[5](
          each boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.MassFlow,
          each boundaryType_S=TransHeat.Internals.Types.BoundaryStream.SpecificEnthalpy,
            each m_flow=0.001) "Boundar B for flow direction A->B"
          annotation (Placement(transformation(extent={{50,40},{30,60}})));

        Boundaries.ModelicaMediaLibrary.VLEBoundary
                                  vLeBoundary_BA_B(
          boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.Pressure,
          boundaryType_S=TransHeat.Internals.Types.BoundaryStream.SpecificEnthalpy,
          p=100000)
          "Boundar B for flow direction B->A"
          annotation (Placement(transformation(extent={{30,-40},{50,-20}})));
        Boundaries.ModelicaMediaLibrary.VLEBoundary
                                  vLeBoundary_BA_A[5](
          each boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.MassFlow,
          each boundaryType_S=TransHeat.Internals.Types.BoundaryStream.SpecificEnthalpy,
          each m_flow=-0.001,
          h={100e3,200e3,300e3,400e3,500e3}) "Boundar A for flow direction B->A"
          annotation (Placement(transformation(extent={{-50,-40},{-30,-20}})));

      equation
        //
        // Connections
        //
        connect(vLeBoundary_AB_B.port, vLESplitterJunction_AB.port_b) annotation (
            Line(
            points={{40,50},{6,50}},
            color={0,140,72},
            thickness=1));
        connect(vLESplitterJunction_AB.port_a, vLeBoundary_AB_A.port) annotation (
            Line(
            points={{-6,50},{-40,50}},
            color={0,140,72},
            thickness=1));
        connect(vLeBoundary_BA_A.port, vLESplitterJunction_BA.port_b) annotation (
            Line(
            points={{-40,-30},{-6,-30}},
            color={0,140,72},
            thickness=1));
        connect(vLeBoundary_BA_B.port, vLESplitterJunction_BA.port_a) annotation (
            Line(
            points={{40,-30},{6,-30}},
            color={0,140,72},
            thickness=1));

        //
        // Annotations
        //
        annotation (experiment(StopTime=500));
      end test_VLESplitterJunction;
    end Tester;
  end ModelicaMediaLibrary;

  package TILMediaLibrary
    "Package containing splitter and junction models using the TILMedia library"
    extends Internals.ClassTypes.ModelPackage;
    model VLESplitterJunction
      "Splitter and junction model for VLE fluids"
      extends BaseClasses.partialSplitterJunction(
        final type_Media=Internals.Types.MediaModel.TIL_VLE,
        redeclare final Connectors.TILMediaLibrary.VLEPort_a port_a(final
            vleFluidType=vleFluidType),
        redeclare final Connectors.TILMediaLibrary.VLEPort_b port_b(each final
            vleFluidType=vleFluidType));

      //
      // Definition of parameters describing the medium
      //
      replaceable parameter TILMedia.VLEFluidTypes.TILMedia_Water vleFluidType
        constrainedby TILMedia.VLEFluidTypes.BaseVLEFluid
        "Medium model"
        annotation (Dialog(tab="General", group="Medium Model"),
                    evaluate=true,
                    HideResult=true,
                    choicesAllMatching=true);

    end VLESplitterJunction;

    package Tester "Package containing test models"
      extends Internals.ClassTypes.ApplicationPackage;
      model test_VLESplitterJunction
        "Model to test splitter and junction model for VLE fluids"
        extends Modelica.Icons.Example;

        //
        // Definition of system information manager
        //

        //
        // Definition of models
        //
        VLESplitterJunction vLESplitterJunction_AB(no_ports_b=5)
          "Splitter and junction model for flow direction A->B"
          annotation (Placement(transformation(extent={{6,40},{-6,60}})));
        VLESplitterJunction vLESplitterJunction_BA(no_ports_b=5)
          "Splitter and junction mode for flow direction B->A"
          annotation (Placement(transformation(extent={{-6,-20},{6,-40}})));

        //
        // Definition of boundaries
        //
      protected
        Boundaries.TILMediaLibrary.VLEBoundary
                                  vLeBoundary_AB_A(
          boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.Pressure,
          boundaryType_S=TransHeat.Internals.Types.BoundaryStream.SpecificEnthalpy,
          p=100000)
          "Boundar A for flow direction A->B"
          annotation (Placement(transformation(extent={{-50,40},{-30,60}})));
        Boundaries.TILMediaLibrary.VLEBoundary
                                  vLeBoundary_AB_B[5](
          each boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.MassFlow,
          each boundaryType_S=TransHeat.Internals.Types.BoundaryStream.SpecificEnthalpy,
            each m_flow=0.001) "Boundar B for flow direction A->B"
          annotation (Placement(transformation(extent={{50,40},{30,60}})));

        Boundaries.TILMediaLibrary.VLEBoundary
                                  vLeBoundary_BA_B(
          boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.Pressure,
          boundaryType_S=TransHeat.Internals.Types.BoundaryStream.SpecificEnthalpy,
          p=100000)
          "Boundar B for flow direction B->A"
          annotation (Placement(transformation(extent={{30,-40},{50,-20}})));
        Boundaries.TILMediaLibrary.VLEBoundary
                                  vLeBoundary_BA_A[5](
          each boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.MassFlow,
          each boundaryType_S=TransHeat.Internals.Types.BoundaryStream.SpecificEnthalpy,
          each m_flow=-0.001,
          h={100e3,200e3,300e3,400e3,500e3}) "Boundar A for flow direction B->A"
          annotation (Placement(transformation(extent={{-50,-40},{-30,-20}})));

      equation
        //
        // Connections
        //
        connect(vLeBoundary_AB_B.port, vLESplitterJunction_AB.port_b) annotation (
            Line(
            points={{40,50},{6,50}},
            color={0,140,72},
            thickness=1));
        connect(vLESplitterJunction_AB.port_a, vLeBoundary_AB_A.port) annotation (
            Line(
            points={{-6,50},{-40,50}},
            color={0,140,72},
            thickness=1));
        connect(vLeBoundary_BA_A.port, vLESplitterJunction_BA.port_b) annotation (
            Line(
            points={{-40,-30},{-6,-30}},
            color={0,140,72},
            thickness=1));
        connect(vLeBoundary_BA_B.port, vLESplitterJunction_BA.port_a) annotation (
            Line(
            points={{40,-30},{6,-30}},
            color={0,140,72},
            thickness=1));

        //
        // Annotations
        //
        annotation (experiment(StopTime=500));
      end test_VLESplitterJunction;
    end Tester;
  end TILMediaLibrary;
end SplitterJunctions;
