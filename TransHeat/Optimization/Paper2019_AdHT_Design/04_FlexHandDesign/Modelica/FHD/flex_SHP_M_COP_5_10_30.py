# -*- coding: utf-8 -*-
"""
Created on Thu Sep  5 16:32:43 2019

@author: engelpracht
"""

# -*- coding: utf-8 -*-


#%% Imports
#
import moba_muscod as momu
import numpy as np

name = 'IdealAdHT_FHP_Modelica'


#%% Setup
#
ocp = momu.OptimalControlProblem()
ocp.loadFMU('FMU/'+name+'.fmu')

#Found input variables:
#
#u0:  openEvaporator
#u1:  openCondenser
#u2:  V_flow_ads
#u3:  T_ads
#u4:  cycle
#
#Found parameters:
#
#p0:  T_low
#p1:  n_fin_outer
#p2:  t_fin_outer
#p3:  h_fin_outer
#p4:  D
#p5:  alpha
#p6:  COP_min
#p7:  fin_pich
#p8:  adsorberBed.liquidHeatExchanger.heatTransferCoefficient_tubeSide[1].SiederTateConstant
#p9:  adsorberBed.liquidHeatExchanger.heatTransferCoefficient_tubeSide[2].SiederTateConstant
#p10:  adsorberBed.liquidHeatExchanger.heatTransferCoefficient_tubeSide[3].SiederTateConstant
#p11:  adsorberBed.liquidHeatExchanger.heatTransferCoefficient_tubeSide[4].SiederTateConstant
#p12:  adsorberBed.liquidHeatExchanger.heatTransferCoefficient_tubeSide[5].SiederTateConstant
#p13:  adsorberBed.liquidHeatExchanger.heatTransferCoefficient_tubeSide[6].SiederTateConstant
#p14:  adsorberBed.liquidHeatExchanger.heatTransferCoefficient_tubeSide[7].SiederTateConstant
#p15:  adsorberBed.liquidHeatExchanger.heatTransferCoefficient_tubeSide[8].SiederTateConstant
#p16:  adsorberBed.liquidHeatExchanger.heatTransferCoefficient_tubeSide[9].SiederTateConstant
#p17:  adsorberBed.liquidHeatExchanger.heatTransferCoefficient_tubeSide[10].SiederTateConstant
#p18:  adsorberBed.liquidHeatExchanger.heatTransferCoefficient_tubeSide[11].SiederTateConstant
#p19:  adsorberBed.liquidHeatExchanger.heatTransferCoefficient_tubeSide[12].SiederTateConstant
#p20:  adsorberBed.liquidHeatExchanger.heatTransferCoefficient_tubeSide[13].SiederTateConstant
#p21:  adsorberBed.liquidHeatExchanger.heatTransferCoefficient_tubeSide[14].SiederTateConstant
#p22:  adsorberBed.liquidHeatExchanger.heatTransferCoefficient_tubeSide[15].SiederTateConstant
#p23:  adsorberBed.liquidHeatExchanger.heatTransferCoefficient_tubeSide[16].SiederTateConstant
#p24:  adsorberBed.liquidHeatExchanger.heatTransferCoefficient_tubeSide[17].SiederTateConstant
#p25:  adsorberBed.liquidHeatExchanger.heatTransferCoefficient_tubeSide[18].SiederTateConstant
#p26:  adsorberBed.liquidHeatExchanger.heatTransferCoefficient_tubeSide[19].SiederTateConstant
#p27:  adsorberBed.liquidHeatExchanger.heatTransferCoefficient_tubeSide[20].SiederTateConstant
#p28:  adsorberBed.liquidHeatExchanger.heatTransferCoefficient_tubeSide[21].SiederTateConstant
#p29:  adsorberBed.liquidHeatExchanger.heatTransferCoefficient_tubeSide[22].SiederTateConstant
#p30:  adsorberBed.liquidHeatExchanger.heatTransferCoefficient_tubeSide[23].SiederTateConstant
#p31:  adsorberBed.liquidHeatExchanger.heatTransferCoefficient_tubeSide[24].SiederTateConstant
#p32:  adsorberBed.liquidHeatExchanger.heatTransferCoefficient_tubeSide[25].SiederTateConstant
#p33:  adsorberBed.liquidHeatExchanger.heatTransferCoefficient_tubeSide[26].SiederTateConstant
#p34:  adsorberBed.liquidHeatExchanger.heatTransferCoefficient_tubeSide[27].SiederTateConstant
#p35:  adsorberBed.liquidHeatExchanger.heatTransferCoefficient_tubeSide[28].SiederTateConstant
#p36:  adsorberBed.liquidHeatExchanger.heatTransferCoefficient_tubeSide[29].SiederTateConstant
#p37:  adsorberBed.liquidHeatExchanger.heatTransferCoefficient_tubeSide[30].SiederTateConstant
#p38:  p_1_1
#p39:  p_1_2
#p40:  p_1_3
#p41:  p_1_4
#p42:  p_1_5
#p43:  p_1_6
#p44:  p_1_7
#p45:  p_1_8
#p46:  p_1_9
#p47:  p_1_10
#p48:  p_1_11
#p49:  p_1_12
#p50:  p_1_13
#p51:  p_1_14
#p52:  p_1_15
#p53:  p_1_16
#p54:  p_1_17
#p55:  p_1_18
#p56:  p_1_19
#p57:  p_1_20
#p58:  p_1_21
#p59:  p_1_22
#p60:  p_1_23
#p61:  p_1_24
#p62:  p_1_25
#p63:  p_1_26
#p64:  p_1_27
#p65:  p_1_28
#p66:  p_1_29
#p67:  p_1_30
#p68:  p_1_31
#p69:  p_1_32
#p70:  p_1_33
#p71:  p_1_34
#p72:  p_1_35
#p73:  p_1_36
#p74:  p_1_37
#p75:  p_1_38
#p76:  p_1_39
#p77:  p_1_40
#p78:  p_1_41
#p79:  p_1_42
#p80:  p_1_43
#p81:  p_1_44
#p82:  p_1_45
#p83:  p_1_46
#p84:  p_1_47
#p85:  p_1_48
#p86:  p_1_49
#p87:  p_1_50
#p88:  p_2_1
#p89:  p_2_2
#p90:  p_2_3
#p91:  p_2_4
#p92:  p_2_5
#p93:  p_2_6
#p94:  p_2_7
#p95:  p_2_8
#p96:  p_2_9
#p97:  p_2_10
#p98:  p_2_11
#p99:  p_2_12
#p100:  p_2_13
#p101:  p_2_14
#p102:  p_2_15
#p103:  p_2_16
#p104:  p_2_17
#p105:  p_2_18
#p106:  p_2_19
#p107:  p_2_20
#p108:  p_2_21
#p109:  p_2_22
#p110:  p_2_23
#p111:  p_2_24
#p112:  p_2_25
#p113:  p_2_26
#p114:  p_2_27
#p115:  p_2_28
#p116:  p_2_29
#p117:  p_2_30
#p118:  p_2_31
#p119:  p_2_32
#p120:  p_2_33
#p121:  p_2_34
#p122:  p_2_35
#p123:  p_2_36
#p124:  p_2_37
#p125:  p_2_38
#p126:  p_2_39
#p127:  p_2_40
#p128:  p_2_41
#p129:  p_2_42
#p130:  p_2_43
#p131:  p_2_44
#p132:  p_2_45
#p133:  p_2_46
#p134:  p_2_47
#p135:  p_2_48
#p136:  p_2_49
#p137:  p_2_50
#p138:  p_3_1
#p139:  p_3_2
#p140:  p_3_3
#p141:  p_3_4
#p142:  p_3_5
#p143:  p_3_6
#p144:  p_3_7
#p145:  p_3_8
#p146:  p_3_9
#p147:  p_3_10
#p148:  p_3_11
#p149:  p_3_12
#p150:  p_3_13
#p151:  p_3_14
#p152:  p_3_15
#p153:  p_3_16
#p154:  p_3_17
#p155:  p_3_18
#p156:  p_3_19
#p157:  p_3_20
#p158:  p_3_21
#p159:  p_3_22
#p160:  p_3_23
#p161:  p_3_24
#p162:  p_3_25
#p163:  p_3_26
#p164:  p_3_27
#p165:  p_3_28
#p166:  p_3_29
#p167:  p_3_30
#p168:  p_3_31
#p169:  p_3_32
#p170:  p_3_33
#p171:  p_3_34
#p172:  p_3_35
#p173:  p_3_36
#p174:  p_3_37
#p175:  p_3_38
#p176:  p_3_39
#p177:  p_3_40
#p178:  p_3_41
#p179:  p_3_42
#p180:  p_3_43
#p181:  p_3_44
#p182:  p_3_45
#p183:  p_3_46
#p184:  p_3_47
#p185:  p_3_48
#p186:  p_3_49
#p187:  p_3_50
#p188:  p_4_1
#p189:  p_4_2
#p190:  p_4_3
#p191:  p_4_4
#p192:  p_4_5
#p193:  p_4_6
#p194:  p_4_7
#p195:  p_4_8
#p196:  p_4_9
#p197:  p_4_10
#p198:  p_4_11
#p199:  p_4_12
#p200:  p_4_13
#p201:  p_4_14
#p202:  p_4_15
#p203:  p_4_16
#p204:  p_4_17
#p205:  p_4_18
#p206:  p_4_19
#p207:  p_4_20
#p208:  p_4_21
#p209:  p_4_22
#p210:  p_4_23
#p211:  p_4_24
#p212:  p_4_25
#p213:  p_4_26
#p214:  p_4_27
#p215:  p_4_28
#p216:  p_4_29
#p217:  p_4_30
#p218:  p_4_31
#p219:  p_4_32
#p220:  p_4_33
#p221:  p_4_34
#p222:  p_4_35
#p223:  p_4_36
#p224:  p_4_37
#p225:  p_4_38
#p226:  p_4_39
#p227:  p_4_40
#p228:  p_4_41
#p229:  p_4_42
#p230:  p_4_43
#p231:  p_4_44
#p232:  p_4_45
#p233:  p_4_46
#p234:  p_4_47
#p235:  p_4_48
#p236:  p_4_49
#p237:  p_4_50
#
#Found differential states:
#
#x0:  adsorberBed.liquidHeatExchanger.wallCells[1].T
#x1:  adsorberBed.liquidHeatExchanger.wallCells[2].T
#x2:  adsorberBed.liquidHeatExchanger.wallCells[3].T
#x3:  adsorberBed.liquidHeatExchanger.wallCells[4].T
#x4:  adsorberBed.liquidHeatExchanger.wallCells[5].T
#x5:  adsorberBed.liquidHeatExchanger.wallCells[6].T
#x6:  adsorberBed.liquidHeatExchanger.wallCells[7].T
#x7:  adsorberBed.liquidHeatExchanger.wallCells[8].T
#x8:  adsorberBed.liquidHeatExchanger.wallCells[9].T
#x9:  adsorberBed.liquidHeatExchanger.wallCells[10].T
#x10:  adsorberBed.liquidHeatExchanger.liquidCellls[1].T
#x11:  adsorberBed.liquidHeatExchanger.liquidCellls[2].T
#x12:  adsorberBed.liquidHeatExchanger.liquidCellls[3].T
#x13:  adsorberBed.liquidHeatExchanger.liquidCellls[4].T
#x14:  adsorberBed.liquidHeatExchanger.liquidCellls[5].T
#x15:  adsorberBed.liquidHeatExchanger.liquidCellls[6].T
#x16:  adsorberBed.liquidHeatExchanger.liquidCellls[7].T
#x17:  adsorberBed.liquidHeatExchanger.liquidCellls[8].T
#x18:  adsorberBed.liquidHeatExchanger.liquidCellls[9].T
#x19:  adsorberBed.liquidHeatExchanger.liquidCellls[10].T
#x20:  adsorberBed.liquidHeatExchanger.liquidCellls[11].T
#x21:  adsorberBed.liquidHeatExchanger.liquidCellls[12].T
#x22:  adsorberBed.liquidHeatExchanger.liquidCellls[13].T
#x23:  adsorberBed.liquidHeatExchanger.liquidCellls[14].T
#x24:  adsorberBed.liquidHeatExchanger.liquidCellls[15].T
#x25:  adsorberBed.liquidHeatExchanger.liquidCellls[16].T
#x26:  adsorberBed.liquidHeatExchanger.liquidCellls[17].T
#x27:  adsorberBed.liquidHeatExchanger.liquidCellls[18].T
#x28:  adsorberBed.liquidHeatExchanger.liquidCellls[19].T
#x29:  adsorberBed.liquidHeatExchanger.liquidCellls[20].T
#x30:  adsorberBed.liquidHeatExchanger.liquidCellls[21].T
#x31:  adsorberBed.liquidHeatExchanger.liquidCellls[22].T
#x32:  adsorberBed.liquidHeatExchanger.liquidCellls[23].T
#x33:  adsorberBed.liquidHeatExchanger.liquidCellls[24].T
#x34:  adsorberBed.liquidHeatExchanger.liquidCellls[25].T
#x35:  adsorberBed.liquidHeatExchanger.liquidCellls[26].T
#x36:  adsorberBed.liquidHeatExchanger.liquidCellls[27].T
#x37:  adsorberBed.liquidHeatExchanger.liquidCellls[28].T
#x38:  adsorberBed.liquidHeatExchanger.liquidCellls[29].T
#x39:  adsorberBed.liquidHeatExchanger.liquidCellls[30].T
#x40:  adsorberBed.WPairCell[1].T
#x41:  adsorberBed.WPairCell[1].x
#x42:  adsorberBed.WPairCell[2].T
#x43:  adsorberBed.WPairCell[2].x
#x44:  adsorberBed.WPairCell[3].T
#x45:  adsorberBed.WPairCell[3].x
#x46:  adsorberBed.WPairCell[4].T
#x47:  adsorberBed.WPairCell[4].x
#x48:  adsorberBed.WPairCell[5].T
#x49:  adsorberBed.WPairCell[5].x
#x50:  Q_A
#x51:  Q_C
#x52:  Q_E
#x53:  Q_E1
#x54:  Q_E2
#x55:  Q_E3
#x56:  Q_E4
#x57:  Q_A_use
#x58:  Q_A_use1
#x59:  Q_A_use2
#x60:  Q_A_use3
#x61:  Q_A_use4
#x62:  Q_A_input
#x63:  Q_A_input1
#x64:  Q_A_input2
#x65:  Q_A_input3
#x66:  Q_A_input4
#x67:  COP_num
#x68:  COP_num1
#x69:  COP_num2
#x70:  COP_num3
#x71:  COP_num4
#x72:  SHP_sor_hx_fl_num
#x73:  SHP_sor_hx_fl_num1
#x74:  SHP_sor_hx_fl_num2
#x75:  SHP_sor_hx_fl_num3
#x76:  SHP_sor_hx_fl_num4
#x77:  time1
#x78:  time2
#x79:  time3
#x80:  time4
#
#Found output variables:
#
#y0:  Q_flow_A
#y1:  Q_flow_E
#y2:  Q_flow_C
#y3:  Q_flow_A_use
#y4:  Q_flow_A_input
#y5:  CPUtime
#y6:  EventCounter


