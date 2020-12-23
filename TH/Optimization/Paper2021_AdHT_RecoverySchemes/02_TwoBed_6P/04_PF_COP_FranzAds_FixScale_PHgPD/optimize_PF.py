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
import pandas as pd
import pickle


#%% Basic variables definining the optimization problem
#
# Setting
#
T_low = 273.15 + 25
T_med = 273.15 + 85
T_high = 273.15 + 115

# Pinch for constraints of pre-heating and pre-desorption phases
#
DT_pinch = 1

# Degrees of freedom (i.e., in addition to control and states)
#
optimize_volumeFlowRates = False
optimize_scales = False
optimize_adsorber = False

# Minimum COP/COPex or Pareto-Frontier
#
optimize_COP_min = False
cop_min = 0.3

optimize_pareto_frontier = True
pareto_cop_min = 0.3100
pareto_cop_max = 0.4250
pareto_cop_max_optimized = 0.4300

pareto_distance = 0.0050
flag_ParetoValuesTwice = False

# Assumption about pre-heating and pre-desorption phase:
# Both Pareto-Frontiers must be optimized to explore full Pareto-Frontier
#
flag_PHgPD = True

# Cost functions
#
costFunction_COP = True
costFunction_COP_ex = False
costFunction_SHP_sor = False
costFunction_SHP_sor_ads = False
costFunction_SHP_sor_ads_evp_cond = True

c_scale = 12.5

# Name of FMU
#
name = 'TwoBedAdHT_6Phases_SG_Water'


#%% Setup
#
ocp = momu.OptimalControlProblem()
ocp.loadFMU('FMU/'+name+'.fmu')

