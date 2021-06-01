# -*- coding: utf-8 -*-
"""
Created on Thu Sep  5 16:32:43 2019

@author: engelpracht
"""


#%% Imports
#
import moba_muscod as momu
import numpy as np
import os
import pandas as pd
import pickle
import shutil


#%% Basic variables definining the optimization problem
#
# Setting
#
T_low = 273.15 + 25
T_med = 273.15 + 90
T_high = 273.15 + 110

T_use_phase_inlet = T_high

# Degrees of freedom (i.e., in addition to control)
#
optimize_adsorberDesign = True
optimize_scalesEvapCond = True
optimize_volumeFlowUsePhase = True

# Minimum COP/COPex required
#
ensure_COPmin = False
cop_min = 0.3

# Pareto frontier
#
optimize_pareto_frontier = True
pareto_cop_min = 0.5800
pareto_cop_max = 0.6810
pareto_cop_max_optimized = 0.6810

pareto_distance = 0.0010

path_SHP_max = os.path.realpath(os.path.join('.',
                                             'result_start.xlsx'))

# Chose strategy for start values of next point along Pareto frontier:
#
# a) Random start value with range (i.e., factor) depending on previous result
# b) Extrapolate start values depending on previous results
# c) Scale start values dependoing on previous results
#
use_random_start = False
factor = 0.15

use_extrapolate_start = True

use_scale_start = True

# Cost functions
#
costFunction_COP = False
costFunction_COP_ex = True
costFunction_SHP_sor = False
costFunction_SHP_sor_ads_evp_cond = True

c_scale = 50
stages_use = 1

tau_max_use_des = 3000
tau_max_heating_predes = 250
tau_max_recovery = 250

k_tol = 1e-7

# Use start values for single optimization
#
use_start_values = False
path_start_values = os.path.realpath(os.path.join('.',
                                                  'result.xlsx'))

# Name of FMU
#
name = 'HMR_SG123_5_5_10'
no_dis_evap = 5
no_dis_cond = 5
no_dis_ads = 10


#%% Setup
#
ocp = momu.OptimalControlProblem()
ocp.loadFMU(os.path.realpath(os.path.join('..',
                                          '..',
                                          '..',
                                          'FMUs',
                                          name+'.fmu')))

# Found input variables:

# u0:  activateAdsorberVolumeFlow_ads1
# u1:  openEvaporator_ads1
# u2:  openCondenser_ads1
# u3:  T_input_ads1
# u4:  activateAdsorberVolumeFlow_ads2
# u5:  openEvaporator_ads2
# u6:  openCondenser_ads2
# u7:  T_input_ads2

# Found parameters:

# p0:  COP_min
# p1:  T_low
# p2:  T_med
# p3:  T_hot
# p4:  DT_SHC
# p5:  V_flow_evap
# p6:  V_flow_cond
# p7:  V_flow_ads
# p8:  V_flow_des
# p9:  scale_evap
# p10:  scale_cond
# p11:  scale_ads
# p12:  use_LanzerathAdsorber
# p13:  n_fin_outer
# p14:  t_fin_outer
# p15:  h_fin_outer
# p16:  alphaA_evp
# p17:  alphaA_cond
# p18:  D_des
# p19:  D_ads
# p20:  geometryModel.d_inner
# p21:  geometryModel.t_wall
# p22:  geometryModel.rho_hx
# p23:  geometryModel.lambda_hx
# p24:  AdHT.evaporator.heatExchangerTubes.heatTransferCoefficient_tubeSide[1].SiederTateConstant
# p25:  AdHT.evaporator.heatExchangerTubes.heatTransferCoefficient_tubeSide[2].SiederTateConstant
# p26:  AdHT.evaporator.heatExchangerTubes.heatTransferCoefficient_tubeSide[3].SiederTateConstant
# p27:  AdHT.evaporator.heatExchangerTubes.heatTransferCoefficient_tubeSide[4].SiederTateConstant
# p28:  AdHT.evaporator.heatExchangerTubes.heatTransferCoefficient_tubeSide[5].SiederTateConstant
# p29:  AdHT.evaporator.phaseSeperator.stateProperties.interpolateTransportProperties
# p30:  AdHT.condenser.heatExchangerTubes.heatTransferCoefficient_tubeSide[1].coilDiameter
# p31:  AdHT.condenser.heatExchangerTubes.heatTransferCoefficient_tubeSide[2].coilDiameter
# p32:  AdHT.condenser.heatExchangerTubes.heatTransferCoefficient_tubeSide[3].coilDiameter
# p33:  AdHT.condenser.heatExchangerTubes.heatTransferCoefficient_tubeSide[4].coilDiameter
# p34:  AdHT.condenser.heatExchangerTubes.heatTransferCoefficient_tubeSide[5].coilDiameter
# p35:  AdHT.condenser.phaseSeperator.stateProperties.interpolateTransportProperties

# Found differential states:

