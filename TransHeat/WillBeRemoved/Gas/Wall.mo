within TransHeat.WillBeRemoved.Gas;
package Wall "Heat transfer models for wall"
  extends Internals.ClassTypes.ModelPackage;
  model ConstantR
    "Liquid heat exchanger wall | Constant heat transfer resistance of entire wall"
    extends
      Components.HeatExchangers.TransportPhenomena.BaseClasses.PartialWallHeatTransfer(
        final usekState=false);

    //
    // Definition of parameters
    //
    parameter Modelica.SIunits.ThermalResistance constantR = 25
      "Constant value for R for one wall cell and whole direction"
      annotation(Dialog(tab="General",group="Heat Transfer"));

  equation
    k_PortCenter = 1/(constantR/2) *
      cellGeometry.volume/(tubeGeometry.wallVolume)
      "Calculation of heat transfer coefficient: From heat port (e.g. S or W) to cell center";
    k_CenterPort = 1/(constantR/2) *
      cellGeometry.volume/(tubeGeometry.wallVolume)
      "Calculation of heat transfer coefficient: From cell center to heat port (e.g. N or E)";

  end ConstantR;

  model LambdaPlain_GeometryBased
    "Liquid heat exchanger wall | Geometry-based heat transfer coefficient for plain heat flow"
    extends
      Components.HeatExchangers.TransportPhenomena.BaseClasses.PartialWallHeatTransfer(
        final usekState=false);

    //
    // Definition of parameters
    //
    final parameter Modelica.SIunits.Length thickness = cellGeometry.length_WE
      "Thickness of plain wall"
      annotation (Dialog(tab="General",group="Geometry"));
    final parameter Modelica.SIunits.Area crossSectionalArea=
      tubeGeometry.wallCrossSectionalArea
      "Cross-sectional area for heat flow calculation"
      annotation (Dialog(tab="General",group="Geometry"));

  equation
    k_PortCenter = properties.lambda*crossSectionalArea/(thickness/2)
      "Calculation of heat transfer coefficient: From heat port (e.g. S or W) to cell center";
    k_CenterPort = properties.lambda*crossSectionalArea/(thickness/2)
      "Calculation of heat transfer coefficient: From cell center to heat port (e.g. N or E)";

  end LambdaPlain_GeometryBased;

  model LambdaCircular_GeometryBased
    "Liquid heat exchanger wall | Geometry-based heat transfer coefficient for circular heat flow"
    extends
      Components.HeatExchangers.TransportPhenomena.BaseClasses.PartialWallHeatTransfer(
        final usekState=false);

    //
    // Definition of parameters
    //
    final parameter Modelica.SIunits.Diameter d_inner = tubeGeometry.d_inner
      "Inner diameter of tube"
      annotation (Dialog(tab="General",group="Geometry"));
    final parameter Modelica.SIunits.Diameter d_outer = tubeGeometry.d_outer
      "Outer diameter of tube"
      annotation (Dialog(tab="General",group="Geometry"));

  protected
    final parameter Modelica.SIunits.Diameter d_center = (d_inner+d_outer)/2
      "Center diameter of tube"
      annotation (Dialog(tab="General",group="Geometry"));

  equation
    k_PortCenter = Modelica.Constants.pi*cellGeometry.length_NS /
      (1/(2*properties.lambda) * Modelica.Math.log(d_center/d_inner))
      "Calculation of heat transfer coefficient: From heat port (e.g. S or W) to cell center";
    k_CenterPort = Modelica.Constants.pi*cellGeometry.length_NS /
      (1/(2*properties.lambda) * Modelica.Math.log(d_outer/d_center))
      "Calculation of heat transfer coefficient: From cell center to heat port (e.g. N or E)";

  end LambdaCircular_GeometryBased;
end Wall;