#Found input variables:
#
#u0:  openEvaporator_ads1
#u1:  openCondenser_ads1
#u2:  T_input_ads1
#u3:  V_input_ads1
#u4:  openEvaporator_ads2
#u5:  openCondenser_ads2
#u6:  T_input_ads2
#u7:  V_input_ads2
#
#Found parameters:
#
#p0:  COP_min
#p1:  T_low
#p2:  T_med
#p3:  T_hot
#p4:  V_flow_evp
#p5:  V_flow_cond
#p6:  m_sorbent
#p7:  alphaA_evp
#p8:  alphaA_adsorber
#p9:  alphaA_cond
#p10:  D_des
#p11:  D_ads
#p12:  twoBedAdHT.evpGeometry.length
#p13:  twoBedAdHT.adsorberGeometry.length_hx
#p14:  twoBedAdHT.condGeometry.length
#p15:  twoBedAdHT.condenser.tube.liquidCell[1].heatTransfer.coilDiameter
#p16:  twoBedAdHT.condenser.tube.liquidCell[2].heatTransfer.coilDiameter
#p17:  twoBedAdHT.condenser.tube.liquidCell[3].heatTransfer.coilDiameter
#p18:  twoBedAdHT.condenser.tube.liquidCell[4].heatTransfer.coilDiameter
#p19:  twoBedAdHT.condenser.tube.liquidCell[5].heatTransfer.coilDiameter
#p20:  twoBedAdHT.condenser.tube.liquidCell[6].heatTransfer.coilDiameter
#p21:  twoBedAdHT.condenser.tube.liquidCell[7].heatTransfer.coilDiameter
#p22:  twoBedAdHT.condenser.tube.liquidCell[8].heatTransfer.coilDiameter
#p23:  twoBedAdHT.condenser.tube.liquidCell[9].heatTransfer.coilDiameter
#p24:  twoBedAdHT.condenser.tube.liquidCell[10].heatTransfer.coilDiameter
#p25:  twoBedAdHT.condenser.use_stateLimiter
#p26:  twoBedAdHT.condenser.dh_VLE
#p27:  twoBedAdHT.adsorberBed1.workingPairCell[1].workingPair.adsorpt.interpolateTransportProperties
#p28:  twoBedAdHT.adsorberBed1.workingPairCell[1].workingPair.use_CharCurveLimiter
#p29:  twoBedAdHT.adsorberBed1.workingPairCell[1].workingPair.A_min
#p30:  twoBedAdHT.adsorberBed1.massTransferDiffusion_A[1].workingPair_AEqu.adsorpt.interpolateTransportProperties
#p31:  twoBedAdHT.adsorberBed1.massTransferDiffusion_A[1].workingPair_AEqu.use_CharCurveLimiter
#p32:  twoBedAdHT.adsorberBed1.massTransferDiffusion_A[1].workingPair_AEqu.A_min
#p33:  twoBedAdHT.adsorberBed1.massTransferDiffusion_B[1].workingPair_AEqu.adsorpt.interpolateTransportProperties
#p34:  twoBedAdHT.adsorberBed1.massTransferDiffusion_B[1].workingPair_AEqu.use_CharCurveLimiter
#p35:  twoBedAdHT.adsorberBed1.massTransferDiffusion_B[1].workingPair_AEqu.A_min
#p36:  twoBedAdHT.adsorberBed2.workingPairCell[1].workingPair.adsorpt.interpolateTransportProperties
#p37:  twoBedAdHT.adsorberBed2.workingPairCell[1].workingPair.use_CharCurveLimiter
#p38:  twoBedAdHT.adsorberBed2.workingPairCell[1].workingPair.A_min
#p39:  twoBedAdHT.adsorberBed2.massTransferDiffusion_A[1].workingPair_AEqu.adsorpt.interpolateTransportProperties
#p40:  twoBedAdHT.adsorberBed2.massTransferDiffusion_A[1].workingPair_AEqu.use_CharCurveLimiter
#p41:  twoBedAdHT.adsorberBed2.massTransferDiffusion_A[1].workingPair_AEqu.A_min
#p42:  twoBedAdHT.adsorberBed2.massTransferDiffusion_B[1].workingPair_AEqu.adsorpt.interpolateTransportProperties
#p43:  twoBedAdHT.adsorberBed2.massTransferDiffusion_B[1].workingPair_AEqu.use_CharCurveLimiter
#p44:  twoBedAdHT.adsorberBed2.massTransferDiffusion_B[1].workingPair_AEqu.A_min
#p45:  twoBedAdHT.evaporator.use_stateLimiter
#p46:  twoBedAdHT.evaporator.dh_VLE
#
#Found differential states:
#
#x0:  twoBedAdHT.condenser.tube.wallCell[1].T
#x1:  twoBedAdHT.condenser.tube.wallCell[2].T
#x2:  twoBedAdHT.condenser.tube.wallCell[3].T
#x3:  twoBedAdHT.condenser.tube.wallCell[4].T
#x4:  twoBedAdHT.condenser.tube.wallCell[5].T
#x5:  twoBedAdHT.condenser.tube.wallCell[6].T
#x6:  twoBedAdHT.condenser.tube.wallCell[7].T
#x7:  twoBedAdHT.condenser.tube.wallCell[8].T
#x8:  twoBedAdHT.condenser.tube.wallCell[9].T
#x9:  twoBedAdHT.condenser.tube.wallCell[10].T
#x10:  twoBedAdHT.condenser.tube.liquidCell[1].T
#x11:  twoBedAdHT.condenser.tube.liquidCell[2].T
#x12:  twoBedAdHT.condenser.tube.liquidCell[3].T
#x13:  twoBedAdHT.condenser.tube.liquidCell[4].T
#x14:  twoBedAdHT.condenser.tube.liquidCell[5].T
#x15:  twoBedAdHT.condenser.tube.liquidCell[6].T
#x16:  twoBedAdHT.condenser.tube.liquidCell[7].T
#x17:  twoBedAdHT.condenser.tube.liquidCell[8].T
#x18:  twoBedAdHT.condenser.tube.liquidCell[9].T
#x19:  twoBedAdHT.condenser.tube.liquidCell[10].T
#x20:  twoBedAdHT.condenser.phaseSeparator.T
#x21:  twoBedAdHT.condenser.phaseSeparator.d
#x22:  twoBedAdHT.adsorberBed1.heatExchanger.wallCell[1].T
#x23:  twoBedAdHT.adsorberBed1.heatExchanger.wallCell[2].T
#x24:  twoBedAdHT.adsorberBed1.heatExchanger.wallCell[3].T
#x25:  twoBedAdHT.adsorberBed1.heatExchanger.wallCell[4].T
#x26:  twoBedAdHT.adsorberBed1.heatExchanger.wallCell[5].T
#x27:  twoBedAdHT.adsorberBed1.heatExchanger.wallCell[6].T
#x28:  twoBedAdHT.adsorberBed1.heatExchanger.wallCell[7].T
#x29:  twoBedAdHT.adsorberBed1.heatExchanger.wallCell[8].T
#x30:  twoBedAdHT.adsorberBed1.heatExchanger.wallCell[9].T
#x31:  twoBedAdHT.adsorberBed1.heatExchanger.wallCell[10].T
#x32:  twoBedAdHT.adsorberBed1.heatExchanger.wallCell[11].T
#x33:  twoBedAdHT.adsorberBed1.heatExchanger.wallCell[12].T
#x34:  twoBedAdHT.adsorberBed1.heatExchanger.wallCell[13].T
#x35:  twoBedAdHT.adsorberBed1.heatExchanger.wallCell[14].T
#x36:  twoBedAdHT.adsorberBed1.heatExchanger.wallCell[15].T
#x37:  twoBedAdHT.adsorberBed1.heatExchanger.wallCell[16].T
#x38:  twoBedAdHT.adsorberBed1.heatExchanger.wallCell[17].T
#x39:  twoBedAdHT.adsorberBed1.heatExchanger.wallCell[18].T
#x40:  twoBedAdHT.adsorberBed1.heatExchanger.wallCell[19].T
#x41:  twoBedAdHT.adsorberBed1.heatExchanger.wallCell[20].T
#x42:  twoBedAdHT.adsorberBed1.heatExchanger.liquidCell[1].T
#x43:  twoBedAdHT.adsorberBed1.heatExchanger.liquidCell[2].T
#x44:  twoBedAdHT.adsorberBed1.heatExchanger.liquidCell[3].T
#x45:  twoBedAdHT.adsorberBed1.heatExchanger.liquidCell[4].T
#x46:  twoBedAdHT.adsorberBed1.heatExchanger.liquidCell[5].T
#x47:  twoBedAdHT.adsorberBed1.heatExchanger.liquidCell[6].T
#x48:  twoBedAdHT.adsorberBed1.heatExchanger.liquidCell[7].T
#x49:  twoBedAdHT.adsorberBed1.heatExchanger.liquidCell[8].T
#x50:  twoBedAdHT.adsorberBed1.heatExchanger.liquidCell[9].T
#x51:  twoBedAdHT.adsorberBed1.heatExchanger.liquidCell[10].T
#x52:  twoBedAdHT.adsorberBed1.heatExchanger.liquidCell[11].T
#x53:  twoBedAdHT.adsorberBed1.heatExchanger.liquidCell[12].T
#x54:  twoBedAdHT.adsorberBed1.heatExchanger.liquidCell[13].T
#x55:  twoBedAdHT.adsorberBed1.heatExchanger.liquidCell[14].T
#x56:  twoBedAdHT.adsorberBed1.heatExchanger.liquidCell[15].T
#x57:  twoBedAdHT.adsorberBed1.heatExchanger.liquidCell[16].T
#x58:  twoBedAdHT.adsorberBed1.heatExchanger.liquidCell[17].T
#x59:  twoBedAdHT.adsorberBed1.heatExchanger.liquidCell[18].T
#x60:  twoBedAdHT.adsorberBed1.heatExchanger.liquidCell[19].T
#x61:  twoBedAdHT.adsorberBed1.heatExchanger.liquidCell[20].T
#x62:  twoBedAdHT.adsorberBed1.workingPairCell[1].T
#x63:  twoBedAdHT.adsorberBed1.workingPairCell[1].x
#x64:  twoBedAdHT.adsorberBed2.heatExchanger.wallCell[1].T
#x65:  twoBedAdHT.adsorberBed2.heatExchanger.wallCell[2].T
#x66:  twoBedAdHT.adsorberBed2.heatExchanger.wallCell[3].T
#x67:  twoBedAdHT.adsorberBed2.heatExchanger.wallCell[4].T
#x68:  twoBedAdHT.adsorberBed2.heatExchanger.wallCell[5].T
#x69:  twoBedAdHT.adsorberBed2.heatExchanger.wallCell[6].T
#x70:  twoBedAdHT.adsorberBed2.heatExchanger.wallCell[7].T
#x71:  twoBedAdHT.adsorberBed2.heatExchanger.wallCell[8].T
#x72:  twoBedAdHT.adsorberBed2.heatExchanger.wallCell[9].T
#x73:  twoBedAdHT.adsorberBed2.heatExchanger.wallCell[10].T
#x74:  twoBedAdHT.adsorberBed2.heatExchanger.wallCell[11].T
#x75:  twoBedAdHT.adsorberBed2.heatExchanger.wallCell[12].T
#x76:  twoBedAdHT.adsorberBed2.heatExchanger.wallCell[13].T
#x77:  twoBedAdHT.adsorberBed2.heatExchanger.wallCell[14].T
#x78:  twoBedAdHT.adsorberBed2.heatExchanger.wallCell[15].T
#x79:  twoBedAdHT.adsorberBed2.heatExchanger.wallCell[16].T
#x80:  twoBedAdHT.adsorberBed2.heatExchanger.wallCell[17].T
#x81:  twoBedAdHT.adsorberBed2.heatExchanger.wallCell[18].T
#x82:  twoBedAdHT.adsorberBed2.heatExchanger.wallCell[19].T
#x83:  twoBedAdHT.adsorberBed2.heatExchanger.wallCell[20].T
#x84:  twoBedAdHT.adsorberBed2.heatExchanger.liquidCell[1].T
#x85:  twoBedAdHT.adsorberBed2.heatExchanger.liquidCell[2].T
#x86:  twoBedAdHT.adsorberBed2.heatExchanger.liquidCell[3].T
#x87:  twoBedAdHT.adsorberBed2.heatExchanger.liquidCell[4].T
#x88:  twoBedAdHT.adsorberBed2.heatExchanger.liquidCell[5].T
#x89:  twoBedAdHT.adsorberBed2.heatExchanger.liquidCell[6].T
#x90:  twoBedAdHT.adsorberBed2.heatExchanger.liquidCell[7].T
#x91:  twoBedAdHT.adsorberBed2.heatExchanger.liquidCell[8].T
#x92:  twoBedAdHT.adsorberBed2.heatExchanger.liquidCell[9].T
#x93:  twoBedAdHT.adsorberBed2.heatExchanger.liquidCell[10].T
#x94:  twoBedAdHT.adsorberBed2.heatExchanger.liquidCell[11].T
#x95:  twoBedAdHT.adsorberBed2.heatExchanger.liquidCell[12].T
#x96:  twoBedAdHT.adsorberBed2.heatExchanger.liquidCell[13].T
#x97:  twoBedAdHT.adsorberBed2.heatExchanger.liquidCell[14].T
#x98:  twoBedAdHT.adsorberBed2.heatExchanger.liquidCell[15].T
#x99:  twoBedAdHT.adsorberBed2.heatExchanger.liquidCell[16].T
#x100:  twoBedAdHT.adsorberBed2.heatExchanger.liquidCell[17].T
#x101:  twoBedAdHT.adsorberBed2.heatExchanger.liquidCell[18].T
#x102:  twoBedAdHT.adsorberBed2.heatExchanger.liquidCell[19].T
#x103:  twoBedAdHT.adsorberBed2.heatExchanger.liquidCell[20].T
#x104:  twoBedAdHT.adsorberBed2.workingPairCell[1].T
#x105:  twoBedAdHT.adsorberBed2.workingPairCell[1].x
#x106:  twoBedAdHT.evaporator.tube.wallCell[1].T
#x107:  twoBedAdHT.evaporator.tube.wallCell[2].T
#x108:  twoBedAdHT.evaporator.tube.wallCell[3].T
#x109:  twoBedAdHT.evaporator.tube.wallCell[4].T
#x110:  twoBedAdHT.evaporator.tube.wallCell[5].T
#x111:  twoBedAdHT.evaporator.tube.wallCell[6].T
#x112:  twoBedAdHT.evaporator.tube.wallCell[7].T
#x113:  twoBedAdHT.evaporator.tube.wallCell[8].T
#x114:  twoBedAdHT.evaporator.tube.wallCell[9].T
#x115:  twoBedAdHT.evaporator.tube.wallCell[10].T
#x116:  twoBedAdHT.evaporator.tube.liquidCell[1].T
#x117:  twoBedAdHT.evaporator.tube.liquidCell[2].T
#x118:  twoBedAdHT.evaporator.tube.liquidCell[3].T
#x119:  twoBedAdHT.evaporator.tube.liquidCell[4].T
#x120:  twoBedAdHT.evaporator.tube.liquidCell[5].T
#x121:  twoBedAdHT.evaporator.tube.liquidCell[6].T
#x122:  twoBedAdHT.evaporator.tube.liquidCell[7].T
#x123:  twoBedAdHT.evaporator.tube.liquidCell[8].T
#x124:  twoBedAdHT.evaporator.tube.liquidCell[9].T
#x125:  twoBedAdHT.evaporator.tube.liquidCell[10].T
#x126:  twoBedAdHT.evaporator.phaseSeparator.T
#x127:  twoBedAdHT.evaporator.phaseSeparator.d
#x128:  Q_E
#x129:  Q_A1
#x130:  Q_A2
#x131:  Q_C
#x132:  Q_A1_input
#x133:  Q_A2_input
#x134:  Q_A1_use
#x135:  Q_A2_use
#x136:  Q_A_SHP_sor
#x137:  Q_A_SHP_sor_ads
#x138:  Q_A_SHP_sor_ads_evp_cond
#x139:  E_E
#x140:  E_A1
#x141:  E_A2
#x142:  E_C
#x143:  E_A1_input
#x144:  E_A2_input
#x145:  E_A1_use
#x146:  E_A2_use
#
#Found output variables:
#
#y0:  Q_flow_E
#y1:  Q_flow_A1
#y2:  Q_flow_A2
#y3:  Q_flow_C
#y4:  Q_flow_A1_input
#y5:  Q_flow_A2_input
#y6:  Q_flow_A1_use
#y7:  Q_flow_A2_use
#y8:  E_flow_E
#y9:  E_flow_A1
#y10:  E_flow_A2
#y11:  E_flow_C
#y12:  E_flow_A1_input
#y13:  E_flow_A2_input
#y14:  E_flow_A1_use
#y15:  E_flow_A2_use
#y16:  CPUtime
#y17:  EventCounter


