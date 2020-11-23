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


#%% Basic variables
#
T_low = 273.15 + 15
T_med = 273.15 + 30
T_high = 273.15 + 90


#%% Setup
#
ocp = momu.OptimalControlProblem()
ocp.loadFMU('FMU/TransHeat_Applications_Paper2021_0AC_0BinaryMixture_MUSCOD_TwoBedChiller_0SG_0EtOH_0MUSCOD.fmu')

#Found input variables:
#
#u0:  T_input_ads1
#u1:  T_input_ads2
#
#Found parameters:
#
#p0:  T_low
#p1:  T_med
#p2:  V_flow_evp
#p3:  V_flow_ads
#p4:  V_flow_cond
#p5:  m_sorbent
#p6:  alphaA_evp
#p7:  alphaA_adsorber
#p8:  alphaA_cond
#p9:  D_des
#p10:  D_ads
#p11:  COP_min
#p12:  twoBedAdsorptionChiller.evpGeometry.length
#p13:  twoBedAdsorptionChiller.adsorberGeometry.length_hx
#p14:  twoBedAdsorptionChiller.condGeometry.length
#p15:  twoBedAdsorptionChiller.condenser.use_stateLimiter
#p16:  twoBedAdsorptionChiller.condenser.dh_VLE
#p17:  twoBedAdsorptionChiller.condenser.tube.liquidCell[1].heatTransfer.coilDiameter
#p18:  twoBedAdsorptionChiller.condenser.tube.liquidCell[2].heatTransfer.coilDiameter
#p19:  twoBedAdsorptionChiller.condenser.tube.liquidCell[3].heatTransfer.coilDiameter
#p20:  twoBedAdsorptionChiller.condenser.tube.liquidCell[4].heatTransfer.coilDiameter
#p21:  twoBedAdsorptionChiller.condenser.tube.liquidCell[5].heatTransfer.coilDiameter
#p22:  twoBedAdsorptionChiller.condenser.tube.liquidCell[6].heatTransfer.coilDiameter
#p23:  twoBedAdsorptionChiller.condenser.tube.liquidCell[7].heatTransfer.coilDiameter
#p24:  twoBedAdsorptionChiller.condenser.tube.liquidCell[8].heatTransfer.coilDiameter
#p25:  twoBedAdsorptionChiller.condenser.tube.liquidCell[9].heatTransfer.coilDiameter
#p26:  twoBedAdsorptionChiller.condenser.tube.liquidCell[10].heatTransfer.coilDiameter
#p27:  twoBedAdsorptionChiller.adsorberBed1.workingPairCell[1].workingPair.adsorpt.interpolateTransportProperties
#p28:  twoBedAdsorptionChiller.adsorberBed1.workingPairCell[1].workingPair.use_CharCurveLimiter
#p29:  twoBedAdsorptionChiller.adsorberBed1.workingPairCell[1].workingPair.A_min
#p30:  twoBedAdsorptionChiller.adsorberBed1.massTransferDiffusion_A[1].workingPair_AEqu.adsorpt.interpolateTransportProperties
#p31:  twoBedAdsorptionChiller.adsorberBed1.massTransferDiffusion_A[1].workingPair_AEqu.use_CharCurveLimiter
#p32:  twoBedAdsorptionChiller.adsorberBed1.massTransferDiffusion_A[1].workingPair_AEqu.A_min
#p33:  twoBedAdsorptionChiller.adsorberBed1.massTransferDiffusion_B[1].workingPair_AEqu.adsorpt.interpolateTransportProperties
#p34:  twoBedAdsorptionChiller.adsorberBed1.massTransferDiffusion_B[1].workingPair_AEqu.use_CharCurveLimiter
#p35:  twoBedAdsorptionChiller.adsorberBed1.massTransferDiffusion_B[1].workingPair_AEqu.A_min
#p36:  twoBedAdsorptionChiller.adsorberBed2.workingPairCell[1].workingPair.adsorpt.interpolateTransportProperties
#p37:  twoBedAdsorptionChiller.adsorberBed2.workingPairCell[1].workingPair.use_CharCurveLimiter
#p38:  twoBedAdsorptionChiller.adsorberBed2.workingPairCell[1].workingPair.A_min
#p39:  twoBedAdsorptionChiller.adsorberBed2.massTransferDiffusion_A[1].workingPair_AEqu.adsorpt.interpolateTransportProperties
#p40:  twoBedAdsorptionChiller.adsorberBed2.massTransferDiffusion_A[1].workingPair_AEqu.use_CharCurveLimiter
#p41:  twoBedAdsorptionChiller.adsorberBed2.massTransferDiffusion_A[1].workingPair_AEqu.A_min
#p42:  twoBedAdsorptionChiller.adsorberBed2.massTransferDiffusion_B[1].workingPair_AEqu.adsorpt.interpolateTransportProperties
#p43:  twoBedAdsorptionChiller.adsorberBed2.massTransferDiffusion_B[1].workingPair_AEqu.use_CharCurveLimiter
#p44:  twoBedAdsorptionChiller.adsorberBed2.massTransferDiffusion_B[1].workingPair_AEqu.A_min
#p45:  twoBedAdsorptionChiller.evaporator.use_stateLimiter
#p46:  twoBedAdsorptionChiller.evaporator.dh_VLE
#
#Found differential states:
#
#x0:  twoBedAdsorptionChiller.condenser.tube.wallCell[1].T
#x1:  twoBedAdsorptionChiller.condenser.tube.wallCell[2].T
#x2:  twoBedAdsorptionChiller.condenser.tube.wallCell[3].T
#x3:  twoBedAdsorptionChiller.condenser.tube.wallCell[4].T
#x4:  twoBedAdsorptionChiller.condenser.tube.wallCell[5].T
#x5:  twoBedAdsorptionChiller.condenser.tube.wallCell[6].T
#x6:  twoBedAdsorptionChiller.condenser.tube.wallCell[7].T
#x7:  twoBedAdsorptionChiller.condenser.tube.wallCell[8].T
#x8:  twoBedAdsorptionChiller.condenser.tube.wallCell[9].T
#x9:  twoBedAdsorptionChiller.condenser.tube.wallCell[10].T
#x10:  twoBedAdsorptionChiller.condenser.tube.liquidCell[1].T
#x11:  twoBedAdsorptionChiller.condenser.tube.liquidCell[2].T
#x12:  twoBedAdsorptionChiller.condenser.tube.liquidCell[3].T
#x13:  twoBedAdsorptionChiller.condenser.tube.liquidCell[4].T
#x14:  twoBedAdsorptionChiller.condenser.tube.liquidCell[5].T
#x15:  twoBedAdsorptionChiller.condenser.tube.liquidCell[6].T
#x16:  twoBedAdsorptionChiller.condenser.tube.liquidCell[7].T
#x17:  twoBedAdsorptionChiller.condenser.tube.liquidCell[8].T
#x18:  twoBedAdsorptionChiller.condenser.tube.liquidCell[9].T
#x19:  twoBedAdsorptionChiller.condenser.tube.liquidCell[10].T
#x20:  twoBedAdsorptionChiller.condenser.phaseSeparator.T
#x21:  twoBedAdsorptionChiller.condenser.phaseSeparator.d
#x22:  twoBedAdsorptionChiller.adsorberBed1.heatExchanger.wallCell[1].T
#x23:  twoBedAdsorptionChiller.adsorberBed1.heatExchanger.wallCell[2].T
#x24:  twoBedAdsorptionChiller.adsorberBed1.heatExchanger.wallCell[3].T
#x25:  twoBedAdsorptionChiller.adsorberBed1.heatExchanger.wallCell[4].T
#x26:  twoBedAdsorptionChiller.adsorberBed1.heatExchanger.wallCell[5].T
#x27:  twoBedAdsorptionChiller.adsorberBed1.heatExchanger.wallCell[6].T
#x28:  twoBedAdsorptionChiller.adsorberBed1.heatExchanger.wallCell[7].T
#x29:  twoBedAdsorptionChiller.adsorberBed1.heatExchanger.wallCell[8].T
#x30:  twoBedAdsorptionChiller.adsorberBed1.heatExchanger.wallCell[9].T
#x31:  twoBedAdsorptionChiller.adsorberBed1.heatExchanger.wallCell[10].T
#x32:  twoBedAdsorptionChiller.adsorberBed1.heatExchanger.wallCell[11].T
#x33:  twoBedAdsorptionChiller.adsorberBed1.heatExchanger.wallCell[12].T
#x34:  twoBedAdsorptionChiller.adsorberBed1.heatExchanger.wallCell[13].T
#x35:  twoBedAdsorptionChiller.adsorberBed1.heatExchanger.wallCell[14].T
#x36:  twoBedAdsorptionChiller.adsorberBed1.heatExchanger.wallCell[15].T
#x37:  twoBedAdsorptionChiller.adsorberBed1.heatExchanger.wallCell[16].T
#x38:  twoBedAdsorptionChiller.adsorberBed1.heatExchanger.wallCell[17].T
#x39:  twoBedAdsorptionChiller.adsorberBed1.heatExchanger.wallCell[18].T
#x40:  twoBedAdsorptionChiller.adsorberBed1.heatExchanger.wallCell[19].T
#x41:  twoBedAdsorptionChiller.adsorberBed1.heatExchanger.wallCell[20].T
#x42:  twoBedAdsorptionChiller.adsorberBed1.heatExchanger.liquidCell[1].T
#x43:  twoBedAdsorptionChiller.adsorberBed1.heatExchanger.liquidCell[2].T
#x44:  twoBedAdsorptionChiller.adsorberBed1.heatExchanger.liquidCell[3].T
#x45:  twoBedAdsorptionChiller.adsorberBed1.heatExchanger.liquidCell[4].T
#x46:  twoBedAdsorptionChiller.adsorberBed1.heatExchanger.liquidCell[5].T
#x47:  twoBedAdsorptionChiller.adsorberBed1.heatExchanger.liquidCell[6].T
#x48:  twoBedAdsorptionChiller.adsorberBed1.heatExchanger.liquidCell[7].T
#x49:  twoBedAdsorptionChiller.adsorberBed1.heatExchanger.liquidCell[8].T
#x50:  twoBedAdsorptionChiller.adsorberBed1.heatExchanger.liquidCell[9].T
#x51:  twoBedAdsorptionChiller.adsorberBed1.heatExchanger.liquidCell[10].T
#x52:  twoBedAdsorptionChiller.adsorberBed1.heatExchanger.liquidCell[11].T
#x53:  twoBedAdsorptionChiller.adsorberBed1.heatExchanger.liquidCell[12].T
#x54:  twoBedAdsorptionChiller.adsorberBed1.heatExchanger.liquidCell[13].T
#x55:  twoBedAdsorptionChiller.adsorberBed1.heatExchanger.liquidCell[14].T
#x56:  twoBedAdsorptionChiller.adsorberBed1.heatExchanger.liquidCell[15].T
#x57:  twoBedAdsorptionChiller.adsorberBed1.heatExchanger.liquidCell[16].T
#x58:  twoBedAdsorptionChiller.adsorberBed1.heatExchanger.liquidCell[17].T
#x59:  twoBedAdsorptionChiller.adsorberBed1.heatExchanger.liquidCell[18].T
#x60:  twoBedAdsorptionChiller.adsorberBed1.heatExchanger.liquidCell[19].T
#x61:  twoBedAdsorptionChiller.adsorberBed1.heatExchanger.liquidCell[20].T
#x62:  twoBedAdsorptionChiller.adsorberBed1.workingPairCell[1].T
#x63:  twoBedAdsorptionChiller.adsorberBed1.workingPairCell[1].x
#x64:  twoBedAdsorptionChiller.adsorberBed2.heatExchanger.wallCell[1].T
#x65:  twoBedAdsorptionChiller.adsorberBed2.heatExchanger.wallCell[2].T
#x66:  twoBedAdsorptionChiller.adsorberBed2.heatExchanger.wallCell[3].T
#x67:  twoBedAdsorptionChiller.adsorberBed2.heatExchanger.wallCell[4].T
#x68:  twoBedAdsorptionChiller.adsorberBed2.heatExchanger.wallCell[5].T
#x69:  twoBedAdsorptionChiller.adsorberBed2.heatExchanger.wallCell[6].T
#x70:  twoBedAdsorptionChiller.adsorberBed2.heatExchanger.wallCell[7].T
#x71:  twoBedAdsorptionChiller.adsorberBed2.heatExchanger.wallCell[8].T
#x72:  twoBedAdsorptionChiller.adsorberBed2.heatExchanger.wallCell[9].T
#x73:  twoBedAdsorptionChiller.adsorberBed2.heatExchanger.wallCell[10].T
#x74:  twoBedAdsorptionChiller.adsorberBed2.heatExchanger.wallCell[11].T
#x75:  twoBedAdsorptionChiller.adsorberBed2.heatExchanger.wallCell[12].T
#x76:  twoBedAdsorptionChiller.adsorberBed2.heatExchanger.wallCell[13].T
#x77:  twoBedAdsorptionChiller.adsorberBed2.heatExchanger.wallCell[14].T
#x78:  twoBedAdsorptionChiller.adsorberBed2.heatExchanger.wallCell[15].T
#x79:  twoBedAdsorptionChiller.adsorberBed2.heatExchanger.wallCell[16].T
#x80:  twoBedAdsorptionChiller.adsorberBed2.heatExchanger.wallCell[17].T
#x81:  twoBedAdsorptionChiller.adsorberBed2.heatExchanger.wallCell[18].T
#x82:  twoBedAdsorptionChiller.adsorberBed2.heatExchanger.wallCell[19].T
#x83:  twoBedAdsorptionChiller.adsorberBed2.heatExchanger.wallCell[20].T
#x84:  twoBedAdsorptionChiller.adsorberBed2.heatExchanger.liquidCell[1].T
#x85:  twoBedAdsorptionChiller.adsorberBed2.heatExchanger.liquidCell[2].T
#x86:  twoBedAdsorptionChiller.adsorberBed2.heatExchanger.liquidCell[3].T
#x87:  twoBedAdsorptionChiller.adsorberBed2.heatExchanger.liquidCell[4].T
#x88:  twoBedAdsorptionChiller.adsorberBed2.heatExchanger.liquidCell[5].T
#x89:  twoBedAdsorptionChiller.adsorberBed2.heatExchanger.liquidCell[6].T
#x90:  twoBedAdsorptionChiller.adsorberBed2.heatExchanger.liquidCell[7].T
#x91:  twoBedAdsorptionChiller.adsorberBed2.heatExchanger.liquidCell[8].T
#x92:  twoBedAdsorptionChiller.adsorberBed2.heatExchanger.liquidCell[9].T
#x93:  twoBedAdsorptionChiller.adsorberBed2.heatExchanger.liquidCell[10].T
#x94:  twoBedAdsorptionChiller.adsorberBed2.heatExchanger.liquidCell[11].T
#x95:  twoBedAdsorptionChiller.adsorberBed2.heatExchanger.liquidCell[12].T
#x96:  twoBedAdsorptionChiller.adsorberBed2.heatExchanger.liquidCell[13].T
#x97:  twoBedAdsorptionChiller.adsorberBed2.heatExchanger.liquidCell[14].T
#x98:  twoBedAdsorptionChiller.adsorberBed2.heatExchanger.liquidCell[15].T
#x99:  twoBedAdsorptionChiller.adsorberBed2.heatExchanger.liquidCell[16].T
#x100:  twoBedAdsorptionChiller.adsorberBed2.heatExchanger.liquidCell[17].T
#x101:  twoBedAdsorptionChiller.adsorberBed2.heatExchanger.liquidCell[18].T
#x102:  twoBedAdsorptionChiller.adsorberBed2.heatExchanger.liquidCell[19].T
#x103:  twoBedAdsorptionChiller.adsorberBed2.heatExchanger.liquidCell[20].T
#x104:  twoBedAdsorptionChiller.adsorberBed2.workingPairCell[1].T
#x105:  twoBedAdsorptionChiller.adsorberBed2.workingPairCell[1].x
#x106:  twoBedAdsorptionChiller.evaporator.tube.wallCell[1].T
#x107:  twoBedAdsorptionChiller.evaporator.tube.wallCell[2].T
#x108:  twoBedAdsorptionChiller.evaporator.tube.wallCell[3].T
#x109:  twoBedAdsorptionChiller.evaporator.tube.wallCell[4].T
#x110:  twoBedAdsorptionChiller.evaporator.tube.wallCell[5].T
#x111:  twoBedAdsorptionChiller.evaporator.tube.wallCell[6].T
#x112:  twoBedAdsorptionChiller.evaporator.tube.wallCell[7].T
#x113:  twoBedAdsorptionChiller.evaporator.tube.wallCell[8].T
#x114:  twoBedAdsorptionChiller.evaporator.tube.wallCell[9].T
#x115:  twoBedAdsorptionChiller.evaporator.tube.wallCell[10].T
#x116:  twoBedAdsorptionChiller.evaporator.tube.liquidCell[1].T
#x117:  twoBedAdsorptionChiller.evaporator.tube.liquidCell[2].T
#x118:  twoBedAdsorptionChiller.evaporator.tube.liquidCell[3].T
#x119:  twoBedAdsorptionChiller.evaporator.tube.liquidCell[4].T
#x120:  twoBedAdsorptionChiller.evaporator.tube.liquidCell[5].T
#x121:  twoBedAdsorptionChiller.evaporator.tube.liquidCell[6].T
#x122:  twoBedAdsorptionChiller.evaporator.tube.liquidCell[7].T
#x123:  twoBedAdsorptionChiller.evaporator.tube.liquidCell[8].T
#x124:  twoBedAdsorptionChiller.evaporator.tube.liquidCell[9].T
#x125:  twoBedAdsorptionChiller.evaporator.tube.liquidCell[10].T
#x126:  twoBedAdsorptionChiller.evaporator.phaseSeparator.T
#x127:  twoBedAdsorptionChiller.evaporator.phaseSeparator.d
#x128:  Q_E
#x129:  Q_A1
#x130:  Q_A2
#x131:  Q_C
#x132:  Q_A1_input
#x133:  Q_A2_input
#x134:  Q_E_SCP_sor
#x135:  Q_E_SCP_sor_ads
#x136:  Q_E_SCP_sor_ads_evp_cond
#
#Found output variables:
#
#y0:  Q_flow_E
#y1:  Q_flow_A1
#y2:  Q_flow_A2
#y3:  Q_flow_C
#y4:  Q_flow_A1_input
#y5:  Q_flow_A2_input