# %% State variables
#
x0=np.ones(81)
x0[0:10] = 363.15           # Wandtemperatur
x0[10:40] = 363.15          # Fluidtemperatur
x0[40] = 363.15             # Sorbenstemperatur
x0[42] = 363.15             # Sorbenstemperatur
x0[44] = 363.15             # Sorbenstemperatur
x0[46] = 363.15             # Sorbenstemperatur
x0[48] = 363.15             # Sorbenstemperatur
x0[41] = 0.1                # Beladung
x0[43] = 0.1                # Beladung
x0[45] = 0.1                # Beladung
x0[47] = 0.1                # Beladung
x0[49] = 0.1                # Beladung
x0[50:67] = 0               # Energien
x0[67:72] = 0               # COP
x0[72:77] = 0               # SHP
x0[77:81] = 0               # Zeit
     

xLB=np.ones(81)
xLB[0:10] = 303           # Wandtemperatur
xLB[10:40] = 303          # Fluidtemperatur
xLB[40] = 303             # Sorbenstemperatur
xLB[42] = 303             # Sorbenstemperatur
xLB[44] = 303             # Sorbenstemperatur
xLB[46] = 303             # Sorbenstemperatur
xLB[48] = 303             # Sorbenstemperatur
xLB[41] = 0.01            # Beladung
xLB[43] = 0.01            # Beladung
xLB[45] = 0.01            # Beladung
xLB[47] = 0.01            # Beladung
xLB[49] = 0.01            # Beladung
xLB[50:67] = -1e20        # Energien
xLB[67:72] = -1e20        # COP
xLB[72:77] = -1e4         # SHP
xLB[77:81] = -1e20        # Zeit
     

xUB=np.ones(81)
xUB[0:10] = 453           # Wandtemperatur
xUB[10:40] = 453          # Fluidtemperatur
xUB[40] = 453             # Sorbenstemperatur
xUB[42] = 453             # Sorbenstemperatur
xUB[44] = 453             # Sorbenstemperatur
xUB[46] = 453             # Sorbenstemperatur
xUB[48] = 453             # Sorbenstemperatur
xUB[41] = 0.4             # Beladung
xUB[43] = 0.4             # Beladung
xUB[45] = 0.4             # Beladung
xUB[47] = 0.4             # Beladung
xUB[49] = 0.4             # Beladung
xUB[50:67] = 1e20         # Energien
xUB[67:72] =1e20          # COP
xUB[72:77] = 1e4          # SHP
xUB[77:81] = 1e20         # Zeit
     

xScale=np.ones(81)
xScale[0:10] = 373           # Wandtemperatur
xScale[10:40] = 369          # Fluidtemperatur
xScale[40] = 377             # Sorbenstemperatur
xScale[42] = 377             # Sorbenstemperatur
xScale[44] = 377             # Sorbenstemperatur
xScale[46] = 377             # Sorbenstemperatur
xScale[48] = 377             # Sorbenstemperatur
xScale[41] = 0.16            # Beladung
xScale[43] = 0.16            # Beladung
xScale[45] = 0.16            # Beladung
xScale[47] = 0.16            # Beladung
xScale[49] = 0.16            # Beladung
xScale[50:67] = 2e5          # Energien
xScale[67:72] =0.7           # COP
xScale[72:77] = 1500         # SHP
xScale[77:81] = 1500         # Zeit
      

xFixed=np.zeros(81,dtype=bool)
xFixed[50:67] = 1           # Energien
xFixed[67:72] = 1           # COP
xFixed[72:77] = 1           # SHP
xFixed[77:81] = 1           # Zeit