# %% State variables
#
x0=np.ones(147)

x0[0:10] = T_low        # Wandtemperatur Kondensator
x0[10:20] = T_low       # Fluidtemperatur Kondensator
x0[20] = T_low          # VLE-Temperatur Kondensator
x0[21] = 150            # VLE-Dichte Kondensator

x0[22:42] = T_med       # Wandtemperatur Adsorber 1
x0[42:62] = T_med       # Fluidtemperatur Adsorber 1
x0[62] = T_med          # Sorbenstemperatur Adsorber 1
x0[63] = 0.05           # Beladung Adsorber 1

x0[64:84] = T_med       # Wandtemperatur Adsorber 2
x0[84:104] = T_med      # Fluidtemperatur Adsorber 2
x0[104] = T_med         # Sorbenstemperatur Adsorber 2
x0[105] = 0.10          # Beladung Adsorber 2

x0[106:116] = T_med     # Wandtemperatur Verdampfer
x0[116:126] = T_med     # Fluidtemperatur Verdampfer
x0[126] = T_med         # VLE-Temperatur Verdampfer
x0[127] = 500           # VLE-Dichte Verdampfer

x0[128:147] = 0         # Energien
     

xLB=np.ones(147)

xLB[0:10] = max(T_low-50,274.15)    # Wandtemperatur Kondensator
xLB[10:20] = max(T_low-50,274.15)   # Fluidtemperatur Kondensator
xLB[20] = max(T_low-50,274.15)      # VLE-Temperatur Kondensator
xLB[21] = 25                        # VLE-Dichte Kondensator

xLB[22:42] = max(T_med-50,274.15)   # Wandtemperatur Adsorber 1
xLB[42:62] = max(T_med-50,274.15)   # Fluidtemperatur Adsorber 1
xLB[62] = max(T_med-50,274.15)      # Sorbenstemperatur Adsorber 1
xLB[63] = 0.025                     # Beladung Adsorber 1

xLB[64:84] = max(T_med-50,274.15)   # Wandtemperatur Adsorber 2
xLB[84:104] = max(T_med-50,274.15)  # Fluidtemperatur Adsorber 2
xLB[104] = max(T_med-50,274.15)     # Sorbenstemperatur Adsorber 2
xLB[105] = 0.025                    # Beladung Adsorber 2

xLB[106:116] = max(T_med-50,274.15) # Wandtemperatur Verdampfer
xLB[116:126] = max(T_med-50,274.15) # Fluidtemperatur Verdampfer
xLB[126] = max(T_med-50,274.15)     # VLE-Temperatur Verdampfer
xLB[127] = 50                       # VLE-Dichte Verdampfer

xLB[128:147] = -1e20                # Energien
     

xUB=np.ones(147)

xUB[0:10] = T_low+50    # Wandtemperatur Kondensator
xUB[10:20] = T_low+50   # Fluidtemperatur Kondensator
xUB[20] = T_low+50      # VLE-Temperatur Kondensator
xUB[21] = 800           # VLE-Dichte Kondensator

xUB[22:42] = T_high+50  # Wandtemperatur Adsorber 1
xUB[42:62] = T_high+50  # Fluidtemperatur Adsorber 1
xUB[62] = T_high+50     # Sorbenstemperatur Adsorber 1
xUB[63] = 0.4           # Beladung Adsorber 1

xUB[64:84] = T_high+50  # Wandtemperatur Adsorber 2
xUB[84:104] = T_high+50 # Fluidtemperatur Adsorber 2
xUB[104] = T_high+50    # Sorbenstemperatur Adsorber 2
xUB[105] = 0.4          # Beladung Adsorber 2

xUB[106:116] = T_med+50 # Wandtemperatur Verdampfer
xUB[116:126] = T_med+50 # Fluidtemperatur Verdampfer
xUB[126] = T_med+50     # VLE-Temperatur Verdampfer
xUB[127] = 950          # VLE-Dichte Verdampfer