# %% State variables
#
x0=np.ones(137)

x0[0:10] = T_med        # Wandtemperatur Kondensator
x0[10:20] = T_med       # Fluidtemperatur Kondensator
x0[20] = T_med          # VLE-Temperatur Kondensator
x0[21] = 150            # VLE-Dichte Kondensator

x0[22:42] = T_med       # Wandtemperatur Adsorber 1
x0[42:62] = T_med       # Fluidtemperatur Adsorber 1
x0[62] = T_med          # Sorbenstemperatur Adsorber 1
x0[63] = 0.05           # Beladung Adsorber 1

x0[64:84] = T_high      # Wandtemperatur Adsorber 2
x0[84:104] = T_high     # Fluidtemperatur Adsorber 2
x0[104] = T_high        # Sorbenstemperatur Adsorber 2
x0[105] = 0.05          # Beladung Adsorber 2

x0[106:116] = T_low     # Wandtemperatur Verdampfer
x0[116:126] = T_low     # Fluidtemperatur Verdampfer
x0[126] = T_low         # VLE-Temperatur Verdampfer
x0[127] = 100           # VLE-Dichte Verdampfer

x0[128:137] = 0         # Energien     


xLB=np.ones(137)

xLB[0:10] = T_med-15    # Wandtemperatur Kondensator
xLB[10:20] = T_med-15   # Fluidtemperatur Kondensator
xLB[20] = T_med-15      # VLE-Temperatur Kondensator
xLB[21] = 50            # VLE-Dichte Kondensator

