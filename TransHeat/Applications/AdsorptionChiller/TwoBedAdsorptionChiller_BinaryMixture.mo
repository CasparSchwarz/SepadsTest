within TransHeat.Applications.AdsorptionChiller;
model TwoBedAdsorptionChiller_BinaryMixture
  "Model of a one-bed adsorption chiller using flap-valves for a binary mixture"

  //
  // Definition of parameters describing TIL media objects
  //
  final parameter Integer no_components = 2
    "Number of VLE components"
    annotation(Dialog(tab = "SIM", group = "General"));
  parameter Modelica.SIunits.MolarMass[no_components] M=
    {0.01801528, 0.04607}
    "Molar masses of all components"
    annotation(Dialog(tab="SIM", group="General"));
  replaceable model ActivityModel =
    Media.VLE.ActivityCoefficient.Wilson.ParametrizedModels.binaryMixture_AspenApproach_WaterEthanol
    annotation (Dialog(tab = "SIM", group = "General"),
                __Dymola_choicesAllMatching=true);

  parameter TILMedia.VLEFluidTypes.BaseVLEFluid
    vleType1 = sim.vleFluidType1
    "Component 1 within the adsorption chiller"
    annotation(Dialog(tab = "SIM", group = "Adsorber"),choices(
               choice = sim.vleFluidType1 "VLE 1 as defined in SIM",
               choice = sim.vleFluidType2 "VLE 2 as defined in SIM",
               choice = sim.vleFluidType3 "VLE 3 as defined in SIM"));
  parameter TILMedia.VLEFluidTypes.BaseVLEFluid
    vleType2 = sim.vleFluidType1
    "Component 2 within the adsorption chiller"
    annotation(Dialog(tab = "SIM", group = "Adsorber"),choices(
               choice = sim.vleFluidType1 "VLE 1 as defined in SIM",
               choice = sim.vleFluidType2 "VLE 2 as defined in SIM",
               choice = sim.vleFluidType3 "VLE 3 as defined in SIM"));
  parameter TILMedia.LiquidTypes.BaseLiquid liquidType_adsorber = sim.liquidType2
    "Liquid in secondary circuits of both adsorber beds"
    annotation (Dialog(tab = "SIM",group = "Adsorber"),choices(
                choice=sim.liquidType1 "Liquid 1 as defined in SIM",
                choice=sim.liquidType2 "Liquid 2 as defined in SIM",
                choice=sim.liquidType3 "Liquid 3 as defined in SIM"));
  replaceable model WallMaterial_adsorber =
    TILMedia.SolidTypes.TILMedia_Steel
    constrainedby TILMedia.SolidTypes.BaseSolid
    "Wall material of the adsorbers"
    annotation(Dialog(tab = "SIM", group = "Adsorber"),
               choicesAllMatching=true);

  parameter TILMedia.LiquidTypes.BaseLiquid liquidType_evap = sim.liquidType1
    "Liquid in secondary circuit of the evaporator"
    annotation (Dialog(tab = "SIM",group = "Evaporator"),choices(
                choice=sim.liquidType1 "Liquid 1 as defined in SIM",
                choice=sim.liquidType2 "Liquid 2 as defined in SIM",
                choice=sim.liquidType3 "Liquid 3 as defined in SIM"));
  replaceable model WallMaterial_evap =
    TILMedia.SolidTypes.TILMedia_Steel
    constrainedby TILMedia.SolidTypes.BaseSolid
    "Wall material of the evaporator"
    annotation(Dialog(tab = "SIM", group = "Evaporator"),
               choicesAllMatching=true);

  parameter TILMedia.LiquidTypes.BaseLiquid liquidType_cond = sim.liquidType3
    "Liquid in secondary circuit of the condenser"
    annotation (Dialog(tab = "SIM",group = "Condenser"),choices(
                choice=sim.liquidType1 "Liquid 1 as defined in SIM",
                choice=sim.liquidType2 "Liquid 2 as defined in SIM",
                choice=sim.liquidType3 "Liquid 3 as defined in SIM"));
  replaceable model WallMaterial_cond =
    TILMedia.SolidTypes.TILMedia_Steel
    constrainedby TILMedia.SolidTypes.BaseSolid
    "Wall material of the condenser"
    annotation(Dialog(tab = "SIM", group = "Condenser"),
               choicesAllMatching=true);

  //
  // Definition of parameters describing the evaporator
  //
  parameter Integer nCells_wall_evap(min=1)=nCells_liquid_evap
    "Discretization number of wall cells (must be a facotr of nCells_liquid"
    annotation(Dialog(tab = "Evaporator", group = "Discretisation"));
  parameter Integer nCells_liquid_evap(min=2)=10
    "Discretization number of liquid cells"
    annotation(Dialog(tab = "Evaporator", group = "Discretisation"));

  parameter Modelica.SIunits.Volume volumeVLE_evap = 0.005
    "Fluid volume of VLE (i.e., volume of component)"
    annotation(Dialog(group = "Geometry", tab = "Evaporator"));
  replaceable parameter
    TransHeat.Components.HeatExchangers.EvaporatorCondenser.Geometry.EvpConGeometry evpGeometry
    constrainedby
    TransHeat.Components.HeatExchangers.EvaporatorCondenser.Geometry.EvpConGeometry
    "Evaporator geometry"
    annotation(Dialog(tab = "Evaporator", group = "Geometry"),
               choicesAllMatching=true);

  replaceable model VLESideHeatTransferModel_evap =
    TransHeat.Components.HeatTransfers.HeatTransferPhenomena.ConstantAlphaA(constantAlphaA=3000)
    constrainedby
    TransHeat.Components.HeatTransfers.HeatTransferPhenomena.PartialHeatTransfer
    "Heat transfer model between VLE and evaporator wall"
    annotation(Dialog(tab = "Evaporator", group = "Heat transfer and pressure drop"),
               choices(choice(redeclare model VLESideHeatTransferModel_evap =
            TransHeat.Components.HeatTransfers.HeatTransferPhenomena.ConstantAlpha
                         "VLE Heat transfer | Heat transfer model with constant heat transfer coefficient alpha"),
                       choice(redeclare model VLESideHeatTransferModel_evap =
            TransHeat.Components.HeatTransfers.HeatTransferPhenomena.ConstantAlphaA
                         "VLE Heat transfer | Heat transfer model with constant heat transfer coefficient alphaA")));
 parameter Internals.Types.BalancingWallElement balancingWallElement_evap=
   Internals.Types.BalancingWallElement.NS
   "Balancing method for wall cell of evaporator"
    annotation(Dialog(tab = "Evaporator", group = "Heat transfer and pressure drop"));
  replaceable model HeatTransferModel_NS_evap =
    TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Wall.LambdaCircular_GeometryBased
    constrainedby
    TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.BaseClasses.PartialWallHeatTransfer
    "Heat transfer model for north-south direction of evaporator wall"
    annotation(Dialog(tab = "Evaporator", group = "Heat transfer and pressure drop"),
               choices(choice(redeclare model HeatTransferModel_NS_evap =
            TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Wall.ConstantR
                         "Liquid heat exchanger wall | Constant heat transfer resistance of entire wall"),
                       choice(redeclare model HeatTransferModel_NS_evap =
            TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Wall.LambdaPlain_GeometryBased
                         "Liquid heat exchanger wall | Geometry-based heat transfer coefficient for plain heat flow"),
                       choice(redeclare model HeatTransferModel_NS_evap =
            TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Wall.LambdaCircular_GeometryBased
                         "Liquid heat exchanger wall | Geometry-based heat transfer coefficient for circular heat flow")));
  replaceable model HeatTransferModel_WE_evap =
    TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Wall.ConstantR(constantR=1e12)
    constrainedby
    TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.BaseClasses.PartialWallHeatTransfer
     "Heat transder model for west-east direction of evaporator wall"
    annotation(Dialog(tab = "Evaporator", group = "Heat transfer and pressure drop"),
               choices(choice(redeclare model HeatTransferModel_WE_evap =
            TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Wall.ConstantR
                         "Liquid heat exchanger wall | Constant heat transfer resistance of entire wall"),
                       choice(redeclare model HeatTransferModel_WE_evap =
            TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Wall.LambdaPlain_GeometryBased
                         "Liquid heat exchanger wall | Geometry-based heat transfer coefficient for plain heat flow"),
                       choice(redeclare model HeatTransferModel_WE_evap =
            TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Wall.LambdaCircular_GeometryBased
                         "Liquid heat exchanger wall | Geometry-based heat transfer coefficient for circular heat flow")));
  replaceable model TubeSideHeatTransferModel_evap =
    TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Liquid.SiederTate
    constrainedby
    TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.BaseClasses.PartialLiquidHeatTransfer
    "Tube side heat transfer model in the evaporator"
    annotation(Dialog(tab = "Evaporator",
                      group = "Heat transfer and pressure drop"),
               choices(choice(redeclare model TubeSideHeatTransferModel_evap =
            TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Liquid.ConstantAlpha
                         "Liquid heat exchanger | Constant alpha for each cell"),
                       choice(redeclare model TubeSideHeatTransferModel_evap =
            TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Liquid.ConstantAlphaA
                         "Liquid heat exchanger | Constant alphaA for entire tube"),
                       choice(redeclare model TubeSideHeatTransferModel_evap =
            TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Liquid.SiederTate
                         "Liquid heat exchanger | Side-Tate correlation"),
                       choice(redeclare model TubeSideHeatTransferModel =
            TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Liquid.Schmidt
                         "Liquid heat exchanger | Schmidt-Korrelation")));
  replaceable model PressureDropModel_evap =
    TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.PressureDrop.ZeroPressureDrop
    constrainedby
    TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.BaseClasses.PartialPressureDrop
    "Pressure drop model in the evaproator heat exchanger"
    annotation(Dialog(tab = "Evaporator",
                      group = "Heat transfer and pressure drop"),
               choices(choice(redeclare model PressureDropModel_evap =
            TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.PressureDrop.ZeroPressureDrop
                         "Liquid heat exchanger | Zero pressure drop (e.g. 0 Pa)"),
                       choice(redeclare model PressureDropModel_evap =
           TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.PressureDrop.ConstantPressureDrop
                         "Liquid heat exchanger | Constant pressure drop for entire tube")));

  parameter Modelica.SIunits.MolarVolume v_m_start_evap = 0.0001
    "Start value for molar volume in VLE"
    annotation(Dialog(group = "Initialisation", tab = "Evaporator"));
  parameter Modelica.SIunits.MolarInternalEnergy u_m_start_evap = 2800
    "Start value for molar internal energy in VLE"
    annotation(Dialog(group = "Initialisation", tab = "Evaporator"));
  parameter Modelica.SIunits.MoleFraction[no_components-1] z_i_start_evap=
    {0.78}
    "Start values for overall molar composition of independent components in VLE"
    annotation(Dialog(group = "Initialisation", tab = "Evaporator"));
  parameter Modelica.SIunits.Temperature TInitial_wallCell1_evap = 283.15
    "Initial value for wall temperature of cell 1"
    annotation(Dialog(group = "Initialisation", tab = "Evaporator"));
  parameter Modelica.SIunits.Temperature TInitial_wallCellN_evap = 283.15
    "Initial value for wall temperature of cell N"
    annotation(Dialog(group = "Initialisation", tab = "Evaporator"));
  parameter Modelica.SIunits.Temperature TInitial_liquidCell1_evap=283.15
    "Initial value for liquid temperature of cell 1"
    annotation(Dialog(group = "Initialisation", tab = "Evaporator"));
  parameter Modelica.SIunits.Temperature TInitial_liquidCellN_evap=283.15
    "Initial value for liquid temperature of cell n"
    annotation(Dialog(group = "Initialisation", tab = "Evaporator"));

  parameter Real K_start_evap[no_components]={1,3}
    "Guess values for K-values in VLE"
    annotation(Dialog(group = "Guess values", tab = "Evaporator"));
  parameter Real q_start_evap=0.05
    "Start value for vaporized fraction in VLE"
    annotation(Dialog(group = "Guess values", tab = "Evaporator"));
  parameter Modelica.SIunits.Pressure p_guess_evap = 5000
    "Guess value for pressure at initialization in VLE"
    annotation(Dialog(group = "Guess values", tab = "Evaporator"));
  parameter Modelica.SIunits.Temperature T_guess_evap = 283.15
    "Guess value for pressure at initialization in VLE"
    annotation(Dialog(group = "Guess values", tab = "Evaporator"));

  //
  // Definition of parameters describing the adsorbers
  //
  parameter Integer nCells_sorbent_adsorber(min=1)=1
    "Discretization number of working pair cells (must be a facotr of nCells_wall)"
    annotation(Dialog(tab = "Adsorber", group = "Discretisation"));
  parameter Integer nCells_wall_adsorber(min=1)=20
    "Discretization number of wall cells (must be a facotr of nCells_liquid)"
    annotation(Dialog(tab = "Adsorber", group = "Discretisation"));
  parameter Integer nCells_liquid_adsorber(min=2)=20
    "Discretization number of liquid cells"
    annotation(Dialog(tab = "Adsorber", group = "Discretisation"));

  replaceable parameter
    TransHeat.Components.ClosedAdsorbers.Geometry.AdsorberGeometry adsorberGeometry
    constrainedby
    TransHeat.Components.ClosedAdsorbers.Geometry.AdsorberGeometry
    "Adsorber geometry"
    annotation(Dialog(tab = "Adsorber", group = "Geometry"),
               choicesAllMatching=true);

  parameter Modelica.SIunits.Mass m_sorbent = 2.5
    "Mass of dry sorbent"
    annotation(Dialog(tab="Adsorber",group="Working Pair"));
  parameter Modelica.SIunits.SpecificHeatCapacity c_sorbent = 1000
    "Constant heat capacity of sorbent"
    annotation(Dialog(tab="Adsorber",group="Working Pair"));
  replaceable model WorkingPair_comp1 =
    Media.WorkingPair.WillBeRemovedSoon.H2O_AQSOAZ02_Goldsworthy
    constrainedby Media.WorkingPair.WillBeRemovedSoon.partialWorkingPair
    "Working pair model of component 1"
    annotation(Dialog(tab="Adsorber",group="Working Pair"),
      choicesAllMatching = true);
  replaceable model WorkingPair_comp2 =
    Media.WorkingPair.WillBeRemovedSoon.H2O_AQSOAZ02_Goldsworthy
    constrainedby Media.WorkingPair.WillBeRemovedSoon.partialWorkingPair
    "Working pair model of component 2"
    annotation(Dialog(tab="Adsorber",group="Working Pair"),
      choicesAllMatching = true);
  replaceable model MassTransfer_comp1_portA_adsorber =
    TransHeat.Components.MassTransfers.MassTransferPhenomena.dx_Glueckauf
    constrainedby
    TransHeat.Components.MassTransfers.MassTransferPhenomena.BaseClasses.partialMassTransfer
    "Mass transfer model of component 1 at condenser"
    annotation(Dialog(tab="Adsorber",group="Working Pair"),
               choices(choice(redeclare model MassTransfer_comp1_portA_adsorber =
            TransHeat.Components.MassTransfers.MassTransferPhenomena.dx_ConstantCoefficient
                         "Mass Transfer | Constant mass transfer coefficient for loading-driven mass transfer"),
                       choice(redeclare model MassTransfer_comp1_portA_adsorber =
            TransHeat.Components.MassTransfers.MassTransferPhenomena.dx_ConstantSpecificCoefficient
                         "Mass Transfer | Constant specific mass transfer coefficient for loading-driven mass transfe"),
                       choice(redeclare model MassTransfer_comp1_portA_adsorber =
            TransHeat.Components.MassTransfers.MassTransferPhenomena.dx_Glueckauf
                         "Mass Transfer | Glückauf-approach for loading-driven mass transfer"),
                       choice(redeclare model MassTransfer_comp1_portA_adsorber =
            TransHeat.Components.MassTransfers.MassTransferPhenomena.dx_GlueckaufArrhenius
                         "Mass Transfer | Glückauf-approach with temperature-dependent diffusion coefficient for loading-driven mass transfer")));
  replaceable model MassTransfer_comp2_portA_adsorber =
    TransHeat.Components.MassTransfers.MassTransferPhenomena.dx_Glueckauf
    constrainedby
    TransHeat.Components.MassTransfers.MassTransferPhenomena.BaseClasses.partialMassTransfer
    "Mass transfer model of component 2 at condenser"
    annotation(Dialog(tab="Adsorber",group="Working Pair"),
               choices(choice(redeclare model MassTransfer_comp2_portA_adsorber =
            TransHeat.Components.MassTransfers.MassTransferPhenomena.dx_ConstantCoefficient
                         "Mass Transfer | Constant mass transfer coefficient for loading-driven mass transfer"),
                       choice(redeclare model MassTransfer_comp2_portA_adsorber =
            TransHeat.Components.MassTransfers.MassTransferPhenomena.dx_ConstantSpecificCoefficient
                         "Mass Transfer | Constant specific mass transfer coefficient for loading-driven mass transfe"),
                       choice(redeclare model MassTransfer_comp2_portA_adsorber =
            TransHeat.Components.MassTransfers.MassTransferPhenomena.dx_Glueckauf
                         "Mass Transfer | Glückauf-approach for loading-driven mass transfer"),
                       choice(redeclare model MassTransfer_comp2_portA_adsorber =
            TransHeat.Components.MassTransfers.MassTransferPhenomena.dx_GlueckaufArrhenius
                         "Mass Transfer | Glückauf-approach with temperature-dependent diffusion coefficient for loading-driven mass transfer")));
  replaceable model MassTransfer_comp1_portB_adsorber =
    TransHeat.Components.MassTransfers.MassTransferPhenomena.dx_Glueckauf
    constrainedby
    TransHeat.Components.MassTransfers.MassTransferPhenomena.BaseClasses.partialMassTransfer
    "Mass transfer model of component 1 at evaporator"
    annotation(Dialog(tab="Adsorber",group="Working Pair"),
               choices(choice(redeclare model MassTransfer_comp1_portB_adsorber =
            TransHeat.Components.MassTransfers.MassTransferPhenomena.dx_ConstantCoefficient
                         "Mass Transfer | Constant mass transfer coefficient for loading-driven mass transfer"),
                       choice(redeclare model MassTransfer_comp1_portB_adsorber =
            TransHeat.Components.MassTransfers.MassTransferPhenomena.dx_ConstantSpecificCoefficient
                         "Mass Transfer | Constant specific mass transfer coefficient for loading-driven mass transfe"),
                       choice(redeclare model MassTransfer_comp1_portB_adsorber =
            TransHeat.Components.MassTransfers.MassTransferPhenomena.dx_Glueckauf
                         "Mass Transfer | Glückauf-approach for loading-driven mass transfer"),
                       choice(redeclare model MassTransfer_comp1_portB_adsorber =
            TransHeat.Components.MassTransfers.MassTransferPhenomena.dx_GlueckaufArrhenius
                         "Mass Transfer | Glückauf-approach with temperature-dependent diffusion coefficient for loading-driven mass transfer")));
  replaceable model MassTransfer_comp2_portB_adsorber =
    TransHeat.Components.MassTransfers.MassTransferPhenomena.dx_Glueckauf
    constrainedby
    TransHeat.Components.MassTransfers.MassTransferPhenomena.BaseClasses.partialMassTransfer
    "Mass transfer model of component 2 at evaporator"
    annotation(Dialog(tab="Adsorber",group="Working Pair"),
               choices(choice(redeclare model MassTransfer_comp2_portB_adsorber =
            TransHeat.Components.MassTransfers.MassTransferPhenomena.dx_ConstantCoefficient
                         "Mass Transfer | Constant mass transfer coefficient for loading-driven mass transfer"),
                       choice(redeclare model MassTransfer_comp2_portB_adsorber =
            TransHeat.Components.MassTransfers.MassTransferPhenomena.dx_ConstantSpecificCoefficient
                         "Mass Transfer | Constant specific mass transfer coefficient for loading-driven mass transfe"),
                       choice(redeclare model MassTransfer_comp2_portB_adsorber =
            TransHeat.Components.MassTransfers.MassTransferPhenomena.dx_Glueckauf
                         "Mass Transfer | Glückauf-approach for loading-driven mass transfer"),
                       choice(redeclare model MassTransfer_comp2_portB_adsorber =
            TransHeat.Components.MassTransfers.MassTransferPhenomena.dx_GlueckaufArrhenius
                         "Mass Transfer | Glückauf-approach with temperature-dependent diffusion coefficient for loading-driven mass transfer")));

 parameter Internals.Types.BalancingWallElement balancingWallElement_adsorber=
   Internals.Types.BalancingWallElement.NS
   "Balancing method for wall of adsorber cell"
    annotation(Dialog(tab = "Adsorber", group = "Heat transfer and pressure drop"));
  replaceable model WorkingPairHeatTransfer_adsorber =
    TransHeat.Components.HeatTransfers.HeatTransferPhenomena.ConstantAlphaA(constantAlphaA=150)
    constrainedby
    TransHeat.Components.HeatTransfers.HeatTransferPhenomena.PartialHeatTransfer
    "Heat transfer model between working pair and heat exchanger"
    annotation(Dialog(tab = "Adsorber", group = "Heat transfer and pressure drop"),
               choices(choice(redeclare model WorkingPairHeatTransfer_adsorber =
            TransHeat.Components.HeatTransfers.HeatTransferPhenomena.ConstantAlpha
                         "WP heat transfer | Heat transfer model with constant heat transfer coefficient alpha"),
                       choice(redeclare model WorkingPairHeatTransfer_adsorber =
            TransHeat.Components.HeatTransfers.HeatTransferPhenomena.ConstantAlphaA
                         "WP heat transfer | Heat transfer model with constant heat transfer coefficient alphaA")));
  replaceable model WallHeatTransferModel_NS_adsorber =
    TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Wall.LambdaCircular_GeometryBased
    constrainedby
    TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.BaseClasses.PartialWallHeatTransfer
    "Heat transfer model for north-south direction of adsorber wall"
    annotation(Dialog(tab = "Adsorber", group = "Heat transfer and pressure drop"),
               choices(choice(redeclare model WallHeatTransferModel_NS_adsorber =
            TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Wall.ConstantR
                         "Heat exchanger wall | Constant heat transfer resistance of entire wall"),
                       choice(redeclare model WallHeatTransferModel_NS_adsorber =
            TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Wall.LambdaPlain_GeometryBased
                         "Heat exchanger wall | Geometry-based heat transfer coefficient for plain heat flow"),
                       choice(redeclare model WallHeatTransferModel_NS_adsorber =
            TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Wall.LambdaCircular_GeometryBased
                         "Heat exchanger wall | Geometry-based heat transfer coefficient for circular heat flow")));
  replaceable model WallHeatTransferModel_WE_adsorber =
    TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Wall.ConstantR(constantR=1e12)
    constrainedby
    TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.BaseClasses.PartialWallHeatTransfer
     "Heat transder model for west-east direction of adsorber wall"
    annotation(Dialog(tab = "Adsorber", group = "Heat transfer and pressure drop"),
               choices(choice(redeclare model WallHeatTransferModel_WE_adsorber =
            TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Wall.ConstantR
                         "Heat exchanger wall | Constant heat transfer resistance of entire wall"),
                       choice(redeclare model WallHeatTransferModel_WE_adsorber =
            TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Wall.LambdaPlain_GeometryBased
                         "Heat exchanger wall | Geometry-based heat transfer coefficient for plain heat flow"),
                       choice(redeclare model WallHeatTransferModel_WE_adsorber =
            TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Wall.LambdaCircular_GeometryBased
                         "Heat exchanger wall | Geometry-based heat transfer coefficient for circular heat flow")));
  replaceable model TubeSideHeatTransferModel_adsorber =
    TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Liquid.SiederTate
    constrainedby
    TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.BaseClasses.PartialLiquidHeatTransfer
    "Tube side heat transfer model in the adsorber"
    annotation(Dialog(tab = "Adsorber",
                      group = "Heat transfer and pressure drop"),
               choices(choice(redeclare model
          TubeSideHeatTransferModel_adsorber =
            TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Liquid.ConstantAlpha
                         "Liquid heat transfer | Constant alpha for each cell"),
                       choice(redeclare model
          TubeSideHeatTransferModel_adsorber =
            TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Liquid.ConstantAlphaA
                         "Liquid heat transfer | Constant alphaA for entire tube"),
                       choice(redeclare model
          TubeSideHeatTransferModel_adsorber =
            TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Liquid.SiederTate
                         "Liquid heat transfer | Sieder-Tate correlation"),
                       choice(redeclare model
          TubeSideHeatTransferModel_adsorber =
            TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Liquid.Schmidt
                         "Liquid heat transfer | Schmidt-Korrelation")));
  replaceable model PressureDropModel_adsorber =
    TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.PressureDrop.ZeroPressureDrop
    constrainedby
    TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.BaseClasses.PartialPressureDrop
    "Pressure drop model in the secondary circuit of the adsorbers"
    annotation(Dialog(tab = "Adsorber",
                      group = "Heat transfer and pressure drop"),
               choices(choice(redeclare model PressureDropModel_adsorber =
            TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.PressureDrop.ZeroPressureDrop
                         "Liquid pressure drop | Zero pressure drop (e.g. 0 Pa)"),
                       choice(redeclare model PressureDropModel_adsorber =
            TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.PressureDrop.ConstantPressureDrop
                         "Liquid pressure drop | Constant pressure drop for entire tube")));

  parameter Modelica.SIunits.Temperature TInitial_adsorber = 303.15
    "Initial value for equilibrium temperature"
    annotation(Dialog(group = "Initialisation", tab = "Adsorber"));
  parameter Real[no_components] xInitial(unit="kg/kg") = {0.2, 0.2}
    "Initial value for equilibrium loading"
    annotation(Dialog(group = "Initialisation", tab = "Adsorber"));
  parameter Modelica.SIunits.Temperature TInitial_wallCell1_adsorber = 303.15
    "Initial value for wall temperature of cell 1"
    annotation(Dialog(group = "Initialisation", tab = "Adsorber"));
  parameter Modelica.SIunits.Temperature TInitial_wallCellN_adsorber = 303.15
    "Initial value for wall temperature of cell N"
    annotation(Dialog(group = "Initialisation", tab = "Adsorber"));
  parameter Modelica.SIunits.Temperature TInitial_liquidCell1_adsorber=303.15
    "Initial value for liquid temperature of cell 1"
    annotation(Dialog(group = "Initialisation", tab = "Adsorber"));
  parameter Modelica.SIunits.Temperature TInitial_liquidCellN_adsorber=303.15
    "Initial value for liquid temperature of cell n"
    annotation(Dialog(group = "Initialisation", tab = "Adsorber"));

  parameter Boolean use_state_pT_adsorber = false
    "= true, if sorptive is calculated by p and T (may be numerically difficult)"
    annotation(Dialog(tab="Adsorber",group="Advanced"));
  parameter Boolean use_stateLimiter_adsorber = true
    "= true, if limiter is used for pressure of media object *_pT"
    annotation(Dialog(group = "Advanced", tab = "Adsorber",
      enable = use_state_pT));
  parameter Modelica.SIunits.Pressure p_min_adsorber = 10
    "Minimal pressure used as state variable for *_pT media models"
    annotation(Dialog(tab = "Adsorber", group = "Advanced",
      enable = use_state_pT_adsorber and use_stateLimiter_adsorber));

  //
  // Definition of parameters describing the condenser
  //
  parameter Integer nCells_wall_cond(min=1)=nCells_liquid_cond
    "Discretization number of wall cells (must be a facotr of nCells_liquid"
    annotation(Dialog(tab = "Condenser", group = "Discretisation"));
  parameter Integer nCells_liquid_cond(min=2)=10
    "Discretization number of liquid cells"
    annotation(Dialog(tab = "Condenser", group = "Discretisation"));

  parameter Modelica.SIunits.Volume volumeVLE_cond = 0.005
    "Fluid volume of VLE (i.e., volume of component)"
    annotation(Dialog(group = "Geometry", tab = "Condenser"));
  replaceable parameter
    TransHeat.Components.HeatExchangers.EvaporatorCondenser.Geometry.EvpConGeometry condGeometry
    constrainedby
    TransHeat.Components.HeatExchangers.EvaporatorCondenser.Geometry.EvpConGeometry
    "Condenser geometry"
    annotation(Dialog(tab = "Condenser", group = "Geometry"),
               choicesAllMatching=true);

  replaceable model VLESideHeatTransferModel_cond =
    TransHeat.Components.HeatTransfers.HeatTransferPhenomena.ConstantAlphaA(constantAlphaA=3000)
    constrainedby
    TransHeat.Components.HeatTransfers.HeatTransferPhenomena.PartialHeatTransfer
    "Heat transfer model between VLE and condenser wall"
    annotation(Dialog(tab = "Condenser", group = "Heat transfer and pressure drop"),
               choices(choice(redeclare model VLESideHeatTransferModel_cond =
            TransHeat.Components.HeatTransfers.HeatTransferPhenomena.ConstantAlpha
                         "VLE Heat transfer | Heat transfer model with constant heat transfer coefficient alpha"),
                       choice(redeclare model VLESideHeatTransferModel_cond =
            TransHeat.Components.HeatTransfers.HeatTransferPhenomena.ConstantAlphaA
                         "VLE Heat transfer | Heat transfer model with constant heat transfer coefficient alphaA")));
 parameter Internals.Types.BalancingWallElement balancingWallElement_cond=
   Internals.Types.BalancingWallElement.NS
   "Balancing method for wall cell of condenser"
    annotation(Dialog(tab = "Condenser", group = "Heat transfer and pressure drop"));
  replaceable model HeatTransferModel_NS_cond =
    TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Wall.LambdaCircular_GeometryBased
    constrainedby
    TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.BaseClasses.PartialWallHeatTransfer
    "Heat transfer model for north-south direction of condenser wall"
    annotation(Dialog(tab = "Condenser", group = "Heat transfer and pressure drop"),
               choices(choice(redeclare model HeatTransferModel_NS_cond =
            TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Wall.ConstantR
                         "Liquid heat exchanger wall | Constant heat transfer resistance of entire wall"),
                       choice(redeclare model HeatTransferModel_NS_cond =
            TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Wall.LambdaPlain_GeometryBased
                         "Liquid heat exchanger wall | Geometry-based heat transfer coefficient for plain heat flow"),
                       choice(redeclare model HeatTransferModel_NS_cond =
            TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Wall.LambdaCircular_GeometryBased
                         "Liquid heat exchanger wall | Geometry-based heat transfer coefficient for circular heat flow")));
  replaceable model HeatTransferModel_WE_cond =
    TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Wall.ConstantR(constantR=1e12)
    constrainedby
    TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.BaseClasses.PartialWallHeatTransfer
     "Heat transder model for west-east direction of condenser wall"
    annotation(Dialog(tab = "Condenser", group = "Heat transfer and pressure drop"),
               choices(choice(redeclare model HeatTransferModel_WE_cond =
            TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Wall.ConstantR
                         "Liquid heat exchanger wall | Constant heat transfer resistance of entire wall"),
                       choice(redeclare model HeatTransferModel_WE_cond =
            TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Wall.LambdaPlain_GeometryBased
                         "Liquid heat exchanger wall | Geometry-based heat transfer coefficient for plain heat flow"),
                       choice(redeclare model HeatTransferModel_WE_cond =
            TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Wall.LambdaCircular_GeometryBased
                         "Liquid heat exchanger wall | Geometry-based heat transfer coefficient for circular heat flow")));
  replaceable model TubeSideHeatTransferModel_cond =
    TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Liquid.Schmidt
    constrainedby
    TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.BaseClasses.PartialLiquidHeatTransfer
    "Tube side heat transfer model in the condenser"
    annotation(Dialog(tab = "Condenser",
                      group = "Heat transfer and pressure drop"),
               choices(choice(redeclare model TubeSideHeatTransferModel_cond =
            TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Liquid.ConstantAlpha
                         "Liquid heat exchanger | Constant alpha for each cell"),
                       choice(redeclare model TubeSideHeatTransferModel_cond =
            TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Liquid.ConstantAlphaA
                         "Liquid heat exchanger | Constant alphaA for entire tube"),
                       choice(redeclare model TubeSideHeatTransferModel_cond =
            TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Liquid.SiederTate
                         "Liquid heat exchanger | Side-Tate correlation"),
                       choice(redeclare model TubeSideHeatTransferModel =
            TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Liquid.Schmidt
                         "Liquid heat exchanger | Schmidt-Korrelation")));
  replaceable model PressureDropModel_cond =
    TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.PressureDrop.ZeroPressureDrop
    constrainedby
    TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.BaseClasses.PartialPressureDrop
    "Pressure drop model in the evaproator heat exchanger"
    annotation(Dialog(tab = "Condenser",
                      group = "Heat transfer and pressure drop"),
               choices(choice(redeclare model PressureDropModel_cond =
            TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.PressureDrop.ZeroPressureDrop
                         "Liquid heat exchanger | Zero pressure drop (e.g. 0 Pa)"),
                       choice(redeclare model PressureDropModel_cond =
           TransHeat.Components.HeatExchangers.Liquid.TransportPhenomena.PressureDrop.ConstantPressureDrop
                         "Liquid heat exchanger | Constant pressure drop for entire tube")));

  parameter Modelica.SIunits.MolarVolume v_m_start_cond = 0.0001
    "Start value for molar volume in VLE"
    annotation(Dialog(group = "Initialisation", tab = "Condenser"));
  parameter Modelica.SIunits.MolarInternalEnergy u_m_start_cond = 4750
    "Start value for molar internal energy in VLE"
    annotation(Dialog(group = "Initialisation", tab = "Condenser"));
  parameter Modelica.SIunits.MoleFraction[no_components-1] z_i_start_cond=
    {0.78}
    "Start values for overall molar composition of independent components in VLE"
    annotation(Dialog(group = "Initialisation", tab = "Condenser"));
  parameter Modelica.SIunits.Temperature TInitial_wallCell1_cond = 303.15
    "Initial value for wall temperature of cell 1"
    annotation(Dialog(group = "Initialisation", tab = "Condenser"));
  parameter Modelica.SIunits.Temperature TInitial_wallCellN_cond = 303.15
    "Initial value for wall temperature of cell N"
    annotation(Dialog(group = "Initialisation", tab = "Condenser"));
  parameter Modelica.SIunits.Temperature TInitial_liquidCell1_cond=303.15
    "Initial value for liquid temperature of cell 1"
    annotation(Dialog(group = "Initialisation", tab = "Condenser"));
  parameter Modelica.SIunits.Temperature TInitial_liquidCellN_cond=303.15
    "Initial value for liquid temperature of cell n"
    annotation(Dialog(group = "Initialisation", tab = "Condenser"));

  parameter Real K_start_cond[no_components]={1,3}
    "Guess values for K-values in VLE"
    annotation(Dialog(group = "Guess values", tab = "Condenser"));
  parameter Real q_start_cond=0.05
    "Start value for vaporized fraction in VLE"
    annotation(Dialog(group = "Guess values", tab = "Condenser"));
  parameter Modelica.SIunits.Pressure p_guess_cond = 10000
    "Guess value for pressure at initialization in VLE"
    annotation(Dialog(group = "Guess values", tab = "Condenser"));
  parameter Modelica.SIunits.Temperature T_guess_cond = 303.15
    "Guess value for pressure at initialization in VLE"
    annotation(Dialog(group = "Guess values", tab = "Condenser"));

  //
  // Definition of system information manager
  //
