within TransHeat.Components.Cells.ModelicaMediaLibrary;
model liquidTest
  "Base model for all cell models using liquid fluids (i.e., incompressible fluids)"
  extends BaseClasses.partialFluidCell(
    state_phxi=true,
    final steadyStateIndependentMass=true,
    redeclare final Connectors.ModelicaMediaLibrary.LiquidPort_a port_a,
    redeclare final Connectors.ModelicaMediaLibrary.LiquidPort_b port_b);

  //
  // Definition of parameters Modelica.Media.Water.ConstantPropertyLiquidWater
  //
  replaceable package Medium = Modelica.Media.Water.WaterIF97_ph
    constrainedby Modelica.Media.Interfaces.PartialMedium
    "Liquid media (i.e., incompressible fluid)"
    annotation (Dialog(tab = "Media", group = "Media Model"),
                choicesAllMatching=true,
                Evaluate=true,
                Hide=true);
//
   Medium.BaseProperties stateProperties(
    p(start=pInitial,stateSelect=StateSelect.prefer),
    h(start=hInitial,stateSelect=StateSelect.prefer),
    T(start=TInitial),
    d(start=999.0));
equation
  p=stateProperties.p;
  rho=stateProperties.d;
  h=stateProperties.h;
  T=stateProperties.T;

  //
  // Mass balance
  //
  if not steadyStateOverallMass then
    dmass_dtau = der(mass)
    "Angenommene Vereinfachungen";
  end if;

  //
  // Energy balance
  //
  if not steadyStateEnergy then
    if neglectTermVp then
     dU_dtau = der(U);
    else
     dU_dtau = der(U);
    end if;
  end if;

end liquidTest;