xLB[22:42] = T_med-15   # Wandtemperatur Adsorber 1
xLB[42:62] = T_med-15   # Fluidtemperatur Adsorber 1
xLB[62] = T_med-15      # Sorbenstemperatur Adsorber 1
xLB[63] = 0.025         # Beladung Adsorber 1

xLB[64:84] = T_med-15   # Wandtemperatur Adsorber 2
xLB[84:104] = T_med-15  # Fluidtemperatur Adsorber 2
xLB[104] = T_med-15     # Sorbenstemperatur Adsorber 2
xLB[105] = 0.025        # Beladung Adsorber 2

xLB[106:116] = max(T_low-30,160.15) # Wandtemperatur Verdampfer
xLB[116:126] =max(T_low-30,160.15)  # Fluidtemperatur Verdampfer
xLB[126] = max(T_low-30,160.15)     # VLE-Temperatur Verdampfer
xLB[127] = 25           # VLE-Dichte Verdampfer

xLB[128:137] = -1e20    # Energien     


xUB=np.ones(137)

xUB[0:10] = T_med+30    # Wandtemperatur Kondensator
xUB[10:20] = T_med+30   # Fluidtemperatur Kondensator
xUB[20] = T_med+30      # VLE-Temperatur Kondensator
xUB[21] = 500           # VLE-Dichte Kondensator