# x0:  AdHT.evaporator.heatExchangerTubes.wallCells[1].T
# x1:  AdHT.evaporator.heatExchangerTubes.wallCells[2].T
# x2:  AdHT.evaporator.heatExchangerTubes.wallCells[3].T
# x3:  AdHT.evaporator.heatExchangerTubes.wallCells[4].T
# x4:  AdHT.evaporator.heatExchangerTubes.wallCells[5].T
# x5:  AdHT.evaporator.heatExchangerTubes.liquidCellls[1].T
# x6:  AdHT.evaporator.heatExchangerTubes.liquidCellls[2].T
# x7:  AdHT.evaporator.heatExchangerTubes.liquidCellls[3].T
# x8:  AdHT.evaporator.heatExchangerTubes.liquidCellls[4].T
# x9:  AdHT.evaporator.heatExchangerTubes.liquidCellls[5].T
# x10:  AdHT.evaporator.phaseSeperator.T
# x11:  AdHT.evaporator.phaseSeperator.rho
# x12:  AdHT.condenser.heatExchangerTubes.wallCells[1].T
# x13:  AdHT.condenser.heatExchangerTubes.wallCells[2].T
# x14:  AdHT.condenser.heatExchangerTubes.wallCells[3].T
# x15:  AdHT.condenser.heatExchangerTubes.wallCells[4].T
# x16:  AdHT.condenser.heatExchangerTubes.wallCells[5].T
# x17:  AdHT.condenser.heatExchangerTubes.liquidCellls[1].T
# x18:  AdHT.condenser.heatExchangerTubes.liquidCellls[2].T
# x19:  AdHT.condenser.heatExchangerTubes.liquidCellls[3].T
# x20:  AdHT.condenser.heatExchangerTubes.liquidCellls[4].T
# x21:  AdHT.condenser.heatExchangerTubes.liquidCellls[5].T
# x22:  AdHT.condenser.phaseSeperator.T
# x23:  AdHT.condenser.phaseSeperator.rho
# x24:  AdHT.adsorberBedOne.liquidHeatExchanger.wallCells[1].T
# x25:  AdHT.adsorberBedOne.liquidHeatExchanger.wallCells[2].T
# x26:  AdHT.adsorberBedOne.liquidHeatExchanger.wallCells[3].T
# x27:  AdHT.adsorberBedOne.liquidHeatExchanger.wallCells[4].T
# x28:  AdHT.adsorberBedOne.liquidHeatExchanger.wallCells[5].T
# x29:  AdHT.adsorberBedOne.liquidHeatExchanger.wallCells[6].T
# x30:  AdHT.adsorberBedOne.liquidHeatExchanger.wallCells[7].T
# x31:  AdHT.adsorberBedOne.liquidHeatExchanger.wallCells[8].T
# x32:  AdHT.adsorberBedOne.liquidHeatExchanger.wallCells[9].T
# x33:  AdHT.adsorberBedOne.liquidHeatExchanger.wallCells[10].T
# x34:  AdHT.adsorberBedOne.liquidHeatExchanger.liquidCellls[1].T
# x35:  AdHT.adsorberBedOne.liquidHeatExchanger.liquidCellls[2].T
# x36:  AdHT.adsorberBedOne.liquidHeatExchanger.liquidCellls[3].T
# x37:  AdHT.adsorberBedOne.liquidHeatExchanger.liquidCellls[4].T
# x38:  AdHT.adsorberBedOne.liquidHeatExchanger.liquidCellls[5].T
# x39:  AdHT.adsorberBedOne.liquidHeatExchanger.liquidCellls[6].T
# x40:  AdHT.adsorberBedOne.liquidHeatExchanger.liquidCellls[7].T
# x41:  AdHT.adsorberBedOne.liquidHeatExchanger.liquidCellls[8].T
# x42:  AdHT.adsorberBedOne.liquidHeatExchanger.liquidCellls[9].T
# x43:  AdHT.adsorberBedOne.liquidHeatExchanger.liquidCellls[10].T
# x44:  AdHT.adsorberBedOne.WPairCell[1].T
# x45:  AdHT.adsorberBedOne.WPairCell[1].x
# x46:  AdHT.adsorberBedTwo.liquidHeatExchanger.wallCells[1].T
# x47:  AdHT.adsorberBedTwo.liquidHeatExchanger.wallCells[2].T
# x48:  AdHT.adsorberBedTwo.liquidHeatExchanger.wallCells[3].T
# x49:  AdHT.adsorberBedTwo.liquidHeatExchanger.wallCells[4].T
# x50:  AdHT.adsorberBedTwo.liquidHeatExchanger.wallCells[5].T
# x51:  AdHT.adsorberBedTwo.liquidHeatExchanger.wallCells[6].T
# x52:  AdHT.adsorberBedTwo.liquidHeatExchanger.wallCells[7].T
# x53:  AdHT.adsorberBedTwo.liquidHeatExchanger.wallCells[8].T
# x54:  AdHT.adsorberBedTwo.liquidHeatExchanger.wallCells[9].T
# x55:  AdHT.adsorberBedTwo.liquidHeatExchanger.wallCells[10].T
# x56:  AdHT.adsorberBedTwo.liquidHeatExchanger.liquidCellls[1].T
# x57:  AdHT.adsorberBedTwo.liquidHeatExchanger.liquidCellls[2].T
# x58:  AdHT.adsorberBedTwo.liquidHeatExchanger.liquidCellls[3].T
# x59:  AdHT.adsorberBedTwo.liquidHeatExchanger.liquidCellls[4].T
# x60:  AdHT.adsorberBedTwo.liquidHeatExchanger.liquidCellls[5].T
# x61:  AdHT.adsorberBedTwo.liquidHeatExchanger.liquidCellls[6].T
# x62:  AdHT.adsorberBedTwo.liquidHeatExchanger.liquidCellls[7].T
# x63:  AdHT.adsorberBedTwo.liquidHeatExchanger.liquidCellls[8].T
# x64:  AdHT.adsorberBedTwo.liquidHeatExchanger.liquidCellls[9].T
# x65:  AdHT.adsorberBedTwo.liquidHeatExchanger.liquidCellls[10].T
# x66:  AdHT.adsorberBedTwo.WPairCell[1].T
# x67:  AdHT.adsorberBedTwo.WPairCell[1].x
# x68:  AdHT.volumeMassRecovery.p
# x69:  AdHT.volumeMassRecovery.h
# x70:  AdHT.summary.Q_E
# x71:  AdHT.summary.Q_C
# x72:  AdHT.summary.Q_A1
# x73:  AdHT.summary.Q_A2
# x74:  AdHT.summary.Q_A_ads1_input
# x75:  AdHT.summary.Q_A_ads1_output
# x76:  AdHT.summary.Q_A_ads2_input
# x77:  AdHT.summary.Q_A_ads2_output
# x78:  E_E
# x79:  E_C
# x80:  E_A2
# x81:  E_A1
# x82:  Q_A_use1
# x83:  Q_A_use2
# x84:  E_A_input1
# x85:  E_A_use1
# x86:  E_A_input2
# x87:  E_A_use2
# x88:  Q_E_SHP_sor
# x89:  Q_E_SHP_sor_ads
# x90:  Q_E_SHP_sor_ads_evp_cond

# Found output variables:

# y0:  CPUtime
# y1:  EventCounter


# %% State variables
#
x0=np.ones(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+31)

x0[0:no_dis_evap] = T_med               # Wandtemperatur Verdampfer
x0[no_dis_evap:2*no_dis_evap] = T_med   # Fluidtemperatur Verdampfer
x0[2*no_dis_evap] = T_med               # VLE-Temperatur Verdampfer
x0[2*no_dis_evap+1] = 100               # VLE-Dichte Verdampfer

x0[2*no_dis_evap+2:2*no_dis_evap+no_dis_cond+2] = T_low                 # Wandtemperatur Kondensator
x0[2*no_dis_evap+no_dis_cond+2:2*no_dis_evap+2*no_dis_cond+2] = T_low   # Fluidtemperatur Kondensator
x0[2*no_dis_evap+2*no_dis_cond+2] = T_low                               # VLE-Temperatur Kondensator
x0[2*no_dis_evap+2*no_dis_cond+3] = 150                                 # VLE-Dichte Kondensator

x0[2*no_dis_evap+2*no_dis_cond+4:2*no_dis_evap+2*no_dis_cond+no_dis_ads+4] = T_med                  # Wandtemperatur Adsorber 1
x0[2*no_dis_evap+2*no_dis_cond+no_dis_ads+4:2*no_dis_evap+2*no_dis_cond+2*no_dis_ads+4] = T_med     # Fluidtemperatur Adsorber 1
x0[2*no_dis_evap+2*no_dis_cond+2*no_dis_ads+4] = T_med                                              # Sorbenstemperatur Adsorber 1
x0[2*no_dis_evap+2*no_dis_cond+2*no_dis_ads+5] = 0.05                                               # Beladung Adsorber 1

x0[2*no_dis_evap+2*no_dis_cond+2*no_dis_ads+6:2*no_dis_evap+2*no_dis_cond+3*no_dis_ads+6] = T_med   # Wandtemperatur Adsorber 2
x0[2*no_dis_evap+2*no_dis_cond+3*no_dis_ads+6:2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+6] = T_med   # Fluidtemperatur Adsorber 2
x0[2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+6] = T_med                                              # Sorbenstemperatur Adsorber 2
x0[2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+7] = 0.15                                               # Beladung Adsorber 2

x0[2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+8] = 0.3e5      # Druck in VLE-Zelle für Massentransfer
x0[2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+9] = 2676e3     # Spez. Enthalpie in VLE-Zelle für Massentransfer

x0[2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+10:2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+31] = 0      # Energien
     

xLB=np.ones(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+31)