protected
  outer TIL.SystemInformationManager sim
    "System information manager"
     annotation(Placement(transformation(extent={{80,80},{100,100}},
                                                                  rotation=0)));

  //
  // Definition of models
  //
public
  Components.HeatExchangers.EvaporatorCondenser.VariableDisrectisation_BinaryFluid_GE
    condenser(
      redeclare final model VLESideHeatTransferModel =
          VLESideHeatTransferModel_cond,
      final nCells_wall=nCells_wall_cond,
      final nCells_liquid=nCells_liquid_cond,
    final no_components=2,
    final M=M,
    redeclare final model ActivityModel = ActivityModel,
      final volumeVLE=volumeVLE_cond,
      final balancingWallElement=balancingWallElement_cond,
    final v_m_start=v_m_start_cond,
    final u_m_start=u_m_start_cond,
    final z_i_start=z_i_start_cond,
    final K_start=K_start_cond,
    final q_start=q_start_cond,
    final p_guess=p_guess_cond,
    final T_guess=T_guess_cond,
    final use_individualVaporPorts=true,
      final TInitial_wallCell1=TInitial_wallCell1_cond,
      final TInitial_wallCellN=TInitial_wallCellN_cond,
      final TInitial_liquidCell1=TInitial_liquidCell1_cond,
      final TInitial_liquidCellN=TInitial_liquidCellN_cond,
      final evpConGeometry=condGeometry,
      redeclare final model WallMaterial = WallMaterial_cond,
      redeclare final model TubeSideHeatTransferModel =
          TubeSideHeatTransferModel_cond,
      redeclare final model HeatTransferModel_NS =
          HeatTransferModel_NS_cond,
      redeclare final model HeatTransferModel_WE =
          HeatTransferModel_WE_cond,
      redeclare final model PressureDropModel =
          PressureDropModel_cond,
      final liquidType=liquidType_cond,
      final vleType1=vleType1,
      final vleType2=vleType2,
    nPorts_vaporPort_comp1=2,
    nPorts_vaporPort_comp2=2)
              "Model of the condenser"
    annotation (Placement(transformation(extent={{-16,78},{16,62}})));

  Components.ClosedAdsorbers.ClosedAdsorber_InternalDiffusion_BinaryAdsorption_Superposition adsorberBed1(
    final liquidType=liquidType_adsorber,
    redeclare model WallMaterial = WallMaterial_adsorber,
    final is_activelyCloseable=false,
    final is_flapValve=true,
    final is_flowAB_portA=false,
    final is_flowAB_portB=true,
    final is_pressureFlapValve=true,
    final adsorberGeometry=adsorberGeometry,
    final nCells_sorbent=nCells_sorbent_adsorber,
    final nCells_wall=nCells_wall_adsorber,
    final nCells_liquid=nCells_liquid_adsorber,
    final m_sorbent=m_sorbent,
    final c_sorbent=c_sorbent,
    final balancingWallElement=balancingWallElement_adsorber,
    final TInitial=TInitial_adsorber,
    final xInitial=xInitial,
    final TInitial_wallCell1=TInitial_wallCell1_adsorber,
    final TInitial_wallCellN=TInitial_wallCellN_adsorber,
    final TInitial_liquidCell1=TInitial_liquidCell1_adsorber,
    final TInitial_liquidCellN=TInitial_liquidCellN_adsorber,
    final use_state_pT=use_state_pT_adsorber,
    final use_stateLimiter=use_stateLimiter_adsorber,
    final p_min=p_min_adsorber,
    redeclare final model WorkingPair_comp1 = WorkingPair_comp1 (type_isotherm=TransHeat.Internals.Types.Isotherm.Inverse),
    redeclare final model WorkingPair_comp2 = WorkingPair_comp2 (type_isotherm=TransHeat.Internals.Types.Isotherm.Inverse),
    redeclare final model WorkingPairHeatTransfer =
        WorkingPairHeatTransfer_adsorber,
    redeclare final model WallHeatTransferModel_NS =
        WallHeatTransferModel_NS_adsorber,
    redeclare final model WallHeatTransferModel_WE =
        WallHeatTransferModel_WE_adsorber,
    redeclare final model TubeSideHeatTransferModel =
        TubeSideHeatTransferModel_adsorber,
    redeclare final model PressureDropModel = PressureDropModel_adsorber,
    redeclare final model WorkingPair_diffusion_comp1 = WorkingPair_comp1 (
          calculate_caloric_properties=false, type_isotherm=TransHeat.Internals.Types.Isotherm.Classical),
    redeclare final model WorkingPair_diffusion_comp2 = WorkingPair_comp2 (
          calculate_caloric_properties=false, type_isotherm=TransHeat.Internals.Types.Isotherm.Classical),
    redeclare final model MassTransfer_comp1_portA =
        MassTransfer_comp1_portA_adsorber,
    redeclare final model MassTransfer_comp1_portB =
        MassTransfer_comp1_portB_adsorber,
    redeclare final model MassTransfer_comp2_portA =
        MassTransfer_comp2_portA_adsorber,
    redeclare final model MassTransfer_comp2_portB =
        MassTransfer_comp2_portB_adsorber,
      final vleType1=vleType1,
      final vleType2=vleType2)
    "Model of first adsorber bed"
    annotation (Placement(transformation(extent={{-20,-20},{-60,20}})));

  Components.ClosedAdsorbers.ClosedAdsorber_InternalDiffusion_BinaryAdsorption_Superposition adsorberBed2(
    final liquidType=liquidType_adsorber,
    redeclare model WallMaterial = WallMaterial_adsorber,
    final is_activelyCloseable=false,
    final is_flapValve=true,
    final is_flowAB_portA=false,
    final is_flowAB_portB=true,
    final is_pressureFlapValve=true,
    final adsorberGeometry=adsorberGeometry,
    final nCells_sorbent=nCells_sorbent_adsorber,
    final nCells_wall=nCells_wall_adsorber,
    final nCells_liquid=nCells_liquid_adsorber,
    final m_sorbent=m_sorbent,
    final c_sorbent=c_sorbent,
    final balancingWallElement=balancingWallElement_adsorber,
    final TInitial=TInitial_adsorber,
    final xInitial=1.5 .* xInitial,
    final TInitial_wallCell1=TInitial_wallCell1_adsorber,
    final TInitial_wallCellN=TInitial_wallCellN_adsorber,
    final TInitial_liquidCell1=TInitial_liquidCell1_adsorber,
    final TInitial_liquidCellN=TInitial_liquidCellN_adsorber,
    final use_state_pT=use_state_pT_adsorber,
    final use_stateLimiter=use_stateLimiter_adsorber,
    final p_min=p_min_adsorber,
    redeclare final model WorkingPair_comp1 = WorkingPair_comp1 (type_isotherm=TransHeat.Internals.Types.Isotherm.Inverse),
    redeclare final model WorkingPair_comp2 = WorkingPair_comp2 (type_isotherm=TransHeat.Internals.Types.Isotherm.Inverse),
    redeclare final model WorkingPairHeatTransfer =
        WorkingPairHeatTransfer_adsorber,
    redeclare final model WallHeatTransferModel_NS =
        WallHeatTransferModel_NS_adsorber,
    redeclare final model WallHeatTransferModel_WE =
        WallHeatTransferModel_WE_adsorber,
    redeclare final model TubeSideHeatTransferModel =
        TubeSideHeatTransferModel_adsorber,
    redeclare final model PressureDropModel = PressureDropModel_adsorber,
    redeclare final model WorkingPair_diffusion_comp1 = WorkingPair_comp1 (
          calculate_caloric_properties=false, type_isotherm=TransHeat.Internals.Types.Isotherm.Classical),
    redeclare final model WorkingPair_diffusion_comp2 = WorkingPair_comp2 (
          calculate_caloric_properties=false, type_isotherm=TransHeat.Internals.Types.Isotherm.Classical),
    redeclare final model MassTransfer_comp1_portA =
        MassTransfer_comp1_portA_adsorber,
    redeclare final model MassTransfer_comp1_portB =
        MassTransfer_comp1_portB_adsorber,
    redeclare final model MassTransfer_comp2_portA =
        MassTransfer_comp2_portA_adsorber,
    redeclare final model MassTransfer_comp2_portB =
        MassTransfer_comp2_portB_adsorber,
      final vleType1=vleType1,
      final vleType2=vleType2)
    "Model of second adsorber bed"
    annotation (Placement(transformation(extent={{20,-20},{60,20}})));

  Components.HeatExchangers.EvaporatorCondenser.VariableDisrectisation_BinaryFluid_GE
    evaporator(
      redeclare final model VLESideHeatTransferModel =
          VLESideHeatTransferModel_evap,
      final nCells_wall=nCells_wall_evap,
      final nCells_liquid=nCells_liquid_evap,
    final no_components=2,
    final M=M,
    redeclare final model ActivityModel = ActivityModel,
      final volumeVLE=volumeVLE_evap,
      final balancingWallElement=balancingWallElement_evap,
    final v_m_start=v_m_start_evap,
    final u_m_start=u_m_start_evap,
    final z_i_start=z_i_start_evap,
    final K_start=K_start_evap,
    final q_start=q_start_evap,
    final p_guess=p_guess_evap,
    T_guess=T_guess_evap,
    final use_individualVaporPorts=true,
      final TInitial_wallCell1=TInitial_wallCell1_evap,
      final TInitial_wallCellN=TInitial_wallCellN_evap,
      final TInitial_liquidCell1=TInitial_liquidCell1_evap,
      final TInitial_liquidCellN=TInitial_liquidCellN_evap,
      final evpConGeometry=evpGeometry,
      redeclare final model WallMaterial = WallMaterial_evap,
      redeclare final model TubeSideHeatTransferModel =
          TubeSideHeatTransferModel_evap,
      redeclare final model HeatTransferModel_NS =
          HeatTransferModel_NS_evap,
      redeclare final model HeatTransferModel_WE =
          HeatTransferModel_WE_evap,
      redeclare final model PressureDropModel =
          PressureDropModel_evap,
      final liquidType=liquidType_evap,
      final vleType1=vleType1,
      final vleType2=vleType2,
    nPorts_vaporPort_comp1=2,
    nPorts_vaporPort_comp2=2)
    "Model of the evaporator"
    annotation (Placement(transformation(extent={{-16,-78},{16,-62}})));