xUB[128:147] = 1e20     # Energien
     

xScale=np.ones(147)

xScale[0:10] = T_low                # Wandtemperatur Kondensator
xScale[10:20] = T_low               # Fluidtemperatur Kondensator
xScale[20] = T_low                  # VLE-Temperatur Kondensator
xScale[21] = 300                    # VLE-Dichte Kondensator

xScale[22:42] = (T_med+T_high)/2    # Wandtemperatur Adsorber 1
xScale[42:62] = (T_med+T_high)/2    # Fluidtemperatur Adsorber 1
xScale[62] = (T_med+T_high)/2       # Sorbenstemperatur Adsorber 1
xScale[63] = 0.15                   # Beladung Adsorber 1

xScale[64:84] = (T_med+T_high)/2    # Wandtemperatur Adsorber 2
xScale[84:104] = (T_med+T_high)/2   # Fluidtemperatur Adsorber 2
xScale[104] = (T_med+T_high)/2      # Sorbenstemperatur Adsorber 2
xScale[105] = 0.15                  # Beladung Adsorber 2

xScale[106:116] = T_med             # Wandtemperatur Verdampfer
xScale[116:126] = T_med             # Fluidtemperatur Verdampfer
xScale[126] = T_med                 # VLE-Temperatur Verdampfer
xScale[127] = 500                   # VLE-Dichte Verdampfer

xScale[128:147] = 2e5               # Energien
      

xFixed=np.zeros(147,dtype=bool)
xFixed[128:147] = 1                 # Energien


# %% Parameters
#
ocp.selectParameters(['use_LanzerathAdsorber',
                      'COP_min',
                      'T_low',
                      'T_med',
                      'T_hot',
                      'V_flow_evp',
                      'V_flow_ads',
                      'V_flow_cond',
                      'scale_cond',
                      'scale_evap',
                      'l_tube_wFins',
                      'n_fin_outer',
                      't_fin_outer',
                      'h_fin_outer',
                      'd_sorbent'])

p0=np.array([1, cop_min, T_low, T_med, T_high, 11.5/60/1000, 10/60/1000, 6.7/60/1000, 1, 1, 0.475, 25, 0.12/1000, 7.5/1000, 0.9/1000])
pLB=np.array([0, cop_min, T_low, T_med, T_high, 1/60/1000, 1/60/1000, 1/60/1000, 0.1, 0.1, 0.475, 25, 0.12/1000, 1/1000, 0.9/1000])
pUB=np.array([1, cop_min, T_low, T_med, T_high, 20/60/1000, 20/60/1000, 20/60/1000, 25, 25, 0.475, 700, 2.5/1000, 25/1000, 0.9/1000])
pScale=np.array([1, cop_min, T_low, T_med, T_high, 11.5/60/1000, 10/60/1000, 6.7/60/1000, 0.25, 0.25, 0.475, 100, 0.25/1000, 5/1000, 0.9/1000])

pFixed=np.zeros(15,dtype=bool)
pFixed[0:15] = 1

# Check kind of optimization problem
#
if optimize_volumeFlowRates:
    pFixed[5] = 0
    pFixed[6] = 0
    pFixed[7] = 0

if optimize_scales:
    pFixed[8] = 0
    pFixed[9] = 0
    
if optimize_adsorber:
    p0[0] = 0
    
    pFixed[11] = 0
    pFixed[12] = 0
    pFixed[13] = 0


# %% Inputs
# Inputs sind Verdampferventil A1, Kondensatorventil A1, 
#             Adsorbereintrittstemperatur A1, Adsorbervolumenstrom A1
#             Verdampferventil A2, Kondensatorventil A2, 
#             Adsorbereintrittstemperatur A2, Adsorbervolumenstrom A2
#
uLB=np.array([0, 0, T_med, 0, 0, 0, T_med, 0])
uUB=np.array([1, 1, T_high, 1, 1, 1, T_high, 1])
uFixed=np.ones(8)


# %% Stage 1 - Aufheizphase (A1) & Vordesorption (A2)
#
u0 = np.array([1, 0, T_med, 0, 
               0, 1, T_med, 0])
uScale = np.array([1, 1, T_med, 1, 
                   1, 1, T_med, 1])

ocp.setInitialValues(xInit=x0, xFixed=xFixed,
                     pInit=p0, pFixed=pFixed,
                     uInit=u0, uFixed=uFixed, stageIndex=0)

ocp.setLowerBounds(xBounds=xLB, pBounds=pLB, uBounds=uLB, stageIndex=0)
ocp.setUpperBounds(xBounds=xUB, pBounds=pUB, uBounds=uUB, stageIndex=0)
ocp.setScaleValues(xScale=xScale, pScale=pScale, cScale=c_scale, uScale=uScale, stageIndex=0)

ocp.setTimeHorizon(nmsi=1, hstart=25,
                   hlbound=5, hubound=2500,
                   hscale=500, hFixed=False, stageIndex=0)


# %% Stage 2
#
if flag_PHgPD:
    # Aufheizphase (A1) & Desorption (A2)
    #
    ocp.addStage()
    
    u1 = np.array([1, 0, T_med, 0, 
                   0, 1, T_med, 1])
    uScale1 = np.array([1, 1, T_med, 1, 
                        1, 1, T_med, 1])
    xFixed1=np.zeros(147,dtype=bool)
    
    ocp.setInitialValues(xInit=x0, xFixed=xFixed1,
                         pInit=p0, pFixed=pFixed,
                         uInit=u1, uFixed=uFixed, stageIndex=1)
    
    ocp.setLowerBounds(xBounds=xLB, pBounds=pLB, uBounds=uLB, stageIndex=1)
    ocp.setUpperBounds(xBounds=xUB, pBounds=pUB, uBounds=uUB, stageIndex=1)
    ocp.setScaleValues(xScale=xScale, pScale=pScale, cScale=c_scale, uScale=uScale1, stageIndex=1)
    
    ocp.setTimeHorizon(nmsi=1, hstart=25,
                       hlbound=1, hubound=2500,
                       hscale=500, hFixed=False, stageIndex=1)
    
else:
    # Nutzphase (A1) & Vordesorption (A2)
    #
    ocp.addStage()
    
    u1 = np.array([1, 0, T_high, 1, 
                   0, 1, T_med, 0])
    uScale1 = np.array([1, 1, T_high, 1, 
                        1, 1, T_med, 1])
    xFixed1=np.zeros(147,dtype=bool)
    
    ocp.setInitialValues(xInit=x0, xFixed=xFixed1,
                         pInit=p0, pFixed=pFixed,
                         uInit=u1, uFixed=uFixed, stageIndex=1)
    
    ocp.setLowerBounds(xBounds=xLB, pBounds=pLB, uBounds=uLB, stageIndex=1)
    ocp.setUpperBounds(xBounds=xUB, pBounds=pUB, uBounds=uUB, stageIndex=1)
    ocp.setScaleValues(xScale=xScale, pScale=pScale, cScale=c_scale, uScale=uScale1, stageIndex=1)
    
    ocp.setTimeHorizon(nmsi=1, hstart=25,
                       hlbound=1, hubound=2500,
                       hscale=500, hFixed=False, stageIndex=1)


# %% Stage 3 - Nutzphase (A1) & Desorption (A2)
#
ocp.addStage()

u2 = np.array([1, 0, T_high, 1, 
               0, 1, T_med, 1])
uScale2 = np.array([1, 1, T_high, 1, 
                    1, 1, T_med, 1])
