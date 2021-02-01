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
T_low = 273.15 + 10
T_med = 273.15 + 20
T_high = 273.15 + 85

name = 'TwoBed_AC_SG_EtOH'


#%% Setup
#
ocp = momu.OptimalControlProblem()
ocp.loadFMU('FMU/'+name+'.fmu')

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
#p5:  m_sorbent↓
#p6:  alphaA_evp
#p7:  alphaA_adsorber
#p8:  alphaA_cond
#p9:  D_des
#p10:  D_ads
#p11:  COP_min
#p12:  twoBedAdsorptionChiller.evpGeometry.length
#p13:  twoBedAdsorptionChiller.adsorberGeometry.length_hx
#p14:  twoBedAdsorptionChiller.condGeometry.length
#p15:  twoBedAdsorptionChiller.condenser.tube.liquidCell[1].heatTransfer.coilDiameter
#p16:  twoBedAdsorptionChiller.condenser.tube.liquidCell[2].heatTransfer.coilDiameter
#p17:  twoBedAdsorptionChiller.condenser.tube.liquidCell[3].heatTransfer.coilDiameter
#p18:  twoBedAdsorptionChiller.condenser.tube.liquidCell[4].heatTransfer.coilDiameter
#p19:  twoBedAdsorptionChiller.condenser.tube.liquidCell[5].heatTransfer.coilDiameter
#p20:  twoBedAdsorptionChiller.condenser.tube.liquidCell[6].heatTransfer.coilDiameter
#p21:  twoBedAdsorptionChiller.condenser.tube.liquidCell[7].heatTransfer.coilDiameter
#p22:  twoBedAdsorptionChiller.condenser.tube.liquidCell[8].heatTransfer.coilDiameter
#p23:  twoBedAdsorptionChiller.condenser.tube.liquidCell[9].heatTransfer.coilDiameter
#p24:  twoBedAdsorptionChiller.condenser.tube.liquidCell[10].heatTransfer.coilDiameter
#p25:  twoBedAdsorptionChiller.condenser.use_stateLimiter
#p26:  twoBedAdsorptionChiller.condenser.dh_VLE
#p27:  twoBedAdsorptionChiller.adsorberBed1.workingPairCell[1].workingPair.dT
#p28:  twoBedAdsorptionChiller.adsorberBed1.workingPairCell[1].workingPair.adsorpt.interpolateTransportProperties
#p29:  twoBedAdsorptionChiller.adsorberBed1.massTransferDiffusion_A[1].workingPair_AEqu.dT
#p30:  twoBedAdsorptionChiller.adsorberBed1.massTransferDiffusion_A[1].workingPair_AEqu.adsorpt.interpolateTransportProperties
#p31:  twoBedAdsorptionChiller.adsorberBed1.massTransferDiffusion_B[1].workingPair_AEqu.dT
#p32:  twoBedAdsorptionChiller.adsorberBed1.massTransferDiffusion_B[1].workingPair_AEqu.adsorpt.interpolateTransportProperties
#p33:  twoBedAdsorptionChiller.adsorberBed2.workingPairCell[1].workingPair.dT
#p34:  twoBedAdsorptionChiller.adsorberBed2.workingPairCell[1].workingPair.adsorpt.interpolateTransportProperties
#p35:  twoBedAdsorptionChiller.adsorberBed2.massTransferDiffusion_A[1].workingPair_AEqu.dT
#p36:  twoBedAdsorptionChiller.adsorberBed2.massTransferDiffusion_A[1].workingPair_AEqu.adsorpt.interpolateTransportProperties
#p37:  twoBedAdsorptionChiller.adsorberBed2.massTransferDiffusion_B[1].workingPair_AEqu.dT
#p38:  twoBedAdsorptionChiller.adsorberBed2.massTransferDiffusion_B[1].workingPair_AEqu.adsorpt.interpolateTransportProperties
#p39:  twoBedAdsorptionChiller.evaporator.use_stateLimiter
#p40:  twoBedAdsorptionChiller.evaporator.dh_VLE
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
x0=np.ones(139)