xLB[0:no_dis_evap] = max(T_med-50,274.15)               # Wandtemperatur Verdampfer
xLB[no_dis_evap:2*no_dis_evap] = max(T_med-50,274.15)   # Fluidtemperatur Verdampfer
xLB[2*no_dis_evap] = max(T_med-50,274.15)               # VLE-Temperatur Verdampfer
xLB[2*no_dis_evap+1] = 75                               # VLE-Dichte Verdampfer

xLB[2*no_dis_evap+2:2*no_dis_evap+no_dis_cond+2] = max(T_low-50,274.15)                 # Wandtemperatur Kondensator
xLB[2*no_dis_evap+no_dis_cond+2:2*no_dis_evap+2*no_dis_cond+2] = max(T_low-50,274.15)   # Fluidtemperatur Kondensator
xLB[2*no_dis_evap+2*no_dis_cond+2] = max(T_low-50,274.15)                               # VLE-Temperatur Kondensator
xLB[2*no_dis_evap+2*no_dis_cond+3] = 100                                                # VLE-Dichte Kondensator

xLB[2*no_dis_evap+2*no_dis_cond+4:2*no_dis_evap+2*no_dis_cond+no_dis_ads+4] = max(T_med-50,274.15)              # Wandtemperatur Adsorber 1
xLB[2*no_dis_evap+2*no_dis_cond+no_dis_ads+4:2*no_dis_evap+2*no_dis_cond+2*no_dis_ads+4] = max(T_med-50,274.15) # Fluidtemperatur Adsorber 1
xLB[2*no_dis_evap+2*no_dis_cond+2*no_dis_ads+4] = max(T_med-50,274.15)                                          # Sorbenstemperatur Adsorber 1
xLB[2*no_dis_evap+2*no_dis_cond+2*no_dis_ads+5] = 0.025                                                         # Beladung Adsorber 1

xLB[2*no_dis_evap+2*no_dis_cond+2*no_dis_ads+6:2*no_dis_evap+2*no_dis_cond+3*no_dis_ads+6] = max(T_med-50,274.15)   # Wandtemperatur Adsorber 2
xLB[2*no_dis_evap+2*no_dis_cond+3*no_dis_ads+6:2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+6] = max(T_med-50,274.15)   # Fluidtemperatur Adsorber 2
xLB[2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+6] = max(T_med-50,274.15)                                              # Sorbenstemperatur Adsorber 2
xLB[2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+7] = 0.025                                                             # Beladung Adsorber 2

xLB[2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+8] = 1000      # Druck in VLE-Zelle für Massentransfer
xLB[2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+9] = 2550e3    # Spez. Enthalpie in VLE-Zelle für Massentransfer

xLB[2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+10:2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+31] = -1e20                 # Energien
     

xUB=np.ones(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+31)

xUB[0:no_dis_evap] = max(T_med+50,274.15)               # Wandtemperatur Verdampfer
xUB[no_dis_evap:2*no_dis_evap] = max(T_med+50,274.15)   # Fluidtemperatur Verdampfer
xUB[2*no_dis_evap] = max(T_med+50,274.15)               # VLE-Temperatur Verdampfer
xUB[2*no_dis_evap+1] = 700                              # VLE-Dichte Verdampfer

xUB[2*no_dis_evap+2:2*no_dis_evap+no_dis_cond+2] = max(T_low+50,274.15)                 # Wandtemperatur Kondensator
xUB[2*no_dis_evap+no_dis_cond+2:2*no_dis_evap+2*no_dis_cond+2] = max(T_low+50,274.15)   # Fluidtemperatur Kondensator
xUB[2*no_dis_evap+2*no_dis_cond+2] = max(T_low+50,274.15)                               # VLE-Temperatur Kondensator
xUB[2*no_dis_evap+2*no_dis_cond+3] = 200                                                # VLE-Dichte Kondensator

xUB[2*no_dis_evap+2*no_dis_cond+4:2*no_dis_evap+2*no_dis_cond+no_dis_ads+4] = max(T_high+50,274.15)              # Wandtemperatur Adsorber 1
xUB[2*no_dis_evap+2*no_dis_cond+no_dis_ads+4:2*no_dis_evap+2*no_dis_cond+2*no_dis_ads+4] = max(T_high+50,274.15) # Fluidtemperatur Adsorber 1
xUB[2*no_dis_evap+2*no_dis_cond+2*no_dis_ads+4] = max(T_high+50,274.15)                                          # Sorbenstemperatur Adsorber 1
xUB[2*no_dis_evap+2*no_dis_cond+2*no_dis_ads+5] = 0.25                                                           # Beladung Adsorber 1

xUB[2*no_dis_evap+2*no_dis_cond+2*no_dis_ads+6:2*no_dis_evap+2*no_dis_cond+3*no_dis_ads+6] = max(T_high+50,274.15)   # Wandtemperatur Adsorber 2
xUB[2*no_dis_evap+2*no_dis_cond+3*no_dis_ads+6:2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+6] = max(T_high+50,274.15)   # Fluidtemperatur Adsorber 2
xUB[2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+6] = max(T_high+50,274.15)                                              # Sorbenstemperatur Adsorber 2
xUB[2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+7] = 0.25                                                               # Beladung Adsorber 2

xUB[2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+8] = 0.9e5     # Druck in VLE-Zelle für Massentransfer
xUB[2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+9] = 3000e3    # Spez. Enthalpie in VLE-Zelle für Massentransfer

xUB[2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+10:2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+31] = 1e20                  # Energien
   

xScale=np.ones(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+31)

xScale[0:no_dis_evap] = T_med-5             # Wandtemperatur Verdampfer
xScale[no_dis_evap:2*no_dis_evap] = T_med-5 # Fluidtemperatur Verdampfer
xScale[2*no_dis_evap] = T_med-10            # VLE-Temperatur Verdampfer
xScale[2*no_dis_evap+1] = 150               # VLE-Dichte Verdampfer

xScale[2*no_dis_evap+2:2*no_dis_evap+no_dis_cond+2] = T_low+5               # Wandtemperatur Kondensator
xScale[2*no_dis_evap+no_dis_cond+2:2*no_dis_evap+2*no_dis_cond+2] = T_low+5 # Fluidtemperatur Kondensator
xScale[2*no_dis_evap+2*no_dis_cond+2] = T_low+10                            # VLE-Temperatur Kondensator
xScale[2*no_dis_evap+2*no_dis_cond+3] = 150                                 # VLE-Dichte Kondensator

xScale[2*no_dis_evap+2*no_dis_cond+4:2*no_dis_evap+2*no_dis_cond+no_dis_ads+4] = (T_med+T_high)/2                   # Wandtemperatur Adsorber 1
xScale[2*no_dis_evap+2*no_dis_cond+no_dis_ads+4:2*no_dis_evap+2*no_dis_cond+2*no_dis_ads+4] = (T_med+T_high)/2      # Fluidtemperatur Adsorber 1
xScale[2*no_dis_evap+2*no_dis_cond+2*no_dis_ads+4] = (T_med+T_high)/2                                               # Sorbenstemperatur Adsorber 1
xScale[2*no_dis_evap+2*no_dis_cond+2*no_dis_ads+5] = 0.125                                                          # Beladung Adsorber 1

xScale[2*no_dis_evap+2*no_dis_cond+2*no_dis_ads+6:2*no_dis_evap+2*no_dis_cond+3*no_dis_ads+6] = (T_med+T_high)/2    # Wandtemperatur Adsorber 2
xScale[2*no_dis_evap+2*no_dis_cond+3*no_dis_ads+6:2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+6] = (T_med+T_high)/2    # Fluidtemperatur Adsorber 2
xScale[2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+6] = (T_med+T_high)/2                                               # Sorbenstemperatur Adsorber 2
xScale[2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+7] = 0.125                                                          # Beladung Adsorber 2