xFixed2=np.zeros(147,dtype=bool)

ocp.setInitialValues(xInit=x0, xFixed=xFixed2,
                     pInit=p0, pFixed=pFixed,
                     uInit=u2, uFixed=uFixed, stageIndex=2)

ocp.setLowerBounds(xBounds=xLB, pBounds=pLB, uBounds=uLB, stageIndex=2)
ocp.setUpperBounds(xBounds=xUB, pBounds=pUB, uBounds=uUB, stageIndex=2)
ocp.setScaleValues(xScale=xScale, pScale=pScale, cScale=c_scale, uScale=uScale2, stageIndex=2)

ocp.setTimeHorizon(nmsi=1, hstart=150,
                   hlbound=25, hubound=5000,
                   hscale=500, hFixed=False, stageIndex=2)


# %% Stage 4 - Vordesorption (A1) & Aufheizphase (A2)
#
ocp.addStage()

u3 = np.array([0, 1, T_med, 0, 
               1, 0, T_med, 0])
uScale3 = np.array([1, 1, T_med, 1, 
                    1, 1, T_med, 1])
xFixed3=np.zeros(147,dtype=bool)

ocp.setInitialValues(xInit=x0, xFixed=xFixed3,
                     pInit=p0, pFixed=pFixed,
                     uInit=u3, uFixed=uFixed, stageIndex=3)

ocp.setLowerBounds(xBounds=xLB, pBounds=pLB, uBounds=uLB, stageIndex=3)
ocp.setUpperBounds(xBounds=xUB, pBounds=pUB, uBounds=uUB, stageIndex=3)
ocp.setScaleValues(xScale=xScale, pScale=pScale, cScale=c_scale, uScale=uScale3, stageIndex=3)

ocp.setTimeHorizon(nmsi=1, hstart=25,
                   hlbound=5, hubound=2500,
                   hscale=500, hFixed=False, stageIndex=3)


# %% Stage 5
#
if flag_PHgPD:
    # Desorption (A1) & Aufheizphase (A2)
    #
    ocp.addStage()
    
    u4 = np.array([0, 1, T_med, 1, 
                   1, 0, T_med, 0])
    uScale4 = np.array([1, 1, T_med, 1, 
                        1, 1, T_med, 1])
    xFixed4=np.zeros(147,dtype=bool)
    
    ocp.setInitialValues(xInit=x0, xFixed=xFixed4,
                         pInit=p0, pFixed=pFixed,
                         uInit=u4, uFixed=uFixed, stageIndex=4)
    
    ocp.setLowerBounds(xBounds=xLB, pBounds=pLB, uBounds=uLB, stageIndex=4)
    ocp.setUpperBounds(xBounds=xUB, pBounds=pUB, uBounds=uUB, stageIndex=4)
    ocp.setScaleValues(xScale=xScale, pScale=pScale, cScale=c_scale, uScale=uScale4, stageIndex=4)
    
    ocp.setTimeHorizon(nmsi=1, hstart=25,
                       hlbound=1, hubound=2500,
                       hscale=500, hFixed=False, stageIndex=4)
    
else:
    # Vordesorption (A1) & Nutzphase (A2)
    #
    ocp.addStage()
    
    u4 = np.array([0, 1, T_med, 0, 
                   1, 0, T_high, 1])
    uScale4 = np.array([1, 1, T_med, 1, 
                        1, 1, T_high, 1])
    xFixed4=np.zeros(147,dtype=bool)
    
    ocp.setInitialValues(xInit=x0, xFixed=xFixed4,
                         pInit=p0, pFixed=pFixed,
                         uInit=u4, uFixed=uFixed, stageIndex=4)
    
    ocp.setLowerBounds(xBounds=xLB, pBounds=pLB, uBounds=uLB, stageIndex=4)
    ocp.setUpperBounds(xBounds=xUB, pBounds=pUB, uBounds=uUB, stageIndex=4)
    ocp.setScaleValues(xScale=xScale, pScale=pScale, cScale=c_scale, uScale=uScale4, stageIndex=4)
    
    ocp.setTimeHorizon(nmsi=1, hstart=25,
                       hlbound=1, hubound=2500,
                       hscale=500, hFixed=False, stageIndex=4)


# %% Stage 6 - Desorption (A1) & Nutzphase (A2)
#
ocp.addStage()

u5 = np.array([0, 1, T_med, 1, 
               1, 0, T_high, 1])
uScale5 = np.array([1, 1, T_med, 1, 
                    1, 1, T_high, 1])
xFixed5=np.zeros(147,dtype=bool)

ocp.setInitialValues(xInit=x0, xFixed=xFixed5,
                     pInit=p0, pFixed=pFixed,
                     uInit=u5, uFixed=uFixed, stageIndex=5)

ocp.setLowerBounds(xBounds=xLB, pBounds=pLB, uBounds=uLB, stageIndex=5)
ocp.setUpperBounds(xBounds=xUB, pBounds=pUB, uBounds=uUB, stageIndex=5)
ocp.setScaleValues(xScale=xScale, pScale=pScale, cScale=c_scale, uScale=uScale5, stageIndex=5)

ocp.setTimeHorizon(nmsi=1, hstart=150,
                   hlbound=25, hubound=5000,
                   hscale=500, hFixed=False, stageIndex=5)

	   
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

######################
# Cycle steady state #
######################
#
css=np.zeros([128],dtype=int)
css[0:128]=np.linspace(0,127,num=128,dtype=int)
ocp.addCyclicSteadyStateConstraints(css)

#####################
# Adsorbergeometrie #
#####################
#
# Sorptionsmittel muss zwischen die Finnen passen
#
if optimize_adsorber:
    ocp.addConstraint(constr='((p10-p11*p12)/(p11-1))>=p14', shootingNode='s', stageIndex=0)

################
# Aufheizphase #
################
#
# Sorbens- und Wand-Temperaturen müssen größer als T_Nutz sein
# --> Nur Aufheizung mit Adsorptionenthalpie: Sehr wichtig !
#
if flag_PHgPD:
    # Aufheizen dauert länger als Vordesorption
    #
    ocp.addConstraint(constr='x41>='+str(T_high+DT_pinch), shootingNode='s', stageIndex=2)  # Letzte Wandzelle A1
    ocp.addConstraint(constr='x62>='+str(T_high+DT_pinch), shootingNode='s', stageIndex=2)  # Letzte Sorbenszelle A1
    
    ocp.addConstraint(constr='x83>='+str(T_high+DT_pinch), shootingNode='s', stageIndex=5)  # Letzte Wandzelle A2
    ocp.addConstraint(constr='x104>='+str(T_high+DT_pinch), shootingNode='s', stageIndex=5) # Letzte Sorbenszelle A2
    
else:
    # Vordesorption dauert länger als Aufheizen
    #
    ocp.addConstraint(constr='x41>='+str(T_high+DT_pinch), shootingNode='s', stageIndex=1)  # Letzte Wandzelle A1
    ocp.addConstraint(constr='x62>='+str(T_high+DT_pinch), shootingNode='s', stageIndex=1)  # Letzte Sorbenszelle A1
    
    ocp.addConstraint(constr='x83>='+str(T_high+DT_pinch), shootingNode='s', stageIndex=4)  # Letzte Wandzelle A2
    ocp.addConstraint(constr='x104>='+str(T_high+DT_pinch), shootingNode='s', stageIndex=4) # Letzte Sorbenszelle A2
    