protected
  Components.Valves.BinaryVLEValve_ConstantFillingLevel returnValve(
    final no_components=no_components,
    final fillingLevel=condenser.phaseSeperator.fillingLevel,
    kp=0.1,
    setPoint_fillingLevel=0.1,
    final restrictFlow_BA=false)
    "Model of the valve returning the condensed refrigerant to the evaporator"
    annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=90,
        origin={0,0})));

  //
  // Definition of connectors
  //
public
  TIL.Connectors.LiquidPort portA_evap(final liquidType=liquidType_evap)
    "Port A of evaporator"
    annotation (Placement(transformation(extent={{-98,-80},{-78,-60}}),
        iconTransformation(extent={{-98,-80},{-78,-60}})));
  TIL.Connectors.LiquidPort portB_evap(final liquidType=liquidType_evap)
    "Port B of evaporator"
    annotation (Placement(transformation(extent={{78,-80},{98,-60}}),
        iconTransformation(extent={{78,-80},{98,-60}})));

  TIL.Connectors.LiquidPort portA_cond(final liquidType=liquidType_cond)
    "Port A of condenser"
    annotation (Placement(transformation(extent={{-98,60},{-78,80}}),
        iconTransformation(extent={{-98,60},{-78,80}})));
  TIL.Connectors.LiquidPort portB_cond(final liquidType=liquidType_cond)
    "Port B of condenser"
    annotation (Placement(transformation(extent={{78,60},{98,80}}),
        iconTransformation(extent={{78,60},{98,80}})));

  TIL.Connectors.LiquidPort portA_bed1(final liquidType=liquidType_adsorber)
    "Port A of adsorber bed 1"
    annotation (Placement(transformation(extent={{-100,-20},{-80,0}}),
        iconTransformation(extent={{-100,-20},{-80,0}})));
  TIL.Connectors.LiquidPort portB_bed1(final liquidType=liquidType_adsorber)
    "Port B of adsorber bed 1"
    annotation (Placement(transformation(extent={{-100,0},{-80,20}}),
        iconTransformation(extent={{-100,0},{-80,20}})));

  TIL.Connectors.LiquidPort portB_bed2(final liquidType=liquidType_adsorber)
    "Port B of adsorber bed 2"
    annotation (Placement(transformation(extent={{80,0},{100,20}}),
        iconTransformation(extent={{80,0},{100,20}})));
  TIL.Connectors.LiquidPort portA_bed2(final liquidType=liquidType_adsorber)
    "Port A of adsorber bed 2"
    annotation (Placement(transformation(extent={{80,-20},{100,0}}),
        iconTransformation(extent={{80,-20},{100,0}})));