x0[0:10] = T_low        # Wandtemperatur Verdampfer
x0[10:20] = T_low       # Fluidtemperatur Verdampfer
x0[20] = T_low          # VLE-Temperatur Verdampfer
x0[21] = 300            # VLE-Dichte Verdampfer

x0[22:32] = T_med       # Wandtemperatur Kondensator
x0[32:42] = T_med       # Fluidtemperatur Kondensator
x0[42] = T_med          # VLE-Temperatur Kondensator
x0[43] = 150            # VLE-Dichte Kondensator

x0[44:64] = T_med       # Wandtemperatur Adsorber 1
x0[64:84] = T_med       # Fluidtemperatur Adsorber 1
x0[84] = T_med          # Sorbenstemperatur Adsorber 1
x0[85] = 0.05           # Beladung Adsorber 1

x0[86:106] = T_high     # Wandtemperatur Adsorber 2
x0[106:126] = T_high    # Fluidtemperatur Adsorber 2
x0[126] = T_high        # Sorbenstemperatur Adsorber 2
x0[127] = 0.05          # Beladung Adsorber 2


x0[128:139] = 0         # Energien     


xLB=np.ones(139)

xLB[0:10] = max(T_low-15,265.15)    # Wandtemperatur Verdampfer
xLB[10:20] =max(T_low-15,265.15)    # Fluidtemperatur Verdampfer
xLB[20] = max(T_low-15,265.15)      # VLE-Temperatur Verdampfer
xLB[21] = 5                        # VLE-Dichte Verdampfer

xLB[22:32] = T_med-15   # Wandtemperatur Kondensator
xLB[32:42] = T_med-15   # Fluidtemperatur Kondensator
xLB[42] = T_med-15      # VLE-Temperatur Kondensator
xLB[43] = 25            # VLE-Dichte Kondensator

xLB[44:64] = T_med-15   # Wandtemperatur Adsorber 1
xLB[64:84] = T_med-15   # Fluidtemperatur Adsorber 1
xLB[84] = T_med-15      # Sorbenstemperatur Adsorber 1
xLB[85] = 0.001         # Beladung Adsorber 1

xLB[86:106] = T_med-15   # Wandtemperatur Adsorber 2
xLB[106:126] = T_med-15  # Fluidtemperatur Adsorber 2
xLB[126] = T_med-15      # Sorbenstemperatur Adsorber 2
xLB[127] = 0.001         # Beladung Adsorber 2

xLB[128:139] = -1e20    # Energien     


xUB=np.ones(139)

xUB[0:10] = T_low+30    # Wandtemperatur Verdampfer
xUB[10:20] = T_low+30   # Fluidtemperatur Verdampfer
xUB[20] = T_low+30      # VLE-Temperatur Verdampfer
xUB[21] = 975           # VLE-Dichte Verdampfer

xUB[22:32] = T_med+30   # Wandtemperatur Kondensator
xUB[32:42] = T_med+30   # Fluidtemperatur Kondensator
xUB[42] = T_med+30      # VLE-Temperatur Kondensator
xUB[43] = 800           # VLE-Dichte Kondensator

xUB[44:64] = T_high+30  # Wandtemperatur Adsorber 1
xUB[64:84] = T_high+30  # Fluidtemperatur Adsorber 1
xUB[84] = T_high+30     # Sorbenstemperatur Adsorber 1
xUB[85] = 0.4           # Beladung Adsorber 1

xUB[86:106] = T_high+30 # Wandtemperatur Adsorber 2
xUB[106:126] = T_high+30# Fluidtemperatur Adsorber 2
xUB[126] = T_high+30    # Sorbenstemperatur Adsorber 2
xUB[127] = 0.4          # Beladung Adsorber 2

xUB[128:139] = 1e20     # Energien
     

xScale=np.ones(139)

xScale[0:10] = T_low                # Wandtemperatur Verdampfer
xScale[10:20] = T_low               # Fluidtemperatur Verdampfer
xScale[20] = T_low                  # VLE-Temperatur Verdampfer
xScale[21] = 500                    # VLE-Dichte Verdampfer