xUB[22:42] = T_high+30  # Wandtemperatur Adsorber 1
xUB[42:62] = T_high+30  # Fluidtemperatur Adsorber 1
xUB[62] = T_high+30     # Sorbenstemperatur Adsorber 1
xUB[63] = 0.4           # Beladung Adsorber 1

xUB[64:84] = T_high+30  # Wandtemperatur Adsorber 2
xUB[84:104] = T_high+30 # Fluidtemperatur Adsorber 2
xUB[104] = T_high+30    # Sorbenstemperatur Adsorber 2
xUB[105] = 0.4          # Beladung Adsorber 2

xUB[106:116] = T_low+30 # Wandtemperatur Verdampfer
xUB[116:126] = T_low+30 # Fluidtemperatur Verdampfer
xUB[126] = T_low+30     # VLE-Temperatur Verdampfer
xUB[127] = 400          # VLE-Dichte Verdampfer

xUB[128:137] = 1e20     # Energien
     

xScale=np.ones(137)

xScale[0:10] = T_med                # Wandtemperatur Kondensator
xScale[10:20] = T_med               # Fluidtemperatur Kondensator
xScale[20] = T_med                  # VLE-Temperatur Kondensator
xScale[21] = 150                    # VLE-Dichte Kondensator

xScale[22:42] = (T_med+T_high)/2    # Wandtemperatur Adsorber 1
xScale[42:62] = (T_med+T_high)/2    # Fluidtemperatur Adsorber 1
xScale[62] = (T_med+T_high)/2       # Sorbenstemperatur Adsorber 1
xScale[63] = 0.15                   # Beladung Adsorber 1

