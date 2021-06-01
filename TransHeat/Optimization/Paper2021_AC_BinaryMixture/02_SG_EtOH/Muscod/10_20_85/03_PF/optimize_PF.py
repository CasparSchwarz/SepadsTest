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
import os
import pandas as pd
import pickle


#%% Basic variables
#
T_low = 273.15 + 10
T_med = 273.15 + 20
T_high = 273.15 + 85

name = 'TB_SG_EtOH'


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
#p0:  COP_min
#p1:  T_low
#p2:  T_med
#p3:  T_hot
#p4:  V_flow_evp
#p5:  V_flow_ads
#p6:  V_flow_cond
#p7:  m_sorbent
#p8:  alphaA_adsorber
#p9:  scale_alphaA_evp
#p10:  scale_alphaA_cond
#p11:  scale_D_des_comp1
#p12:  scale_D_ads_comp1
#p13:  adsorptionChiller.evaporator.heatExchangerTubes.heatTransferCoefficient_tubeSide[1].SiederTateConstant
#p14:  adsorptionChiller.evaporator.heatExchangerTubes.heatTransferCoefficient_tubeSide[2].SiederTateConstant
#p15:  adsorptionChiller.evaporator.heatExchangerTubes.heatTransferCoefficient_tubeSide[3].SiederTateConstant
#p16:  adsorptionChiller.evaporator.heatExchangerTubes.heatTransferCoefficient_tubeSide[4].SiederTateConstant
#p17:  adsorptionChiller.evaporator.heatExchangerTubes.heatTransferCoefficient_tubeSide[5].SiederTateConstant
#p18:  adsorptionChiller.evaporator.heatExchangerTubes.heatTransferCoefficient_tubeSide[6].SiederTateConstant
#p19:  adsorptionChiller.evaporator.heatExchangerTubes.heatTransferCoefficient_tubeSide[7].SiederTateConstant
#p20:  adsorptionChiller.evaporator.heatExchangerTubes.heatTransferCoefficient_tubeSide[8].SiederTateConstant
#p21:  adsorptionChiller.evaporator.heatExchangerTubes.heatTransferCoefficient_tubeSide[9].SiederTateConstant
#p22:  adsorptionChiller.evaporator.heatExchangerTubes.heatTransferCoefficient_tubeSide[10].SiederTateConstant
#p23:  adsorptionChiller.evaporator.phaseSeperator.stateProperties.interpolateTransportProperties
#p24:  adsorptionChiller.condenser.heatExchangerTubes.heatTransferCoefficient_tubeSide[1].coilDiameter
#p25:  adsorptionChiller.condenser.heatExchangerTubes.heatTransferCoefficient_tubeSide[2].coilDiameter
#p26:  adsorptionChiller.condenser.heatExchangerTubes.heatTransferCoefficient_tubeSide[3].coilDiameter
#p27:  adsorptionChiller.condenser.heatExchangerTubes.heatTransferCoefficient_tubeSide[4].coilDiameter
#p28:  adsorptionChiller.condenser.heatExchangerTubes.heatTransferCoefficient_tubeSide[5].coilDiameter
#p29:  adsorptionChiller.condenser.heatExchangerTubes.heatTransferCoefficient_tubeSide[6].coilDiameter
#p30:  adsorptionChiller.condenser.heatExchangerTubes.heatTransferCoefficient_tubeSide[7].coilDiameter
#p31:  adsorptionChiller.condenser.heatExchangerTubes.heatTransferCoefficient_tubeSide[8].coilDiameter
#p32:  adsorptionChiller.condenser.heatExchangerTubes.heatTransferCoefficient_tubeSide[9].coilDiameter
#p33:  adsorptionChiller.condenser.heatExchangerTubes.heatTransferCoefficient_tubeSide[10].coilDiameter
#p34:  adsorptionChiller.condenser.phaseSeperator.stateProperties.interpolateTransportProperties
#p35:  adsorptionChiller.adsorberBedOne.liquidHeatExchanger.heatTransferCoefficient_tubeSide[1].SiederTateConstant
#p36:  adsorptionChiller.adsorberBedOne.liquidHeatExchanger.heatTransferCoefficient_tubeSide[2].SiederTateConstant
#p37:  adsorptionChiller.adsorberBedOne.liquidHeatExchanger.heatTransferCoefficient_tubeSide[3].SiederTateConstant
#p38:  adsorptionChiller.adsorberBedOne.liquidHeatExchanger.heatTransferCoefficient_tubeSide[4].SiederTateConstant
#p39:  adsorptionChiller.adsorberBedOne.liquidHeatExchanger.heatTransferCoefficient_tubeSide[5].SiederTateConstant
#p40:  adsorptionChiller.adsorberBedOne.liquidHeatExchanger.heatTransferCoefficient_tubeSide[6].SiederTateConstant
#p41:  adsorptionChiller.adsorberBedOne.liquidHeatExchanger.heatTransferCoefficient_tubeSide[7].SiederTateConstant
#p42:  adsorptionChiller.adsorberBedOne.liquidHeatExchanger.heatTransferCoefficient_tubeSide[8].SiederTateConstant
#p43:  adsorptionChiller.adsorberBedOne.liquidHeatExchanger.heatTransferCoefficient_tubeSide[9].SiederTateConstant
#p44:  adsorptionChiller.adsorberBedOne.liquidHeatExchanger.heatTransferCoefficient_tubeSide[10].SiederTateConstant
#p45:  adsorptionChiller.adsorberBedOne.liquidHeatExchanger.heatTransferCoefficient_tubeSide[11].SiederTateConstant
#p46:  adsorptionChiller.adsorberBedOne.liquidHeatExchanger.heatTransferCoefficient_tubeSide[12].SiederTateConstant
#p47:  adsorptionChiller.adsorberBedOne.liquidHeatExchanger.heatTransferCoefficient_tubeSide[13].SiederTateConstant
#p48:  adsorptionChiller.adsorberBedOne.liquidHeatExchanger.heatTransferCoefficient_tubeSide[14].SiederTateConstant
#p49:  adsorptionChiller.adsorberBedOne.liquidHeatExchanger.heatTransferCoefficient_tubeSide[15].SiederTateConstant
#p50:  adsorptionChiller.adsorberBedOne.liquidHeatExchanger.heatTransferCoefficient_tubeSide[16].SiederTateConstant
#p51:  adsorptionChiller.adsorberBedOne.liquidHeatExchanger.heatTransferCoefficient_tubeSide[17].SiederTateConstant
#p52:  adsorptionChiller.adsorberBedOne.liquidHeatExchanger.heatTransferCoefficient_tubeSide[18].SiederTateConstant
#p53:  adsorptionChiller.adsorberBedOne.liquidHeatExchanger.heatTransferCoefficient_tubeSide[19].SiederTateConstant
#p54:  adsorptionChiller.adsorberBedOne.liquidHeatExchanger.heatTransferCoefficient_tubeSide[20].SiederTateConstant
#p55:  adsorptionChiller.adsorberBedTwo.liquidHeatExchanger.heatTransferCoefficient_tubeSide[1].SiederTateConstant
#p56:  adsorptionChiller.adsorberBedTwo.liquidHeatExchanger.heatTransferCoefficient_tubeSide[2].SiederTateConstant
#p57:  adsorptionChiller.adsorberBedTwo.liquidHeatExchanger.heatTransferCoefficient_tubeSide[3].SiederTateConstant
#p58:  adsorptionChiller.adsorberBedTwo.liquidHeatExchanger.heatTransferCoefficient_tubeSide[4].SiederTateConstant
#p59:  adsorptionChiller.adsorberBedTwo.liquidHeatExchanger.heatTransferCoefficient_tubeSide[5].SiederTateConstant
#p60:  adsorptionChiller.adsorberBedTwo.liquidHeatExchanger.heatTransferCoefficient_tubeSide[6].SiederTateConstant
#p61:  adsorptionChiller.adsorberBedTwo.liquidHeatExchanger.heatTransferCoefficient_tubeSide[7].SiederTateConstant
#p62:  adsorptionChiller.adsorberBedTwo.liquidHeatExchanger.heatTransferCoefficient_tubeSide[8].SiederTateConstant
#p63:  adsorptionChiller.adsorberBedTwo.liquidHeatExchanger.heatTransferCoefficient_tubeSide[9].SiederTateConstant
#p64:  adsorptionChiller.adsorberBedTwo.liquidHeatExchanger.heatTransferCoefficient_tubeSide[10].SiederTateConstant
#p65:  adsorptionChiller.adsorberBedTwo.liquidHeatExchanger.heatTransferCoefficient_tubeSide[11].SiederTateConstant
#p66:  adsorptionChiller.adsorberBedTwo.liquidHeatExchanger.heatTransferCoefficient_tubeSide[12].SiederTateConstant
#p67:  adsorptionChiller.adsorberBedTwo.liquidHeatExchanger.heatTransferCoefficient_tubeSide[13].SiederTateConstant
#p68:  adsorptionChiller.adsorberBedTwo.liquidHeatExchanger.heatTransferCoefficient_tubeSide[14].SiederTateConstant
#p69:  adsorptionChiller.adsorberBedTwo.liquidHeatExchanger.heatTransferCoefficient_tubeSide[15].SiederTateConstant
#p70:  adsorptionChiller.adsorberBedTwo.liquidHeatExchanger.heatTransferCoefficient_tubeSide[16].SiederTateConstant
#p71:  adsorptionChiller.adsorberBedTwo.liquidHeatExchanger.heatTransferCoefficient_tubeSide[17].SiederTateConstant
#p72:  adsorptionChiller.adsorberBedTwo.liquidHeatExchanger.heatTransferCoefficient_tubeSide[18].SiederTateConstant
#p73:  adsorptionChiller.adsorberBedTwo.liquidHeatExchanger.heatTransferCoefficient_tubeSide[19].SiederTateConstant
#p74:  adsorptionChiller.adsorberBedTwo.liquidHeatExchanger.heatTransferCoefficient_tubeSide[20].SiederTateConstant
#
#Found differential states:
#
#x0:  adsorptionChiller.evaporator.heatExchangerTubes.wallCells[1].T
#x1:  adsorptionChiller.evaporator.heatExchangerTubes.wallCells[2].T
#x2:  adsorptionChiller.evaporator.heatExchangerTubes.wallCells[3].T
#x3:  adsorptionChiller.evaporator.heatExchangerTubes.wallCells[4].T
#x4:  adsorptionChiller.evaporator.heatExchangerTubes.wallCells[5].T
#x5:  adsorptionChiller.evaporator.heatExchangerTubes.wallCells[6].T
#x6:  adsorptionChiller.evaporator.heatExchangerTubes.wallCells[7].T
#x7:  adsorptionChiller.evaporator.heatExchangerTubes.wallCells[8].T
#x8:  adsorptionChiller.evaporator.heatExchangerTubes.wallCells[9].T
#x9:  adsorptionChiller.evaporator.heatExchangerTubes.wallCells[10].T
#x10:  adsorptionChiller.evaporator.heatExchangerTubes.liquidCellls[1].T
#x11:  adsorptionChiller.evaporator.heatExchangerTubes.liquidCellls[2].T
#x12:  adsorptionChiller.evaporator.heatExchangerTubes.liquidCellls[3].T
#x13:  adsorptionChiller.evaporator.heatExchangerTubes.liquidCellls[4].T
#x14:  adsorptionChiller.evaporator.heatExchangerTubes.liquidCellls[5].T
#x15:  adsorptionChiller.evaporator.heatExchangerTubes.liquidCellls[6].T
#x16:  adsorptionChiller.evaporator.heatExchangerTubes.liquidCellls[7].T
#x17:  adsorptionChiller.evaporator.heatExchangerTubes.liquidCellls[8].T
#x18:  adsorptionChiller.evaporator.heatExchangerTubes.liquidCellls[9].T
#x19:  adsorptionChiller.evaporator.heatExchangerTubes.liquidCellls[10].T
#x20:  adsorptionChiller.evaporator.phaseSeperator.T
#x21:  adsorptionChiller.evaporator.phaseSeperator.rho
#x22:  adsorptionChiller.condenser.heatExchangerTubes.wallCells[1].T
#x23:  adsorptionChiller.condenser.heatExchangerTubes.wallCells[2].T
#x24:  adsorptionChiller.condenser.heatExchangerTubes.wallCells[3].T
#x25:  adsorptionChiller.condenser.heatExchangerTubes.wallCells[4].T
#x26:  adsorptionChiller.condenser.heatExchangerTubes.wallCells[5].T
#x27:  adsorptionChiller.condenser.heatExchangerTubes.wallCells[6].T
#x28:  adsorptionChiller.condenser.heatExchangerTubes.wallCells[7].T
#x29:  adsorptionChiller.condenser.heatExchangerTubes.wallCells[8].T
#x30:  adsorptionChiller.condenser.heatExchangerTubes.wallCells[9].T
#x31:  adsorptionChiller.condenser.heatExchangerTubes.wallCells[10].T
#x32:  adsorptionChiller.condenser.heatExchangerTubes.liquidCellls[1].T
#x33:  adsorptionChiller.condenser.heatExchangerTubes.liquidCellls[2].T
#x34:  adsorptionChiller.condenser.heatExchangerTubes.liquidCellls[3].T
#x35:  adsorptionChiller.condenser.heatExchangerTubes.liquidCellls[4].T
#x36:  adsorptionChiller.condenser.heatExchangerTubes.liquidCellls[5].T
#x37:  adsorptionChiller.condenser.heatExchangerTubes.liquidCellls[6].T
#x38:  adsorptionChiller.condenser.heatExchangerTubes.liquidCellls[7].T
#x39:  adsorptionChiller.condenser.heatExchangerTubes.liquidCellls[8].T
#x40:  adsorptionChiller.condenser.heatExchangerTubes.liquidCellls[9].T
#x41:  adsorptionChiller.condenser.heatExchangerTubes.liquidCellls[10].T
#x42:  adsorptionChiller.condenser.phaseSeperator.T
#x43:  adsorptionChiller.condenser.phaseSeperator.rho
#x44:  adsorptionChiller.adsorberBedOne.liquidHeatExchanger.wallCells[1].T
#x45:  adsorptionChiller.adsorberBedOne.liquidHeatExchanger.wallCells[2].T
#x46:  adsorptionChiller.adsorberBedOne.liquidHeatExchanger.wallCells[3].T
#x47:  adsorptionChiller.adsorberBedOne.liquidHeatExchanger.wallCells[4].T
#x48:  adsorptionChiller.adsorberBedOne.liquidHeatExchanger.wallCells[5].T
#x49:  adsorptionChiller.adsorberBedOne.liquidHeatExchanger.wallCells[6].T
#x50:  adsorptionChiller.adsorberBedOne.liquidHeatExchanger.wallCells[7].T
#x51:  adsorptionChiller.adsorberBedOne.liquidHeatExchanger.wallCells[8].T
#x52:  adsorptionChiller.adsorberBedOne.liquidHeatExchanger.wallCells[9].T
#x53:  adsorptionChiller.adsorberBedOne.liquidHeatExchanger.wallCells[10].T
#x54:  adsorptionChiller.adsorberBedOne.liquidHeatExchanger.wallCells[11].T
#x55:  adsorptionChiller.adsorberBedOne.liquidHeatExchanger.wallCells[12].T
#x56:  adsorptionChiller.adsorberBedOne.liquidHeatExchanger.wallCells[13].T
#x57:  adsorptionChiller.adsorberBedOne.liquidHeatExchanger.wallCells[14].T
#x58:  adsorptionChiller.adsorberBedOne.liquidHeatExchanger.wallCells[15].T
#x59:  adsorptionChiller.adsorberBedOne.liquidHeatExchanger.wallCells[16].T
#x60:  adsorptionChiller.adsorberBedOne.liquidHeatExchanger.wallCells[17].T
#x61:  adsorptionChiller.adsorberBedOne.liquidHeatExchanger.wallCells[18].T
#x62:  adsorptionChiller.adsorberBedOne.liquidHeatExchanger.wallCells[19].T
#x63:  adsorptionChiller.adsorberBedOne.liquidHeatExchanger.wallCells[20].T
#x64:  adsorptionChiller.adsorberBedOne.liquidHeatExchanger.liquidCellls[1].T
#x65:  adsorptionChiller.adsorberBedOne.liquidHeatExchanger.liquidCellls[2].T
#x66:  adsorptionChiller.adsorberBedOne.liquidHeatExchanger.liquidCellls[3].T
#x67:  adsorptionChiller.adsorberBedOne.liquidHeatExchanger.liquidCellls[4].T
#x68:  adsorptionChiller.adsorberBedOne.liquidHeatExchanger.liquidCellls[5].T
#x69:  adsorptionChiller.adsorberBedOne.liquidHeatExchanger.liquidCellls[6].T
#x70:  adsorptionChiller.adsorberBedOne.liquidHeatExchanger.liquidCellls[7].T
#x71:  adsorptionChiller.adsorberBedOne.liquidHeatExchanger.liquidCellls[8].T
#x72:  adsorptionChiller.adsorberBedOne.liquidHeatExchanger.liquidCellls[9].T
#x73:  adsorptionChiller.adsorberBedOne.liquidHeatExchanger.liquidCellls[10].T
#x74:  adsorptionChiller.adsorberBedOne.liquidHeatExchanger.liquidCellls[11].T
#x75:  adsorptionChiller.adsorberBedOne.liquidHeatExchanger.liquidCellls[12].T
#x76:  adsorptionChiller.adsorberBedOne.liquidHeatExchanger.liquidCellls[13].T
#x77:  adsorptionChiller.adsorberBedOne.liquidHeatExchanger.liquidCellls[14].T
#x78:  adsorptionChiller.adsorberBedOne.liquidHeatExchanger.liquidCellls[15].T
#x79:  adsorptionChiller.adsorberBedOne.liquidHeatExchanger.liquidCellls[16].T
#x80:  adsorptionChiller.adsorberBedOne.liquidHeatExchanger.liquidCellls[17].T
#x81:  adsorptionChiller.adsorberBedOne.liquidHeatExchanger.liquidCellls[18].T
#x82:  adsorptionChiller.adsorberBedOne.liquidHeatExchanger.liquidCellls[19].T
#x83:  adsorptionChiller.adsorberBedOne.liquidHeatExchanger.liquidCellls[20].T
#x84:  adsorptionChiller.adsorberBedOne.WPairCell[1].T
#x85:  adsorptionChiller.adsorberBedOne.WPairCell[1].x
#x86:  adsorptionChiller.adsorberBedTwo.liquidHeatExchanger.wallCells[1].T
#x87:  adsorptionChiller.adsorberBedTwo.liquidHeatExchanger.wallCells[2].T
#x88:  adsorptionChiller.adsorberBedTwo.liquidHeatExchanger.wallCells[3].T
#x89:  adsorptionChiller.adsorberBedTwo.liquidHeatExchanger.wallCells[4].T
#x90:  adsorptionChiller.adsorberBedTwo.liquidHeatExchanger.wallCells[5].T
#x91:  adsorptionChiller.adsorberBedTwo.liquidHeatExchanger.wallCells[6].T
#x92:  adsorptionChiller.adsorberBedTwo.liquidHeatExchanger.wallCells[7].T
#x93:  adsorptionChiller.adsorberBedTwo.liquidHeatExchanger.wallCells[8].T
#x94:  adsorptionChiller.adsorberBedTwo.liquidHeatExchanger.wallCells[9].T
#x95:  adsorptionChiller.adsorberBedTwo.liquidHeatExchanger.wallCells[10].T
#x96:  adsorptionChiller.adsorberBedTwo.liquidHeatExchanger.wallCells[11].T
#x97:  adsorptionChiller.adsorberBedTwo.liquidHeatExchanger.wallCells[12].T
#x98:  adsorptionChiller.adsorberBedTwo.liquidHeatExchanger.wallCells[13].T
#x99:  adsorptionChiller.adsorberBedTwo.liquidHeatExchanger.wallCells[14].T
#x100:  adsorptionChiller.adsorberBedTwo.liquidHeatExchanger.wallCells[15].T
#x101:  adsorptionChiller.adsorberBedTwo.liquidHeatExchanger.wallCells[16].T
#x102:  adsorptionChiller.adsorberBedTwo.liquidHeatExchanger.wallCells[17].T
#x103:  adsorptionChiller.adsorberBedTwo.liquidHeatExchanger.wallCells[18].T
#x104:  adsorptionChiller.adsorberBedTwo.liquidHeatExchanger.wallCells[19].T
#x105:  adsorptionChiller.adsorberBedTwo.liquidHeatExchanger.wallCells[20].T
#x106:  adsorptionChiller.adsorberBedTwo.liquidHeatExchanger.liquidCellls[1].T
#x107:  adsorptionChiller.adsorberBedTwo.liquidHeatExchanger.liquidCellls[2].T
#x108:  adsorptionChiller.adsorberBedTwo.liquidHeatExchanger.liquidCellls[3].T
#x109:  adsorptionChiller.adsorberBedTwo.liquidHeatExchanger.liquidCellls[4].T
#x110:  adsorptionChiller.adsorberBedTwo.liquidHeatExchanger.liquidCellls[5].T
#x111:  adsorptionChiller.adsorberBedTwo.liquidHeatExchanger.liquidCellls[6].T
#x112:  adsorptionChiller.adsorberBedTwo.liquidHeatExchanger.liquidCellls[7].T
#x113:  adsorptionChiller.adsorberBedTwo.liquidHeatExchanger.liquidCellls[8].T
#x114:  adsorptionChiller.adsorberBedTwo.liquidHeatExchanger.liquidCellls[9].T
#x115:  adsorptionChiller.adsorberBedTwo.liquidHeatExchanger.liquidCellls[10].T
#x116:  adsorptionChiller.adsorberBedTwo.liquidHeatExchanger.liquidCellls[11].T
#x117:  adsorptionChiller.adsorberBedTwo.liquidHeatExchanger.liquidCellls[12].T
#x118:  adsorptionChiller.adsorberBedTwo.liquidHeatExchanger.liquidCellls[13].T
#x119:  adsorptionChiller.adsorberBedTwo.liquidHeatExchanger.liquidCellls[14].T
#x120:  adsorptionChiller.adsorberBedTwo.liquidHeatExchanger.liquidCellls[15].T
#x121:  adsorptionChiller.adsorberBedTwo.liquidHeatExchanger.liquidCellls[16].T
#x122:  adsorptionChiller.adsorberBedTwo.liquidHeatExchanger.liquidCellls[17].T
#x123:  adsorptionChiller.adsorberBedTwo.liquidHeatExchanger.liquidCellls[18].T
#x124:  adsorptionChiller.adsorberBedTwo.liquidHeatExchanger.liquidCellls[19].T
#x125:  adsorptionChiller.adsorberBedTwo.liquidHeatExchanger.liquidCellls[20].T
#x126:  adsorptionChiller.adsorberBedTwo.WPairCell[1].T
#x127:  adsorptionChiller.adsorberBedTwo.WPairCell[1].x
#x128:  adsorptionChiller.summary.Q_E
#x129:  adsorptionChiller.summary.Q_C
#x130:  adsorptionChiller.summary.Q_A1
#x131:  adsorptionChiller.summary.Q_A2
#x132:  adsorptionChiller.summary.Q_A_ads1_input
#x133:  adsorptionChiller.summary.Q_A_ads1_output
#x134:  adsorptionChiller.summary.Q_A_ads2_input
#x135:  adsorptionChiller.summary.Q_A_ads2_output
#x136:  Q_E_SCP_sor
#x137:  Q_E_SCP_sor_ads
#x138:  Q_E_SCP_sor_ads_evp_cond
#
#Found output variables:
#
#y0:  CPUtime
#y1:  EventCounter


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
xLB[21] = 100                       # VLE-Dichte Verdampfer