xScale[22:32] = T_med               # Wandtemperatur Kondensator
xScale[32:42] = T_med               # Fluidtemperatur Kondensator
xScale[42] = T_med                  # VLE-Temperatur Kondensator
xScale[43] = 300                    # VLE-Dichte Kondensator

xScale[44:64] = (T_med+T_high)/2    # Wandtemperatur Adsorber 1
xScale[64:84] = (T_med+T_high)/2    # Fluidtemperatur Adsorber 1
xScale[84] = (T_med+T_high)/2       # Sorbenstemperatur Adsorber 1
xScale[85] = 0.15                   # Beladung Adsorber 1

xScale[86:106] = (T_med+T_high)/2   # Wandtemperatur Adsorber 2
xScale[106:126] = (T_med+T_high)/2  # Fluidtemperatur Adsorber 2
xScale[126] = (T_med+T_high)/2      # Sorbenstemperatur Adsorber 2
xScale[127] = 0.15                  # Beladung Adsorber 2

xScale[128:139] = 2e5               # Energien     
 

xFixed=np.zeros(139,dtype=bool)
#xFixed[0:137] = 1
xFixed[128:139] = 1          # Energien


# %% Parameters - Not used yet
#
ocp.selectParameters(['COP_min'])

cop_min = 0.1

p0=np.array([cop_min])
pLB=np.array([0])
pUB=np.array([1])
pScale=np.array([0.5])

pFixed=np.zeros(1,dtype=bool)
pFixed[0] = 1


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
ocp.setScaleValues(xScale=xScale, pScale=pScale, cScale=750, uScale=uScale, stageIndex=0)

ocp.setTimeHorizon(nmsi=1, hstart=150,
                   hlbound=5, hubound=5000,
                   hscale=500, hFixed=False, stageIndex=0)


# %% Stage 2 - Adsorber 1 desorbiert und Adsorber 2 adsorbiert
#
ocp.addStage()

u1 = np.array([T_high, T_med])
uScale1 = np.array([T_high, T_med])
xFixed1=np.zeros(139,dtype=bool)

ocp.setInitialValues(xInit=x0, xFixed=xFixed1,
                     pInit=p0, pFixed=pFixed,
                     uInit=u1, uFixed=uFixed, stageIndex=1)

ocp.setLowerBounds(xBounds=xLB, pBounds=pLB, uBounds=uLB, stageIndex=1)
ocp.setUpperBounds(xBounds=xUB, pBounds=pUB, uBounds=uUB, stageIndex=1)
ocp.setScaleValues(xScale=xScale, pScale=pScale, cScale=750, uScale=uScale1, stageIndex=1)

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
ocp.addConstraint(constr='x128/(x132+x134)>p0', shootingNode='e', stageIndex=1)


# Cost function: Maximiere Nutzleistung
#
ocp.setCostFunction(mval  = '-x128 / *ts', stageIndex=1) # SCP_sor Modelica
#ocp.setCostFunction(mval  = '-x128/(x132+x134)', stageIndex=1) # COP Modelica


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


# Correct CPP-file if necessary
#
highestStageIndex = 1
ocp.writeCPP()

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

COP_min = 0.0050
COP_max = 0.1800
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
    # Optimize AC
    #
    if ind == 0:
        ocp.config.pstart[0] = val
        results = ocp.solve(writeDAT=True, writeCPP=False, compileCPP=True)
        
    else:
        ocp.loadSettings(resultAsStart="all")
        ocp.config.pstart[0] = val        
        results = ocp.solve(writeDAT=True, writeCPP=False, compileCPP=False)
        
    tau_1 = results.time[1][0]
    tau_2 = results.time[-1][0] - results.time[-2][0]
    tau = tau_1 + tau_2
    
    COP_min = val
    
    COP = results.sd[-1][128] / (results.sd[-1][132]+results.sd[-1][134])
    SHP_sor = results.sd[-1][136] / tau
    SHP_sor_ads = results.sd[-1][137] / tau
    SHP_sor_ads_evp_cond = results.sd[-1][138] / tau
    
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
    