#############
# Nutzphase #
#############
#
# Wärmeträger-Temperatur in letzter Wärmeübertragerzelle muss größer als T_Nutz
# sein --> Sollte MUSCOD selbst sehen: Physikalisch anders nicht möglich !
#
#ocp.addConstraint(constr='x61>='+str(T_high), shootingNode='s', stageIndex=3)           # Letzte Fluidzelle A1
#ocp.addConstraint(constr='x103>='+str(T_high), shootingNode='e', stageIndex=5)          # Letzte Fluidzelle A1

# Pinch, um Phase nicht unendlich lang werden zu lassen (Numerik)
# --> Würde nur bei COP_max auftreten, ist aber nicht notwendig !
#
#ocp.addConstraint(constr='x62>='+str(T_high+DT_pinch), shootingNode='s', stageIndex=3)  # Letzte Sorbenszelle A1
#ocp.addConstraint(constr='x104>='+str(T_high+DT_pinch), shootingNode='e', stageIndex=5) # Letzte Sorbenszelle A2

#################
# Vordesorption #
#################
#
# Sicherstellen, dass sensible Energie für Desorption genutzt wird
# --> Kreiterium analog zur Aufheizphase: Theoretisch nicht notwendig, da
#     MUSCOD das sehen sollte ('Hilfestellung' + minimale Lösungseinschränkung)
#
if flag_PHgPD:
    # Aufheizen dauert länger als Vordesorption
    #
    ocp.addConstraint(constr='x41<='+str(T_med-DT_pinch), shootingNode='s', stageIndex=4)  # Letzte Wandzelle A1
    ocp.addConstraint(constr='x62<='+str(T_med-DT_pinch), shootingNode='s', stageIndex=4)  # Letzte Sorbenszelle A1
    
    ocp.addConstraint(constr='x83<='+str(T_med-DT_pinch), shootingNode='s', stageIndex=1)  # Letzte Wandzelle A2
    ocp.addConstraint(constr='x104<='+str(T_med-DT_pinch), shootingNode='s', stageIndex=1) # Letzte Sorbenszelle A2
    
else:
    # Vordesorption dauert länger als Aufheizen
    #
    ocp.addConstraint(constr='x41<='+str(T_med-DT_pinch), shootingNode='s', stageIndex=5)  # Letzte Wandzelle A1
    ocp.addConstraint(constr='x62<='+str(T_med-DT_pinch), shootingNode='s', stageIndex=5)  # Letzte Sorbenszelle A1
    
    ocp.addConstraint(constr='x83<='+str(T_med-DT_pinch), shootingNode='s', stageIndex=2)  # Letzte Wandzelle A2
    ocp.addConstraint(constr='x104<='+str(T_med-DT_pinch), shootingNode='s', stageIndex=2) # Letzte Sorbenszelle A2

##############
# Desorption #
#
# Pinch um Phase nicht unendlich lang werden zu lassen (Numerik)
# --> Würde nur bei COP_max auftreten, ist aber nicht notwendig !
#
#ocp.addConstraint(constr='x62<='+str(T_med-DT_pinch), shootingNode='e', stageIndex=5)  # Letzte Sorbenszelle A1
#ocp.addConstraint(constr='x104<='+str(T_med-DT_pinch), shootingNode='s', stageIndex=3) # Letzte Sorbenszelle A2

######################
# Mindest-COP/COP_ex #
######################
#
# Mindest-COP, der erreicht werden muss (epsilon-constraint method)
#
if (optimize_COP_min or optimize_pareto_frontier) and costFunction_COP:
    ocp.addConstraint(constr='(x134+x135)/(x128+x132+x133)>p1', shootingNode='e', stageIndex=5)

# Mindest-COP_ex, der erreicht werden muss (epsilon-constraint method)
#
if (optimize_COP_min or optimize_pareto_frontier) and costFunction_COP_ex:
    ocp.addConstraint(constr='(x145+x146)/(x139+x143+x144)>p1', shootingNode='e', stageIndex=5)

#################
# Cost function #
#################
#
if costFunction_COP and not optimize_pareto_frontier:
    ocp.setCostFunction(mval  = '-(x134+x135)/(x128+x132+x133)', stageIndex=5)      # COP Modelica
if costFunction_COP_ex and not optimize_pareto_frontier:
    ocp.setCostFunction(mval  = '-(x145+x146)/(x139+x143+x144)', stageIndex=5)      # COP_ex Modelica
if costFunction_SHP_sor:
    ocp.setCostFunction(mval  = '-x136 / *ts', stageIndex=5)                        # SHP_sor Modelica
if costFunction_SHP_sor_ads:
    ocp.setCostFunction(mval  = '-x137 / *ts', stageIndex=5)                        # SHP_sor_ads Modelica
if costFunction_SHP_sor_ads_evp_cond:
    ocp.setCostFunction(mval  = '-x138 / *ts', stageIndex=5)                        # SHP_sor_ads_evp_cond Modelica


#%% Optimisation
#
ocp.config.libqps='qps_qpopt'
ocp.config.itmax = 250
#ocp.config.libhessian = 'hess_update'
#ocp.config.libhessian = 'hess_gaussnewton'
#ocp.config.libsolve = 'solve_fullstep'

# Correct CPP-file if necessary
#
highestStageIndex = 5
ocp.writeCPP()

if ((optimize_COP_min or optimize_pareto_frontier) and costFunction_COP) or \
    ((optimize_COP_min or optimize_pareto_frontier) and costFunction_COP_ex):    
    with open(name+'.cpp', 'r') as file:
        filedate = file.read()
        
    filedate = \
        filedate.replace('def_mpc('+str(highestStageIndex)+\
                                  ', "e", 0, 0, 0, NULL, rcfcn1);', 
                         '//def_mpc('+str(highestStageIndex)+\
                         ', "e", 0, 0, 0, NULL, rcfcn1);')
    filedate = \
        filedate.replace('def_mpc('+str(highestStageIndex)+\
                                  ', "e", NPR_'+str(highestStageIndex)+\
                                  ', NRD_E_'+str(highestStageIndex)+\
                                  ', NRDE_E_'+str(highestStageIndex)+\
                                  ', rdfcn_E_'+str(highestStageIndex)+\
                                  ', NULL);', 
                         'def_mpc('+str(highestStageIndex)+\
                         ', "e", NPR_'+str(highestStageIndex)+\
                         ', NRD_E_'+str(highestStageIndex)+\
                         ', NRDE_E_'+str(highestStageIndex)+\
                         ', rdfcn_E_'+str(highestStageIndex)+\
                         ', rcfcn1);')
    
    with open(name+'.cpp', 'w') as file:
        file.write(filedate)
    