xLB[22:32] = max(T_med-30,265.15)   # Wandtemperatur Kondensator
xLB[32:42] = max(T_med-30,265.15)   # Fluidtemperatur Kondensator
xLB[42] = max(T_med-30,265.15)      # VLE-Temperatur Kondensator
xLB[43] = 50                        # VLE-Dichte Kondensator

xLB[44:64] = max(T_med-30,265.15)   # Wandtemperatur Adsorber 1
xLB[64:84] = max(T_med-30,265.15)   # Fluidtemperatur Adsorber 1
xLB[84] = max(T_med-30,265.15)      # Sorbenstemperatur Adsorber 1
xLB[85] = 0.001                     # Beladung Adsorber 1

xLB[86:106] = max(T_med-30,265.15)  # Wandtemperatur Adsorber 2
xLB[106:126] = max(T_med-30,265.15) # Fluidtemperatur Adsorber 2
xLB[126] = max(T_med-30,265.15)     # Sorbenstemperatur Adsorber 2
xLB[127] = 0.001                    # Beladung Adsorber 2

xLB[128:139] = -1e20    # Energien     


xUB=np.ones(139)

xUB[0:10] = T_low+30    # Wandtemperatur Verdampfer
xUB[10:20] = T_low+30   # Fluidtemperatur Verdampfer
xUB[20] = T_low+30      # VLE-Temperatur Verdampfer
xUB[21] = 750           # VLE-Dichte Verdampfer