xScale[2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+8] = 0.4e5      # Druck in VLE-Zelle für Massentransfer
xScale[2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+9] = 2700e3     # Spez. Enthalpie in VLE-Zelle für Massentransfer

xScale[2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+10:2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+31] = 2e5                # Energien
      

xFixed=np.zeros(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+31,dtype=bool)
xFixed[2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+10:2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+31] = 1                  # Energien


# %% Parameters
#
ocp.selectParameters(['COP_min',
                      'T_low',
                      'T_med',
                      'T_hot',
                      'V_flow_evap',
                      'V_flow_cond',
                      'V_flow_ads',
                      'V_flow_des',
                      'scale_evap',
                      'scale_cond',
                      'use_LanzerathAdsorber',
                      'n_fin_outer',
                      't_fin_outer',
                      'h_fin_outer'])

p0=np.array([cop_min, T_low, T_med, T_high, 11.5/60/1000, 6.7/60/1000, 12.5/60/1000, 10/60/1000, 2.5, 2.5, 0, 300, 0.12/1000, 4/1000])
pLB=np.array([0, T_low, T_med, T_high, 0.1/60/1000, 0.1/60/1000, 0.1/60/1000, 0.1/60/1000, 0.1, 0.1, 0, 100, 0.12/1000, 1/1000])
pUB=np.array([1, T_low, T_med, T_high, 15/60/1000, 15/60/1000, 15/60/1000, 15/60/1000, 50, 50, 1, 475, 1/1000, 30/1000])
pScale=np.array([0.5, T_low, T_med, T_high, 5/60/1000, 5/60/1000, 3/60/1000, 5/60/1000, 0.5, 0.5, 0, 300, 0.12/1000, 5/1000])

pFixed=np.zeros(14,dtype=bool)
pFixed[0:14] = 1

# Check kind of optimization problem
#
if optimize_volumeFlowUsePhase:
    pFixed[6] = 0

if optimize_scalesEvapCond:
    pFixed[8] = 0
    pFixed[9] = 0
    
if optimize_adsorberDesign:
    p0[10] = 0
    
    pFixed[11] = 0
    pFixed[12] = 0
    pFixed[13] = 0


# %% Inputs
# Inputs sind Adsorbervolumenstrom A1, Verdampferventil A1, 
#             Kondensatorventil A1, Adsorbereintrittstemperatur A1
#             Adsorbervolumenstrom A2, Verdampferventil A2, 
#             Kondensatorventil A2, Adsorbereintrittstemperatur A2
#             Massenrpckgewinnung
#
uLB=np.array([0, 0, 0, T_med, 0, 0, 0, T_med, 0])
uUB=np.array([1, 1, 1, T_high, 1, 1, 1, T_high, 1])
uFixed=np.ones(9)


# %% Stage 1 - Aufheizphase (A1) & Vordesorption (A2)
#
u0 = np.array([0, 1, 0, T_med, 
               0, 0, 1, T_med,
               0])
uScale = np.array([1, 1, 1, T_med, 
                   1, 1, 1, T_med,
                   1])

ocp.setInitialValues(xInit=x0, xFixed=xFixed,
                     pInit=p0, pFixed=pFixed,
                     uInit=u0, uFixed=uFixed, stageIndex=0)

ocp.setLowerBounds(xBounds=xLB, pBounds=pLB, uBounds=uLB, stageIndex=0)
ocp.setUpperBounds(xBounds=xUB, pBounds=pUB, uBounds=uUB, stageIndex=0)
ocp.setScaleValues(xScale=xScale, pScale=pScale, cScale=c_scale, uScale=uScale, stageIndex=0)

ocp.setTimeHorizon(nmsi=1, hstart=50,
                   hlbound=0, hubound=tau_max_heating_predes,
                   hscale=15, hFixed=False, stageIndex=0)


# %% Stage 2 - Nutzphase (A1) & Desorption (A2)
#
ocp.addStage()

u1 = np.array([1, 1, 0, T_use_phase_inlet, 
               1, 0, 1, T_med,
               0])
uScale1 = np.array([1, 1, 1, T_use_phase_inlet, 
                    1, 1, 1, T_med,
                    1])
xFixed1=np.zeros(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+31,dtype=bool)

ocp.setInitialValues(xInit=x0, xFixed=xFixed1,
                     pInit=p0, pFixed=pFixed,
                     uInit=u1, uFixed=uFixed, stageIndex=1)

ocp.setLowerBounds(xBounds=xLB, pBounds=pLB, uBounds=uLB, stageIndex=1)
ocp.setUpperBounds(xBounds=xUB, pBounds=pUB, uBounds=uUB, stageIndex=1)
ocp.setScaleValues(xScale=xScale, pScale=pScale, cScale=c_scale, uScale=uScale1, stageIndex=1)

ocp.setTimeHorizon(nmsi=stages_use, hstart=250,
                   hlbound=25, hubound=tau_max_use_des,
                   hscale=250, hFixed=False, stageIndex=1)


# %% Stage 3 - Recovery-Phase
#
ocp.addStage()

u1 = np.array([0, 0, 0, T_med, 
               0, 0, 0, T_med,
               1])
uScale1 = np.array([1, 1, 1, T_use_phase_inlet, 
                    1, 1, 1, T_med,
                    1])
xFixed1=np.zeros(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+31,dtype=bool)

ocp.setInitialValues(xInit=x0, xFixed=xFixed1,
                     pInit=p0, pFixed=pFixed,
                     uInit=u1, uFixed=uFixed, stageIndex=2)

ocp.setLowerBounds(xBounds=xLB, pBounds=pLB, uBounds=uLB, stageIndex=2)
ocp.setUpperBounds(xBounds=xUB, pBounds=pUB, uBounds=uUB, stageIndex=2)
ocp.setScaleValues(xScale=xScale, pScale=pScale, cScale=c_scale, uScale=uScale1, stageIndex=2)

ocp.setTimeHorizon(nmsi=1, hstart=25,
                   hlbound=0, hubound=tau_max_recovery,
                   hscale=15, hFixed=False, stageIndex=2)

	   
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
# Warum nur ein halber Zyklus: Da die beiden Teilzyklen symmetrisch sind!
#
# CSS für Verdampfer und Kondensator
#
css=np.zeros([2*no_dis_evap+2*no_dis_cond+6],dtype=int)
css[0:2*no_dis_evap+2*no_dis_cond+4]=np.linspace(0,2*no_dis_evap+2*no_dis_cond+3,num=2*no_dis_evap+2*no_dis_cond+4,dtype=int)
css[2*no_dis_evap+2*no_dis_cond+4] = 2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+8
css[2*no_dis_evap+2*no_dis_cond+5] = 2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+9
ocp.addCyclicSteadyStateConstraints(css)

# Startzustand Ads1 (Start Adsorption) = Endzustand Ads2 (Ende Desorption)
#
for ind_css in range(2*no_dis_evap+2*no_dis_cond+4, 2*no_dis_evap+2*no_dis_cond+2*no_dis_ads+6):
    ocp.addCoupledConstraint('x' + str(int(ind_css)) + '[0;s] = x' + 
                             str(int(ind_css+2*no_dis_ads+2)) + '[2;e]')
    