if not optimize_pareto_frontier:
    # Solve problem
    #
    results=ocp.solve(writeDAT=True, writeCPP=False, compileCPP=True)
    
    # Calculate phase times
    #
    tau_ph_predes = results.time[1][0]
    tau_use_des = results.time[5][0] - results.time[3][0]    
    tau_predes_ph = results.time[7][0] - results.time[5][0]
    tau_des_use = results.time[11][0] - results.time[9][0]
    
    if flag_PHgPD:
        tau_ph_des = results.time[3][0] - results.time[1][0]    
        tau_des_ph = results.time[9][0] - results.time[7][0] 
        tau = tau_ph_predes + tau_ph_des + tau_use_des + tau_predes_ph + tau_des_ph + tau_des_use
    else:
        tau_use_predes = results.time[3][0] - results.time[1][0]  
        tau_predes_use = results.time[9][0] - results.time[7][0] 
        tau = tau_ph_predes + tau_use_predes + tau_use_des + tau_predes_ph + tau_predes_use + tau_des_use 
        
    # Get volume flow rates
    #
    if optimize_volumeFlowRates:
        V_flow_cond = results.p[2]
        V_flow_ads = results.p[1]
        V_flow_evap = results.p[0]
    else:
        V_flow_cond = p0[7]
        V_flow_ads = p0[6]
        V_flow_evap = p0[5]
    
    # Get scaling
    #
    if optimize_volumeFlowRates and optimize_scales:
        scale_cond = results.p[3]
        scale_evap = results.p[4]
    elif optimize_scales:
        scale_cond = results.p[0]
        scale_evap = results.p[1]        
    else:
        scale_cond = p0[8]
        scale_evap = p0[9]     
    
    # Get adsorber desing
    #
    if optimize_volumeFlowRates and optimize_scales and optimize_adsorber:
        n_fin = results.p[5]
        t_fin = results.p[6]
        h_fin = results.p[7]
    elif optimize_volumeFlowRates and optimize_adsorber:
        n_fin = results.p[3]
        t_fin = results.p[4]
        h_fin = results.p[5]        
    elif optimize_scales and optimize_adsorber:
        n_fin = results.p[2]
        t_fin = results.p[3]
        h_fin = results.p[4]        
    elif optimize_adsorber:
        n_fin = results.p[0]
        t_fin = results.p[1]
        h_fin = results.p[2]        
    else:
        n_fin = p0[11]
        t_fin = p0[12]
        h_fin = p0[13]        
    
    # Print main results
    #
    print('\nXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX')
    print('Tiefe Temperatur: ' + str(T_low-273.15) + ' °C.')
    print('Mittlere Temperatur: ' + str(T_med-273.15) + ' °C.')
    print('Hohe Temperatur: ' + str(T_high-273.15) + ' °C.')
        
    print('\nVolumenstrom Kondensator: ' + str(V_flow_cond*60*1000) + ' l/min.')
    print('Volumenstrom Adsorber: ' + str(V_flow_ads*60*1000) + ' l/min.')
    print('Volumenstrom Verdampfer: ' + str(V_flow_evap*60*1000) + ' l/min.')
    
    if optimize_adsorber:
        print('\nFinnenanzahl: ' + str(n_fin) + '.')
        print('Finnendicke: ' + str(t_fin*1000) + ' mm.')
        print('Finnenlänge: ' + str(h_fin*1000) + ' mm.')
    
    print('\nSkalierung Kondensator: ' + str(scale_cond))
    print('Skalierung Verdampfer: ' + str(scale_evap))
        
    print('\nAufheizzeit & Vordesorption: ' + str(tau_ph_predes) + ' s.')
    if flag_PHgPD:
        print('Aufheizzeit & Desorptionszeit: ' + str(tau_ph_des) + ' s.')    
    else:
        print('Nutzzeit & Vordesorption: ' + str(tau_use_predes) + ' s.')      
    print('Nutzzeit & Desorptionszeit: ' + str(tau_use_des) + ' s.')
    print('Vordesorptionszeit & Aufheizzeit: ' + str(tau_predes_ph) + ' s.')
    if flag_PHgPD:
        print('Desorptionszeit & Aufheizzeit: ' + str(tau_des_ph) + ' s.')    
    else:
        print('Vordesorptionszeit & Nutzzeit: ' + str(tau_predes_use) + ' s.') 
    print('Desorptionszeit & Nutzzeit: ' + str(tau_des_use) + ' s.')
    print('Zykluszeit: ' + str(tau) + ' s.')  
    
    print('\nCOP: ' + str((results.sd[-1][134]+results.sd[-1][135]) / (results.sd[-1][128] + results.sd[-1][132] + results.sd[-1][133])) + ' J/J.')
    print('COP_ex: ' + str((results.sd[-1][145]+results.sd[-1][146]) / (results.sd[-1][139] + results.sd[-1][143] + results.sd[-1][144])) + ' J/J.')
    print('SHP_sor: ' + str(results.sd[-1][136] / tau) + ' W/kg.')
    print('SHP_sor_ads: ' + str(results.sd[-1][137] / tau) + ' W/kg.')
    print('SHP_sor_ads_evp_cond: ' + str(results.sd[-1][138] / tau) + ' W/kg.')
    print('XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX\n')