# %% Parameters - Not used yet
#
ocp.selectParameters(['n_fin_outer',
                      't_fin_outer',
                      'h_fin_outer',
                      'COP_min',
                      'fin_pich',
                      'p_1_1',
                      'p_1_2',
                      'p_1_3',
                      'p_1_4',
                      'p_1_5',
                      'p_1_6',
                      'p_1_7',
                      'p_1_8',
                      'p_1_9',
                      'p_1_10',
                      'p_1_11',
                      'p_1_12',
                      'p_1_13',
                      'p_1_14',
                      'p_1_15',
                      'p_1_16',
                      'p_1_17',
                      'p_1_18',
                      'p_1_19',
                      'p_1_20',
                      'p_1_21',
                      'p_1_22',
                      'p_1_23',
                      'p_1_24',
                      'p_1_25',
                      'p_1_26',
                      'p_1_27',
                      'p_1_28',
                      'p_1_29',
                      'p_1_30',
                      'p_1_31',
                      'p_1_32',
                      'p_1_33',
                      'p_1_34',
                      'p_1_35',
                      'p_1_36',
                      'p_1_37',
                      'p_1_38',
                      'p_1_39',
                      'p_1_40',
                      'p_1_41',
                      'p_1_42',
                      'p_1_43',
                      'p_1_44',
                      'p_1_45',
                      'p_1_46',
                      'p_1_47',
                      'p_1_48',
                      'p_1_49',
                      'p_1_50',
                      'p_2_1',
                      'p_2_2',
                      'p_2_3',
                      'p_2_4',
                      'p_2_5',
                      'p_2_6',
                      'p_2_7',
                      'p_2_8',
                      'p_2_9',
                      'p_2_10',
                      'p_2_11',
                      'p_2_12',
                      'p_2_13',
                      'p_2_14',
                      'p_2_15',
                      'p_2_16',
                      'p_2_17',
                      'p_2_18',
                      'p_2_19',
                      'p_2_20',
                      'p_2_21',
                      'p_2_22',
                      'p_2_23',
                      'p_2_24',
                      'p_2_25',
                      'p_2_26',
                      'p_2_27',
                      'p_2_28',
                      'p_2_29',
                      'p_2_30',
                      'p_2_31',
                      'p_2_32',
                      'p_2_33',
                      'p_2_34',
                      'p_2_35',
                      'p_2_36',
                      'p_2_37',
                      'p_2_38',
                      'p_2_39',
                      'p_2_40',
                      'p_2_41',
                      'p_2_42',
                      'p_2_43',
                      'p_2_44',
                      'p_2_45',
                      'p_2_46',
                      'p_2_47',
                      'p_2_48',
                      'p_2_49',
                      'p_2_50',
                      'p_3_1',
                      'p_3_2',
                      'p_3_3',
                      'p_3_4',
                      'p_3_5',
                      'p_3_6',
                      'p_3_7',
                      'p_3_8',
                      'p_3_9',
                      'p_3_10',
                      'p_3_11',
                      'p_3_12',
                      'p_3_13',
                      'p_3_14',
                      'p_3_15',
                      'p_3_16',
                      'p_3_17',
                      'p_3_18',
                      'p_3_19',
                      'p_3_20',
                      'p_3_21',
                      'p_3_22',
                      'p_3_23',
                      'p_3_24',
                      'p_3_25',
                      'p_3_26',
                      'p_3_27',
                      'p_3_28',
                      'p_3_29',
                      'p_3_30',
                      'p_3_31',
                      'p_3_32',
                      'p_3_33',
                      'p_3_34',
                      'p_3_35',
                      'p_3_36',
                      'p_3_37',
                      'p_3_38',
                      'p_3_39',
                      'p_3_40',
                      'p_3_41',
                      'p_3_42',
                      'p_3_43',
                      'p_3_44',
                      'p_3_45',
                      'p_3_46',
                      'p_3_47',
                      'p_3_48',
                      'p_3_49',
                      'p_3_50',
                      'p_4_1',
                      'p_4_2',
                      'p_4_3',
                      'p_4_4',
                      'p_4_5',
                      'p_4_6',
                      'p_4_7',
                      'p_4_8',
                      'p_4_9',
                      'p_4_10',
                      'p_4_11',
                      'p_4_12',
                      'p_4_13',
                      'p_4_14',
                      'p_4_15',
                      'p_4_16',
                      'p_4_17',
                      'p_4_18',
                      'p_4_19',
                      'p_4_20',
                      'p_4_21',
                      'p_4_22',
                      'p_4_23',
                      'p_4_24',
                      'p_4_25',
                      'p_4_26',
                      'p_4_27',
                      'p_4_28',
                      'p_4_29',
                      'p_4_30',
                      'p_4_31',
                      'p_4_32',
                      'p_4_33',
                      'p_4_34',
                      'p_4_35',
                      'p_4_36',
                      'p_4_37',
                      'p_4_38',
                      'p_4_39',
                      'p_4_40',
                      'p_4_41',
                      'p_4_42',
                      'p_4_43',
                      'p_4_44',
                      'p_4_45',
                      'p_4_46',
                      'p_4_47',
                      'p_4_48',
                      'p_4_49',
                      'p_4_50'])

cop_min = 0.1
# 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 0.1, 363.15, 0.1, 363.15, 0.1, 363.15, 0.1, 363.15, 0.1
p0=np.array([100, 0.0001, 0.0075, cop_min, 0.0007, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 0.1, 363.15, 0.1, 363.15, 0.1, 363.15, 0.1, 363.15, 0.1, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 0.1, 363.15, 0.1, 363.15, 0.1, 363.15, 0.1, 363.15, 0.1, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 0.1, 363.15, 0.1, 363.15, 0.1, 363.15, 0.1, 363.15, 0.1, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 363.15, 0.1, 363.15, 0.1, 363.15, 0.1, 363.15, 0.1, 363.15, 0.1])
pLB=np.array([100, 0.00001, 0.001, 0.1, 0.0007, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 0.01, 303.15, 0.01, 303.15, 0.01, 303.15, 0.01, 303.15, 0.01, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 0.01, 303.15, 0.01, 303.15, 0.01, 303.15, 0.01, 303.15, 0.01, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 0.01, 303.15, 0.01, 303.15, 0.01, 303.15, 0.01, 303.15, 0.01, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 303.15, 0.01, 303.15, 0.01, 303.15, 0.01, 303.15, 0.01, 303.15, 0.01])
pUB=np.array([699, 0.001, 0.1, 0.8, 0.0007, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 0.8, 453.15, 0.8, 453.15, 0.8, 453.15, 0.8, 453.15, 0.8, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 0.8, 453.15, 0.8, 453.15, 0.8, 453.15, 0.8, 453.15, 0.8, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 0.8, 453.15, 0.8, 453.15, 0.8, 453.15, 0.8, 453.15, 0.8, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 453.15, 0.8, 453.15, 0.8, 453.15, 0.8, 453.15, 0.8, 453.15, 0.8])
pScale=np.array([400, 0.0001, 0.01, 0.5, 0.0007, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 0.16, 375.15, 0.16, 375.15, 0.16, 375.15, 0.16, 375.15, 0.16, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 0.16, 375.15, 0.16, 375.15, 0.16, 375.15, 0.16, 375.15, 0.16, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 0.16, 375.15, 0.16, 375.15, 0.16, 375.15, 0.16, 375.15, 0.16, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 375.15, 0.16, 375.15, 0.16, 375.15, 0.16, 375.15, 0.16, 375.15, 0.16])

pFixed=np.zeros(205,dtype=bool)
pFixed[0] = 0 # n fixed
pFixed[1] = 0 # t fixed
pFixed[2] = 0 # h fixed
pFixed[3] = 1 # COP fixed
pFixed[4] = 1 # pitch fixed


# %% Inputs: 
# Ventil Verdampfer | Ventil Kondensator | V_flow Adsorber | T_ein Adsorber
#
uLB=np.array([0, 0, -10/60/1000, 363.15,0])
uUB=np.array([1, 1, 0, 383.15,5])
uFixed=np.ones(5)


# %% Stage 1_1 - Pre-heating
# Adsorber wird nicht druchströmt und heizt sich auf
#
u0 = np.array([1, 0, 0, 363.15, 0])
uScale = np.array([1, 1, 0, 363.15, 1])

ocp.setInitialValues(xInit=x0, xFixed=xFixed,
                     pInit=p0, pFixed=pFixed,
                     uInit=u0, uFixed=uFixed, stageIndex=0)

ocp.setLowerBounds(xBounds=xLB, pBounds=pLB, uBounds=uLB, stageIndex=0)
ocp.setUpperBounds(xBounds=xUB, pBounds=pUB, uBounds=uUB, stageIndex=0)
ocp.setScaleValues(xScale=xScale, pScale=pScale, cScale=0.1, uScale=uScale, stageIndex=0)

ocp.setTimeHorizon(nmsi=1, hstart=20,
                   hlbound=0, hubound=50,
                   hscale=7, hFixed=False, stageIndex=0)


# %% Stage 1_2 - Use phase
# Adsorber wird durchströmt und gibt Nutzwärmestrom auf höherem T-Niveau ab
#
ocp.addStage()

u1=np.array([1, 0, -10/60/1000, 383.15, 0])
uScale1=np.array([1, 1, -10/60/1000, 383.15, 1])
xFixed1=np.zeros(81,dtype=bool)

ocp.setInitialValues(xInit=x0, xFixed=xFixed1,
                     pInit=p0, pFixed=pFixed,
                     uInit=u1, uFixed=uFixed, stageIndex=1)

ocp.setLowerBounds(xBounds=xLB, pBounds=pLB, uBounds=uLB, stageIndex=1)
ocp.setUpperBounds(xBounds=xUB, pBounds=pUB, uBounds=uUB, stageIndex=1)
ocp.setScaleValues(xScale=xScale, pScale=pScale, cScale=0.1, uScale=uScale1, stageIndex=1)

ocp.setTimeHorizon(nmsi=1, hstart=500,
                   hlbound=50, hubound=1500,
                   hscale=300, hFixed=False, stageIndex=1)


# %% Stage 1_2 - Cooling ohase
# Adsorber wird nicht durchströmt und sensible Wärme des Adsorbers wird für Desorption genutzt
#
ocp.addStage()

u1=np.array([0, 1, 0, 363.15, 0])
uScale1=np.array([1, 1, -10/60/1000, 363.15, 1])
xFixed1=np.zeros(81,dtype=bool)

ocp.setInitialValues(xInit=x0, xFixed=xFixed1,
                     pInit=p0, pFixed=pFixed,
                     uInit=u1, uFixed=uFixed, stageIndex=2)

ocp.setLowerBounds(xBounds=xLB, pBounds=pLB, uBounds=uLB, stageIndex=2)
ocp.setUpperBounds(xBounds=xUB, pBounds=pUB, uBounds=uUB, stageIndex=2)
ocp.setScaleValues(xScale=xScale, pScale=pScale, cScale=0.1, uScale=uScale1, stageIndex=2)

ocp.setTimeHorizon(nmsi=1, hstart=10,
                   hlbound=0, hubound=250,
                   hscale=50, hFixed=False, stageIndex=2)
				  			   

# %% Stage 1_4 - Desorption
# Adsorber wird durchströmt und nimmt Wärmestrom auf tieferem T-Niveau auf
#
ocp.addStage()

u2=np.array([0, 1, -10/60/1000, 363.15, 0])
uScale2=np.array([1, 1, -10/60/1000, 363.15, 1])
xFixed2=np.zeros(81,dtype=bool)


ocp.setInitialValues(xInit=x0, xFixed=xFixed2,
                     pInit=p0, pFixed=pFixed,
                     uInit=u2, uFixed=uFixed, stageIndex=3)

ocp.setLowerBounds(xBounds=xLB, pBounds=pLB, uBounds=uLB, stageIndex=3)
ocp.setUpperBounds(xBounds=xUB, pBounds=pUB, uBounds=uUB, stageIndex=3)
ocp.setScaleValues(xScale=xScale, pScale=pScale, cScale=0.1, uScale=uScale2, stageIndex=3)

