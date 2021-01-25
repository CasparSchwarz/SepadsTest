within TransHeat.Components.HeatExchangers;
package TransportPhenomena
  "Package containing models for different transport phenomena of tubes"
  extends Internals.ClassTypes.ModelPackage;
  package BaseClasses "Package containing base classes"
    extends Internals.ClassTypes.PartialPackage;
    partial model partialHeatTransferCoefficient
      "Base model for all models calculating heat transfer coefficients of liquid heat exchangers"

      //
      // Definition of general parameters
      //
      parameter Integer no_cells_liquid(min=2)=2
        "Discretization number of liquid cells"
        annotation (Dialog(tab="General", group="Heat Transfer Correlation"),
                    Evaluate=true,
                    HideResult=true);
      parameter Boolean calc_propertyRecord = false
        "= true, if property record is required"
        annotation (Dialog(tab="General", group="Heat Transfer Correlation"),
                    Evaluate=true,
                    HideResult = true);

      //
      // Definition of inputs
      //
      input PropertyRecord.geometricProperties cellGeometry
        "Record containing geometric data of liquid heat exchanger"
        annotation (Dialog(tab="General", group="Inputs"));
      input Components.Cells.TransportPhenomena.PropertyRecord.FluidCellProperties
        fluidProperties
        "Record containing fluid properties"
        annotation (Dialog(tab = "General", group = "Inputs"));

      //
      // Definition of connectors
      //
      Modelica.Blocks.Interfaces.RealOutput alphaA(final unit="W/K")
        "Heat transfer coefficient"
        annotation (Placement(transformation(extent={{56,-10},{76,10}})));

      //
      // Annotations
      //
      annotation (Icon(coordinateSystem(preserveAspectRatio=false, extent={{-60,-60},{
                60,60}}), graphics={
                                 Ellipse(
              extent={{60,60},{-60,-60}},
              lineColor={0,0,0},
              fillColor={238,46,47},
              fillPattern=FillPattern.Solid), Text(
              extent={{-60,30},{60,-30}},
              lineColor={0,0,0},
              fillColor={238,46,47},
              fillPattern=FillPattern.Solid,
              textString="kA")}), Diagram(coordinateSystem(preserveAspectRatio=false,
              extent={{-60,-60},{60,60}})));
    end partialHeatTransferCoefficient;

    partial model PartialPressureDrop
      "Base model for pressure drops"

      //
      // Definition of general parameters
      //
      parameter Integer no_cells_liquid(min=2)=2
        "Discretization number of liquid cells"
        annotation (Dialog(tab="General", group="Heat Transfer Correlation"),
                    Evaluate=true,
                    HideResult=true);
      parameter Boolean calc_propertyRecord = false
        "= true, if property record is required"
        annotation (Dialog(tab="General", group="Pressure Drop Correlation"),
                    Evaluate=true,
                    HideResult = true);

      //
      // Definition of inputs
      //
      input PropertyRecord.geometricProperties cellGeometry
        "Record containing geometric data of liquid heat exchanger"
        annotation (Dialog(tab="General", group="Inputs"));
      input Components.Cells.TransportPhenomena.PropertyRecord.FluidCellProperties
        fluidProperties
        "Record containing fluid properties"
        annotation (Dialog(tab = "General", group = "Inputs"));
      input Modelica.SIunits.MassFlowRate m_flow
        "Mass flow of fluid"
        annotation (Dialog(tab = "General", group = "Inputs"));

      //
      // Definition of connectors
      //
      output Modelica.SIunits.PressureDifference pressureDrop
        "Calculated pressure drop";

      //
      // Annotations
      //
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
    end PartialPressureDrop;
  end BaseClasses;

  package PropertyRecord
    "Package containing property records for models of transport phenomena"
    extends Internals.ClassTypes.RecordPackage;
    record geometricProperties
      "Record containing all relevant geometric properties to calculate pressure
   losses and heat transfer coefficients of a liquid heat exchanger"
      extends Internals.ClassTypes.Record;

      parameter Modelica.SIunits.Length roughness = 7.5e-7
        "Roughness of heat exchanger tube";

      parameter Modelica.SIunits.Diameter d_inner = 0.01
        "Inner diameter of circular tube";

      parameter Modelica.SIunits.Length length = 1
        "Total length of circular tube";
      parameter Modelica.SIunits.Length length_heatTransfer = length
        "Length of circular tube available for heat transfer on liquid-side and 
     for wall N-S direction";

      parameter Modelica.SIunits.Area innerCrossSectionalArea=
        Modelica.Constants.pi/4 * d_inner^2
        "Inner cross sectional area (e.g., used for pressure drop calculation)";
      parameter Modelica.SIunits.Area innerHeatTransferArea=
        Modelica.Constants.pi * d_inner * length_heatTransfer
        "Inner heat transfer area";

    end geometricProperties;
  end PropertyRecord;

  package HeatTransfer "Package containing models for heat transfer of tubes"
    extends Internals.ClassTypes.ModelPackage;
    package Liquid "Heat transfer models for tube-side"
      extends Internals.ClassTypes.ModelPackage;
      model ConstantAlpha
        "Liquid heat exchanger | Constant alpha for each cell"
        extends BaseClasses.partialHeatTransferCoefficient(
            final calc_propertyRecord = false);

        //
        // Definition of parameters
        //
        parameter Modelica.SIunits.CoefficientOfHeatTransfer constantAlpha = 25
          "Constant value for alpha"
          annotation (Dialog(tab="General",group="Heat Transfer Correlation"));

      equation
        alphaA = constantAlpha*cellGeometry.innerHeatTransferArea;

      end ConstantAlpha;

      model ConstantAlphaA
        "Liquid heat exchanger | Constant alphaA for each cell"
        extends BaseClasses.partialHeatTransferCoefficient(
            final calc_propertyRecord = false);

        //
        // Definition of parameters
        //
        parameter Modelica.SIunits.ThermalConductance constantAlphaA = 25
          "Constant value for alphaA for entire tube"
          annotation (Dialog(tab="General",group="Heat Transfer Correlation"));

      equation
        alphaA = constantAlphaA/no_cells_liquid
          "Correct value according to discretization number";

      end ConstantAlphaA;

      model SiederTate
        "Liquid heat exchanger | Sieder-Tate correlation"
        extends BaseClasses.partialHeatTransferCoefficient(
            final calc_propertyRecord = true);

        //
        // Definition of parameters
        //
        parameter Real SiederTateConstant = 0.027
          "Sieder-Tate constant"
          annotation (Dialog(tab="General",group="Heat Transfer Correlation"));
        parameter Boolean use_portA = true
          " = true, if port A is used for hydraulic mass flow rate; otherwise, port B
    is used"
          annotation (Dialog(tab="General",group="Heat Transfer Correlation"));

        //
        // Definition of variables
        //
        Modelica.SIunits.ReynoldsNumber Re
          "Reynolds-Number";
        Modelica.SIunits.NusseltNumber Nu
          "Nusselt-Number";

        Modelica.SIunits.CoefficientOfHeatTransfer alpha
          "Heat tranfer coefficient";

      equation
        //
        // Calculation of characteristic numbers
        //
        if use_portA then
          Re = abs(fluidProperties.m_flow_portA) /
            cellGeometry.innerCrossSectionalArea*cellGeometry.d_inner /
            fluidProperties.eta
            "Reynolds-Number";

        else
          Re = abs(fluidProperties.m_flow_portB) /
            cellGeometry.innerCrossSectionalArea*cellGeometry.d_inner /
            fluidProperties.eta
            "Reynolds-Number";

        end if;

        Nu = SiederTateConstant*max(Re,1e-12)^0.8 * fluidProperties.Pr^(1/3)
          "Nusselt-Number";

        //
        // Calculation of heat transfer coefficients
        //
        alpha = Nu*fluidProperties.lambda/cellGeometry.d_inner;
        alphaA = alpha*cellGeometry.innerHeatTransferArea;

      end SiederTate;

      model Schmidt
        "Liquid heat exchanger | Schmidt-Korrelation"
        extends BaseClasses.partialHeatTransferCoefficient(
            final calc_propertyRecord = true);

        //
        // Definition of parameters
        //
        parameter Modelica.SIunits.Diameter coilDiameter=0.05
          "Diameter of tube coil"
          annotation (Dialog(tab="General",group="Heat Transfer Correlation"));
        parameter Boolean use_portA = true
          " = true, if port A is used for hydraulic mass flow rate; otherwise, port B
    is used"
          annotation (Dialog(tab="General",group="Heat Transfer Correlation"));

        //
        // Definition of variables
        //
        Real zeta
          "Resistance coefficient";

        Modelica.SIunits.ReynoldsNumber Re
          "Reynolds-Number";
        Modelica.SIunits.NusseltNumber Nu
          "Nusselt-Number";

        Modelica.SIunits.CoefficientOfHeatTransfer alpha
          "Heat tranfer coefficient";

      equation
        //
        // Calculation of characteristic numbers
        //
        if use_portA then
          Re = abs(fluidProperties.m_flow_portA) /
            cellGeometry.innerCrossSectionalArea*cellGeometry.d_inner /
            fluidProperties.eta
            "Reynolds-Number";

        else
          Re = abs(fluidProperties.m_flow_portB) /
            cellGeometry.innerCrossSectionalArea*cellGeometry.d_inner /
            fluidProperties.eta
            "Reynolds-Number";

        end if;

        Nu = (zeta/8*max(Re,1e-12)*fluidProperties.Pr) /
          (1 + 12.7*sqrt(abs(zeta/8))*(fluidProperties.Pr^(2/3) - 1));
        zeta = 0.3164/max(Re,1e-12)^0.25+0.03 *
          (cellGeometry.d_inner/coilDiameter)^0.5;

        //
        // Calculation of heat transfer coefficients
        //
        alpha = Nu*fluidProperties.lambda/cellGeometry.d_inner;
        alphaA = alpha*cellGeometry.innerHeatTransferArea;

      end Schmidt;
    end Liquid;
  end HeatTransfer;

  package PressureDrop "Package containing models for pressure drop of tubes"
    extends Internals.ClassTypes.ModelPackage;
    package Liquid
      "Package containing pressure drop models for liquid heat exchangers"
      extends Internals.ClassTypes.ModelPackage;
      model ZeroPressureDrop
        "Liquid heat exchanger | Zero pressure drop (i.e., 0 Pa)"
        extends BaseClasses.PartialPressureDrop(
            final calc_propertyRecord=false);

      equation
        pressureDrop = 0
          "No pressure drop";

      end ZeroPressureDrop;

      model ConstantZeta
        "Liquid heat exchanger | Constant resistance (i.e., zeta)"
        extends BaseClasses.PartialPressureDrop(
            final calc_propertyRecord = true);

        //
        // Definition of parameters
        //
        parameter Real zeta(unit="1") = 1
          "Constant zeta"
          annotation (Dialog(tab="General", group="Pressure Drop Correlation"));

      equation
        //
        // Calculation of pressure drop
        //
        pressureDrop = zeta / (2 * no_cells_liquid * fluidProperties.rho *
          cellGeometry.innerCrossSectionalArea^2) *
          TransHeat.Internals.Numerics.squareFunction_noEvent(m_flow, 1e-4)
          "Correct zeta according to number of cells";

      end ConstantZeta;

      model Konakov
        "Liquid heat exchanger | Konakov correlation"
        extends BaseClasses.PartialPressureDrop(
            final calc_propertyRecord = true);

        //
        // Definition of variables
        //
        Modelica.SIunits.Velocity v
          "Velocity";
        Modelica.SIunits.ReynoldsNumber Re
          "Reynolds-Number";
        Real lambda
          "Pipe friction number";

      protected
        Real weightingFactor=
          TransHeat.Internals.Numerics.smoothTransition_noEvent(Re, 2300, 100)
          "Transition factor for change between laminar and turbulent zone";

      equation
        //
        // Calculation of characteristic numbers
        //
        v = m_flow / (fluidProperties.rho * cellGeometry.innerCrossSectionalArea)
          "Velocity of fluid";

        Re = abs(v) * cellGeometry.d_inner / fluidProperties.eta * fluidProperties.rho
          "Reynolds number of fluid";

        lambda = weightingFactor * 64 / max(Re,1e-12) +
          (1-weightingFactor) / (1.8 * Modelica.Math.log10(max(Re,1e-12)) - 1.5)^2
          "Friction number of pipe";

        //
        // Calculation of pressure drop
        //
        pressureDrop = lambda / cellGeometry.d_inner * cellGeometry.length *
          fluidProperties.rho /2 *
          TransHeat.Internals.Numerics.squareFunction_noEvent(v, 0.001)
          "Pressure drop according to Konakov correlation";

      end Konakov;
    end Liquid;
  end PressureDrop;
end TransportPhenomena;