else:
    # Data frame to store results
    #
    COP_min = pareto_cop_min
    COP_max = pareto_cop_max
    COP_TMP = np.arange(COP_min, COP_max, pareto_distance)
    COP_TMP = np.append(COP_TMP, pareto_cop_max_optimized)
    
    if flag_ParetoValuesTwice:
        COP_RANGE = [None] * 2 * len(COP_TMP)
        for ind, val in enumerate(COP_TMP):
            COP_RANGE[2*ind] = val
            COP_RANGE[2*ind+1] = val    
            
        COP_RANGE = np.array(COP_RANGE)
    else:
        COP_RANGE = COP_TMP
    
    if flag_PHgPD:
        # Aufheizen dauert länger als Vordesorption
        #
        Columns = ['T_low',
                   'T_med',
                   'T_high',
                   'V_flow_cond',
                   'V_flow_ads',
                   'V_flow_evp',
                   'n_fin',
                   't_fin',
                   'h_fin',
                   'scale_cond',
                   'scale_evp',
                   'tau',
                   'tau_ph_predes',
                   'tau_ph_des',
                   'tau_use_des',
                   'tau_predes_ph',
                   'tau_des_ph',
                   'tau_des_use',
                   'COP_min',
                   'COP',
                   'COP_ex',
                   'SHP_sor',
                   'SHP_sor_ads',
                   'SHP_sor_ads_evp_cond']
        
    else:
        # Vordesorption dauert länger als Aufheizen
        #
        Columns = ['T_low',
                   'T_med',
                   'T_high',
                   'V_flow_cond',
                   'V_flow_ads',
                   'V_flow_evp',
                   'n_fin',
                   't_fin',
                   'h_fin',
                   'scale_cond',
                   'scale_evp',
                   'tau',
                   'tau_ph_predes',
                   'tau_use_predes',
                   'tau_use_des',
                   'tau_predes_ph',
                   'tau_predes_use',
                   'tau_des_use',
                   'COP_min',
                   'COP',
                   'COP_ex',
                   'SHP_sor',
                   'SHP_sor_ads',
                   'SHP_sor_ads_evp_cond']    
    
    df_results = pd.DataFrame(index=np.arange(COP_RANGE.size), columns=Columns)
    df_results = df_results.fillna(0)
    
    # Optimize Pareto frontier using epsilon-constraint method
    #
    for ind, val in enumerate(COP_RANGE):
        # Optimize AdHT
        #
        if ind == 0:
            ocp.config.pstart[1] = val
            results = ocp.solve(writeDAT=True, writeCPP=False, compileCPP=True)
            
        else:
            ocp.loadSettings(resultAsStart="all")
            ocp.config.pstart[1] = val        
            results = ocp.solve(writeDAT=True, writeCPP=False, compileCPP=False)
        
        # Calculate phase times
        #
        tau_ph_predes = results.time[1][0]
        tau_use_des = results.time[5][0] - results.time[3][0]    
        tau_predes_ph = results.time[7][0] - results.time[5][0]
        tau_des_use = results.time[11][0] - results.time[9][0]
        
        if flag_PHgPD:
            tau_ph_des = results.time[3][0] - results.time[1][0]    
            tau_des_ph = results.time[9][0] - results.time[7][0] 
            tau = tau_ph_predes + tau_ph_des + tau_use_des + tau_predes_ph + tau_des_ph + tau_des_use
        else:
            tau_use_predes = results.time[3][0] - results.time[1][0]  
            tau_predes_use = results.time[9][0] - results.time[7][0] 
            tau = tau_ph_predes + tau_use_predes + tau_use_des + tau_predes_ph + tau_predes_use + tau_des_use 
        
        # Calculate KPIs
        #
        COP_min = val
        
        COP = (results.sd[-1][134]+results.sd[-1][135]) / (results.sd[-1][128] + results.sd[-1][132] + results.sd[-1][133])
        COP_ex = (results.sd[-1][145]+results.sd[-1][146]) / (results.sd[-1][139] + results.sd[-1][143] + results.sd[-1][144])
        SHP_sor = results.sd[-1][136] / tau
        SHP_sor_ads = results.sd[-1][137] / tau
        SHP_sor_ads_evp_cond = results.sd[-1][138] / tau
                    
        # Get volume flow rates
        #
        if optimize_volumeFlowRates:
            V_flow_cond = results.p[2]
            V_flow_ads = results.p[1]
            V_flow_evap = results.p[0]
        else:
            V_flow_cond = p0[7]
            V_flow_ads = p0[6]
            V_flow_evap = p0[5]
        
        # Get scaling
        #
        if optimize_volumeFlowRates and optimize_scales:
            scale_cond = results.p[3]
            scale_evap = results.p[4]
        elif optimize_scales:
            scale_cond = results.p[0]
            scale_evap = results.p[1]        
        else:
            scale_cond = p0[8]
            scale_evap = p0[9]     
        
        # Get adsorber desing
        #
        if optimize_volumeFlowRates and optimize_scales and optimize_adsorber:
            n_fin = results.p[5]
            t_fin = results.p[6]
            h_fin = results.p[7]
        elif optimize_volumeFlowRates and optimize_adsorber:
            n_fin = results.p[3]
            t_fin = results.p[4]
            h_fin = results.p[5]        
        elif optimize_scales and optimize_adsorber:
            n_fin = results.p[2]
            t_fin = results.p[3]
            h_fin = results.p[4]        
        elif optimize_adsorber:
            n_fin = results.p[0]
            t_fin = results.p[1]
            h_fin = results.p[2]        
        else:
            n_fin = p0[11]
            t_fin = p0[12]
            h_fin = p0[13]             
        
        # Stora data in data frame
        #
        df_results.loc[ind, 'T_low'] = T_low
        df_results.loc[ind, 'T_med'] = T_med
        df_results.loc[ind, 'T_high'] = T_high
        df_results.loc[ind, 'V_flow_cond'] = V_flow_cond
        df_results.loc[ind, 'V_flow_ads'] = V_flow_ads
        df_results.loc[ind, 'V_flow_evp'] = V_flow_evap
        df_results.loc[ind, 'n_fin'] = n_fin
        df_results.loc[ind, 't_fin'] = t_fin
        df_results.loc[ind, 'h_fin'] = h_fin
        df_results.loc[ind, 'scale_cond'] = scale_cond
        df_results.loc[ind, 'scale_evp'] = scale_evap
        df_results.loc[ind, 'tau'] = tau
        df_results.loc[ind, 'tau_ph_predes'] = tau_ph_predes
        
        if flag_PHgPD:
            # Aufheizen dauert länger als Vordesorption
            #
            df_results.loc[ind, 'tau_ph_des'] = tau_ph_des
        else:
            # Vordesorption dauert länger als Aufheizen
            #
            df_results.loc[ind, 'tau_use_predes'] = tau_use_predes
        
        df_results.loc[ind, 'tau_use_des'] = tau_use_des
        df_results.loc[ind, 'tau_predes_ph'] = tau_predes_ph
        
        if flag_PHgPD:
            # Aufheizen dauert länger als Vordesorption
            #
            df_results.loc[ind, 'tau_des_ph'] = tau_des_ph
        else:
            # Vordesorption dauert länger als Aufheizen
            #
            df_results.loc[ind, 'tau_predes_use'] = tau_predes_use
                
        df_results.loc[ind, 'tau_des_use'] = tau_des_use
        df_results.loc[ind, 'COP_min'] = COP_min
        df_results.loc[ind, 'COP'] = COP
        df_results.loc[ind, 'COP_ex'] = COP_ex
        df_results.loc[ind, 'SHP_sor'] = SHP_sor
        df_results.loc[ind, 'SHP_sor_ads'] = SHP_sor_ads
        df_results.loc[ind, 'SHP_sor_ads_evp_cond'] = SHP_sor_ads_evp_cond
        
        # Save data
        #
        pickle.dump(df_results, open("ParetoFrontier.pkl", "wb"))
        tmp_name = str(round(ind,2)) + \
            '_ParetoFrontier__' + str(round(val,4)) + '.mat'
        ocp.exportResultToMatlab(tmp_name)
                
        # Print main results
        #
        print('\nXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX')
        print('Tiefe Temperatur: ' + str(T_low-273.15) + ' °C.')
        print('Mittlere Temperatur: ' + str(T_med-273.15) + ' °C.')
        print('Hohe Temperatur: ' + str(T_high-273.15) + ' °C.')
            
        print('\nVolumenstrom Kondensator: ' + str(V_flow_cond*60*1000) + ' l/min.')
        print('Volumenstrom Adsorber: ' + str(V_flow_ads*60*1000) + ' l/min.')
        print('Volumenstrom Verdampfer: ' + str(V_flow_evap*60*1000) + ' l/min.')
        
        if optimize_adsorber:
            print('\nFinnenanzahl: ' + str(n_fin) + '.')
            print('Finnendicke: ' + str(t_fin*1000) + ' mm.')
            print('Finnenlänge: ' + str(h_fin*1000) + ' mm.')
        
        print('\nSkalierung Kondensator: ' + str(scale_cond))
        print('Skalierung Verdampfer: ' + str(scale_evap))
            
        print('\nAufheizzeit & Vordesorption: ' + str(tau_ph_predes) + ' s.')
        if flag_PHgPD:
            print('Aufheizzeit & Desorptionszeit: ' + str(tau_ph_des) + ' s.')    
        else:
            print('Nutzzeit & Vordesorption: ' + str(tau_use_predes) + ' s.')      
        print('Nutzzeit & Desorptionszeit: ' + str(tau_use_des) + ' s.')
        print('Vordesorptionszeit & Aufheizzeit: ' + str(tau_predes_ph) + ' s.')
        if flag_PHgPD:
            print('Desorptionszeit & Aufheizzeit: ' + str(tau_des_ph) + ' s.')    
        else:
            print('Vordesorptionszeit & Nutzzeit: ' + str(tau_predes_use) + ' s.') 
        print('Desorptionszeit & Nutzzeit: ' + str(tau_des_use) + ' s.')
        print('Zykluszeit: ' + str(tau) + ' s.')  
        
        print('\nCOP: ' + str((results.sd[-1][134]+results.sd[-1][135]) / (results.sd[-1][128] + results.sd[-1][132] + results.sd[-1][133])) + ' J/J.')
        print('COP_ex: ' + str((results.sd[-1][145]+results.sd[-1][146]) / (results.sd[-1][139] + results.sd[-1][143] + results.sd[-1][144])) + ' J/J.')
        print('SHP_sor: ' + str(results.sd[-1][136] / tau) + ' W/kg.')
        print('SHP_sor_ads: ' + str(results.sd[-1][137] / tau) + ' W/kg.')
        print('SHP_sor_ads_evp_cond: ' + str(results.sd[-1][138] / tau) + ' W/kg.')
        print('XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX\n')