equation
  //
  // Connections of peripherial components
  //
  connect(portA_evap, evaporator.portA) annotation (Line(
      points={{-88,-70},{-16,-70}},
      color={0,170,238},
      thickness=0.5));
  connect(evaporator.portB, portB_evap) annotation (Line(
      points={{16,-70},{88,-70}},
      color={0,170,238},
      thickness=0.5));
  connect(portA_cond, condenser.portA) annotation (Line(
      points={{-88,70},{-16,70}},
      color={0,170,238},
      thickness=0.5));
  connect(condenser.portB, portB_cond) annotation (Line(
      points={{16,70},{88,70}},
      color={0,170,238},
      thickness=0.5));
  connect(portA_bed1, adsorberBed1.liquidPortA) annotation (Line(
      points={{-90,-10},{-80,-10},{-80,-8},{-60,-8}},
      color={0,170,238},
      thickness=0.5));
  connect(adsorberBed1.liquidPortB, portB_bed1) annotation (Line(
      points={{-60,8},{-80,8},{-80,10},{-90,10}},
      color={0,170,238},
      thickness=0.5));
  connect(portA_bed2, adsorberBed2.liquidPortA) annotation (Line(
      points={{90,-10},{80,-10},{80,-8},{60,-8}},
      color={0,170,238},
      thickness=0.5));
  connect(adsorberBed2.liquidPortB, portB_bed2) annotation (Line(
      points={{60,8},{80,8},{80,10},{90,10}},
      color={0,170,238},
      thickness=0.5));

  //
  // Connections of main components
  //
  connect(evaporator.vaporPorts_comp1[1], adsorberBed1.vlePortB[1]) annotation (
      Line(
      points={{-6,-63},{-6,-58},{0,-58},{0,-40},{-40,-40},{-40,-19}},
      color={0,140,72},
      thickness=0.5));
  connect(evaporator.vaporPorts_comp2[1], adsorberBed1.vlePortB[2]) annotation (
      Line(
      points={{6,-63},{6,-58},{0,-58},{0,-40},{-40,-40},{-40,-21}},
      color={0,140,72},
      thickness=0.5));
  connect(condenser.vaporPorts_comp1[1], adsorberBed1.vlePortA[1]) annotation (
      Line(
      points={{-6,63},{-6,58},{0,58},{0,40},{-40,40},{-40,19}},
      color={0,140,72},
      thickness=0.5));
  connect(condenser.vaporPorts_comp2[1], adsorberBed1.vlePortA[2]) annotation (
      Line(
      points={{6,63},{6,58},{0,58},{0,40},{-40,40},{-40,21}},
      color={0,140,72},
      thickness=0.5));
  connect(evaporator.vaporPorts_comp1[2], adsorberBed2.vlePortB[1]) annotation (
      Line(
      points={{-6,-61},{-6,-58},{0,-58},{0,-40},{40,-40},{40,-19}},
      color={0,140,72},
      thickness=0.5));
  connect(evaporator.vaporPorts_comp2[2], adsorberBed2.vlePortB[2]) annotation (
      Line(
      points={{6,-61},{6,-58},{0,-58},{0,-40},{40,-40},{40,-21}},
      color={0,140,72},
      thickness=0.5));
  connect(condenser.vaporPorts_comp1[2], adsorberBed2.vlePortA[1]) annotation (
      Line(
      points={{-6,61},{-6,58},{0,58},{0,40},{40,40},{40,19}},
      color={0,140,72},
      thickness=0.5));
  connect(condenser.vaporPorts_comp2[2], adsorberBed2.vlePortA[2]) annotation (
      Line(
      points={{6,61},{6,58},{0,58},{0,40},{40,40},{40,21}},
      color={0,140,72},
      thickness=0.5));
  connect(returnValve.vlePortB, condenser.liquidPort) annotation (Line(
      points={{0,10},{0,80},{0,80},{0,78}},
      color={0,140,72},
      thickness=0.5));
  connect(returnValve.vlePortA, evaporator.liquidPort) annotation (Line(
      points={{0,-10},{0,-80},{0,-80},{0,-78}},
      color={0,140,72},
      thickness=0.5));

  //
  // Annotations
  //
  annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
        Line(
          points={{-86,8},{-4,20},{-64,0},{-4,-20},{-86,-10}},
          color={0,0,0},
          thickness=1),
        Line(
          points={{86,8},{4,20},{64,0},{4,-20},{86,-10}},
          color={0,0,0},
          thickness=1),
        Ellipse(
          extent={{54,6},{48,12}},
          lineColor={0,140,72},
          lineThickness=1,
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-48,-14},{-54,-8}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-28,4},{-34,10}},
          lineColor={0,140,72},
          lineThickness=1,
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-24,-24},{-30,-18}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-6,22},{-12,28}},
          lineColor={0,140,72},
          lineThickness=1,
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{68,14},{62,20}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{80,10},{74,16}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-40,16},{-46,22}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-50,14},{-56,20}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-74,-10},{-80,-4}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-64,-10},{-70,-4}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-48,-24},{-54,-18}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{28,6},{22,12}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{28,-24},{22,-18}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{72,-20},{66,-14}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-74,-18},{-80,-12}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-60,-20},{-66,-14}},
          lineColor={0,140,72},
          lineThickness=1,
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{50,16},{44,22}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{30,18},{24,24}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{64,-20},{58,-14}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{46,0},{40,6}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{64,4},{58,10}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{74,4},{68,10}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-18,8},{-24,14}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-22,18},{-28,24}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-40,-6},{-46,0}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-56,4},{-62,10}},
          lineColor={0,140,72},
          lineThickness=1,
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-30,18},{-36,24}},
          lineColor={0,140,72},
          lineThickness=1,
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-60,12},{-66,18}},
          lineColor={0,140,72},
          lineThickness=1,
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-74,2},{-80,8}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{60,-10},{54,-4}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{40,16},{34,22}},
          lineColor={0,140,72},
          lineThickness=1,
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{18,20},{12,26}},
          lineColor={0,140,72},
          lineThickness=1,
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-10,-26},{-16,-20}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-74,10},{-80,16}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{68,-12},{62,-6}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{76,-10},{70,-4}},
          lineColor={0,140,72},
          lineThickness=1,
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{10,12},{4,18}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-20,-12},{-26,-6}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-30,-8},{-36,-2}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-64,4},{-70,10}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{28,-12},{22,-6}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{38,-8},{32,-2}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{54,-2},{48,4}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-36,-24},{-42,-18}},
          lineColor={0,140,72},
          lineThickness=1,
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{50,-22},{44,-16}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{38,-24},{32,-18}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Rectangle(
          extent={{-80,-76},{80,-92}},
          lineColor={28,108,200},
          lineThickness=0.5,
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Polygon(
          points={{-80,-86},{-80,-66},{-52,-76},{-34,-74},{-4,-68},{16,-76},{44,
              -70},{76,-70},{82,-82},{-80,-86}},
          lineColor={28,108,200},
          lineThickness=0.5,
          smooth=Smooth.Bezier,
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Polygon(
          points={{-26,-74},{-26,-74},{-38,-60},{-14,-60},{-26,-74}},
          lineColor={0,0,0},
          lineThickness=0.5),
        Ellipse(
          extent={{-64,-50},{-76,-62}},
          lineColor={28,108,200},
          lineThickness=0.5,
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{22,-60},{10,-72}},
          lineColor={0,140,72},
          lineThickness=0.5,
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-2,-52},{-14,-64}},
          lineColor={28,108,200},
          lineThickness=0.5,
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{12,-50},{0,-62}},
          lineColor={28,108,200},
          lineThickness=0.5,
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{40,-54},{28,-66}},
          lineColor={28,108,200},
          lineThickness=0.5,
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-40,-52},{-52,-64}},
          lineColor={0,140,72},
          lineThickness=0.5,
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-54,-60},{-66,-72}},
          lineColor={0,140,72},
          lineThickness=0.5,
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{58,-56},{46,-68}},
          lineColor={28,108,200},
          lineThickness=0.5,
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{72,-54},{60,-66}},
          lineColor={0,140,72},
          lineThickness=0.5,
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Polygon(
          points={{-80,84},{-80,64},{-52,74},{-34,72},{-4,66},{16,74},{44,68},{78,
              68},{82,82},{-80,84}},
          lineColor={28,108,200},
          lineThickness=0.5,
          smooth=Smooth.Bezier,
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Rectangle(
          extent={{-80,92},{80,76}},
          lineColor={28,108,200},
          lineThickness=0.5,
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Rectangle(
          extent={{-80,92},{80,48}},
          lineColor={0,0,0},
          lineThickness=1),
        Rectangle(
          extent={{-80,-48},{80,-92}},
          lineColor={0,0,0},
          lineThickness=1),
        Polygon(
          points={{-44,76},{-44,76},{-56,62},{-32,62},{-44,76}},
          lineColor={0,0,0},
          lineThickness=0.5),
        Ellipse(
          extent={{-62,64},{-74,52}},
          lineColor={28,108,200},
          lineThickness=0.5,
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-20,62},{-32,50}},
          lineColor={28,108,200},
          lineThickness=0.5,
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{4,66},{-8,54}},
          lineColor={0,140,72},
          lineThickness=0.5,
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{24,64},{12,52}},
          lineColor={28,108,200},
          lineThickness=0.5,
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{46,66},{34,54}},
          lineColor={28,108,200},
          lineThickness=0.5,
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{72,66},{60,54}},
          lineColor={0,140,72},
          lineThickness=0.5,
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Rectangle(
          extent={{-100,100},{100,-100}},
          lineColor={0,0,0},
          lineThickness=1),
        Ellipse(
          extent={{60,14},{54,20}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{82,-8},{76,-2}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{16,-26},{10,-20}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{44,-14},{38,-8}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Text(
          extent={{-100,140},{100,100}},
          lineColor={0,0,0},
          textString="Chiller"),
        Line(
          points={{-40,-46},{-40,-34}},
          color={28,108,200},
          arrow={Arrow.None,Arrow.Filled}),
        Line(
          points={{-40,32},{-40,46}},
          color={28,108,200},
          arrow={Arrow.None,Arrow.Filled}),
        Line(
          points={{40,-46},{40,-34}},
          color={28,108,200},
          arrow={Arrow.None,Arrow.Filled}),
        Line(
          points={{40,32},{40,46}},
          color={28,108,200},
          arrow={Arrow.None,Arrow.Filled}),
        Rectangle(
          extent={{-82,30},{0,-32}},
          lineColor={0,0,0},
          lineThickness=1),
        Rectangle(
          extent={{0,30},{82,-32}},
          lineColor={0,0,0},
          lineThickness=1),
        Ellipse(
          extent={{-68,16},{-74,22}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-60,20},{-66,26}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-74,22},{-80,28}},
          lineColor={0,140,72},
          lineThickness=1,
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-50,22},{-56,28}},
          lineColor={0,140,72},
          lineThickness=1,
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-36,22},{-42,28}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-14,20},{-20,26}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-68,-22},{-74,-16}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-74,-28},{-80,-22}},
          lineColor={0,140,72},
          lineThickness=1,
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-66,-30},{-72,-24}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-4,-16},{-10,-10}},
          lineColor={0,140,72},
          lineThickness=1,
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-42,-30},{-48,-24}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-30,-30},{-36,-24}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-18,-30},{-24,-24}},
          lineColor={0,140,72},
          lineThickness=1,
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-2,-30},{-8,-24}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-68,-4},{-74,2}},
          lineColor={0,140,72},
          lineThickness=1,
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-56,-12},{-62,-6}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-58,-28},{-64,-22}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-48,6},{-54,12}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-40,-14},{-46,-8}},
          lineColor={0,140,72},
          lineThickness=1,
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-46,-2},{-52,4}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-36,0},{-42,6}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-24,-4},{-30,2}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-32,-16},{-38,-10}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-40,8},{-46,14}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-12,-14},{-18,-8}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-14,-4},{-20,2}},
          lineColor={0,140,72},
          lineThickness=1,
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-12,4},{-18,10}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-6,10},{-12,16}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-4,2},{-10,8}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-4,-6},{-10,0}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{78,18},{72,24}},
          lineColor={0,140,72},
          lineThickness=1,
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{68,22},{62,28}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{58,22},{52,28}},
          lineColor={0,140,72},
          lineThickness=1,
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{44,22},{38,28}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{36,22},{30,28}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{24,22},{18,28}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{10,22},{4,28}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{80,0},{74,6}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{72,-2},{66,4}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{80,-18},{74,-12}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{78,-26},{72,-20}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{72,-30},{66,-24}},
          lineColor={0,140,72},
          lineThickness=1,
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{64,-30},{58,-24}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{52,-12},{46,-6}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{58,-22},{52,-16}},
          lineColor={0,140,72},
          lineThickness=1,
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{56,-30},{50,-24}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{46,-30},{40,-24}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{34,-30},{28,-24}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{24,-30},{18,-24}},
          lineColor={0,140,72},
          lineThickness=1,
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{10,-30},{4,-24}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{38,2},{32,8}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{44,-6},{38,0}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{30,-2},{24,4}},
          lineColor={0,140,72},
          lineThickness=1,
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{20,-14},{14,-8}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{12,-16},{6,-10}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{20,8},{14,14}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{14,6},{8,12}},
          lineColor={0,140,72},
          lineThickness=1,
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{22,0},{16,6}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{22,-8},{16,-2}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{12,-8},{6,-2}},
          lineColor={0,140,72},
          lineThickness=1,
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{10,0},{4,6}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{44,8},{38,14}},
          lineColor={244,125,35},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid)}),                      Diagram(
        coordinateSystem(preserveAspectRatio=false)));
end TwoBedAdsorptionChiller_BinaryMixture;