ocp.setTimeHorizon(nmsi=1, hstart=500,
                   hlbound=50, hubound=1500,
                   hscale=300, hFixed=False, stageIndex=3)
			

# %% Transition stage
#
ocp.addTransitionStage()
u0 = np.array([0, 0, 0, 363.15, 0])
uScale = np.array([1, 1, 0, 363.15, 1])
xFixedTS=np.ones(81,dtype=bool)

ocp.setInitialValues(xInit=x0, xFixed=xFixedTS,
                     pInit=p0, pFixed=pFixed,
                     uInit=u0, uFixed=uFixed, stageIndex=4)

ocp.setLowerBounds(xBounds=xLB, pBounds=pLB, uBounds=uLB, stageIndex=4)
ocp.setUpperBounds(xBounds=xUB, pBounds=pUB, uBounds=uUB, stageIndex=4)
ocp.setScaleValues(xScale=xScale, pScale=pScale, cScale=1, uScale=uScale, stageIndex=4)


# %% Stage 2_1 - Pre-heating
# Adsorber wird nicht druchströmt und heizt sich auf
#
ocp.addStage()

u0 = np.array([1, 0, 0, 363.15, 1])
uScale = np.array([1, 1, 0, 363.15, 1])

ocp.setInitialValues(xInit=x0, xFixed=xFixed,
                     pInit=p0, pFixed=pFixed,
                     uInit=u0, uFixed=uFixed, stageIndex=5)

ocp.setLowerBounds(xBounds=xLB, pBounds=pLB, uBounds=uLB, stageIndex=5)
ocp.setUpperBounds(xBounds=xUB, pBounds=pUB, uBounds=uUB, stageIndex=5)
ocp.setScaleValues(xScale=xScale, pScale=pScale, cScale=0.1, uScale=uScale, stageIndex=5)

ocp.setTimeHorizon(nmsi=1, hstart=20,
                   hlbound=0, hubound=50,
                   hscale=7, hFixed=False, stageIndex=5)


# %% Stage 2_2 - Use phase
# Adsorber wird durchströmt und gibt Nutzwärmestrom auf höherem T-Niveau ab
#
ocp.addStage()

u1=np.array([1, 0, -10/60/1000, 383.15, 1])
uScale1=np.array([1, 1, -10/60/1000, 383.15, 1])
xFixed1=np.zeros(81,dtype=bool)

ocp.setInitialValues(xInit=x0, xFixed=xFixed1,
                     pInit=p0, pFixed=pFixed,
                     uInit=u1, uFixed=uFixed, stageIndex=6)

ocp.setLowerBounds(xBounds=xLB, pBounds=pLB, uBounds=uLB, stageIndex=6)
ocp.setUpperBounds(xBounds=xUB, pBounds=pUB, uBounds=uUB, stageIndex=6)
ocp.setScaleValues(xScale=xScale, pScale=pScale, cScale=0.1, uScale=uScale1, stageIndex=6)

ocp.setTimeHorizon(nmsi=1, hstart=500,
                   hlbound=50, hubound=1500,
                   hscale=300, hFixed=False, stageIndex=6)


# %% Stage 2_2 - Cooling ohase
# Adsorber wird nicht durchströmt und sensible Wärme des Adsorbers wird für Desorption genutzt
#
ocp.addStage()

u1=np.array([0, 1, 0, 363.15, 1])
uScale1=np.array([1, 1, -10/60/1000, 363.15, 1])
xFixed1=np.zeros(81,dtype=bool)

ocp.setInitialValues(xInit=x0, xFixed=xFixed1,
                     pInit=p0, pFixed=pFixed,
                     uInit=u1, uFixed=uFixed, stageIndex=7)

ocp.setLowerBounds(xBounds=xLB, pBounds=pLB, uBounds=uLB, stageIndex=7)
ocp.setUpperBounds(xBounds=xUB, pBounds=pUB, uBounds=uUB, stageIndex=7)
ocp.setScaleValues(xScale=xScale, pScale=pScale, cScale=0.1, uScale=uScale1, stageIndex=7)

ocp.setTimeHorizon(nmsi=1, hstart=10,
                   hlbound=0, hubound=250,
                   hscale=50, hFixed=False, stageIndex=7)
				  			   

# %% Stage 2_4 - Desorption
# Adsorber wird durchströmt und nimmt Wärmestrom auf tieferem T-Niveau auf
#
ocp.addStage()

u2=np.array([0, 1, -10/60/1000, 363.15, 1])
uScale2=np.array([1, 1, -10/60/1000, 363.15, 1])
xFixed2=np.zeros(81,dtype=bool)


ocp.setInitialValues(xInit=x0, xFixed=xFixed2,
                     pInit=p0, pFixed=pFixed,
                     uInit=u2, uFixed=uFixed, stageIndex=8)

ocp.setLowerBounds(xBounds=xLB, pBounds=pLB, uBounds=uLB, stageIndex=8)
ocp.setUpperBounds(xBounds=xUB, pBounds=pUB, uBounds=uUB, stageIndex=8)
ocp.setScaleValues(xScale=xScale, pScale=pScale, cScale=0.1, uScale=uScale2, stageIndex=8)

ocp.setTimeHorizon(nmsi=1, hstart=500,
                   hlbound=50, hubound=1500,
                   hscale=300, hFixed=False, stageIndex=8)
			

# %% Transition stage
#
ocp.addTransitionStage()
u0 = np.array([0, 0, 0, 363.15, 1])
uScale = np.array([1, 1, 0, 363.15, 1])
xFixedTS=np.ones(81,dtype=bool)

ocp.setInitialValues(xInit=x0, xFixed=xFixedTS,
                     pInit=p0, pFixed=pFixed,
                     uInit=u0, uFixed=uFixed, stageIndex=9)

ocp.setLowerBounds(xBounds=xLB, pBounds=pLB, uBounds=uLB, stageIndex=9)
ocp.setUpperBounds(xBounds=xUB, pBounds=pUB, uBounds=uUB, stageIndex=9)
ocp.setScaleValues(xScale=xScale, pScale=pScale, cScale=1, uScale=uScale, stageIndex=9)


# %% Stage 3_1 - Pre-heating
# Adsorber wird nicht druchströmt und heizt sich auf
#
ocp.addStage()

u0 = np.array([1, 0, 0, 363.15, 2])
uScale = np.array([1, 1, 0, 363.15, 2])

ocp.setInitialValues(xInit=x0, xFixed=xFixed,
                     pInit=p0, pFixed=pFixed,
                     uInit=u0, uFixed=uFixed, stageIndex=10)

ocp.setLowerBounds(xBounds=xLB, pBounds=pLB, uBounds=uLB, stageIndex=10)
ocp.setUpperBounds(xBounds=xUB, pBounds=pUB, uBounds=uUB, stageIndex=10)
ocp.setScaleValues(xScale=xScale, pScale=pScale, cScale=0.1, uScale=uScale, stageIndex=10)

ocp.setTimeHorizon(nmsi=1, hstart=20,
                   hlbound=0, hubound=50,
                   hscale=7, hFixed=False, stageIndex=10)


# %% Stage 3_2 - Use phase
# Adsorber wird durchströmt und gibt Nutzwärmestrom auf höherem T-Niveau ab
#
ocp.addStage()

u1=np.array([1, 0, -10/60/1000, 383.15, 2])
uScale1=np.array([1, 1, -10/60/1000, 383.15, 2])
xFixed1=np.zeros(81,dtype=bool)

ocp.setInitialValues(xInit=x0, xFixed=xFixed1,
                     pInit=p0, pFixed=pFixed,
                     uInit=u1, uFixed=uFixed, stageIndex=11)

ocp.setLowerBounds(xBounds=xLB, pBounds=pLB, uBounds=uLB, stageIndex=11)
ocp.setUpperBounds(xBounds=xUB, pBounds=pUB, uBounds=uUB, stageIndex=11)
ocp.setScaleValues(xScale=xScale, pScale=pScale, cScale=0.1, uScale=uScale1, stageIndex=11)

ocp.setTimeHorizon(nmsi=1, hstart=500,
                   hlbound=50, hubound=1500,
                   hscale=300, hFixed=False, stageIndex=11)


# %% Stage 3_3 - Cooling ohase
# Adsorber wird nicht durchströmt und sensible Wärme des Adsorbers wird für Desorption genutzt
#
ocp.addStage()

u1=np.array([0, 1, 0, 363.15, 2])
uScale1=np.array([1, 1, -10/60/1000, 363.15, 2])
xFixed1=np.zeros(81,dtype=bool)

ocp.setInitialValues(xInit=x0, xFixed=xFixed1,
                     pInit=p0, pFixed=pFixed,
                     uInit=u1, uFixed=uFixed, stageIndex=12)

ocp.setLowerBounds(xBounds=xLB, pBounds=pLB, uBounds=uLB, stageIndex=12)
ocp.setUpperBounds(xBounds=xUB, pBounds=pUB, uBounds=uUB, stageIndex=12)
ocp.setScaleValues(xScale=xScale, pScale=pScale, cScale=0.1, uScale=uScale1, stageIndex=12)

ocp.setTimeHorizon(nmsi=1, hstart=10,
                   hlbound=0, hubound=250,
                   hscale=50, hFixed=False, stageIndex=12)
				  			   

# %% Stage 3_4 - Desorption
# Adsorber wird durchströmt und nimmt Wärmestrom auf tieferem T-Niveau auf
#
ocp.addStage()

u2=np.array([0, 1, -10/60/1000, 363.15, 2])
uScale2=np.array([1, 1, -10/60/1000, 363.15, 2])
xFixed2=np.zeros(81,dtype=bool)


ocp.setInitialValues(xInit=x0, xFixed=xFixed2,
                     pInit=p0, pFixed=pFixed,
                     uInit=u2, uFixed=uFixed, stageIndex=13)

ocp.setLowerBounds(xBounds=xLB, pBounds=pLB, uBounds=uLB, stageIndex=13)
ocp.setUpperBounds(xBounds=xUB, pBounds=pUB, uBounds=uUB, stageIndex=13)
ocp.setScaleValues(xScale=xScale, pScale=pScale, cScale=0.1, uScale=uScale2, stageIndex=13)

