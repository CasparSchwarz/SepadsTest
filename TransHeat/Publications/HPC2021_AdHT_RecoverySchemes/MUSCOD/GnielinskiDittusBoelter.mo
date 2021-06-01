within TransHeat.Publications.HPC2021_AdHT_RecoverySchemes.MUSCOD;
model GnielinskiDittusBoelter "Liquid heat exchanger | GnielinskiDittusBoelter"
  extends
    TransHeat.Components.HeatTransfers.BaseClasses.PartialExternalHeatTransferCoefficientLiquidTube(
     final calc_propertyRecord=true);

  //
  // Definition of parameters
  //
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

protected
  Real weightingFactor1=
    TransHeat.Internals.Numerics.smoothTransition_noEvent(Re, 2300, 100)
    "Transition factor for change between laminar and turbulent zone";
  Real weightingFactor2=
    TransHeat.Internals.Numerics.smoothTransition_noEvent(Re, 1e5, 100)
    "Transition factor for change between turbulent zones";

  Real zeta
    "Auxillary variable for Nusselt correlation of Gnielinski";

  Modelica.SIunits.NusseltNumber Nu_Gnielinski
    "Nusselt-Number according to Gnielinski";
  Modelica.SIunits.NusseltNumber Nu_DittusBoelter
    "Nusselt-Number according to Dittus and Boelter";

  Modelica.SIunits.NusseltNumber Nu_aux
    "Nusselt-Number according to transition between laminar and turbulent flow";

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

  zeta = 1 / (0.79*Modelica.Math.log(max(Re,1e-12)) - 1.64)^2
    "Auxillary variable for Nusselt correlation of Gnielinski";
  Nu_Gnielinski = (zeta/8.0) * (Re-1000.0) * fluidProperties.Pr /
    (1 + 12.7*sqrt(zeta/8.0) * (fluidProperties.Pr^(2/3)-1))
    "Nusselt-Number according to Gnielinski";
  Nu_DittusBoelter = 0.023*max(Re,1e-12)^(4/5) * fluidProperties.Pr^(1/3)
    "Nusselt-Number according to Dittus and Boelter";

  Nu_aux = weightingFactor1*3.6568 + (1 - weightingFactor1)*Nu_Gnielinski
    "Nusselt-Number according to transition between laminar and turbulent flow";
  Nu = weightingFactor2*Nu_aux + (1 - weightingFactor2)*Nu_DittusBoelter
    "Nusselt-Number";

  //
  // Calculation of heat transfer coefficients
  //
  alpha = Nu*fluidProperties.lambda/cellGeometry.d_inner;
  alphaA = alpha*cellGeometry.innerHeatTransferArea;

  annotation (Documentation(revisions="<html>
<ul>
  <li>
  January 14, 2021, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
  <li>
  December 6, 2017, by Andrej Gibelhaus:<br/>
  Tidy up implementation and enhance documentation for publication of library.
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
end GnielinskiDittusBoelter;
