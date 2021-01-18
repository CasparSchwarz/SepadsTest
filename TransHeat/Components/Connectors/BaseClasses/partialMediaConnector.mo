within TransHeat.Components.Connectors.BaseClasses;
partial connector partialMediaConnector "Base model for all media ports"

  //
  // Definition of parameters
  //
  parameter Integer no_components = 1
    "Number of components"
    annotation (Dialog(tab="General", group="Medium"),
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
  // Definition of connector variables
  //
public
  Modelica.SIunits.AbsolutePressure p
    "Thermodynamic pressure in the connection point";

  flow Modelica.SIunits.MassFlowRate m_flow
    "Mass flow rate from the connection point into the component";

  stream Modelica.SIunits.SpecificEnthalpy h_outflow
    "Specific thermodynamic enthalpy close to the connection point if m_flow < 0";
  stream Modelica.SIunits.MassFraction xi_outflow[no_components - 1]
    "Independent mass fractions m_i/m close to the connection point if m_flow < 0";

end partialMediaConnector;