xScale[64:84] = (T_med+T_high)/2    # Wandtemperatur Adsorber 2
xScale[84:104] = (T_med+T_high)/2   # Fluidtemperatur Adsorber 2
xScale[104] = (T_med+T_high)/2      # Sorbenstemperatur Adsorber 2
xScale[105] = 0.15                  # Beladung Adsorber 2

xScale[106:116] = T_low             # Wandtemperatur Verdampfer
xScale[116:126] = T_low             # Fluidtemperatur Verdampfer
xScale[126] = T_low                 # VLE-Temperatur Verdampfer
xScale[127] = 200                   # VLE-Dichte Verdampfer

xScale[128:137] = 2e5               # Energien     
 

xFixed=np.zeros(137,dtype=bool)
#xFixed[0:137] = 1
xFixed[128:137] = 1          # Energien


# %% Parameters - Not used yet
#
ocp.selectParameters(['COP_min',
                      'T_low',
                      'T_med',
                      'V_flow_evp',
                      'V_flow_ads',
                      'V_flow_cond'])

cop_min = 0.1

p0=np.array([cop_min, T_low, T_med, 11.5/60/1000, 10/60/1000, 6.7/10/1000])
pLB=np.array([0, T_low, T_med, 11.5/60/1000, 10/60/1000, 6.7/10/1000])
pUB=np.array([1, T_low, T_med, 11.5/60/1000, 10/60/1000, 6.7/10/1000])
pScale=np.array([0.5, T_low, T_med, 11.5/60/1000, 10/60/1000, 6.7/10/1000])