ocp.setTimeHorizon(nmsi=1, hstart=500,
                   hlbound=50, hubound=1500,
                   hscale=300, hFixed=False, stageIndex=13)


# %% Transition stage
#
ocp.addTransitionStage()
u0 = np.array([0, 0, 0, 363.15, 2])
uScale = np.array([1, 1, 0, 363.15, 2])
xFixedTS=np.ones(81,dtype=bool)

ocp.setInitialValues(xInit=x0, xFixed=xFixedTS,
                     pInit=p0, pFixed=pFixed,
                     uInit=u0, uFixed=uFixed, stageIndex=14)

ocp.setLowerBounds(xBounds=xLB, pBounds=pLB, uBounds=uLB, stageIndex=14)
ocp.setUpperBounds(xBounds=xUB, pBounds=pUB, uBounds=uUB, stageIndex=14)
ocp.setScaleValues(xScale=xScale, pScale=pScale, cScale=1, uScale=uScale, stageIndex=14)


# %% Stage 4_1 - Pre-heating
# Adsorber wird nicht druchströmt und heizt sich auf
#
ocp.addStage()

u0 = np.array([1, 0, 0, 363.15, 3])
uScale = np.array([1, 1, 0, 363.15, 3])

ocp.setInitialValues(xInit=x0, xFixed=xFixed,
                     pInit=p0, pFixed=pFixed,
                     uInit=u0, uFixed=uFixed, stageIndex=15)

ocp.setLowerBounds(xBounds=xLB, pBounds=pLB, uBounds=uLB, stageIndex=15)
ocp.setUpperBounds(xBounds=xUB, pBounds=pUB, uBounds=uUB, stageIndex=15)
ocp.setScaleValues(xScale=xScale, pScale=pScale, cScale=0.1, uScale=uScale, stageIndex=15)

ocp.setTimeHorizon(nmsi=1, hstart=20,
                   hlbound=0, hubound=50,
                   hscale=7, hFixed=False, stageIndex=15)


# %% Stage 4_2 - Use phase
# Adsorber wird durchströmt und gibt Nutzwärmestrom auf höherem T-Niveau ab
#
ocp.addStage()

u1=np.array([1, 0, -10/60/1000, 383.15, 3])
uScale1=np.array([1, 1, -10/60/1000, 383.15, 3])
xFixed1=np.zeros(81,dtype=bool)

ocp.setInitialValues(xInit=x0, xFixed=xFixed1,
                     pInit=p0, pFixed=pFixed,
                     uInit=u1, uFixed=uFixed, stageIndex=16)

ocp.setLowerBounds(xBounds=xLB, pBounds=pLB, uBounds=uLB, stageIndex=16)
ocp.setUpperBounds(xBounds=xUB, pBounds=pUB, uBounds=uUB, stageIndex=16)
ocp.setScaleValues(xScale=xScale, pScale=pScale, cScale=0.1, uScale=uScale1, stageIndex=16)

ocp.setTimeHorizon(nmsi=1, hstart=500,
                   hlbound=50, hubound=1500,
                   hscale=300, hFixed=False, stageIndex=16)


# %% Stage 4_3 - Cooling ohase
# Adsorber wird nicht durchströmt und sensible Wärme des Adsorbers wird für Desorption genutzt
#
ocp.addStage()

u1=np.array([0, 1, 0, 363.15, 3])
uScale1=np.array([1, 1, -10/60/1000, 363.15, 3])
xFixed1=np.zeros(81,dtype=bool)

ocp.setInitialValues(xInit=x0, xFixed=xFixed1,
                     pInit=p0, pFixed=pFixed,
                     uInit=u1, uFixed=uFixed, stageIndex=17)

ocp.setLowerBounds(xBounds=xLB, pBounds=pLB, uBounds=uLB, stageIndex=17)
ocp.setUpperBounds(xBounds=xUB, pBounds=pUB, uBounds=uUB, stageIndex=17)
ocp.setScaleValues(xScale=xScale, pScale=pScale, cScale=0.1, uScale=uScale1, stageIndex=17)

ocp.setTimeHorizon(nmsi=1, hstart=10,
                   hlbound=0, hubound=250,
                   hscale=50, hFixed=False, stageIndex=17)
				  			   

# %% Stage 4_4 - Desorption
# Adsorber wird durchströmt und nimmt Wärmestrom auf tieferem T-Niveau auf
#
ocp.addStage()

u2=np.array([0, 1, -10/60/1000, 363.15, 3])
uScale2=np.array([1, 1, -10/60/1000, 363.15, 3])
xFixed2=np.zeros(81,dtype=bool)


ocp.setInitialValues(xInit=x0, xFixed=xFixed2,
                     pInit=p0, pFixed=pFixed,
                     uInit=u2, uFixed=uFixed, stageIndex=18)

ocp.setLowerBounds(xBounds=xLB, pBounds=pLB, uBounds=uLB, stageIndex=18)
ocp.setUpperBounds(xBounds=xUB, pBounds=pUB, uBounds=uUB, stageIndex=18)
ocp.setScaleValues(xScale=xScale, pScale=pScale, cScale=0.1, uScale=uScale2, stageIndex=18)

ocp.setTimeHorizon(nmsi=1, hstart=500,
                   hlbound=50, hubound=1500,
                   hscale=300, hFixed=False, stageIndex=18)


# %% Transition stage
#
ocp.addTransitionStage()
u0 = np.array([0, 0, 0, 363.15, 3])
uScale = np.array([1, 1, 0, 363.15, 3])
xFixedTS=np.ones(81,dtype=bool)

ocp.setInitialValues(xInit=x0, xFixed=xFixedTS,
                     pInit=p0, pFixed=pFixed,
                     uInit=u0, uFixed=uFixed, stageIndex=19)

ocp.setLowerBounds(xBounds=xLB, pBounds=pLB, uBounds=uLB, stageIndex=19)
ocp.setUpperBounds(xBounds=xUB, pBounds=pUB, uBounds=uUB, stageIndex=19)
ocp.setScaleValues(xScale=xScale, pScale=pScale, cScale=1, uScale=uScale, stageIndex=19)


# %% Stage 5_1 - Pre-heating
# Adsorber wird nicht druchströmt und heizt sich auf
#
ocp.addStage()

u0 = np.array([1, 0, 0, 363.15, 4])
uScale = np.array([1, 1, 0, 363.15, 4])

ocp.setInitialValues(xInit=x0, xFixed=xFixed,
                     pInit=p0, pFixed=pFixed,
                     uInit=u0, uFixed=uFixed, stageIndex=20)

ocp.setLowerBounds(xBounds=xLB, pBounds=pLB, uBounds=uLB, stageIndex=20)
ocp.setUpperBounds(xBounds=xUB, pBounds=pUB, uBounds=uUB, stageIndex=20)
ocp.setScaleValues(xScale=xScale, pScale=pScale, cScale=0.1, uScale=uScale, stageIndex=20)

ocp.setTimeHorizon(nmsi=1, hstart=20,
                   hlbound=0, hubound=50,
                   hscale=7, hFixed=False, stageIndex=20)


# %% Stage 5_2 - Use phase
# Adsorber wird durchströmt und gibt Nutzwärmestrom auf höherem T-Niveau ab
#
ocp.addStage()

u1=np.array([1, 0, -10/60/1000, 383.15, 4])
uScale1=np.array([1, 1, -10/60/1000, 383.15, 4])
xFixed1=np.zeros(81,dtype=bool)

ocp.setInitialValues(xInit=x0, xFixed=xFixed1,
                     pInit=p0, pFixed=pFixed,
                     uInit=u1, uFixed=uFixed, stageIndex=21)

ocp.setLowerBounds(xBounds=xLB, pBounds=pLB, uBounds=uLB, stageIndex=21)
ocp.setUpperBounds(xBounds=xUB, pBounds=pUB, uBounds=uUB, stageIndex=21)
ocp.setScaleValues(xScale=xScale, pScale=pScale, cScale=0.1, uScale=uScale1, stageIndex=21)

ocp.setTimeHorizon(nmsi=1, hstart=500,
                   hlbound=50, hubound=1500,
                   hscale=300, hFixed=False, stageIndex=21)


# %% Stage 5_3 - Cooling ohase
# Adsorber wird nicht durchströmt und sensible Wärme des Adsorbers wird für Desorption genutzt
#
ocp.addStage()

u1=np.array([0, 1, 0, 363.15, 4])
uScale1=np.array([1, 1, -10/60/1000, 363.15, 4])
xFixed1=np.zeros(81,dtype=bool)

ocp.setInitialValues(xInit=x0, xFixed=xFixed1,
                     pInit=p0, pFixed=pFixed,
                     uInit=u1, uFixed=uFixed, stageIndex=22)

ocp.setLowerBounds(xBounds=xLB, pBounds=pLB, uBounds=uLB, stageIndex=22)
ocp.setUpperBounds(xBounds=xUB, pBounds=pUB, uBounds=uUB, stageIndex=22)
ocp.setScaleValues(xScale=xScale, pScale=pScale, cScale=0.1, uScale=uScale1, stageIndex=22)

ocp.setTimeHorizon(nmsi=1, hstart=10,
                   hlbound=0, hubound=250,
                   hscale=50, hFixed=False, stageIndex=22)
				  			   

# %% Stage 5_4 - Desorption
# Adsorber wird durchströmt und nimmt Wärmestrom auf tieferem T-Niveau auf
#
ocp.addStage()

u2=np.array([0, 1, -10/60/1000, 363.15, 4])
uScale2=np.array([1, 1, -10/60/1000, 363.15, 4])
xFixed2=np.zeros(81,dtype=bool)


ocp.setInitialValues(xInit=x0, xFixed=xFixed2,
                     pInit=p0, pFixed=pFixed,
                     uInit=u2, uFixed=uFixed, stageIndex=23)

ocp.setLowerBounds(xBounds=xLB, pBounds=pLB, uBounds=uLB, stageIndex=23)
ocp.setUpperBounds(xBounds=xUB, pBounds=pUB, uBounds=uUB, stageIndex=23)
ocp.setScaleValues(xScale=xScale, pScale=pScale, cScale=0.1, uScale=uScale2, stageIndex=23)

ocp.setTimeHorizon(nmsi=1, hstart=500,
                   hlbound=50, hubound=1500,
                   hscale=300, hFixed=False, stageIndex=23)