xUB[22:32] = T_med+30   # Wandtemperatur Kondensator
xUB[32:42] = T_med+30   # Fluidtemperatur Kondensator
xUB[42] = T_med+30      # VLE-Temperatur Kondensator
xUB[43] = 750           # VLE-Dichte Kondensator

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
xScale[21] = 300                    # VLE-Dichte Verdampfer

xScale[22:32] = T_med               # Wandtemperatur Kondensator
xScale[32:42] = T_med               # Fluidtemperatur Kondensator
xScale[42] = T_med                  # VLE-Temperatur Kondensator
xScale[43] = 150                    # VLE-Dichte Kondensator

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
ocp.selectParameters(['COP_min',
                      'T_low',
                      'T_med',
                      'T_hot',
                      'V_flow_evp',
                      'V_flow_ads',
                      'V_flow_cond',
                      'alphaA_adsorber',
                      'scale_alphaA_evp',
                      'scale_alphaA_cond',
                      'scale_D_des_comp1',
                      'scale_D_ads_comp1'])

cop_min = 0.1

p0=np.array([cop_min, T_low, T_med, T_high, 7.6/60/1000, 9/60/1000, 12/60/1000, 184, 1, 1, 1, 1])
pLB=np.array([0, 253.15, 293.15, 358.15, 7.6/60/1000, 9/60/1000, 12/60/1000, 184, 0.01, 0.01, 0.0001, 0.0001])
pUB=np.array([1, 288.15, 293.15, 358.15, 7.6/60/1000, 9/60/1000, 12/60/1000, 184, 100, 100, 100, 100])
pScale=np.array([0.5, T_low, T_med, T_high, 7.6/60/1000, 9/60/1000, 12/60/1000, 184, 1, 1, 1, 1])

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
ocp.setScaleValues(xScale=xScale, pScale=pScale, cScale=30, uScale=uScale, stageIndex=0)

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
ocp.setScaleValues(xScale=xScale, pScale=pScale, cScale=30, uScale=uScale1, stageIndex=1)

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
ocp.addConstraint(constr='x128/(x132+x134)>=p0', shootingNode='e', stageIndex=1)