# Startzustand Ads2 (Start Desorption) = Endzustand Ads1 (Ende Adsorption)
#
for ind_css in range(2*no_dis_evap+2*no_dis_cond+4, 2*no_dis_evap+2*no_dis_cond+2*no_dis_ads+6):
    ocp.addCoupledConstraint('x' + str(int(ind_css)) + '[2;e] = x' + 
                             str(int(ind_css+2*no_dis_ads+2)) + '[0;s]')

#####################
# Adsorbergeometrie #
#####################
#
# Sorptionsmittel muss zwischen die Finnen passen:
#
# Befinnte Länge: 475 mm
# Sorbensdurchmesser: 0.9 mm
#
if optimize_adsorberDesign:
    ocp.addConstraint(constr='((0.475-p11*p12)/(p11-1))>=0.0009', shootingNode='s', stageIndex=0)

#################
# Aufheizphasen #
#################
#
# Sorbens- und Wand-Temperaturen müssen größer als T_Nutz sein
#
#--> Nur Aufheizung mit Adsorptionenthalpie!!!!!!! Sehr wichtig und absolut notwendig!
#    
ocp.addConstraint(constr='x'+str(int(2*no_dis_evap+2*no_dis_cond+no_dis_ads+3))+'>='+str(T_high), shootingNode='s', stageIndex=1)  # Letzte Wandzelle A1
ocp.addConstraint(constr='x'+str(int(2*no_dis_evap+2*no_dis_cond+2*no_dis_ads+3))+'>='+str(T_high), shootingNode='s', stageIndex=1)  # Letzte Fluidzelle A1
ocp.addConstraint(constr='x'+str(int(2*no_dis_evap+2*no_dis_cond+2*no_dis_ads+4))+'>='+str(T_high), shootingNode='s', stageIndex=1)  # Letzte Sorbenszelle A1
    
    
#############
# Nutzphase #
#############
#
# Use-phase: Wärmeträger-Temperatur in letzter Wärmeübertragerzelle muss
# größer T_Nutz sein
#
# Nicht notwendig, da im Modell Nutzwärmestrom 0 ist, wenn Bedingung nicht erfüllt wird!
# --> MUSCOD erkennt Bedingung damit selbst!
#
ocp.addConstraint(constr='x'+str(int(2*no_dis_evap+2*no_dis_cond+2*no_dis_ads+3))+'>='+str(T_high), shootingNode='s', stageIndex=2) # Letzte Fluidzelle A1

#################
# Vordesorption #
#################
#
# Sorbens-Temperatur muss kleiner/gleich T_M sein
#
# Nur FÜR COP wichtig --> Sollte Optimierer selbst sehen
# SHP --> Ggf. Richtung 0, da Zeit dann kürzer ist (WG ist ja egal)

##############
# Desorption #
##############
#
# Identischer Pinch wie bei Adsorption
#
# --> Nicht notwendig, da Optimierer das selbst sieht 
#

######################
# Mindest-COP/COP_ex #
######################
#
# Mindest-COP, der erreicht werden muss
#
if (ensure_COPmin or optimize_pareto_frontier) and costFunction_COP:
    ocp.addConstraint(constr=\
                      '-(x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+22)) + \
                      '+x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+23)) + \
                      ')/(x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+10)) + \
                      '+x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+14)) + \
                      '+x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+16)) + \
                      ')>p0', shootingNode='e', stageIndex=2)

# Mindest-COP_ex, der erreicht werden muss
#
if (ensure_COPmin or optimize_pareto_frontier) and costFunction_COP_ex:
    ocp.addConstraint(constr=\
                      '-(x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+25)) + \
                      '+x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+27)) + \
                      ')/(x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+18)) + \
                      '+x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+24)) + \
                      '+x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+26)) + \
                      ')>p0', shootingNode='e', stageIndex=2)

#################
# Cost function #
#################
#
if costFunction_COP and not optimize_pareto_frontier:
    ocp.setCostFunction(mval  =\
                        '(x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+22)) + \
                        '+x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+23)) + \
                        ')/(x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+10)) + \
                        '+x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+14)) + \
                        '+x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+16)) + \
                        ')', stageIndex=2)      # COP Modelica
if costFunction_COP_ex and not optimize_pareto_frontier:
    ocp.setCostFunction(mval  = \
                        '(x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+25)) + \
                        '+x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+27)) + \
                        ')/(x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+18)) + \
                        '+x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+24)) + \
                        '+x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+26)) + \
                        ')', stageIndex=2)      # COP_ex Modelica
if costFunction_SHP_sor:
    ocp.setCostFunction(mval  = \
                        '-x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+28)) + ' / *ts', 
                        stageIndex=2)                       # SHP_sor Modelica
if costFunction_SHP_sor_ads_evp_cond:
    ocp.setCostFunction(mval  = \
                        '-x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+30)) + ' / *ts', 
                        stageIndex=2)                       # SHP_sor_ads_evp_cond Modelica


#%% Optimisation
#
ocp.config.acc = k_tol
#ocp.config.itol = 1e-6
#ocp.config.nhtopy = 5
ocp.config.ftol = k_tol/100
ocp.config.qp_featol = k_tol/100

ocp.config.itmax = 500
ocp.config.qp_itmax = 10000
# ocp.config.rfac = 1.25
# ocp.config.qp_relax = 25

ocp.config.libcond = 'cond_std'    # Standard condensing method
#ocp.config.libcond = 'cond_min'    # Minimal condensing algorithm

ocp.config.libhessian = 'hess_limitedmemoryupdate'     # BFGS update with limited memory update
#ocp.config.libhessian = 'hess_update'                  # BFGS update
#ocp.config.libhessian = 'hess_finitediff'              # Exact computation
#ocp.config.libhessian = 'hess_gaussnewton'             # Gauss-Newton approximation
#ocp.config.libhessian = 'hess_gaussnewton_up'          # Updated Gauss-Newton approximation

ocp.config.libqps='qps_qpopt'

ocp.config.libsolve = 'solve_slse'         # Standard line search
#ocp.config.libsolve = 'solve_fullstep'     # full line search
#ocp.config.libsolve = 'solve_tbox'         # Boxstep trust region technique
#ocp.config.libsolve = 'solve_alf'          # Schittkowski augmented line search
#ocp.config.libsolve = 'solve_vmcwd'        # Line search with a watchdog technique
#ocp.config.libsolve = 'solve_wdog'         # Watchdog technique using Powell’s penalty function

# Correct CPP-file if necessary
#
highestStageIndex = 2
ocp.writeCPP()