# %% Set up constrains for optimisation problem
# Achtung bei der CPP-Datei: Es darf pro stage immer nur jeweils eine 's' oder
# 'e' oder ... -constraint geben! Bsp.:
#
#   Constraint(Stage, Wo, Keine Ahnung, Anzahl Constraints Punkt S, Anzahl Constraints Endpunkt,  Decoupled-Constraints, Coupled-Constraints)
#   def_mpc(0, "s", NPR_0, NRD_S_0, NRDE_S_0, rdfcn_S_0, rcfcn0);
#	def_mpc(1, "s", NPR_1, NRD_S_1, NRDE_S_1, rdfcn_S_1, NULL);
#	def_mpc(2, "s", NPR_2, NRD_S_2, NRDE_S_2, rdfcn_S_2, NULL);
#	
#	def_mpc(2, "e", 0, 0, 0, NULL, rcfcn1);
#
#
# ==> ==> ==> Pro "Wo" (also e, s, ...) darf pro Stage nur eine Funktion definiert werden!
# ==> ==> ==> Ggf. hart in der cpp ändern! Und umschreiben!
#
# Cycle steady state - Manuell - Superstate 1
#
ocp.addCoupledConstraint('x0[0;s] = x0[4;s]')
ocp.addCoupledConstraint('x1[0;s] = x1[4;s]')
ocp.addCoupledConstraint('x2[0;s] = x2[4;s]')
ocp.addCoupledConstraint('x3[0;s] = x3[4;s]')
ocp.addCoupledConstraint('x4[0;s] = x4[4;s]')
ocp.addCoupledConstraint('x5[0;s] = x5[4;s]')
ocp.addCoupledConstraint('x6[0;s] = x6[4;s]')
ocp.addCoupledConstraint('x7[0;s] = x7[4;s]')
ocp.addCoupledConstraint('x8[0;s] = x8[4;s]')
ocp.addCoupledConstraint('x9[0;s] = x9[4;s]')
ocp.addCoupledConstraint('x10[0;s] = x10[4;s]')
ocp.addCoupledConstraint('x11[0;s] = x11[4;s]')
ocp.addCoupledConstraint('x12[0;s] = x12[4;s]')
ocp.addCoupledConstraint('x13[0;s] = x13[4;s]')
ocp.addCoupledConstraint('x14[0;s] = x14[4;s]')
ocp.addCoupledConstraint('x15[0;s] = x15[4;s]')
ocp.addCoupledConstraint('x16[0;s] = x16[4;s]')
ocp.addCoupledConstraint('x17[0;s] = x17[4;s]')
ocp.addCoupledConstraint('x18[0;s] = x18[4;s]')
ocp.addCoupledConstraint('x19[0;s] = x19[4;s]')
ocp.addCoupledConstraint('x20[0;s] = x20[4;s]')
ocp.addCoupledConstraint('x21[0;s] = x21[4;s]')
ocp.addCoupledConstraint('x22[0;s] = x22[4;s]')
ocp.addCoupledConstraint('x23[0;s] = x23[4;s]')
ocp.addCoupledConstraint('x24[0;s] = x24[4;s]')
ocp.addCoupledConstraint('x25[0;s] = x25[4;s]')
ocp.addCoupledConstraint('x26[0;s] = x26[4;s]')
ocp.addCoupledConstraint('x27[0;s] = x27[4;s]')
ocp.addCoupledConstraint('x28[0;s] = x28[4;s]')
ocp.addCoupledConstraint('x29[0;s] = x29[4;s]')
ocp.addCoupledConstraint('x30[0;s] = x30[4;s]')
ocp.addCoupledConstraint('x31[0;s] = x31[4;s]')
ocp.addCoupledConstraint('x32[0;s] = x32[4;s]')
ocp.addCoupledConstraint('x33[0;s] = x33[4;s]')
ocp.addCoupledConstraint('x34[0;s] = x34[4;s]')
ocp.addCoupledConstraint('x35[0;s] = x35[4;s]')
ocp.addCoupledConstraint('x36[0;s] = x36[4;s]')
ocp.addCoupledConstraint('x37[0;s] = x37[4;s]')
ocp.addCoupledConstraint('x38[0;s] = x38[4;s]')
ocp.addCoupledConstraint('x39[0;s] = x39[4;s]')
ocp.addCoupledConstraint('x40[0;s] = x40[4;s]')
ocp.addCoupledConstraint('x41[0;s] = x41[4;s]')
ocp.addCoupledConstraint('x42[0;s] = x42[4;s]')
ocp.addCoupledConstraint('x43[0;s] = x43[4;s]')
ocp.addCoupledConstraint('x44[0;s] = x44[4;s]')
ocp.addCoupledConstraint('x45[0;s] = x45[4;s]')
ocp.addCoupledConstraint('x46[0;s] = x46[4;s]')
ocp.addCoupledConstraint('x47[0;s] = x47[4;s]')
ocp.addCoupledConstraint('x48[0;s] = x48[4;s]')
ocp.addCoupledConstraint('x49[0;s] = x49[4;s]')

## Cycle steady state - Manuell - Superstate 2
#
ocp.addCoupledConstraint('x0[5;s] = x0[9;s]')
ocp.addCoupledConstraint('x1[5;s] = x1[9;s]')
ocp.addCoupledConstraint('x2[5;s] = x2[9;s]')
ocp.addCoupledConstraint('x3[5;s] = x3[9;s]')
ocp.addCoupledConstraint('x4[5;s] = x4[9;s]')
ocp.addCoupledConstraint('x5[5;s] = x5[9;s]')
ocp.addCoupledConstraint('x6[5;s] = x6[9;s]')
ocp.addCoupledConstraint('x7[5;s] = x7[9;s]')
ocp.addCoupledConstraint('x8[5;s] = x8[9;s]')
ocp.addCoupledConstraint('x9[5;s] = x9[9;s]')
ocp.addCoupledConstraint('x10[5;s] = x10[9;s]')
ocp.addCoupledConstraint('x11[5;s] = x11[9;s]')
ocp.addCoupledConstraint('x12[5;s] = x12[9;s]')
ocp.addCoupledConstraint('x13[5;s] = x13[9;s]')
ocp.addCoupledConstraint('x14[5;s] = x14[9;s]')
ocp.addCoupledConstraint('x15[5;s] = x15[9;s]')
ocp.addCoupledConstraint('x16[5;s] = x16[9;s]')
ocp.addCoupledConstraint('x17[5;s] = x17[9;s]')
ocp.addCoupledConstraint('x18[5;s] = x18[9;s]')
ocp.addCoupledConstraint('x19[5;s] = x19[9;s]')
ocp.addCoupledConstraint('x20[5;s] = x20[9;s]')
ocp.addCoupledConstraint('x21[5;s] = x21[9;s]')
ocp.addCoupledConstraint('x22[5;s] = x22[9;s]')
ocp.addCoupledConstraint('x23[5;s] = x23[9;s]')
ocp.addCoupledConstraint('x24[5;s] = x24[9;s]')
ocp.addCoupledConstraint('x25[5;s] = x25[9;s]')
ocp.addCoupledConstraint('x26[5;s] = x26[9;s]')
ocp.addCoupledConstraint('x27[5;s] = x27[9;s]')
ocp.addCoupledConstraint('x28[5;s] = x28[9;s]')
ocp.addCoupledConstraint('x29[5;s] = x29[9;s]')
ocp.addCoupledConstraint('x30[5;s] = x30[9;s]')
ocp.addCoupledConstraint('x31[5;s] = x31[9;s]')
ocp.addCoupledConstraint('x32[5;s] = x32[9;s]')
ocp.addCoupledConstraint('x33[5;s] = x33[9;s]')
ocp.addCoupledConstraint('x34[5;s] = x34[9;s]')
ocp.addCoupledConstraint('x35[5;s] = x35[9;s]')
ocp.addCoupledConstraint('x36[5;s] = x36[9;s]')
ocp.addCoupledConstraint('x37[5;s] = x37[9;s]')
ocp.addCoupledConstraint('x38[5;s] = x38[9;s]')
ocp.addCoupledConstraint('x39[5;s] = x39[9;s]')
ocp.addCoupledConstraint('x40[5;s] = x40[9;s]')
ocp.addCoupledConstraint('x41[5;s] = x41[9;s]')
ocp.addCoupledConstraint('x42[5;s] = x42[9;s]')
ocp.addCoupledConstraint('x43[5;s] = x43[9;s]')
ocp.addCoupledConstraint('x44[5;s] = x44[9;s]')
ocp.addCoupledConstraint('x45[5;s] = x45[9;s]')
ocp.addCoupledConstraint('x46[5;s] = x46[9;s]')
ocp.addCoupledConstraint('x47[5;s] = x47[9;s]')
ocp.addCoupledConstraint('x48[5;s] = x48[9;s]')
ocp.addCoupledConstraint('x49[5;s] = x49[9;s]')

