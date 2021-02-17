within TransHeat.Media.VLE.GibbsExcess.ActivityCoefficient.Validation.TIL_VLE.AuxillaryModels;
model VLEPressures_N2_Tx
  "Calculates equilibrium pressure p and molar vapor composition y_m at given 
   equilibrium temperature T and molar liquid composition x_m of a binary
   mixture"

  //
  // Definition of model inputs
  //
  final parameter Integer no_components = 2
    "Number of components"
    annotation(Dialog(tab="General", group="Mixture"));
  parameter Modelica.SIunits.MolarMass[no_components] M_i=
    {0.01801528, 0.04607}
    "Molar masses of all components"
    annotation(Dialog(tab="General", group="Mixture"));
  parameter Modelica.SIunits.Temperature T = 273.15
    "Equilibrium temperature"
    annotation(Dialog(tab="General", group="Mixture"));

  //
  // Definition of media models
  //
  parameter TILMedia.VLEFluidTypes.TILMedia_Water vleFluidType1
    "First component"
    annotation(Dialog(tab="General", group="Mixture"));
  parameter TILMedia.VLEFluidTypes.TILMedia_Ethanol vleFluidType2
    "Scond components"
    annotation(Dialog(tab="General", group="Mixture"));

  replaceable model ActivityModel =
    Wilson.ParametrizedModels.AspenApproach_WaterEthanol
    constrainedby BaseClasses.partialActivityModel
    "Model to calculate activity coefficients"
    annotation(Dialog(tab="General", group="Vapor-Liquid-Equilibrium"),
               __Dymola_choicesAllMatching=true,
    Documentation(info="<html>
<p>
A short introduction.
</p>
<h4>Main equations</h4>
<p>
Most important equations (e.g., mass and energy balances).
</p>
<h4>Assumptions and limitations</h4>
<p>
Main assumptions and limitations (e.g., ideal mixture).
</p>
<h4>Typical use</h4>
<p>
Typical use of model (e.g., to calculate mass transfer within sorbent).
</p>
<h4>Important parameters and options</h4>
<p>
Main parameters and options of the model (e.g., description of most important flags).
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
<h4>References</h4>
<p>
xxx
</p>
</html>"));

  //
  // Definition of parameters required to create plots
  //
protected
  parameter Modelica.SIunits.Pressure p_sat1=
    TILMedia.VLEFluidFunctions.bubblePressure_Txi(T=T,
      vleFluidType=vleFluidType1)
    "Saturation temperature of first component";
  parameter Modelica.SIunits.Pressure p_sat2=
    TILMedia.VLEFluidFunctions.bubblePressure_Txi(T=T,
      vleFluidType=vleFluidType2)
    "Saturation temperature of second component";
  parameter Modelica.SIunits.Pressure[no_components] p_sat={p_sat1,p_sat2}
    "Saturation pressures";

  parameter Modelica.SIunits.Density d_l_1=
    TILMedia.VLEFluidFunctions.bubbleDensity_Txi(T=T,
      vleFluidType=vleFluidType1)
    "Saturated liquid density of first component";
  parameter Modelica.SIunits.Density d_l_2=
    TILMedia.VLEFluidFunctions.bubbleDensity_Txi(T=T,
      vleFluidType=vleFluidType2)
    "Saturated liquid density of second component";

  parameter Modelica.SIunits.Density d_v_1=
    TILMedia.VLEFluidFunctions.dewDensity_Txi(T=T,
      vleFluidType=vleFluidType1)
    "Saturated vapor density of first component";
  parameter Modelica.SIunits.Density d_v_2=
    TILMedia.VLEFluidFunctions.dewDensity_Txi(T=T,
      vleFluidType=vleFluidType2)
    "Saturated vapor density of second component";

  parameter Modelica.SIunits.SpecificEnthalpy h_l_1=
    TILMedia.VLEFluidFunctions.bubbleSpecificEnthalpy_Txi(T=T,
      vleFluidType=vleFluidType1)
    "Saturated liquid specific enthalpy of first component";
  parameter Modelica.SIunits.SpecificEnthalpy h_l_2=
    TILMedia.VLEFluidFunctions.bubbleSpecificEnthalpy_Txi(T=T,
      vleFluidType=vleFluidType2)
    "Saturated liquid specific enthalpy of second component";

  parameter Modelica.SIunits.SpecificEnthalpy h_v_1=
    TILMedia.VLEFluidFunctions.dewSpecificEnthalpy_Txi(T=T,
      vleFluidType=vleFluidType1)
    "Saturated vapor specific enthalpy of first component";
  parameter Modelica.SIunits.SpecificEnthalpy h_v_2=
    TILMedia.VLEFluidFunctions.dewSpecificEnthalpy_Txi(T=T,
      vleFluidType=vleFluidType2)
    "Saturated vapor specific enthalpy of second component";

  //
  // Activity model
  //
public
  ActivityModel activityModel(
    final T=T,
    final x_m=x_m)
    "Model to calculate activity coefficients"
    annotation (Placement(transformation(extent={{-60,-10},{-40,10}})));

  //
  // Definition of variables to calculate mole fraction at VLE
  //
  Modelica.SIunits.Pressure p(displayUnit="Pa")
    "Current equilibrium pressure";

  Modelica.SIunits.MoleFraction[no_components] x_m
    "Liquid molar fractions of all components";
  Modelica.SIunits.MoleFraction[no_components] y_m
    "Vapor molar fractions of all components";

  Modelica.SIunits.Density d_l= 1/ (x_m[1] / d_l_1 + x_m[2] / d_l_2)
    "Saturated liquid density";
  Modelica.SIunits.Density d_v= 1/ (y_m[1] / d_v_1 + y_m[2] / d_v_2)
    "Saturated liquid density";
  Modelica.SIunits.Density d_v_idGm= 1/ (Modelica.Constants.R * T / p)
    "Saturated vapor density: Ideal mixture!";

  Modelica.SIunits.SpecificEnthalpy h_l= (x_m[1] * h_l_1 * M_i[1] +
    x_m[2] * h_l_2 * M_i[2]) / sum(x_m .* M_i)
    "Saturated liquid specific enthalpy";
  Modelica.SIunits.SpecificEnthalpy h_v= (y_m[1] * h_v_1 * M_i[1] +
    y_m[2] * h_v_2 * M_i[2]) / sum(y_m .* M_i)
    "Saturated vapor specific enthalpy";

  Modelica.SIunits.SpecificEnthalpy delta_h_l_0= abs(h_l-h_l_2)
    "Saturated liquid specific enthalpy: Time 0 -> Pure second component";
  Modelica.SIunits.SpecificEnthalpy delta_h_v_0= abs(h_v-h_v_2)
    "Saturated vapor specific enthalpy: Time 0 -> Pure second component";

  //
  // Reference data
  //
  Modelica.Blocks.Sources.CombiTimeTable referenceData(table=table,
    extrapolation=Modelica.Blocks.Types.Extrapolation.HoldLastPoint)
    "Table containing reference data: x_1, p_l, y_1, p_v"
    annotation (Placement(transformation(extent={{-30,-10},{-10,10}})));
  Modelica.Blocks.Tables.CombiTable1Ds inter_p_liq(table=table[:, 2:5])
    "Table to interpolate saturated liquid pressure"
    annotation (Placement(transformation(extent={{10,10},{30,30}})));
  Modelica.Blocks.Tables.CombiTable1Ds inter_p_vap(table=table[:, 6:9])
    "Table to interpolate saturated vapor pressure"
    annotation (Placement(transformation(extent={{10,-10},{30,-30}})));

  Modelica.SIunits.Pressure p_liq_RefProp(displayUnit="Pa")=
    inter_p_liq.y[1]
    "Liquid pressure according to reference data";
  Modelica.SIunits.Pressure p_vap_RefProp(displayUnit="Pa")=
    inter_p_vap.y[1]
    "Vapor pressure according to reference data";

  Modelica.SIunits.Density d_l_RefProp=
    inter_p_liq.y[2]
    "Saturated liquid density according to reference data";
  Modelica.SIunits.Density d_v_RefProp=
    inter_p_vap.y[2]
    "Satured vapor density according to reference data";

  Modelica.SIunits.SpecificEnthalpy h_l_RefProp=
    1000*inter_p_liq.y[3]
    "Saturated liquid specific enthalpy according to reference data";
  Modelica.SIunits.SpecificEnthalpy h_v_RefProp=
    1000*inter_p_vap.y[3]
    "Saturated vapor specific enthalpy according to reference data";
  Modelica.SIunits.SpecificEnthalpy delta_h_l_RefProp_0=
    abs(table[1,5]*1000-h_l_RefProp)
    "Saturated liquid specific enthalpy according to referene data:
     Time 0 -> Pure second component";
  Modelica.SIunits.SpecificEnthalpy delta_h_v_RefProp_0=
    abs(table[1,9]*1000-h_v_RefProp)
    "Saturated vapor specific enthalpy according to referene data:
     Time 0 -> Pure second component";

  parameter Real table[:,:]=[0,0,1601.7,806.34,-201.32,0,1601.7,0.032547,744.62;
      1,0.01,1599.8,807.72,-201.16,0.01,1599.5,0.032304,751.53; 2,0.02,1597.7,809.07,
      -200.99,0.02,1597.1,0.032058,758.53; 3,0.03,1595.7,810.41,-200.8,0.03,1594.7,
      0.031812,765.61; 4,0.04,1593.5,811.73,-200.6,0.04,1592.1,0.031563,772.78;
      5,0.05,1591.3,813.03,-200.38,0.05,1589.4,0.031312,780.04; 6,0.06,1589,814.3,
      -200.14,0.06,1586.6,0.031059,787.4; 7,0.07,1586.7,815.55,-199.9,0.07,1583.5,
      0.030803,794.84; 8,0.08,1584.2,816.78,-199.64,0.08,1580.3,0.030545,802.39;
      9,0.09,1581.7,817.98,-199.36,0.09,1576.8,0.030282,810.02; 10,0.1,1579.1,819.16,
      -199.07,0.1,1573.2,0.030017,817.76; 11,0.11,1576.4,820.32,-198.76,0.11,1569.2,
      0.029747,825.6; 12,0.12,1573.6,821.46,-198.44,0.12,1565,0.029473,833.54; 13,
      0.13,1570.8,822.58,-198.1,0.13,1560.5,0.029195,841.59; 14,0.14,1567.8,823.68,
      -197.74,0.14,1555.7,0.028912,849.75; 15,0.15,1564.8,824.76,-197.37,0.15,1550.5,
      0.028623,858.01; 16,0.16,1561.7,825.82,-196.99,0.16,1545,0.02833,866.39; 17,
      0.17,1558.5,826.87,-196.59,0.17,1539.1,0.02803,874.88; 18,0.18,1555.2,827.9,
      -196.17,0.18,1532.7,0.027725,883.48; 19,0.19,1551.8,828.93,-195.73,0.19,1526,
      0.027414,892.21; 20,0.2,1548.4,829.94,-195.28,0.2,1518.8,0.027096,901.05;
      21,0.21,1544.9,830.95,-194.81,0.21,1511.1,0.026772,910.02; 22,0.22,1541.3,
      831.96,-194.32,0.22,1503,0.026441,919.11; 23,0.23,1537.6,832.97,-193.81,0.23,
      1494.4,0.026104,928.34; 24,0.24,1533.8,833.99,-193.28,0.24,1485.2,0.025761,
      937.69; 25,0.25,1530,835.02,-192.74,0.25,1475.6,0.02541,947.18; 26,0.26,1526.1,
      836.06,-192.17,0.26,1465.4,0.025053,956.81; 27,0.27,1522.1,837.12,-191.58,
      0.27,1454.6,0.024689,966.58; 28,0.28,1518,838.2,-190.97,0.28,1443.3,0.024317,
      976.49; 29,0.29,1513.9,839.31,-190.34,0.29,1431.3,0.023938,986.55; 30,0.3,
      1509.7,840.45,-189.69,0.3,1418.6,0.02355,996.76; 31,0.31,1505.4,841.63,-189.02,
      0.31,1405.3,0.023154,1007.1; 32,0.32,1501,842.84,-188.32,0.32,1391.1,0.022749,
      1017.6; 33,0.33,1496.6,844.09,-187.61,0.33,1376.2,0.022334,1028.3; 34,0.34,
      1492.1,845.39,-186.87,0.34,1360.5,0.02191,1039.2; 35,0.35,1487.6,846.74,-186.11,
      0.35,1343.9,0.021477,1050.2; 36,0.36,1483,848.13,-185.33,0.36,1326.7,0.021037,
      1061.4; 37,0.37,1478.3,849.58,-184.52,0.37,1308.8,0.020592,1072.7; 38,0.38,
      1473.6,851.07,-183.7,0.38,1290.6,0.020145,1084.3; 39,0.39,1468.9,852.62,-182.85,
      0.39,1272.2,0.019699,1096; 40,0.4,1464.1,854.23,-181.99,0.4,1253.6,0.019257,
      1107.9; 41,0.41,1459.3,855.89,-181.1,0.41,1235.1,0.018819,1120; 42,0.42,1454.4,
      857.6,-180.19,0.42,1216.8,0.018389,1132.3; 43,0.43,1449.5,859.37,-179.26,0.43,
      1198.6,0.017965,1144.8; 44,0.44,1444.6,861.2,-178.31,0.44,1180.7,0.017551,
      1157.5; 45,0.45,1439.7,863.08,-177.35,0.45,1163.1,0.017144,1170.4; 46,0.46,
      1434.7,865.02,-176.36,0.46,1145.8,0.016747,1183.6; 47,0.47,1429.7,867.02,-175.35,
      0.47,1128.8,0.01636,1197; 48,0.48,1424.8,869.08,-174.33,0.48,1112.2,0.015981,
      1210.6; 49,0.49,1419.8,871.19,-173.28,0.49,1095.9,0.015612,1224.4; 50,0.5,
      1414.8,873.35,-172.22,0.5,1080.1,0.015252,1238.5; 51,0.51,1409.7,875.57,-171.14,
      0.51,1064.5,0.014901,1252.8; 52,0.52,1404.7,877.83,-170.04,0.52,1049.4,0.014558,
      1267.4; 53,0.53,1399.7,880.14,-168.91,0.53,1034.6,0.014225,1282.2; 54,0.54,
      1394.6,882.5,-167.77,0.54,1020.1,0.0139,1297.3; 55,0.55,1389.6,884.89,-166.6,
      0.55,1006,0.013583,1312.7; 56,0.56,1384.5,887.32,-165.41,0.56,992.2,0.013274,
      1328.4; 57,0.57,1379.4,889.79,-164.19,0.57,978.75,0.012973,1344.4; 58,0.58,
      1374.2,892.28,-162.95,0.58,965.62,0.012679,1360.6; 59,0.59,1369,894.79,-161.67,
      0.59,952.81,0.012393,1377.2; 60,0.6,1363.8,897.32,-160.37,0.6,940.3,0.012114,
      1394.1; 61,0.61,1358.4,899.86,-159.03,0.61,928.08,0.011842,1411.3; 62,0.62,
      1353,902.41,-157.65,0.62,916.15,0.011576,1428.9; 63,0.63,1347.4,904.98,-156.23,
      0.63,904.51,0.011317,1446.8; 64,0.64,1341.7,907.54,-154.77,0.64,893.13,0.011064,
      1465; 65,0.65,1335.8,910.1,-153.26,0.65,882.02,0.010818,1483.6; 66,0.66,1329.7,
      912.67,-151.71,0.66,871.16,0.010577,1502.7; 67,0.67,1323.3,915.22,-150.1,0.67,
      860.56,0.010341,1522.1; 68,0.68,1316.7,917.77,-148.43,0.68,850.19,0.010112,
      1541.9; 69,0.69,1309.7,920.32,-146.69,0.69,840.05,0.0098872,1562.1; 70,0.7,
      1302.4,922.85,-144.89,0.7,830.15,0.0096679,1582.7; 71,0.71,1294.7,925.37,-143.01,
      0.71,820.46,0.0094535,1603.8; 72,0.72,1286.5,927.87,-141.05,0.72,810.98,0.0092441,
      1625.3; 73,0.73,1277.7,930.37,-139,0.73,801.71,0.0090392,1647.4; 74,0.74,1268.4,
      932.84,-136.86,0.74,792.65,0.008839,1669.9; 75,0.75,1258.5,935.31,-134.62,
      0.75,783.77,0.0086431,1692.9; 76,0.76,1247.9,937.76,-132.26,0.76,775.09,0.0084515,
      1716.4; 77,0.77,1236.5,940.2,-129.79,0.77,766.59,0.008264,1740.5; 78,0.78,
      1224.2,942.62,-127.18,0.78,758.26,0.0080804,1765.1; 79,0.79,1211.1,945.03,
      -124.43,0.79,750.11,0.0079008,1790.3; 80,0.8,1197,947.43,-121.53,0.8,742.12,
      0.007725,1816.1; 81,0.81,1181.8,949.81,-118.46,0.81,734.3,0.0075527,1842.5;
      82,0.82,1165.5,952.19,-115.21,0.82,726.64,0.0073841,1869.6; 83,0.83,1148,954.57,
      -111.76,0.83,719.13,0.0072188,1897.3; 84,0.84,1129.3,956.94,-108.1,0.84,711.77,
      0.0070569,1925.8; 85,0.85,1109.2,959.31,-104.22,0.85,704.55,0.0068983,1954.9;
      86,0.86,1087.6,961.68,-100.08,0.86,697.47,0.0067428,1984.8; 87,0.87,1064.6,
      964.06,-95.671,0.87,690.53,0.0065903,2015.5; 88,0.88,1040.1,966.46,-90.971,
      0.88,683.73,0.0064409,2046.9; 89,0.89,1014,968.88,-85.952,0.89,677.05,0.0062943,
      2079.2; 90,0.9,986.25,971.32,-80.588,0.9,670.5,0.0061505,2112.4; 91,0.91,956.83,
      973.79,-74.85,0.91,664.07,0.0060094,2146.5; 92,0.92,925.69,976.31,-68.706,
      0.92,657.76,0.005871,2181.5; 93,0.93,892.81,978.89,-62.12,0.93,651.57,0.0057352,
      2217.5; 94,0.94,858.17,981.53,-55.056,0.94,645.49,0.0056019,2254.5; 95,0.95,
      821.74,984.25,-47.471,0.95,639.52,0.005471,2292.6; 96,0.96,783.5,987.07,-39.323,
      0.96,633.65,0.0053426,2331.8; 97,0.97,743.41,990.01,-30.56,0.97,627.89,0.0052164,
      2372.2; 98,0.98,701.41,993.09,-21.132,0.98,622.23,0.0050925,2413.8; 99,0.99,
      657.39,996.34,-10.98,0.99,616.67,0.0049708,2456.7; 100,1,611.15,999.86,0.09555,
      1,611.15,0.0048508,2500.9]
    "Table matrix containing reference data, e.g., from RefProp: 1-Index | 2-x_1
      | 3-p_liq | 4-d_liq | 5-h_liq | 6-y_1 | 7-p_vap | 8-d_vap | 9-h_vap";

  //
  // Error calculation
  //
  Modelica.SIunits.Pressure der_diff_p_liq(displayUnit="Pa")=
    abs(inter_p_liq.y[1]-p)
    "Difference between liquid pressures";
  Modelica.SIunits.Pressure der_diff_p_vap(displayUnit="Pa")=
    abs(inter_p_vap.y[1]-p)
    "Difference between vapor pressures";

  Real diff_p_liq(start=0, fixed=true)
    "Integrated difference between liquid pressures";
  Real diff_p_vap(start=0, fixed=true)
    "Integrated difference between vapor pressures";
  Real diff_total = diff_p_liq + diff_p_vap
    "Integrated total pressure difference";

equation
  //
  // Binding equations
  //
  x_m[1] = 0+time/100;
  x_m[2] = 1-x_m[1];

  y_m[2] = 1-y_m[1];

  //
  // Apply Roult's Law to calculate equilibrium pressure and vapor mole
  // fractions
  //
  p = sum(x_m .* activityModel.gamma .* p_sat);
  1/p = sum(y_m ./ (activityModel.gamma .* p_sat));

  //
  // Interpolate reference data
  //
  inter_p_vap.u = y_m[1];
  inter_p_liq.u = x_m[1];

  //
  // Integrate error
  //
  der(diff_p_liq) = der_diff_p_liq;
  der(diff_p_vap) = der_diff_p_vap;

  //
  // Annotations
  //
  annotation (
    Icon(coordinateSystem(preserveAspectRatio=false), graphics={
        Line(
          points={{-80,-80},{80,-80}},
          color={0,0,0},
          thickness=1,
          arrow={Arrow.None,Arrow.Filled}),
        Line(
          points={{-80,-80},{-80,80}},
          color={0,0,0},
          thickness=1,
          arrow={Arrow.None,Arrow.Filled}),
        Text(
          extent={{-60,-10},{60,10}},
          lineColor={0,0,0},
          lineThickness=1,
          textString="Pressure",
          origin={-90,0},
          rotation=90),
        Text(
          extent={{-60,-10},{60,10}},
          lineColor={0,0,0},
          lineThickness=1,
          origin={0,-90},
          rotation=0,
          textString="Mole Fractions"),
        Line(
          points={{4,34}},
          color={0,0,0},
          thickness=1,
          arrow={Arrow.None,Arrow.Filled}),
        Line(
          points={{-80,40},{-64,42},{-32,40},{2,26},{52,-16},{80,-60}},
          thickness=1,
          color={0,0,0},
          smooth=Smooth.Bezier),
        Line(
          points={{-80,40},{-62,42},{-46,38},{-36,30},{-30,26},{-18,2},{0,-28},
              {22,-46},{56,-54},{80,-60}},
          color={0,0,0},
          thickness=1,
          smooth=Smooth.Bezier),
        Text(
          extent={{-60,80},{60,60}},
          lineColor={0,0,0},
          lineThickness=1,
          textString="@ T = %T",
          textStyle={TextStyle.Bold})}),
    Diagram(coordinateSystem(preserveAspectRatio=false)),
    experiment(StopTime=100, __Dymola_NumberOfIntervals=100),
    Documentation(revisions="<html>
<ul>
  <li>
  December 21, 2020, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>", info="<html>
<p>
A short introduction.
</p>
<h4>Main equations</h4>
<p>
Most important equations (e.g., mass and energy balances).
</p>
<h4>Assumptions and limitations</h4>
<p>
Main assumptions and limitations (e.g., ideal mixture).
</p>
<h4>Typical use</h4>
<p>
Typical use of model (e.g., to calculate mass transfer within sorbent).
</p>
<h4>Important parameters and options</h4>
<p>
Main parameters and options of the model (e.g., description of most important flags).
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
<h4>References</h4>
<p>
xxx
</p>
</html>"));
end VLEPressures_N2_Tx;