pFixed=np.zeros(6,dtype=bool)
pFixed[0:6] = 1


# %% Inputs: 
# Input Adsorbertemperatur 1 | Input Adsorbertemperatur 2
#
uLB=np.array([T_med, T_med])
uUB=np.array([T_high, T_high])
uFixed=np.ones(2)


# %% Stage 1 - Adsorber 1 adsorbiert und Adsorber 2 desorbiert
#
u0 = np.array([T_med, T_high])
uScale = np.array([T_med, T_high])

ocp.setInitialValues(xInit=x0, xFixed=xFixed,
                     pInit=p0, pFixed=pFixed,
                     uInit=u0, uFixed=uFixed, stageIndex=0)

ocp.setLowerBounds(xBounds=xLB, pBounds=pLB, uBounds=uLB, stageIndex=0)
ocp.setUpperBounds(xBounds=xUB, pBounds=pUB, uBounds=uUB, stageIndex=0)
ocp.setScaleValues(xScale=xScale, pScale=pScale, cScale=50, uScale=uScale, stageIndex=0)

ocp.setTimeHorizon(nmsi=1, hstart=150,
                   hlbound=5, hubound=5000,
                   hscale=500, hFixed=False, stageIndex=0)


# %% Stage 2 - Adsorber 1 desorbiert und Adsorber 2 adsorbiert
#
ocp.addStage()

