within TransHeat.WillBeRemoved;
package PressureDrop "Package containing models for pressure drop calculation"
  extends Internals.ClassTypes.ModelPackage;
  package BaseClasses "Package containing partial models for pressure drop"
    extends Internals.ClassTypes.PartialPackage;
    partial model PartialGasPressureDrop
      "Base model for pressure drop in gas cells"

      //
      // Definition of parameters
      //
      parameter Boolean computeTransportProperties = false
        "= true, if transport properties are required and must be calculated"
        annotation (Dialog(tab="General",group="Fluid properties"));

    protected
      outer parameter GasCellGeometry cellGeometry "Cell geometry record";

      //
      // Definition of variables
      //
    public
      Modelica.SIunits.Pressure pressureDrop
        "Pressure drop for cell";

      annotation (Icon(graphics={Ellipse(
              extent={{100,100},{-100,-100}},
              lineColor={0,0,0},
              fillColor={150,225,102},
              fillPattern=FillPattern.Solid), Text(
              extent={{-80,60},{80,-60}},
              lineColor={0,0,0},
              fillColor={150,225,102},
              fillPattern=FillPattern.Solid,
              textString="p")}));
    end PartialGasPressureDrop;

    partial model PartialLiquidPressureDrop
      "Base model for pressure drop in liquid cells"

      //
      // Definition of parameters
      //
      parameter Boolean computeTransportProperties = false
        "= true, if transport properties are required and must be calculated"
        annotation (Dialog(tab="General",group="Fluid properties"));

    protected
      outer parameter LiquidCellGeometry cellGeometry "Cell geometry record";

      //
      // Definition of variables
      //
    public
      Modelica.SIunits.Pressure pressureDrop
        "Pressure drop for cell";

    protected
      outer TILMedia.Internals.PropertyRecord properties
        "Property record";

      outer Modelica.SIunits.MassFlowRate mdotHydraulic
        "Hydraulic mass flow rate";

      annotation (Icon(graphics={Ellipse(
              extent={{100,100},{-100,-100}},
              lineColor={0,0,0},
              fillColor={150,225,102},
              fillPattern=FillPattern.Solid), Text(
              extent={{-80,60},{80,-60}},
              lineColor={0,0,0},
              fillColor={150,225,102},
              fillPattern=FillPattern.Solid,
              textString="p")}));
    end PartialLiquidPressureDrop;

    partial model PartialVLEPressureDrop
      "Base model for pressure drop in VLE cells"

      //
      // Definition of parameters
      //
      parameter Boolean computeTransportProperties = false
        "= true, if transport properties are required and must be calculated"
        annotation (Dialog(tab="General",group="Fluid properties"));

    protected
      outer parameter VLECellGeometry cellGeometry "Cell geometry record";

      //
      // Definition of variables
      //
    public
      Modelica.SIunits.Pressure pressureDrop
        "Pressure drop for cell";

    protected
      outer TILMedia.Internals.PropertyRecord properties
        "Property record";

      outer Modelica.SIunits.MassFlowRate mdotHydraulic
        "Hydraulic mass flow rate";

      annotation (Icon(graphics={Ellipse(
              extent={{100,100},{-100,-100}},
              lineColor={0,0,0},
              fillColor={150,225,102},
              fillPattern=FillPattern.Solid), Text(
              extent={{-80,60},{80,-60}},
              lineColor={0,0,0},
              fillColor={150,225,102},
              fillPattern=FillPattern.Solid,
              textString="p")}));
    end PartialVLEPressureDrop;
  end BaseClasses;

  package Gas "Package containing pressure drop models for gas cell"
    extends Internals.ClassTypes.ModelPackage;
    model ZeroPressureDrop
      "Gas cell | Zero pressure drop (e.g. 0 Pa)"
      extends BaseClasses.PartialGasPressureDrop(
        final computeTransportProperties=false);

    equation
      pressureDrop = 0.0
        "No pressure drop";

    end ZeroPressureDrop;

    model ConstantResistanceCoefficient
      "Gas cell | Constant resistance coefficient for pressure drop calculation"
      extends BaseClasses.PartialGasPressureDrop(
        final computeTransportProperties=false);

      //
      // Definition of parameters
      //
      parameter Real zeta(unit="1") = 1
        "Resistance coefficient for pressure drop calculation"
        annotation (Dialog(tab="General",group="Pressure drop"));

      //
      // Definition of variables
      //
      outer Modelica.SIunits.MassFlowRate m_flow_hydraulic
        "Hydraulic mass flow rate used for pressure drop calculations";
      outer TILMedia.Internals.PropertyRecord properties
        "Gas property record";

    equation
      pressureDrop = 1/2 * zeta * 1/(properties.d*
        cellGeometry.hydraulicCrossSectionalArea^2)*m_flow_hydraulic^2
        "Pressure drop is a function of resistance coefficient";

    end ConstantResistanceCoefficient;

    model ConstantResistanceCoefficient_VDI
      "Gas cell | Constant resistance coefficient for pressure drop calculation according to VDI heat atlas"
      extends BaseClasses.PartialGasPressureDrop(
        final computeTransportProperties=false);

      //
      // Definition of parameters
      //
      parameter Real zeta(unit="1") = 1
        "Resistance coefficient for pressure drop calculation"
        annotation (Dialog(tab="General",group="Pressure drop"));

      //
      // Definition of variables
      //
      outer Modelica.SIunits.MassFlowRate m_flow_hydraulic
        "Hydraulic mass flow rate used for pressure drop calculations";
      outer TILMedia.Internals.PropertyRecord properties
        "Gas property record";

    equation
      pressureDrop = (cellGeometry.length/cellGeometry.hydraulicDiameter) /
        (2*properties.d*cellGeometry.hydraulicCrossSectionalArea^2) *
        zeta*TIL.Utilities.Numerics.squareFunction(m_flow_hydraulic)
        "Pressure drop is a function of resistance coefficient";

    end ConstantResistanceCoefficient_VDI;
  end Gas;

  package Liquid "Package containing pressure drop models for liquid cell"
    extends Internals.ClassTypes.ModelPackage;
    model ZeroPressureDrop
      "Liquid Cell | Zero pressure drop (e.g. 0 Pa)"
      extends BaseClasses.PartialLiquidPressureDrop(
        final computeTransportProperties=false);

    equation
      pressureDrop = 0.0
        "No pressure drop";

    end ZeroPressureDrop;
  end Liquid;

  package VLE "Package containing pressure drop models for VLE cell"
    extends Internals.ClassTypes.ModelPackage;
    model ZeroPressureDrop "VLE Cell | Zero pressure drop (e.g. 0 Pa)"
      extends BaseClasses.PartialLiquidPressureDrop(
        final computeTransportProperties=false);

    equation
      pressureDrop = 0.0
        "No pressure drop";

    end ZeroPressureDrop;
  end VLE;
end PressureDrop;
