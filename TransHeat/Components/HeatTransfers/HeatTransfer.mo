within TransHeat.Components.HeatTransfers;
model HeatTransfer
  "Model of heat transfer resistance"

  //
  // Definition of parameters
  //
  parameter Integer n_A(min=1) = 1
    "Number of heat ports A"
    annotation(Dialog(tab = "General", group = "Discretisation"));
  parameter Integer n_B(min=1) = 1
    "Number of heat ports B"
    annotation(Dialog(tab = "General", group = "Discretisation"));

  //
  // Definition of models
  //
  replaceable model HeatTransfer =
    HeatTransferPhenomena.ConstantAlpha
    constrainedby HeatTransferPhenomena.PartialHeatTransfer
    "Heat transfer model"
    annotation(Dialog(tab = "General", group = "Heat transfer"),
      choicesAllMatching = true);

  HeatTransfer heatTransfer
    "Overall Heat transfer resistance"
    annotation (Placement(transformation(extent={{-10,-10},{10,10}})));

  //
  // Definition of connectors
  //
  TIL.Connectors.HeatPort heatPortA[n_A]
    "Heat port A"
    annotation (Placement(transformation(extent={{-110,-10},{-90,10}})));
  TIL.Connectors.HeatPort heatPortB[n_B]
    "Heat port B"
    annotation (Placement(transformation(extent={{90,-10},{110,10}})));

equation
  //
  // Assertions
  //
  if n_A < n_B then
    assert(rem(n_B, n_A) == 0,
      "Number of heat ports A must be factor of number of heat ports B!");

  elseif n_A > n_B then
    assert(rem(n_A, n_B) == 0,
      "Number of heat ports A must be factor of number of heat ports B!");

  end if;

  //
  // Calculation of heat ports depending on discretisation approach
  //
  if n_A < n_B then
    //
    // Number of heat ports A is less than number of heat ports B:
    // Connect multiple heat ports B with one heat port A!
    //
    0 = sum(heatPortA.Q_flow) + sum(heatPortB.Q_flow)
      "Overall energy balance";

    for i in 1:n_A-1 loop
      0 = heatPortA[i].Q_flow +
        sum(heatPortB[1+(i-1)*integer(n_B/n_A):i*integer(n_B/n_A)].Q_flow)
        "N-1 energy balances";
    end for;

    for i in 1:n_A loop
      for j in 1:integer(n_B/n_A) loop
        heatPortB[j+(i-1)*integer(n_B/n_A)].Q_flow = heatTransfer.alphaA/n_B *
          (heatPortB[j+(i-1)*integer(n_B/n_A)].T - heatPortA[i].T)
          "Heat flow calculation depending on discretisation";
      end for;
    end for;

  elseif n_A > n_B then
    //
    // Number of heat ports A is greater than number of heat ports B:
    // Connect multiple heat ports A with one heat port A!
    //
    0 = sum(heatPortA.Q_flow) + sum(heatPortB.Q_flow)
      "Overall energy balance";

    for i in 1:n_B-1 loop
      0 = heatPortB[i].Q_flow +
        sum(heatPortA[1+(i-1)*integer(n_A/n_B):i*integer(n_A/n_B)].Q_flow)
        "N-1 energy balances";
    end for;

    for i in 1:n_B loop
      for j in 1:integer(n_A/n_B) loop
        heatPortA[j+(i-1)*integer(n_A/n_B)].Q_flow = heatTransfer.alphaA/n_A *
          (heatPortA[j+(i-1)*integer(n_A/n_B)].T - heatPortB[i].T)
          "Heat flow calculation depending on discretisation";
      end for;
    end for;
  else
    //
    // Number of heat ports A equals number of heat ports B:
    // Connect one heat port A with one heat port B!
    //
    0 = sum(heatPortA.Q_flow) + sum(heatPortB.Q_flow)
      "Overall energy balance";

    for i in 1:n_A-1 loop
      0 = heatPortA[i].Q_flow + heatPortB[i].Q_flow
        "N-1 energy balances";
    end for;

    for i in 1:n_A loop
      heatPortB[i].Q_flow = heatTransfer.alphaA/n_A *
        (heatPortB[i].T - heatPortA[i].T)
        "Heat flow calculation depending on discretisation";
    end for;

  end if;

  annotation (Icon(coordinateSystem(preserveAspectRatio=false, extent={{-100,
            -40},{100,40}}),
                        graphics={Rectangle(
          extent={{-100,40},{100,-40}},
          lineColor={238,46,47},
          lineThickness=0.5), Text(
          extent={{-80,20},{80,-20}},
          lineColor={0,0,0},
          lineThickness=1,
          fillColor={244,125,35},
          fillPattern=FillPattern.None,
          textString="k * (T_A-T_b)")}),
                         Diagram(coordinateSystem(preserveAspectRatio=false,
          extent={{-100,-40},{100,40}})));
end HeatTransfer;