u1 = np.array([T_high, T_med])
uScale1 = np.array([T_high, T_med])
xFixed1=np.zeros(137,dtype=bool)

ocp.setInitialValues(xInit=x0, xFixed=xFixed1,
                     pInit=p0, pFixed=pFixed,
                     uInit=u1, uFixed=uFixed, stageIndex=1)

ocp.setLowerBounds(xBounds=xLB, pBounds=pLB, uBounds=uLB, stageIndex=1)
ocp.setUpperBounds(xBounds=xUB, pBounds=pUB, uBounds=uUB, stageIndex=1)
ocp.setScaleValues(xScale=xScale, pScale=pScale, cScale=50, uScale=uScale1, stageIndex=1)

ocp.setTimeHorizon(nmsi=1, hstart=150,
                   hlbound=5, hubound=5000,
                   hscale=500, hFixed=False, stageIndex=1)

	   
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
# Cycle steady state
#
css=np.zeros([128],dtype=int)
css[0:128]=np.linspace(0,127,num=128,dtype=int)
ocp.addCyclicSteadyStateConstraints(css)


# Pareto-Kurve: Mindest-COP, der erreicht werden muss
#
ocp.addConstraint(constr='x128/(x132+x133)>p0', shootingNode='e', stageIndex=1)


# Cost function: Maximiere Nutzleistung
#
ocp.setCostFunction(mval  = '-x134 / *ts', stageIndex=1) # SCP_sor Modelica
#ocp.setCostFunction(mval  = '-x128/(x132+x133)', stageIndex=1) # COP Modelica