if ((ensure_COPmin or optimize_pareto_frontier) and costFunction_COP) or \
    ((ensure_COPmin or optimize_pareto_frontier) and costFunction_COP_ex):    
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
    COUNT_ROPT = 0
    STATUS = -1
    
    while STATUS == -1 and COUNT_ROPT < 15:
        if COUNT_ROPT == 0:
            if use_start_values:
                ocp.loadSettings(path=path_start_values,
                                 resultAsStart="all")
            results = ocp.solve(writeDAT=True, 
                                writeCPP=False,
                                compileCPP=True)
            
        else:
            ocp.loadSettings(resultAsStart="all")
            results=ocp.solve(writeDAT=True, 
                              writeCPP=False, 
                              compileCPP=False)
            
        COUNT_ROPT += 1
        STATUS = \
            pd.read_excel("result.xlsx", 
                          sheet_name="statistics")["sstatus"].to_list()[0]
                    
    # Calculate phase times
    #
    tau_ph_predes = results.time[1][0]
    tau_use_des = results.time[2+stages_use][0] - results.time[2][0]    
    tau_rec1 = results.time[4+stages_use][0] - results.time[3+stages_use][0]
    tau_predes_ph = tau_ph_predes
    tau_des_use = tau_use_des
    tau_rec2 = tau_rec1
    
    tau = tau_ph_predes + tau_use_des + tau_rec1 + tau_predes_ph + tau_des_use + tau_rec2
        
    # Get volume flow rates
    #
    if optimize_volumeFlowUsePhase:
        V_flow_evap = p0[4]
        V_flow_cond = p0[5]
        V_flow_ads = results.p[0]
        V_flow_des = p0[7]
    else:
        V_flow_evap = p0[4]
        V_flow_cond = p0[5]
        V_flow_ads = p0[6]
        V_flow_des = p0[7]
    
    # Get scaling
    #
    if optimize_volumeFlowUsePhase and optimize_scalesEvapCond:
        scale_evap = results.p[1]
        scale_cond = results.p[2]
    elif optimize_scalesEvapCond:
        scale_evap = results.p[0]
        scale_cond = results.p[1]        
    else:
        scale_evap = p0[8]
        scale_cond = p0[9]     
    
    # Get adsorber desing
    #
    if optimize_volumeFlowUsePhase and optimize_scalesEvapCond and optimize_adsorberDesign:
        n_fin = results.p[3]
        t_fin = results.p[4]
        h_fin = results.p[5]
    elif optimize_volumeFlowUsePhase and optimize_adsorberDesign:
        n_fin = results.p[1]
        t_fin = results.p[2]
        h_fin = results.p[3]        
    elif optimize_scalesEvapCond and optimize_adsorberDesign:
        n_fin = results.p[2]
        t_fin = results.p[3]
        h_fin = results.p[4]        
    elif optimize_adsorberDesign:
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
    print('Volumenstrom Adsorption: ' + str(V_flow_ads*60*1000) + ' l/min.')
    print('Volumenstrom Desorption: ' + str(V_flow_des*60*1000) + ' l/min.')
    print('Volumenstrom Verdampfer: ' + str(V_flow_evap*60*1000) + ' l/min.')
    
    print('\nFinnenanzahl: ' + str(n_fin) + '.')
    print('Finnendicke: ' + str(t_fin*1000) + ' mm.')
    print('Finnenlänge: ' + str(h_fin*1000) + ' mm.')
    
    print('\nSkalierung Kondensator: ' + str(scale_cond))
    print('Skalierung Verdampfer: ' + str(scale_evap))
        
    print('\nAufheizzeit & Vordesorption: ' + str(tau_ph_predes) + ' s.')    
    print('Nutzzeit & Desorptionszeit: ' + str(tau_use_des) + ' s.')
    print('Recoveryphase 1: ' + str(tau_rec1) + ' s.')
    print('Vordesorptionszeit & Aufheizzeit: ' + str(tau_predes_ph) + ' s.')
    print('Desorptionszeit & Nutzzeit: ' + str(tau_des_use) + ' s.')
    print('Recoveryphase 2: ' + str(tau_rec2) + ' s.')
    print('Zykluszeit: ' + str(tau) + ' s.')  
    
    print('\nCOP: ' + str(-(results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+22)]+\
                            results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+23)]) / \
                          (results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+10)] + \
                           results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+14)] + \
                               results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+16)])) + ' J/J.')
    print('COP_ex: ' + str(-(results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+25)]+\
                             results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+27)]) / \
                           (results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+18)] + \
                            results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+24)] + \
                                results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+26)])) + ' J/J.')
    print('SHP_sor: ' + str(results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+28)] / \
                            (tau_ph_predes+tau_use_des)) + ' W/kg.')
    print('SHP_sor_ads_evp_cond: ' + str(results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+30)] / \
                                         (tau_ph_predes+tau_use_des)) + ' W/kg.')
    print('XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX\n')