## Cycle steady state - Manuell - Superstate 3
#
ocp.addCoupledConstraint('x0[10;s] = x0[14;s]')
ocp.addCoupledConstraint('x1[10;s] = x1[14;s]')
ocp.addCoupledConstraint('x2[10;s] = x2[14;s]')
ocp.addCoupledConstraint('x3[10;s] = x3[14;s]')
ocp.addCoupledConstraint('x4[10;s] = x4[14;s]')
ocp.addCoupledConstraint('x5[10;s] = x5[14;s]')
ocp.addCoupledConstraint('x6[10;s] = x6[14;s]')
ocp.addCoupledConstraint('x7[10;s] = x7[14;s]')
ocp.addCoupledConstraint('x8[10;s] = x8[14;s]')
ocp.addCoupledConstraint('x9[10;s] = x9[14;s]')
ocp.addCoupledConstraint('x10[10;s] = x10[14;s]')
ocp.addCoupledConstraint('x11[10;s] = x11[14;s]')
ocp.addCoupledConstraint('x12[10;s] = x12[14;s]')
ocp.addCoupledConstraint('x13[10;s] = x13[14;s]')
ocp.addCoupledConstraint('x14[10;s] = x14[14;s]')
ocp.addCoupledConstraint('x15[10;s] = x15[14;s]')
ocp.addCoupledConstraint('x16[10;s] = x16[14;s]')
ocp.addCoupledConstraint('x17[10;s] = x17[14;s]')
ocp.addCoupledConstraint('x18[10;s] = x18[14;s]')
ocp.addCoupledConstraint('x19[10;s] = x19[14;s]')
ocp.addCoupledConstraint('x20[10;s] = x20[14;s]')
ocp.addCoupledConstraint('x21[10;s] = x21[14;s]')
ocp.addCoupledConstraint('x22[10;s] = x22[14;s]')
ocp.addCoupledConstraint('x23[10;s] = x23[14;s]')
ocp.addCoupledConstraint('x24[10;s] = x24[14;s]')
ocp.addCoupledConstraint('x25[10;s] = x25[14;s]')
ocp.addCoupledConstraint('x26[10;s] = x26[14;s]')
ocp.addCoupledConstraint('x27[10;s] = x27[14;s]')
ocp.addCoupledConstraint('x28[10;s] = x28[14;s]')
ocp.addCoupledConstraint('x29[10;s] = x29[14;s]')
ocp.addCoupledConstraint('x30[10;s] = x30[14;s]')
ocp.addCoupledConstraint('x31[10;s] = x31[14;s]')
ocp.addCoupledConstraint('x32[10;s] = x32[14;s]')
ocp.addCoupledConstraint('x33[10;s] = x33[14;s]')
ocp.addCoupledConstraint('x34[10;s] = x34[14;s]')
ocp.addCoupledConstraint('x35[10;s] = x35[14;s]')
ocp.addCoupledConstraint('x36[10;s] = x36[14;s]')
ocp.addCoupledConstraint('x37[10;s] = x37[14;s]')
ocp.addCoupledConstraint('x38[10;s] = x38[14;s]')
ocp.addCoupledConstraint('x39[10;s] = x39[14;s]')
ocp.addCoupledConstraint('x40[10;s] = x40[14;s]')
ocp.addCoupledConstraint('x41[10;s] = x41[14;s]')
ocp.addCoupledConstraint('x42[10;s] = x42[14;s]')
ocp.addCoupledConstraint('x43[10;s] = x43[14;s]')
ocp.addCoupledConstraint('x44[10;s] = x44[14;s]')
ocp.addCoupledConstraint('x45[10;s] = x45[14;s]')
ocp.addCoupledConstraint('x46[10;s] = x46[14;s]')
ocp.addCoupledConstraint('x47[10;s] = x47[14;s]')
ocp.addCoupledConstraint('x48[10;s] = x48[14;s]')
ocp.addCoupledConstraint('x49[10;s] = x49[14;s]')

## Cycle steady state - Manuell - Superstate 4
#
ocp.addCoupledConstraint('x0[15;s] = x0[19;s]')
ocp.addCoupledConstraint('x1[15;s] = x1[19;s]')
ocp.addCoupledConstraint('x2[15;s] = x2[19;s]')
ocp.addCoupledConstraint('x3[15;s] = x3[19;s]')
ocp.addCoupledConstraint('x4[15;s] = x4[19;s]')
ocp.addCoupledConstraint('x5[15;s] = x5[19;s]')
ocp.addCoupledConstraint('x6[15;s] = x6[19;s]')
ocp.addCoupledConstraint('x7[15;s] = x7[19;s]')
ocp.addCoupledConstraint('x8[15;s] = x8[19;s]')
ocp.addCoupledConstraint('x9[15;s] = x9[19;s]')
ocp.addCoupledConstraint('x10[15;s] = x10[19;s]')
ocp.addCoupledConstraint('x11[15;s] = x11[19;s]')
ocp.addCoupledConstraint('x12[15;s] = x12[19;s]')
ocp.addCoupledConstraint('x13[15;s] = x13[19;s]')
ocp.addCoupledConstraint('x14[15;s] = x14[19;s]')
ocp.addCoupledConstraint('x15[15;s] = x15[19;s]')
ocp.addCoupledConstraint('x16[15;s] = x16[19;s]')
ocp.addCoupledConstraint('x17[15;s] = x17[19;s]')
ocp.addCoupledConstraint('x18[15;s] = x18[19;s]')
ocp.addCoupledConstraint('x19[15;s] = x19[19;s]')
ocp.addCoupledConstraint('x20[15;s] = x20[19;s]')
ocp.addCoupledConstraint('x21[15;s] = x21[19;s]')
ocp.addCoupledConstraint('x22[15;s] = x22[19;s]')
ocp.addCoupledConstraint('x23[15;s] = x23[19;s]')
ocp.addCoupledConstraint('x24[15;s] = x24[19;s]')
ocp.addCoupledConstraint('x25[15;s] = x25[19;s]')
ocp.addCoupledConstraint('x26[15;s] = x26[19;s]')
ocp.addCoupledConstraint('x27[15;s] = x27[19;s]')
ocp.addCoupledConstraint('x28[15;s] = x28[19;s]')
ocp.addCoupledConstraint('x29[15;s] = x29[19;s]')
ocp.addCoupledConstraint('x30[15;s] = x30[19;s]')
ocp.addCoupledConstraint('x31[15;s] = x31[19;s]')
ocp.addCoupledConstraint('x32[15;s] = x32[19;s]')
ocp.addCoupledConstraint('x33[15;s] = x33[19;s]')
ocp.addCoupledConstraint('x34[15;s] = x34[19;s]')
ocp.addCoupledConstraint('x35[15;s] = x35[19;s]')
ocp.addCoupledConstraint('x36[15;s] = x36[19;s]')
ocp.addCoupledConstraint('x37[15;s] = x37[19;s]')
ocp.addCoupledConstraint('x38[15;s] = x38[19;s]')
ocp.addCoupledConstraint('x39[15;s] = x39[19;s]')
ocp.addCoupledConstraint('x40[15;s] = x40[19;s]')
ocp.addCoupledConstraint('x41[15;s] = x41[19;s]')
ocp.addCoupledConstraint('x42[15;s] = x42[19;s]')
ocp.addCoupledConstraint('x43[15;s] = x43[19;s]')
ocp.addCoupledConstraint('x44[15;s] = x44[19;s]')
ocp.addCoupledConstraint('x45[15;s] = x45[19;s]')
ocp.addCoupledConstraint('x46[15;s] = x46[19;s]')
ocp.addCoupledConstraint('x47[15;s] = x47[19;s]')
ocp.addCoupledConstraint('x48[15;s] = x48[19;s]')
ocp.addCoupledConstraint('x49[15;s] = x49[19;s]')

## Cycle steady state - Manuell - Superstate 5
#
ocp.addCoupledConstraint('x0[20;s] = x0[23;e]')
ocp.addCoupledConstraint('x1[20;s] = x1[23;e]')
ocp.addCoupledConstraint('x2[20;s] = x2[23;e]')
ocp.addCoupledConstraint('x3[20;s] = x3[23;e]')
ocp.addCoupledConstraint('x4[20;s] = x4[23;e]')
ocp.addCoupledConstraint('x5[20;s] = x5[23;e]')
ocp.addCoupledConstraint('x6[20;s] = x6[23;e]')
ocp.addCoupledConstraint('x7[20;s] = x7[23;e]')
ocp.addCoupledConstraint('x8[20;s] = x8[23;e]')
ocp.addCoupledConstraint('x9[20;s] = x9[23;e]')
ocp.addCoupledConstraint('x10[20;s] = x10[23;e]')
ocp.addCoupledConstraint('x11[20;s] = x11[23;e]')
ocp.addCoupledConstraint('x12[20;s] = x12[23;e]')
ocp.addCoupledConstraint('x13[20;s] = x13[23;e]')
ocp.addCoupledConstraint('x14[20;s] = x14[23;e]')
ocp.addCoupledConstraint('x15[20;s] = x15[23;e]')
ocp.addCoupledConstraint('x16[20;s] = x16[23;e]')
ocp.addCoupledConstraint('x17[20;s] = x17[23;e]')
ocp.addCoupledConstraint('x18[20;s] = x18[23;e]')
ocp.addCoupledConstraint('x19[20;s] = x19[23;e]')
ocp.addCoupledConstraint('x20[20;s] = x20[23;e]')
ocp.addCoupledConstraint('x21[20;s] = x21[23;e]')
ocp.addCoupledConstraint('x22[20;s] = x22[23;e]')
ocp.addCoupledConstraint('x23[20;s] = x23[23;e]')
ocp.addCoupledConstraint('x24[20;s] = x24[23;e]')
ocp.addCoupledConstraint('x25[20;s] = x25[23;e]')
ocp.addCoupledConstraint('x26[20;s] = x26[23;e]')
ocp.addCoupledConstraint('x27[20;s] = x27[23;e]')
ocp.addCoupledConstraint('x28[20;s] = x28[23;e]')
ocp.addCoupledConstraint('x29[20;s] = x29[23;e]')
ocp.addCoupledConstraint('x30[20;s] = x30[23;e]')
ocp.addCoupledConstraint('x31[20;s] = x31[23;e]')
ocp.addCoupledConstraint('x32[20;s] = x32[23;e]')
ocp.addCoupledConstraint('x33[20;s] = x33[23;e]')
ocp.addCoupledConstraint('x34[20;s] = x34[23;e]')
ocp.addCoupledConstraint('x35[20;s] = x35[23;e]')
ocp.addCoupledConstraint('x36[20;s] = x36[23;e]')
ocp.addCoupledConstraint('x37[20;s] = x37[23;e]')
ocp.addCoupledConstraint('x38[20;s] = x38[23;e]')
ocp.addCoupledConstraint('x39[20;s] = x39[23;e]')
ocp.addCoupledConstraint('x40[20;s] = x40[23;e]')
ocp.addCoupledConstraint('x41[20;s] = x41[23;e]')
ocp.addCoupledConstraint('x42[20;s] = x42[23;e]')
ocp.addCoupledConstraint('x43[20;s] = x43[23;e]')
ocp.addCoupledConstraint('x44[20;s] = x44[23;e]')
ocp.addCoupledConstraint('x45[20;s] = x45[23;e]')
ocp.addCoupledConstraint('x46[20;s] = x46[23;e]')
ocp.addCoupledConstraint('x47[20;s] = x47[23;e]')
ocp.addCoupledConstraint('x48[20;s] = x48[23;e]')
ocp.addCoupledConstraint('x49[20;s] = x49[23;e]')