#%% Estimate start values
#
#result = ocp.estimateSettings()


#%% Optimisation
#
# Setup for Pareto Frontier
#
#ocp.loadSettings(resultAsStart="all")
#ocp.config.pstart[5]=cop_min

# Solving
#
ocp.config.libqps='qps_qpopt'
ocp.config.itmax = 150
#ocp.config.libhessian = 'hess_update'
#ocp.config.libhessian = 'hess_gaussnewton'
#ocp.config.libsolve = 'solve_fullstep'
#results=ocp.solve(writeDAT=True, writeCPP=True, compileCPP=True)

COP_min = 0.1300
COP_max = 0.2450
COP_RANGE = np.arange(COP_min, COP_max, 0.0050)

Columns = ['T_low',
           'T_med',
           'T_high',
           'tau',
           'tau1',
           'tau2',
           'COP_min',
           'COP',
           'SHP_sor',
           'SHP_sor_ads',
           'SHP_sor_ads_evp_cond',]

df_results = pd.DataFrame(index=np.arange(COP_RANGE.size), columns=Columns)
df_results = df_results.fillna(0)


# %% Optimise control of AdHT
#
for ind, val in enumerate(COP_RANGE):
    # Optimise AdHT
    #
    ocp.loadSettings(resultAsStart="all")
    ocp.config.pstart[0] = val
#    ocp.config.stagesList[0].dstart[0,21] = 200
#    ocp.config.stagesList[0].dstart[1,21] = 200
#    ocp.config.stagesList[1].dstart[0,21] = 200
#    ocp.config.stagesList[1].dstart[1,21] = 200
#    results = ocp.solve(writeDAT=True, writeCPP=True, compileCPP=True)
#    results = ocp.solve(writeDAT=True, writeCPP=False, compileCPP=True)
    results = ocp.solve(writeDAT=True, writeCPP=False, compileCPP=False)
    
    tau_1 = results.time[1][0]
    tau_2 = results.time[-1][0] - results.time[-2][0]
    tau = tau_1 + tau_2
    
    COP_min = val
    
    COP = results.sd[-1][128] / (results.sd[-1][132]+results.sd[-1][133])
    SHP_sor = results.sd[-1][134] / tau
    SHP_sor_ads = results.sd[-1][135] / tau
    SHP_sor_ads_evp_cond = results.sd[-1][136] / tau
    
    # Stora data in data frame
    #
    df_results.loc[ind, 'T_low'] = T_low
    df_results.loc[ind, 'T_med'] = T_med
    df_results.loc[ind, 'T_high'] = T_high
    df_results.loc[ind, 'tau'] = tau
    df_results.loc[ind, 'tau1'] = tau_1
    df_results.loc[ind, 'tau2'] = tau_2
    df_results.loc[ind, 'COP_min'] = COP_min
    df_results.loc[ind, 'COP'] = COP
    df_results.loc[ind, 'SHP_sor'] = SHP_sor
    df_results.loc[ind, 'SHP_sor_ads'] = SHP_sor_ads
    df_results.loc[ind, 'SHP_sor_ads_evp_cond'] = SHP_sor_ads_evp_cond
    
    # Save data
    #
    pickle.dump(df_results, open("ParetoFrontier.pkl", "wb"))
    tmp_name = 'ParetoFrontier__' + str(round(val,4)) + '.mat'
    ocp.exportResultToMatlab(tmp_name)
    