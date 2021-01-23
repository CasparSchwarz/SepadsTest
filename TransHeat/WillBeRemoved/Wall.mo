within TransHeat.WillBeRemoved;
package Wall "Package containing workin wall cells"
  extends Internals.ClassTypes.ComponentPackage;
  model WallCell "Model of a wall element"

    //
    // Definition of parameters
    //
   parameter Internals.Types.BalancingWallElement balancingWallElement=
     Internals.Types.BalancingWallElement.NS
     "Balancing method for wall cell"
      annotation(Dialog(tab = "General", group = "Heat Transfer"));

    parameter Boolean fixed_startValues = true
      "= true, if fixed start values are assumed for state variables"
      annotation(Dialog(group = "General", tab = "Initialisation"));

    parameter Modelica.SIunits.Temperature TInitial = 283.15
      "Initial value for specific temperature"
      annotation(Dialog(group = "Initialisation", tab = "Initialisation"));

    parameter Boolean steadyState = false
      "Handling of the energy equation"
      annotation(Dialog(tab = "Advanced", group = "Numerics"));

    //
    // Definition of inner parameters
    //
    inner parameter Components.Cells.Geometry.WallCell cellGeometry
      "Cell geometry" annotation (Dialog(tab="General", group="Geometry"));

    //
    // Definition of final parameters and constants
    //
    final parameter Modelica.SIunits.Mass mass = wallMaterial.d*cellGeometry.volume
      "Mass of wall cell"
      annotation(Dialog(tab = "General", group = "Geometry"));

    //
    // Definition of models
    //
    replaceable model WallMaterial =
      TILMedia.SolidTypes.TILMedia_Aluminum
      constrainedby TILMedia.SolidTypes.BaseSolid
      "Wall material model"
      annotation(choicesAllMatching=true,
                 Dialog(tab = "General", group = "Geometry"));

    replaceable model HeatTransferModel_NS =
      TransHeat.Components.Cells.TransportPhenomena.HeatTransfer.Wall.ConstantR
      constrainedby
      TransHeat.Components.Cells.TransportPhenomena.HeatTransfer.BaseClasses.partialWallHeatTransfer
      "Heat transfer model for north-south direction"
      annotation(Dialog(tab = "General", group = "Heat Transfer"),
                 choices(choice(redeclare model HeatTransferModel_NS =
              TransHeat.Components.Cells.TransportPhenomena.HeatTransfer.Wall.ConstantR
                           "Wall cell | Constant heat transfer resistance of cell"),
                         choice(redeclare model HeatTransferModel_NS =
              TransHeat.Components.Cells.TransportPhenomena.HeatTransfer.Wall.LambdaPlain_GeometryBased
                           "Wall cell | Geometry-based heat transfer coefficient for plain heat flow"),
                         choice(redeclare model HeatTransferModel_NS =
              TransHeat.Components.Cells.TransportPhenomena.HeatTransfer.Wall.LambdaCircular_GeometryBased
                           "Wall cell | Geometry-based heat transfer coefficient for circular heat flow")));

    replaceable model HeatTransferModel_WE =
      TransHeat.Components.Cells.TransportPhenomena.HeatTransfer.Wall.ConstantR
      constrainedby
      TransHeat.Components.Cells.TransportPhenomena.HeatTransfer.BaseClasses.partialWallHeatTransfer
       "Heat transder model for west-east direction"
      annotation(Dialog(tab = "General", group = "Heat Transfer"),
                 choices(choice(redeclare model HeatTransferModel_WE =
              TransHeat.Components.Cells.TransportPhenomena.HeatTransfer.Wall.ConstantR
                           "Wall cell | Constant heat transfer resistance of cell"),
                         choice(redeclare model HeatTransferModel_WE =
              TransHeat.Components.Cells.TransportPhenomena.HeatTransfer.Wall.LambdaPlain_GeometryBased
                           "Wall cell | Geometry-based heat transfer coefficient for plain heat flow"),
                         choice(redeclare model HeatTransferModel_WE =
              TransHeat.Components.Cells.TransportPhenomena.HeatTransfer.Wall.LambdaCircular_GeometryBased
                           "Wall cell | Geometry-based heat transfer coefficient for circular heat flow")));

    //
    // Instantiation of models
    //
    TILMedia.Solid wallMaterial(
      final T = T,
      redeclare final model SolidType = WallMaterial)
      "Wall material properties"
      annotation(Placement(transformation(extent={{-10,-12},{10,8}},rotation=0)));

     HeatTransferModel_NS heatTransferModel_NS
       "Heat transfer model for heat transfer between wall and heat transfer fluid"
       annotation(Placement(transformation(extent={{20,40},{40,60}},rotation=0)));

     HeatTransferModel_WE heatTransferModel_WE
       "Heat transfer model for heat transfer between wall and heat transfer fluid"
       annotation(Placement(transformation(extent={{60,20},{80,40}},rotation=0)));

    //
    // Definition of connectors
    //
    TIL.Connectors.HeatPort heatPort_N
      "Heat port at north"
      annotation (Placement(transformation(extent={{-10,90},{10,110}})));
    TIL.Connectors.HeatPort heatPort_E
      "Heat port at east"
      annotation (Placement(transformation(extent={{90,-10},{110,10}})));
    TIL.Connectors.HeatPort heatPort_S
      "Heat port at south"
      annotation (Placement(transformation(extent={{-10,-110},{10,-90}})));
    TIL.Connectors.HeatPort heatPort_W
      "Heat port at west"
      annotation (Placement(transformation(extent={{-110,-10},{-90,10}})));

    //
    // Definition of variables
    //
    Modelica.SIunits.Temperature T(
      start = TInitial,
      fixed = fixed_startValues)
      "Temperature of wall material";

    //
    // Definition of inner variables
    //
    inner TILMedia.Internals.SolidPropertyRecord properties(
      final d = wallMaterial.d,
      final T = wallMaterial.T,
      final cp = wallMaterial.cp,
      final lambda = wallMaterial.lambda)
      "Wall property record for calculation of transport phenomena"
      annotation(Placement(transformation(extent={{80,-100},{100,-80}},rotation=0)));

  equation
    //
    // Energy balance
    //
    if steadyState then
      0 = heatPort_N.Q_flow + heatPort_E.Q_flow +
        heatPort_S.Q_flow + heatPort_W.Q_flow
        "Steady-state energy balance of wall cell";

    else
      mass*wallMaterial.cp*der(T) = heatPort_N.Q_flow + heatPort_E.Q_flow +
        heatPort_S.Q_flow + heatPort_W.Q_flow
        "Energy balance of wall cell";

    end if;

    //
    // Calculation of heat flows
    //
    if balancingWallElement == Internals.Types.BalancingWallElement.NoResistances then
      //
      // No heat resistances: Wall cell has homogeneous temperature
      //
      heatPort_N.T = T;
      heatPort_E.T = T;
      heatPort_S.T = T;
      heatPort_W.T = T;

    elseif balancingWallElement == Internals.Types.BalancingWallElement.NS then
      //
      // Only heat resistance for north-south direction
      //
      heatPort_N.Q_flow = (heatPort_N.T-T)*heatTransferModel_NS.k_CenterPort;
      heatPort_E.T = T;
      heatPort_S.Q_flow = (heatPort_S.T-T)*heatTransferModel_NS.k_PortCenter;
      heatPort_W.T = T;

    elseif balancingWallElement == Internals.Types.BalancingWallElement.WE then
      //
      // Only heat resistance for west-east direction
      //
      heatPort_N.T = T;
      heatPort_E.Q_flow = (heatPort_E.T-T)*heatTransferModel_WE.k_CenterPort;
      heatPort_S.T = T;
      heatPort_W.Q_flow = (heatPort_W.T-T)*heatTransferModel_WE.k_PortCenter;

    elseif balancingWallElement == Internals.Types.BalancingWallElement.NSandWE then
      //
      // No heat resistances: Wall cell has homogeneous temperature
      //
      heatPort_N.Q_flow = (heatPort_N.T-T)*heatTransferModel_NS.k_CenterPort;
      heatPort_E.Q_flow = (heatPort_E.T-T)*heatTransferModel_WE.k_CenterPort;
      heatPort_S.Q_flow = (heatPort_S.T-T)*heatTransferModel_NS.k_PortCenter;
      heatPort_W.Q_flow = (heatPort_W.T-T)*heatTransferModel_WE.k_PortCenter;

    end if;

    annotation (Diagram(graphics={
          Line(
            points={{-20,-80},{-20,80}},
            color={0,0,0},
            arrow={Arrow.None,Arrow.Filled}),
          Line(
            points={{-80,-20},{80,-20}},
            color={0,0,0},
            arrow={Arrow.None,Arrow.Filled}),
          Text(
            extent={{-10,-30},{70,-50}},
            lineColor={0,0,0},
            textString="Design direction"),
          Text(
            extent={{-40,10},{40,-10}},
            lineColor={0,0,0},
            textString="Design direction",
            origin={-40,30},
            rotation=90)}), Icon(graphics={Rectangle(
            extent={{-100,100},{100,-100}},
            lineColor={0,0,0},
            fillColor={255,255,255},
            fillPattern=FillPattern.Forward)}));
  end WallCell;
end Wall;