# Fin-Abstand: Sorbensmaterial muss zwischen die Finnen passen!
#
ocp.addConstraint(constr='((0.475-p0*p1)/p0)>=p4', shootingNode='s', stageIndex=0)


# Pre-heating: Sorbens-Temperatur und Wand-Temperaturen müssen größer T_Nutz sein --> Nur Aufheizung mit Adsorptionenthalpie!!!!!!! Sehr wichtig !!!!
#
ocp.addConstraint(constr='x9>=383.65', shootingNode='s', stageIndex=1) # Zelle 1
ocp.addConstraint(constr='x48>=383.65', shootingNode='s', stageIndex=1) # Zelle 1

ocp.addConstraint(constr='x9>=383.65', shootingNode='s', stageIndex=6) # Zelle 1
ocp.addConstraint(constr='x48>=383.65', shootingNode='s', stageIndex=6) # Zelle 1

ocp.addConstraint(constr='x9>=383.65', shootingNode='s', stageIndex=11) # Zelle 1
ocp.addConstraint(constr='x48>=383.65', shootingNode='s', stageIndex=11) # Zelle 1

ocp.addConstraint(constr='x9>=383.65', shootingNode='s', stageIndex=16) # Zelle 1
ocp.addConstraint(constr='x48>=383.65', shootingNode='s', stageIndex=16) # Zelle 1

ocp.addConstraint(constr='x9>=383.65', shootingNode='s', stageIndex=21) # Zelle 1
ocp.addConstraint(constr='x48>=383.65', shootingNode='s', stageIndex=21) # Zelle 1


# Use-phase: Wärmeträger-Temperatur in letzter Wärmeübertragerzelle muss
# größer T_Nutz sein
#
ocp.addConstraint(constr='x39>=383.65', shootingNode='s', stageIndex=2)

ocp.addConstraint(constr='x39>=383.65', shootingNode='s', stageIndex=7)

ocp.addConstraint(constr='x39>=383.65', shootingNode='s', stageIndex=12)

ocp.addConstraint(constr='x39>=383.65', shootingNode='s', stageIndex=17)

ocp.addConstraint(constr='x39>=383.65', shootingNode='s', stageIndex=22)


# Desorption: Identischer Pinch wie bei Adsorption
#
ocp.addConstraint(constr='x48<=372.65', shootingNode='s', stageIndex=4) # Letzte Sorbenszelle

ocp.addConstraint(constr='x48<=372.65', shootingNode='s', stageIndex=9) # Letzte Sorbenszelle

ocp.addConstraint(constr='x48<=372.65', shootingNode='s', stageIndex=14) # Letzte Sorbenszelle

ocp.addConstraint(constr='x48<=372.65', shootingNode='s', stageIndex=19) # Letzte Sorbenszelle

ocp.addConstraint(constr='x48<=372.65', shootingNode='e', stageIndex=23) # Letzte Sorbenszelle


# Cost functiona
#
# Normalisierung nach Dinahs Paper: Zielfunktionen vereinfacht (gekürzt, sofern möglich)
#
# SHP-Eckpunkt
ocp.setCostFunction(mval  = '((-x67+0.426787208521281) / (0.492500168852106-0.426787208521281)) * ((-x67+0.426787208521281) / (0.492500168852106-0.426787208521281))', stageIndex=3)    # Stage 1 - COP Modelica
ocp.setCostFunction(mval  = '((((-x72+230.519668385958) / (590.01543284093-230.519668385958)) * ((-x72+230.519668385958) / (590.01543284093-230.519668385958))) - 1) * ((((-x72+230.519668385958) / (590.01543284093-230.519668385958)) * ((-x72+230.519668385958) / (590.01543284093-230.519668385958))) - 1)', stageIndex=3)        # Stage 1 - SHP_sor_h-x_fl Modelica

# Mittelpunkt-1
ocp.setCostFunction(mval  = '((((-x68+0.426787208521281) / (0.492500168852106-0.426787208521281)) * ((-x68+0.426787208521281) / (0.492500168852106-0.426787208521281))) - (((0.447500010671663-0.426787208521281) / (0.492500168852106-0.426787208521281)) * ((0.447500010671663-0.426787208521281) / (0.492500168852106-0.426787208521281)))) * ((((-x68+0.426787208521281) / (0.492500168852106-0.426787208521281)) * ((-x68+0.426787208521281) / (0.492500168852106-0.426787208521281))) - (((0.447500010671663-0.426787208521281) / (0.492500168852106-0.426787208521281)) * ((0.447500010671663-0.426787208521281) / (0.492500168852106-0.426787208521281))))', stageIndex=8)    # Stage 2 - COP Modelica
ocp.setCostFunction(mval  = '((((-x73+230.519668385958) / (590.01543284093-230.519668385958)) * ((-x73+230.519668385958) / (590.01543284093-230.519668385958))) - (((581.244888991696-230.519668385958) / (590.01543284093-230.519668385958)) * ((581.244888991696-230.519668385958) / (590.01543284093-230.519668385958)))) * ((((-x73+230.519668385958) / (590.01543284093-230.519668385958)) * ((-x73+230.519668385958) / (590.01543284093-230.519668385958))) - (((581.244888991696-230.519668385958) / (590.01543284093-230.519668385958)) * ((581.244888991696-230.519668385958) / (590.01543284093-230.519668385958))))', stageIndex=8)        # Stage 2 - SHP_sor_hx_fl Modelica

# Mittelpunkt
ocp.setCostFunction(mval  = '((((-x69+0.426787208521281) / (0.492500168852106-0.426787208521281)) * ((-x69+0.426787208521281) / (0.492500168852106-0.426787208521281))) - (((0.459999978352384-0.426787208521281) / (0.492500168852106-0.426787208521281)) * ((0.459999978352384-0.426787208521281) / (0.492500168852106-0.426787208521281)))) * ((((-x69+0.426787208521281) / (0.492500168852106-0.426787208521281)) * ((-x69+0.426787208521281) / (0.492500168852106-0.426787208521281))) - (((0.459999978352384-0.426787208521281) / (0.492500168852106-0.426787208521281)) * ((0.459999978352384-0.426787208521281) / (0.492500168852106-0.426787208521281))))', stageIndex=13)    # Stage 3 - COP Modelica
ocp.setCostFunction(mval  = '((((-x74+230.519668385958) / (590.01543284093-230.519668385958)) * ((-x74+230.519668385958) / (590.01543284093-230.519668385958))) - (((562.429464931559-230.519668385958) / (590.01543284093-230.519668385958)) * ((562.429464931559-230.519668385958) / (590.01543284093-230.519668385958)))) * ((((-x74+230.519668385958) / (590.01543284093-230.519668385958)) * ((-x74+230.519668385958) / (590.01543284093-230.519668385958))) - (((562.429464931559-230.519668385958) / (590.01543284093-230.519668385958)) * ((562.429464931559-230.519668385958) / (590.01543284093-230.519668385958))))', stageIndex=13)        # Stage 3 - SHP_sor_hx_fl Modelica

# Mittelpunkt+1
ocp.setCostFunction(mval  = '((((-x70+0.426787208521281) / (0.492500168852106-0.426787208521281)) * ((-x70+0.426787208521281) / (0.492500168852106-0.426787208521281))) - (((0.485000099251742-0.426787208521281) / (0.492500168852106-0.426787208521281)) * ((0.485000099251742-0.426787208521281) / (0.492500168852106-0.426787208521281)))) * ((((-x70+0.426787208521281) / (0.492500168852106-0.426787208521281)) * ((-x70+0.426787208521281) / (0.492500168852106-0.426787208521281))) - (((0.485000099251742-0.426787208521281) / (0.492500168852106-0.426787208521281)) * ((0.485000099251742-0.426787208521281) / (0.492500168852106-0.426787208521281))))', stageIndex=18)    # Stage 4 - COP Modelica
ocp.setCostFunction(mval  = '((((-x75+230.519668385958) / (590.01543284093-230.519668385958)) * ((-x75+230.519668385958) / (590.01543284093-230.519668385958))) - (((420.430026109296-230.519668385958) / (590.01543284093-230.519668385958)) * ((420.430026109296-230.519668385958) / (590.01543284093-230.519668385958)))) * ((((-x75+230.519668385958) / (590.01543284093-230.519668385958)) * ((-x75+230.519668385958) / (590.01543284093-230.519668385958))) - (((420.430026109296-230.519668385958) / (590.01543284093-230.519668385958)) * ((420.430026109296-230.519668385958) / (590.01543284093-230.519668385958))))', stageIndex=18)        # Stage 4 - SHP_sor_hx_fl Modelica

# COP-Eckpunt
ocp.setCostFunction(mval  = '((((-x71+0.426787208521281) / (0.492500168852106-0.426787208521281)) * ((-x71+0.426787208521281) / (0.492500168852106-0.426787208521281))) - 1) * ((((-x71+0.426787208521281) / (0.492500168852106-0.426787208521281)) * ((-x71+0.426787208521281) / (0.492500168852106-0.426787208521281))) - 1)', stageIndex=23)    # Stage 5 - COP Modelica
ocp.setCostFunction(mval  = '((-x76+230.519668385958) / (590.01543284093-230.519668385958)) * ((-x76+230.519668385958) / (590.01543284093-230.519668385958))', stageIndex=23)        # Stage 5 - SHP_sor_hx_fl Modelica

#COPs_dis = [0.426787208521281, 0.447500010671663, 0.459999978352384, 0.485000099251742, 0.492500168852106]
#SHPs_dis = [590.01543284093, 581.244888991696, 562.429464931559, 420.430026109296, 230.519668385958]
#%% Optimisation
#
# Setup for Pareto Frontier
#
#ocp.loadSettings(resultAsStart="all")
#ocp.config.pstart[0]=p0[0]
#ocp.config.pstart[1]=p0[1]
#ocp.config.pstart[2]=p0[2]
ocp.config.pstart[3]=cop_min

# Solving
#
ocp.config.libqps='qps_qpopt'
ocp.config.itmax = 500
#ocp.config.libhessian = 'hess_update'
#ocp.config.libhessian = 'hess_gaussnewton'
#ocp.config.libsolve = 'solve_fullstep'
#results=ocp.solve(writeDAT=True, writeCPP=True, compileCPP=False)
results=ocp.solve(writeDAT=True, writeCPP=False, compileCPP=True)