# Cost function: Maximiere Nutzleistung
#
ocp.setCostFunction(mval  = '-x128 / *ts', stageIndex=1) # SCP_sor Modelica
#ocp.setCostFunction(mval  = '-x128/(x132+x134)', stageIndex=1) # COP Modelica


#%% Optimisation
#
# Solving
#
ocp.config.libqps='qps_qpopt'
ocp.config.itmax = 150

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

COP_min = 0.0800
COP_max = 0.1600
COP_RANGE = np.arange(COP_min, COP_max, 0.0050)

Columns = ['T_low',
           'T_med',
           'T_high',
           'tau',
           'tau1',
           'tau2',
           'COP_min',
           'COP',
           'SHP_sor']

df_results = pd.DataFrame(index=np.arange(COP_RANGE.size), columns=Columns)
df_results = df_results.fillna(0)


# %% Optimise control of AdHT
#
for ind, val in enumerate(COP_RANGE):
    # Optimize AC
    #
    COUNT_ROPT = 0
    STATUS = -1
    
    if ind == 0:
        while STATUS == -1 and COUNT_ROPT < 10:
            if COUNT_ROPT == 0:
                ocp.loadSettings(path=os.path.realpath(os.path.join('..',
                                                                    '01_MaxSCP',
                                                                    'result.xlsx')),
                                 resultAsStart="all")
                ocp.config.pstart[0] = val
                results = ocp.solve(writeDAT=True, 
                                    writeCPP=False,
                                    compileCPP=True)
                
            else:
                ocp.loadSettings(resultAsStart="all")
                ocp.config.pstart[0] = val        
                results=ocp.solve(writeDAT=True, 
                                  writeCPP=False, 
                                  compileCPP=False)
                
            COUNT_ROPT += 1
            STATUS = \
                pd.read_excel("result.xlsx", 
                              sheet_name="statistics")["sstatus"].to_list()[0]
    
    else:
        while STATUS == -1 and COUNT_ROPT < 10:
            ocp.loadSettings(resultAsStart="all")
            ocp.config.pstart[0] = val        
            results = ocp.solve(writeDAT=True, 
                                writeCPP=False, 
                                compileCPP=False)
            
            COUNT_ROPT += 1
            STATUS = \
                pd.read_excel("result.xlsx", 
                              sheet_name="statistics")["sstatus"].to_list()[0]
        
    tau_1 = results.time[1][0]
    tau_2 = results.time[-1][0] - results.time[-2][0]
    tau = tau_1 + tau_2
    
    COP_min = val
    
    COP = results.sd[-1][128] / (results.sd[-1][132]+results.sd[-1][134])
    SHP_sor = results.sd[-1][136] / tau
    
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
    
    # Save data
    #
    pickle.dump(df_results, open("ParetoFrontier.pkl", "wb"))
    tmp_name = 'ParetoFrontier__' + str(round(val,4)) + '.mat'
    ocp.exportResultToMatlab(tmp_name)
        
    print("\n\n Zykluszeit = " + str(tau) + " s.")
    print("\n\nCOP = " + str(results.sd[-1][128]/(results.sd[-1][132]+results.sd[-1][134])) + " J/J.")
    print("\n\nSHP_sor_hx_fl = " + str(results.sd[-1][128]/tau/2/2.236) + " W/kg.")
    