else:
    # Data frame to store results
    #
    if not pareto_cop_max < pareto_cop_min:
        COP_min = pareto_cop_min
        COP_max = pareto_cop_max
        COP_RANGE = np.arange(COP_min, COP_max, pareto_distance)
        COP_RANGE = np.append(COP_RANGE, pareto_cop_max_optimized)
    
    else:
        COP_min = pareto_cop_max
        COP_max = pareto_cop_min
        COP_RANGE = np.arange(COP_min, COP_max, pareto_distance)
        COP_RANGE = COP_RANGE[::-1]
        COP_RANGE = np.append(COP_RANGE, pareto_cop_max_optimized)
        
    Columns = ['T_low',
               'T_med',
               'T_high',
               'V_flow_cond',
               'V_flow_ads',
               'V_flow_des',
               'V_flow_evp',
               'n_fin',
               't_fin',
               'h_fin',
               'scale_cond',
               'scale_evp',
               'tau',
               'tau_ph_predes',
               'tau_use_des',
               'tau_rec1',
               'tau_predes_ph',
               'tau_des_use',
               'tau_rec2',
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
        COUNT_ROPT = 0
        STATUS = -1
        
        if ind == 0:
            while STATUS == -1 and COUNT_ROPT < 15:
                if COUNT_ROPT == 0:
                    ocp.loadSettings(path=path_SHP_max,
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
            while STATUS == -1 and COUNT_ROPT < 15:
                # Load old results
                #
                ocp.loadSettings(resultAsStart="all")
                
                # Ensure 
                #
                ocp.config.pstart[0] = val      
                
                # Adapt start values according to strategy
                #
                if use_scale_start and COUNT_ROPT == 0:
                    # Cost function
                    #
                    if costFunction_SHP_sor:
                        ocp.config.of_scale = \
                            0.75*df_results['SHP_sor'].tolist()[ind-1]
                        
                    elif costFunction_SHP_sor_ads_evp_cond:
                        ocp.config.of_scale = \
                           0.75* df_results['SHP_sor_ads_evp_cond'].tolist()[ind-1]
                                
                    # Control parameters
                    #
                    ocp.config.stagesList[0].hscale = \
                        min(ocp.config.stagesList[0].hubound,
                            max(1 * df_results['tau_ph_predes'].tolist()[ind-1], 
                                ocp.config.stagesList[0].hlbound))
                        
                    ocp.config.stagesList[1].hscale = \
                        min(ocp.config.stagesList[1].hubound,
                            max(1 / 5 * df_results['tau_use_des'].tolist()[ind-1], 
                                ocp.config.stagesList[1].hlbound))
                        
                    ocp.config.stagesList[2].hscale = \
                        min(ocp.config.stagesList[2].hubound,
                            max(1 * df_results['tau_rec1'].tolist()[ind-1], 
                                max(1, ocp.config.stagesList[2].hlbound)))
                        
                    if optimize_volumeFlowUsePhase:
                        ocp.config.pscale[6] = \
                            min(ocp.config.pubound[6],
                                max(1.5 * df_results['V_flow_ads'].tolist()[ind-1], 
                                    ocp.config.plbound[6]))
                     
                    # Design parameters
                    #                            
                    if optimize_scalesEvapCond:
                        ocp.config.pscale[8] = \
                            min(ocp.config.pubound[8],
                                max(1.5 * df_results['scale_evp'].tolist()[ind-1], 
                                    ocp.config.plbound[8]))
                            
                        ocp.config.pscale[9] = \
                            min(ocp.config.pubound[9],
                                max(1.5 * df_results['scale_cond'].tolist()[ind-1], 
                                    ocp.config.plbound[9]))
                                                        
                    if optimize_adsorberDesign:
                        ocp.config.pscale[11] = \
                            min(ocp.config.pubound[11],
                                max(1.5 * df_results['n_fin'].tolist()[ind-1], 
                                    ocp.config.plbound[11]))
                            
                        ocp.config.pscale[12] = \
                            min(ocp.config.pubound[12],
                                max(1.5 * df_results['t_fin'].tolist()[ind-1], 
                                    ocp.config.plbound[12]))
                            
                        ocp.config.pscale[13] = \
                            min(ocp.config.pubound[13],
                                max(1.5 * df_results['h_fin'].tolist()[ind-1], 
                                    ocp.config.plbound[13]))
                
                if use_random_start and COUNT_ROPT == 0:
                    # Control variables
                    #
                    tmp_low = max(ocp.config.stagesList[0].hlbound,
                                  (1-factor) * ocp.config.stagesList[0].hstart)
                    tmp_max = min(ocp.config.stagesList[0].hubound,
                                  (1+factor) * ocp.config.stagesList[0].hstart)
                    ocp.config.stagesList[0].hstart = tmp_low + np.random.rand() * (tmp_max-tmp_low)
                    
                    tmp_low = max(ocp.config.stagesList[1].hlbound,
                                  (1-factor) * ocp.config.stagesList[1].hstart)
                    tmp_max = min(ocp.config.stagesList[1].hubound,
                                  (1+factor) * ocp.config.stagesList[1].hstart)
                    ocp.config.stagesList[1].hstart = tmp_low + np.random.rand() * (tmp_max-tmp_low)
                    
                    tmp_low = max(ocp.config.stagesList[2].hlbound,
                                  (1-factor) * ocp.config.stagesList[2].hstart)
                    tmp_max = min(ocp.config.stagesList[2].hubound,
                                  (1+factor) * ocp.config.stagesList[2].hstart)
                    ocp.config.stagesList[2].hstart = tmp_low + np.random.rand() * (tmp_max-tmp_low)
                    
                        
                    if optimize_volumeFlowUsePhase:
                        tmp_low = max(ocp.config.plbound[6],
                                      (1-factor) * ocp.config.pstart[6])
                        tmp_max = min(ocp.config.pubound[6],
                                      (1+factor) * ocp.config.pstart[6])
                        ocp.config.pstart[6] = tmp_low + np.random.rand() * (tmp_max-tmp_low)
                        
                     
                    # Design parameters
                    #                            
                    if optimize_scalesEvapCond:
                        tmp_low = max(ocp.config.plbound[8],
                                      (1-factor) * ocp.config.pstart[8])
                        tmp_max = min(ocp.config.pubound[8],
                                      (1+factor) * ocp.config.pstart[8])
                        ocp.config.pstart[8] = tmp_low + np.random.rand() * (tmp_max-tmp_low)
                            
                        tmp_low = max(ocp.config.plbound[9],
                                      (1-factor) * ocp.config.pstart[9])
                        tmp_max = min(ocp.config.pubound[9],
                                      (1+factor) * ocp.config.pstart[9])
                        ocp.config.pstart[9] = tmp_low + np.random.rand() * (tmp_max-tmp_low)
                            
                    if optimize_adsorberDesign:
                        tmp_low = max(ocp.config.plbound[11],
                                      (1-factor) * ocp.config.pstart[11])
                        tmp_max = min(ocp.config.pubound[11],
                                      (1+factor) * ocp.config.pstart[11])
                        ocp.config.pstart[11] = tmp_low + np.random.rand() * (tmp_max-tmp_low)
                            
                        tmp_low = max(ocp.config.plbound[12],
                                      (1-factor) * ocp.config.pstart[12])
                        tmp_max = min(ocp.config.pubound[12],
                                      (1+factor) * ocp.config.pstart[12])
                        ocp.config.pstart[12] = tmp_low + np.random.rand() * (tmp_max-tmp_low)
                            
                        tmp_low = max(ocp.config.plbound[13],
                                      (1-factor) * ocp.config.pstart[13])
                        tmp_max = min(ocp.config.pubound[13],
                                      (1+factor) * ocp.config.pstart[13])
                        ocp.config.pstart[13] = tmp_low + np.random.rand() * (tmp_max-tmp_low)
                            
                    
                elif use_extrapolate_start and ind > 1 and COUNT_ROPT == 0:
                    # Control variables
                    #
                    if costFunction_COP:
                        tmp_cop = df_results['COP'].tolist()[ind-2:ind]
                        
                    elif costFunction_COP_ex:
                        tmp_cop = df_results['COP_ex'].tolist()[ind-2:ind]
                        
                        
                    tmp_fit = \
                        np.poly1d(np.polyfit(tmp_cop, 
                                             df_results['tau_ph_predes'].tolist()[ind-2:ind], 1))
                    ocp.config.stagesList[0].hstart = \
                        min(ocp.config.stagesList[0].hubound,
                            max(tmp_fit(val), ocp.config.stagesList[0].hlbound))
                                            
                    tmp_fit = \
                        np.poly1d(np.polyfit(tmp_cop, 
                                             df_results['tau_use_des'].tolist()[ind-2:ind], 1))
                    ocp.config.stagesList[1].hstart = \
                        min(ocp.config.stagesList[1].hubound,
                            max(tmp_fit(val), ocp.config.stagesList[1].hlbound))
                                            
                    tmp_fit = \
                        np.poly1d(np.polyfit(tmp_cop, 
                                             df_results['tau_rec1'].tolist()[ind-2:ind], 1))
                    ocp.config.stagesList[2].hstart = \
                        min(ocp.config.stagesList[2].hubound,
                            max(tmp_fit(val), max(1, ocp.config.stagesList[2].hlbound)))
                        
                    if optimize_volumeFlowUsePhase:
                        tmp_fit = \
                            np.poly1d(np.polyfit(tmp_cop, 
                                                 df_results['V_flow_ads'].tolist()[ind-2:ind], 1))
                        ocp.config.pstart[6] = \
                            min(ocp.config.pubound[6],
                                max(tmp_fit(val), ocp.config.plbound[6]))
                            
                    # Design paramters
                    #
                    if optimize_scalesEvapCond:
                        tmp_fit = \
                            np.poly1d(np.polyfit(tmp_cop, 
                                                 df_results['scale_evp'].tolist()[ind-2:ind], 1))
                        ocp.config.pstart[8] = \
                            min(ocp.config.pubound[8],
                                max(tmp_fit(val), ocp.config.plbound[8]))
                            
                        tmp_fit = \
                            np.poly1d(np.polyfit(tmp_cop, 
                                                 df_results['scale_cond'].tolist()[ind-2:ind], 1))
                        ocp.config.pstart[9] = \
                            min(ocp.config.pubound[9],
                                max(tmp_fit(val), ocp.config.plbound[9]))
                            
                    if optimize_adsorberDesign:
                        tmp_fit = \
                            np.poly1d(np.polyfit(tmp_cop, 
                                                 df_results['n_fin'].tolist()[ind-2:ind], 1))
                        ocp.config.pstart[11] = \
                            min(ocp.config.pubound[11],
                                max(tmp_fit(val), ocp.config.plbound[11]))
                            
                        tmp_fit = \
                            np.poly1d(np.polyfit(tmp_cop, 
                                                 df_results['t_fin'].tolist()[ind-2:ind], 1))
                        ocp.config.pstart[12] = \
                            min(ocp.config.pubound[12],
                                max(tmp_fit(val), ocp.config.plbound[12]))
                            
                        tmp_fit = \
                            np.poly1d(np.polyfit(tmp_cop, 
                                                 df_results['h_fin'].tolist()[ind-2:ind], 1))
                        ocp.config.pstart[13] = \
                            min(ocp.config.pubound[13],
                                max(tmp_fit(val), ocp.config.plbound[13]))
                
                # Solve optimization problem
                #
                results = ocp.solve(writeDAT=True, 
                                    writeCPP=False, 
                                    compileCPP=False)
                
                COUNT_ROPT += 1
                STATUS = \
                    pd.read_excel("result.xlsx", 
                                  sheet_name="statistics")["sstatus"].to_list()[0]
                        
        # Calculate phase times
        #
        tau_ph_predes = results.time[1][0]
        tau_use_des = results.time[2+stages_use][0] - results.time[2][0]    
        tau_rec1 = results.time[4+stages_use][0] - results.time[3+stages_use][0]
        tau_predes_ph = tau_ph_predes
        tau_des_use = tau_use_des
        tau_rec2 = tau_rec1
        
        tau = tau_ph_predes + tau_use_des + tau_rec1 + tau_predes_ph + tau_des_use + tau_rec2
        
        # Calculate KPIs
        #
        COP_min = val
        
        COP = -(results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+22)]+ \
                results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+23)]) / \
               (results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+10)] + \
                results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+14)] + \
                results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+16)])
        COP_ex = -(results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+25)]+\
                   results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+27)]) / \
                  (results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+18)] + \
                   results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+24)] + \
                   results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+26)])
        SHP_sor = results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+28)] / \
                  (tau_ph_predes+tau_use_des+tau_rec1)
        SHP_sor_ads = results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+29)] / \
                      (tau_ph_predes+tau_use_des+tau_rec1)   
        SHP_sor_ads_evp_cond = results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+30)] / \
                               (tau_ph_predes+tau_use_des+tau_rec1)
                               
        # Get volume flow rates
        #
        if optimize_volumeFlowUsePhase:
            V_flow_evap = p0[4]
            V_flow_cond = p0[5]
            V_flow_ads = results.p[0]
            V_flow_des = p0[7]
        else:
            V_flow_evap = p0[4]
            V_flow_cond = p0[5]
            V_flow_ads = p0[6]
            V_flow_des = p0[7]
        
        # Get scaling
        #
        if optimize_volumeFlowUsePhase and optimize_scalesEvapCond:
            scale_evap = results.p[1]
            scale_cond = results.p[2]
        elif optimize_scalesEvapCond:
            scale_evap = results.p[0]
            scale_cond = results.p[1]        
        else:
            scale_evap = p0[8]
            scale_cond = p0[9]     
        
        # Get adsorber desing
        #
        if optimize_volumeFlowUsePhase and optimize_scalesEvapCond and optimize_adsorberDesign:
            n_fin = results.p[3]
            t_fin = results.p[4]
            h_fin = results.p[5]
        elif optimize_volumeFlowUsePhase and optimize_adsorberDesign:
            n_fin = results.p[1]
            t_fin = results.p[2]
            h_fin = results.p[3]        
        elif optimize_scalesEvapCond and optimize_adsorberDesign:
            n_fin = results.p[2]
            t_fin = results.p[3]
            h_fin = results.p[4]        
        elif optimize_adsorberDesign:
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
        df_results.loc[ind, 'V_flow_des'] = V_flow_des
        df_results.loc[ind, 'V_flow_evp'] = V_flow_evap
        df_results.loc[ind, 'n_fin'] = n_fin
        df_results.loc[ind, 't_fin'] = t_fin
        df_results.loc[ind, 'h_fin'] = h_fin
        df_results.loc[ind, 'scale_cond'] = scale_cond
        df_results.loc[ind, 'scale_evp'] = scale_evap
        df_results.loc[ind, 'tau'] = tau
        df_results.loc[ind, 'tau_ph_predes'] = tau_ph_predes        
        df_results.loc[ind, 'tau_use_des'] = tau_use_des 
        df_results.loc[ind, 'tau_rec1'] = tau_rec1
        df_results.loc[ind, 'tau_predes_ph'] = tau_predes_ph                
        df_results.loc[ind, 'tau_des_use'] = tau_des_use 
        df_results.loc[ind, 'tau_rec2'] = tau_rec2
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
        
        shutil.copy(os.path.realpath(os.path.join('.', 'result.xlsx')),
                    os.path.realpath(os.path.join('.', str(round(ind,2)) + '_result__' + str(round(val,4)) + '.xlsx')))
                
        # Print main results
        #
        print('\nXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX')
        print('Tiefe Temperatur: ' + str(T_low-273.15) + ' °C.')
        print('Mittlere Temperatur: ' + str(T_med-273.15) + ' °C.')
        print('Hohe Temperatur: ' + str(T_high-273.15) + ' °C.')
            
        print('\nVolumenstrom Kondensator: ' + str(V_flow_cond*60*1000) + ' l/min.')
        print('Volumenstrom Adsorption: ' + str(V_flow_ads*60*1000) + ' l/min.')
        print('Volumenstrom Desorption: ' + str(V_flow_des*60*1000) + ' l/min.')
        print('Volumenstrom Verdampfer: ' + str(V_flow_evap*60*1000) + ' l/min.')
        
        print('\nFinnenanzahl: ' + str(n_fin) + '.')
        print('Finnendicke: ' + str(t_fin*1000) + ' mm.')
        print('Finnenlänge: ' + str(h_fin*1000) + ' mm.')
        
        print('\nSkalierung Kondensator: ' + str(scale_cond))
        print('Skalierung Verdampfer: ' + str(scale_evap))
            
        print('\nAufheizzeit & Vordesorption: ' + str(tau_ph_predes) + ' s.')    
        print('Nutzzeit & Desorptionszeit: ' + str(tau_use_des) + ' s.')
        print('Recoveryphase 1: ' + str(tau_rec1) + ' s.')
        print('Vordesorptionszeit & Aufheizzeit: ' + str(tau_predes_ph) + ' s.')
        print('Desorptionszeit & Nutzzeit: ' + str(tau_des_use) + ' s.')
        print('Recoveryphase 2: ' + str(tau_rec2) + ' s.')
        print('Zykluszeit: ' + str(tau) + ' s.')  
        
        print('\nCOP: ' + str(COP) + ' J/J.')
        print('COP_ex: ' + str(COP_ex) + ' J/J.')
        print('SHP_sor: ' + str(SHP_sor) + ' W/kg.')
        print('SHP_sor_ads_evp_cond: ' + str(SHP_sor_ads_evp_cond) + ' W/kg.')
        print('XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX\n')

# %% Remove data not needed
#
for name_dict in ['binaries', 'DAT', 'documentation', 'SRC']:
    try:
        shutil.rmtree(os.path.realpath(os.path.join('.', name_dict)))
    except OSError as e:
        print("Error: %s - %s." % (e.filename, e.strerror))

for name_file in ['modelDescription.xml', 'HMR_SG123_5_5_10.cpp']:
    try:
        os.remove(os.path.realpath(os.path.join('.', name_file)))
    except OSError as e:
        print("Error: %s - %s." % (e.filename, e.strerror))
        