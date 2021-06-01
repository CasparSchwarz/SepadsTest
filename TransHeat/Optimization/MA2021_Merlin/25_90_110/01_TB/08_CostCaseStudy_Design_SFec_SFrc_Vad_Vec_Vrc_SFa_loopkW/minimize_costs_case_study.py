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

optimize_scaleAds = True
optimize_scalesEvapCond = True
optimize_scalesCondCooler = True

optimize_speedCondCooler = True
optimize_volumeFlowAds = True   
optimize_volumeFlowDes = True 
optimize_volumeFlowEvap = True
optimize_volumeFlowCond = True 

# Minimum COP/COPex/EER required
#
ensure_COP_EER_min = False
cop_eer_min = 0.3

# Minimum Q_flow_avg_use required
#
ensure_Q_flow_avg_use = True
Q_flow_min = 500

# Pareto frontier
#
optimize_pareto_frontier = False
loop_economic = True
pareto_cop_min = 500
pareto_cop_max = 50000
pareto_cop_max_optimized = 50000

pareto_distance = 50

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

use_extrapolate_start = False

use_scale_start = True

# Cost functions
#
costFunction_eta_ex = False

costFunction_COP = False
costFunction_COP_ex = False

costFunction_EER = False

costFunction_SHP_sor = False
costFunction_SHP_sor_ads_evp_cond = False

constFunction_I = True

c_scale = 73751
stages_use = 1

tau_max_use_des = 3000
tau_max_heating_predes = 500

k_tol = 1e-7

# Use start values for single optimization
#
use_start_values = False
path_start_values = os.path.realpath(os.path.join('.',
                                                  'result.xlsx'))

# Name of FMU
#
name = 'System_TB_SG123_5_5_5'
no_dis_evap = 5
no_dis_cond = 5
no_dis_ads = 5


#%% Setup defining the economic analysis
#
# Case Study
#
ir = 0.05   # Invest rate
inf = 0.03  # Inflation rate
life = 25   # Life time in a

an_costs = (ir - inf) / (1 - (1 + ir - inf) ** (-life))     # Anualization factor

tau_fl = 2000   # Full load hours per year in h/a

k_el = 0.15     # 15 ct/kWH
k_peak = 50     # Peak electricity price in Euro / kW / a --> Backup if heat is provided via backup boiler

# System components
#
pi = np.pi                      # Core tube of adsorber heat exchanger
n_tube = 10                     # Core tube of adsorber heat exchanger
d_outer = (8.88+2*0.32)/1000    # Core tube of adsorber heat exchanger
l_tube_wFins = 0.475            # Unscaled length of adsorber heat exchanger

A_hx_evp_us = 0.128595          # Unscaled heat exchanger area of evaporator
A_hx_con_us = 0.14294           # Unscaled heat exchanger area of condenser

# Investment costs
#
A_hxOuter = str(n_tube*pi*d_outer) + '*(p11*' + str(l_tube_wFins) + '-p14*p15)'                                 # Heat exchanger area due to fins
A_fin = str(n_tube*2) + '*(p14-1)*(pow(2*p16+' + str(d_outer) + ',2)-' + str(pi/4) + '*' + str(d_outer**2) +')' # Heat exchanger area due to core tubes
A_hx_ads = A_hxOuter + ' + ' + A_fin    # Adsorber heat exchanger area
A_hx_evp = 'p9*' + str(A_hx_evp_us)     # Evaporator heat exchanger area
A_hx_con = 'p10*' + str(A_hx_con_us)    # Condenser heat exchanger area

factor_vacuum_valves = 1.5              # Factor to account for vacuum vessels and valves
factor_installation_etc = 1.3           # Factor to accout for design, transporation, installation, and auxillaries

constr_I0_hx_ads = str(factor_vacuum_valves) + '* 2 * 350 * pow(' + A_hx_ads + '/3.43, 0.6)'    # Investment costs of adsorber heat exchanger: factor (i.e., 50%) to account for vacuum vessels and vacuum valves
constr_I0_hx_evp = str(factor_vacuum_valves) + '* 350 * pow(' + A_hx_evp + '/3.43, 0.6)'        # Investment costs of evaporator heat exchanger: factor (i.e., 50%) to account for vacuum vessels and vacuum valves
constr_I0_hx_cond = str(factor_vacuum_valves) + '* 604 * pow(' + A_hx_con + '/3.43, 0.6)'       # Investment costs of condenser heat exchanger: factor (i.e., 50%) to account for vacuum vessels and vacuum valves

constr_I0_recCool = '1*(2638 + 46.8 / 1000 * (-x49) / (*ts))'                                   # Investment costs of recooler depending on average cooling load

constr_I0_pump_ads = '508*pow(x68 / 370 / (*ts / 2), 0.3)'                                      # Investment costs of adsorber pump: Adsorption time equals desorption time, neglect pre-heating and pre-desorptiom times; ads&des for average
constr_I0_pump_des = '508*pow(x69 / 370 / (*ts / 2), 0.3)'                                      # Investment costs of adsorber pump: Adsorption time equals desorption time, neglect pre-heating and pre-desorptiom times; ads&des for average
constr_I0_pump_evp = '305*pow(x66 / 370 / *ts, 0.3)'                                            # Investment costs of evaporator pump
constr_I0_pump_con = '305*pow((x67+x70)/2 / 370 / *ts, 0.3)'                                    # Investment costs of condenser pump: Only in model to pumps (i.e., recooler and condenser); one in reality; same size

constr_I0 = str(factor_installation_etc*an_costs) + ' * (' +\
            constr_I0_hx_ads + ' + ' +\
            constr_I0_hx_evp + ' + ' +\
            constr_I0_hx_cond + ' + ' +\
            constr_I0_recCool + ' + ' +\
            constr_I0_pump_ads + ' + ' +\
            constr_I0_pump_des + ' + ' +\
            constr_I0_pump_evp + ' + ' +\
            constr_I0_pump_con + ')'                                                            # Overall investment costs: factor (i.e., 30%) for design, transporation, installation, and maintance

# Operational costs
#
P_el_open = 10          # Power consumption for activated valve between adsorber and condenser or evaporator
P_el_activate = 20      # Power consumption to activat valve between adsorber and condenser or evaporator, duration 1 s

constr_Iop_recCool = str(k_el*tau_fl+k_peak) + ' * x70 / (*ts)'             # Operation costs of condenser recooler

constr_Iop_pump_ads = str(k_el*tau_fl+k_peak) + ' * x68 / (*ts)'            # Operation costs of adsorber pump 1
constr_Iop_pump_des = str(k_el*tau_fl+k_peak) + ' * x69 / (*ts)'            # Operation costs of adsorber pump 2
constr_Iop_pump_evp = str(k_el*tau_fl+k_peak) + ' * x66 / (*ts)'            # Operation costs of evaporator pump
constr_Iop_pump_con = str(k_el*tau_fl+k_peak) + ' * (x67+x70) / (*ts)'      # Operation costs of condenser pump

constr_Iop_valves = str(k_el*tau_fl+k_peak) + \
                    '* (4 * ' + str(P_el_activate) + ' * 1 + 4 * ' + \
                    str(P_el_open) + '* *ts) / (*ts)'                       # Operation costs of vacuum vales

constr_Iop_main = '0.015 * (' + constr_I0 + ')'

constr_Iop = constr_Iop_recCool + ' + ' +\
             constr_Iop_pump_ads + ' + ' +\
             constr_Iop_pump_des + ' + ' +\
             constr_Iop_pump_evp + ' + ' +\
             constr_Iop_pump_con + ' + ' +\
             constr_Iop_valves + ' + ' +\
             constr_Iop_main                                                # Overall operating costs

# Overall costs
#
constr_I = constr_I0 + ' + ' + constr_Iop                                   # Total costs

# Function, calculating and printing economic results
#
def calc_print_economic_values(results,
                               sf_evap, sf_cond, sf_ads, scale_rec,
                               n_fin, t_fin, h_fin):    
    # Investment costs
    #
    A_hxOuter = n_tube*pi*d_outer*(sf_ads*l_tube_wFins-n_fin*t_fin)     # Heat exchanger area due to fins
    A_fin = n_tube*2*(n_fin-1)*((2*h_fin+d_outer)**2-pi/4*d_outer**2)   # Heat exchanger area due to core tubes
    A_hx_ads = A_hxOuter+ A_fin                                         # Adsorber heat exchanger area
    A_hx_evp = sf_evap*A_hx_evp_us                                      # Evaporator heat exchanger area
    A_hx_con = sf_cond*A_hx_con_us                                      # Condenser heat exchanger area
    
    constr_I0_hx_ads = (factor_vacuum_valves) * 2 * 350 * (A_hx_ads/3.43) **(0.6)                   # Investment costs of adsorber heat exchanger: factor (i.e., 50%) to account for vacuum vessels and vacuum valves
    constr_I0_hx_evp = (factor_vacuum_valves) * 350 * (A_hx_evp/3.43) **(0.6)                       # Investment costs of evaporator heat exchanger: factor (i.e., 50%) to account for vacuum vessels and vacuum valves
    constr_I0_hx_cond = (factor_vacuum_valves) * 350 * (A_hx_con/3.43) **(0.6)                      # Investment costs of condenser heat exchanger: factor (i.e., 50%) to account for vacuum vessels and vacuum valves
    
    constr_I0_recCool = 1 * (2638 + 46.8 / 1000 * (-results.sd[-1][49]) / (tau/2))                  # Investment costs of recooler depending on average cooling load
    
    constr_I0_pump_ads = 508 * ((results.sd[-1][68] / (tau/4))/370) **(0.3)                         # Investment costs of adsorber pump: Adsorption time equals desorption time, neglect pre-heating and pre-desorptiom times; ads&des for average
    constr_I0_pump_des = 508 * ((results.sd[-1][69] / (tau/4))/370) **(0.3)                         # Investment costs of adsorber pump: Adsorption time equals desorption time, neglect pre-heating and pre-desorptiom times; ads&des for average
    constr_I0_pump_evp = 305 * ((results.sd[-1][66] / (tau/2))/370) **(0.3)                         # Investment costs of evaporator pump
    constr_I0_pump_con = 305 * (((results.sd[-1][67]+results.sd[-1][70])/2 / (tau/2))/370) **(0.3)  # Investment costs of condenser pump: Only in model to pumps (i.e., recooler and condenser); one in reality; same size
    
    constr_I0 = factor_installation_etc*an_costs * (\
                constr_I0_hx_ads+\
                constr_I0_hx_evp+\
                constr_I0_hx_cond+\
                constr_I0_recCool+\
                constr_I0_pump_ads+\
                constr_I0_pump_des+\
                constr_I0_pump_evp+\
                constr_I0_pump_con)                                                                 # Overall investment costs: factor (i.e., 30%) for design, transporation, installation, and maintance
    
    # Operational costs
    #    
    constr_Iop_recCool = (k_el*tau_fl+k_peak) * results.sd[-1][70] / tau   # Operation costs of condenser recooler
    
    constr_Iop_pump_ads = (k_el*tau_fl+k_peak) * results.sd[-1][68] / tau  # Operation costs of adsorber pump 1
    constr_Iop_pump_des = (k_el*tau_fl+k_peak) * results.sd[-1][69] / tau  # Operation costs of adsorber pump 2
    constr_Iop_pump_evp = (k_el*tau_fl+k_peak) * results.sd[-1][66] / tau  # Operation costs of evaporator pump
    constr_Iop_pump_con = (k_el*tau_fl+k_peak) * (results.sd[-1][67]+results.sd[-1][70]) / tau  # Operation costs of condenser pump
    
    constr_Iop_valves = (k_el*tau_fl+k_peak)* (4 * P_el_activate * 1 + 4 * P_el_open * tau/2) / tau # Operation costs of vacuum vales
    
    constr_Iop_maint = 0.015 * constr_I0            # Operation costs for maintaince
    
    constr_Iop = constr_Iop_recCool+\
                 constr_Iop_pump_ads+\
                 constr_Iop_pump_des+\
                 constr_Iop_pump_evp+\
                 constr_Iop_pump_con+\
                 constr_Iop_valves+\
                 constr_Iop_maint                   # Overall operating costs
        
    # Return results
    #
    return constr_I0, constr_Iop


#%% Setup
#
ocp = momu.OptimalControlProblem()
ocp.loadFMU(os.path.realpath(os.path.join('..',
                                          '..',
                                          '..',
                                          'FMUs',
                                          name+'.fmu')))

#Found input variables:
#
#u0:  activateAdsorberVolumeFlow_ads1
#u1:  openEvaporator_ads1
#u2:  openCondenser_ads1
#u3:  T_input_ads1
#u4:  activateAdsorberVolumeFlow_ads2
#u5:  openEvaporator_ads2
#u6:  openCondenser_ads2
#u7:  T_input_ads2
#
#Found parameters:
#
#p0:  COP_min
#p1:  T_low
#p2:  T_med
#p3:  T_hot
#p4:  V_flow_evap
#p5:  V_flow_cond
#p6:  V_flow_ads
#p7:  V_flow_des
#p8:  V_flow_rel_condRecooler
#p9:  scale_evap
#p10:  scale_cond
#p11:  scale_ads
#p12:  scale_condCooler
#p13:  use_LanzerathAdsorber
#p14:  n_fin_outer
#p15:  t_fin_outer
#p16:  h_fin_outer
#p17:  alphaA_evp
#p18:  alphaA_cond
#p19:  D_des
#p20:  D_ads
#p21:  eta_pump
#p22:  eta_pump_drive
#p23:  Q_flow_min
#p24:  geometryModel.n_tube
#p25:  geometryModel.d_inner
#p26:  geometryModel.t_wall
#p27:  geometryModel.rho_hx
#p28:  geometryModel.lambda_hx
#p29:  geometryModel.rho_bulk
#p30:  geometryModel.d_sorbent
#p31:  geometryModel.alpha
#p32:  AdHT.evaporator.heatExchangerTubes.heatTransferCoefficient_tubeSide[1].SiederTateConstant
#p33:  AdHT.evaporator.heatExchangerTubes.heatTransferCoefficient_tubeSide[2].SiederTateConstant
#p34:  AdHT.evaporator.heatExchangerTubes.heatTransferCoefficient_tubeSide[3].SiederTateConstant
#p35:  AdHT.evaporator.heatExchangerTubes.heatTransferCoefficient_tubeSide[4].SiederTateConstant
#p36:  AdHT.evaporator.heatExchangerTubes.heatTransferCoefficient_tubeSide[5].SiederTateConstant
#p37:  AdHT.evaporator.phaseSeperator.stateProperties.interpolateTransportProperties
#p38:  AdHT.condenser.heatExchangerTubes.heatTransferCoefficient_tubeSide[1].coilDiameter
#p39:  AdHT.condenser.heatExchangerTubes.heatTransferCoefficient_tubeSide[2].coilDiameter
#p40:  AdHT.condenser.heatExchangerTubes.heatTransferCoefficient_tubeSide[3].coilDiameter
#p41:  AdHT.condenser.heatExchangerTubes.heatTransferCoefficient_tubeSide[4].coilDiameter
#p42:  AdHT.condenser.heatExchangerTubes.heatTransferCoefficient_tubeSide[5].coilDiameter
#p43:  AdHT.condenser.phaseSeperator.stateProperties.interpolateTransportProperties
#p44:  condenserCooler.p_air
#
#Found differential states:
#
#x0:  AdHT.evaporator.heatExchangerTubes.wallCells[1].T
#x1:  AdHT.evaporator.heatExchangerTubes.wallCells[2].T
#x2:  AdHT.evaporator.heatExchangerTubes.wallCells[3].T
#x3:  AdHT.evaporator.heatExchangerTubes.wallCells[4].T
#x4:  AdHT.evaporator.heatExchangerTubes.wallCells[5].T
#x5:  AdHT.evaporator.heatExchangerTubes.liquidCellls[1].T
#x6:  AdHT.evaporator.heatExchangerTubes.liquidCellls[2].T
#x7:  AdHT.evaporator.heatExchangerTubes.liquidCellls[3].T
#x8:  AdHT.evaporator.heatExchangerTubes.liquidCellls[4].T
#x9:  AdHT.evaporator.heatExchangerTubes.liquidCellls[5].T
#x10:  AdHT.evaporator.phaseSeperator.T
#x11:  AdHT.evaporator.phaseSeperator.rho
#x12:  AdHT.condenser.heatExchangerTubes.wallCells[1].T
#x13:  AdHT.condenser.heatExchangerTubes.wallCells[2].T
#x14:  AdHT.condenser.heatExchangerTubes.wallCells[3].T
#x15:  AdHT.condenser.heatExchangerTubes.wallCells[4].T
#x16:  AdHT.condenser.heatExchangerTubes.wallCells[5].T
#x17:  AdHT.condenser.heatExchangerTubes.liquidCellls[1].T
#x18:  AdHT.condenser.heatExchangerTubes.liquidCellls[2].T
#x19:  AdHT.condenser.heatExchangerTubes.liquidCellls[3].T
#x20:  AdHT.condenser.heatExchangerTubes.liquidCellls[4].T
#x21:  AdHT.condenser.heatExchangerTubes.liquidCellls[5].T
#x22:  AdHT.condenser.phaseSeperator.T
#x23:  AdHT.condenser.phaseSeperator.rho
#x24:  AdHT.adsorberBedOne.liquidHeatExchanger.wallCells[1].T
#x25:  AdHT.adsorberBedOne.liquidHeatExchanger.wallCells[2].T
#x26:  AdHT.adsorberBedOne.liquidHeatExchanger.wallCells[3].T
#x27:  AdHT.adsorberBedOne.liquidHeatExchanger.wallCells[4].T
#x28:  AdHT.adsorberBedOne.liquidHeatExchanger.wallCells[5].T
#x29:  AdHT.adsorberBedOne.liquidHeatExchanger.liquidCellls[1].T
#x30:  AdHT.adsorberBedOne.liquidHeatExchanger.liquidCellls[2].T
#x31:  AdHT.adsorberBedOne.liquidHeatExchanger.liquidCellls[3].T
#x32:  AdHT.adsorberBedOne.liquidHeatExchanger.liquidCellls[4].T
#x33:  AdHT.adsorberBedOne.liquidHeatExchanger.liquidCellls[5].T
#x34:  AdHT.adsorberBedOne.WPairCell[1].T
#x35:  AdHT.adsorberBedOne.WPairCell[1].x
#x36:  AdHT.adsorberBedTwo.liquidHeatExchanger.wallCells[1].T
#x37:  AdHT.adsorberBedTwo.liquidHeatExchanger.wallCells[2].T
#x38:  AdHT.adsorberBedTwo.liquidHeatExchanger.wallCells[3].T
#x39:  AdHT.adsorberBedTwo.liquidHeatExchanger.wallCells[4].T
#x40:  AdHT.adsorberBedTwo.liquidHeatExchanger.wallCells[5].T
#x41:  AdHT.adsorberBedTwo.liquidHeatExchanger.liquidCellls[1].T
#x42:  AdHT.adsorberBedTwo.liquidHeatExchanger.liquidCellls[2].T
#x43:  AdHT.adsorberBedTwo.liquidHeatExchanger.liquidCellls[3].T
#x44:  AdHT.adsorberBedTwo.liquidHeatExchanger.liquidCellls[4].T
#x45:  AdHT.adsorberBedTwo.liquidHeatExchanger.liquidCellls[5].T
#x46:  AdHT.adsorberBedTwo.WPairCell[1].T
#x47:  AdHT.adsorberBedTwo.WPairCell[1].x
#x48:  AdHT.summary.Q_E
#x49:  AdHT.summary.Q_C
#x50:  AdHT.summary.Q_A1
#x51:  AdHT.summary.Q_A2
#x52:  AdHT.summary.Q_A_ads1_input
#x53:  AdHT.summary.Q_A_ads1_output
#x54:  AdHT.summary.Q_A_ads2_input
#x55:  AdHT.summary.Q_A_ads2_output
#x56:  E_E
#x57:  E_C
#x58:  E_A2
#x59:  E_A1
#x60:  Q_A_use1
#x61:  Q_A_use2
#x62:  E_A_input1
#x63:  E_A_use1
#x64:  E_A_input2
#x65:  E_A_use2
#x66:  W_el_pumpEvap
#x67:  W_el_pumpCond
#x68:  W_el_pumpAds1
#x69:  W_el_pumpAds2
#x70:  W_el_pumpCooler
#x71:  W_el_cooler
#x72:  Q_A_SHP_sor
#x73:  Q_A_SHP_sor_ads
#x74:  Q_A_SHP_sor_ads_evp_cond
#
#Found output variables:
#
#y0:  CPUtime
#y1:  EventCounter


# %% State variables
#
x0=np.ones(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+35)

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

x0[2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+8:2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+35] = 0      # Energien
     

xLB=np.ones(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+35)

xLB[0:no_dis_evap] = max(T_med-50,274.15)               # Wandtemperatur Verdampfer
xLB[no_dis_evap:2*no_dis_evap] = max(T_med-50,274.15)   # Fluidtemperatur Verdampfer
xLB[2*no_dis_evap] = max(T_med-50,274.15)               # VLE-Temperatur Verdampfer
xLB[2*no_dis_evap+1] = 25                               # VLE-Dichte Verdampfer

xLB[2*no_dis_evap+2:2*no_dis_evap+no_dis_cond+2] = max(T_low-50,274.15)                 # Wandtemperatur Kondensator
xLB[2*no_dis_evap+no_dis_cond+2:2*no_dis_evap+2*no_dis_cond+2] = max(T_low-50,274.15)   # Fluidtemperatur Kondensator
xLB[2*no_dis_evap+2*no_dis_cond+2] = max(T_low-50,274.15)                               # VLE-Temperatur Kondensator
xLB[2*no_dis_evap+2*no_dis_cond+3] = 75                                                 # VLE-Dichte Kondensator

xLB[2*no_dis_evap+2*no_dis_cond+4:2*no_dis_evap+2*no_dis_cond+no_dis_ads+4] = max(T_med-50,274.15)              # Wandtemperatur Adsorber 1
xLB[2*no_dis_evap+2*no_dis_cond+no_dis_ads+4:2*no_dis_evap+2*no_dis_cond+2*no_dis_ads+4] = max(T_med-50,274.15) # Fluidtemperatur Adsorber 1
xLB[2*no_dis_evap+2*no_dis_cond+2*no_dis_ads+4] = max(T_med-50,274.15)                                          # Sorbenstemperatur Adsorber 1
xLB[2*no_dis_evap+2*no_dis_cond+2*no_dis_ads+5] = 0.025                                                         # Beladung Adsorber 1

xLB[2*no_dis_evap+2*no_dis_cond+2*no_dis_ads+6:2*no_dis_evap+2*no_dis_cond+3*no_dis_ads+6] = max(T_med-50,274.15)   # Wandtemperatur Adsorber 2
xLB[2*no_dis_evap+2*no_dis_cond+3*no_dis_ads+6:2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+6] = max(T_med-50,274.15)   # Fluidtemperatur Adsorber 2
xLB[2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+6] = max(T_med-50,274.15)                                              # Sorbenstemperatur Adsorber 2
xLB[2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+7] = 0.025                                                             # Beladung Adsorber 2

xLB[2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+8:2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+35] = -1e20                 # Energien
     

xUB=np.ones(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+35)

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

xUB[2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+8:2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+35] = 1e20                  # Energien
   

xScale=np.ones(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+35)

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

xScale[2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+8:2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+35] = 2e5                # Energien
      

xFixed=np.zeros(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+35,dtype=bool)
xFixed[2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+8:2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+35] = 1                  # Energien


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
                      'V_flow_rel_condRecooler',
                      'scale_evap',
                      'scale_cond',
                      'scale_ads',
                      'scale_condCooler',
                      'use_LanzerathAdsorber',
                      'n_fin_outer',
                      't_fin_outer',
                      'h_fin_outer',
                      'eta_pump',
                      'eta_pump_drive',
                      'Q_flow_min'])

p0=np.array([cop_eer_min, 
             T_low, T_med, T_high, 
             3/60/1000, 1/60/1000, 2/60/1000, 2/60/1000, 0.5, 
             1.7, 1, 1, 0.03, 
             0, 190, 0.14/1000, 19/1000, 
             0.81, 0.88, 
             Q_flow_min])
pLB=np.array([0, 
              T_low, T_med, T_high, 
              0.1/60/1000, 0.1/60/1000, 0.1/60/1000, 0.1/60/1000, 0.01, 
              0.05, 0.05, 0.05, 0.001, 
              0, 150, 0.12/1000, 1/1000, 
              0.01, 0.01, 
              0])
pUB=np.array([1, 
              T_low, T_med, T_high, 
              15/60/1000, 15/60/1000, 15/60/1000, 15/60/1000, 1, 
              250, 250, 250, 50, 
              1, 475, 1/1000, 30/1000, 
              1, 1, 500000])
pScale=np.array([0.5, 
                 T_low, T_med, T_high, 
                 3/60/1000, 1/60/1000, 2/60/1000, 2/60/1000, 0.5, 
                 1.7, 1, 1, 0.03, 
                 0, 190, 0.14/1000, 19/1000, 
                 1, 1, 
                 1000])

pFixed=np.zeros(20,dtype=bool)
pFixed[0:20] = 1

# Check kind of optimization problem
#
if optimize_volumeFlowEvap:
    pFixed[4] = 0
    
if optimize_volumeFlowCond:
    pFixed[5] = 0
    
if optimize_volumeFlowAds:
    pFixed[6] = 0

if optimize_volumeFlowDes:
    pFixed[7] = 0

if optimize_speedCondCooler:
    pFixed[8] = 0

if optimize_scalesEvapCond:
    pFixed[9] = 0
    pFixed[10] = 0

if optimize_scaleAds:
    pFixed[11] = 0

if optimize_scalesCondCooler:
    pFixed[12] = 0
    
if optimize_adsorberDesign:
    p0[13] = 0
    
    pFixed[14] = 0
    pFixed[15] = 0
    pFixed[16] = 0


# %% Inputs
# Inputs sind Adsorbervolumenstrom A1, Verdampferventil A1, 
#             Kondensatorventil A1, Adsorbereintrittstemperatur A1
#             Adsorbervolumenstrom A2, Verdampferventil A2, 
#             Kondensatorventil A2, Adsorbereintrittstemperatur A2
#
uLB=np.array([0, 0, 0, T_med, 0, 0, 0, T_med])
uUB=np.array([1, 1, 1, T_high, 1, 1, 1, T_high])
uFixed=np.ones(8)


# %% Stage 1 - Aufheizphase (A1) & Vordesorption (A2)
#
u0 = np.array([0, 1, 0, T_med, 
               0, 0, 1, T_med])
uScale = np.array([1, 1, 1, T_med, 
                   1, 1, 1, T_med])

ocp.setInitialValues(xInit=x0, xFixed=xFixed,
                     pInit=p0, pFixed=pFixed,
                     uInit=u0, uFixed=uFixed, stageIndex=0)

ocp.setLowerBounds(xBounds=xLB, pBounds=pLB, uBounds=uLB, stageIndex=0)
ocp.setUpperBounds(xBounds=xUB, pBounds=pUB, uBounds=uUB, stageIndex=0)
ocp.setScaleValues(xScale=xScale, pScale=pScale, cScale=c_scale, uScale=uScale, stageIndex=0)

ocp.setTimeHorizon(nmsi=1, hstart=350,
                   hlbound=5, hubound=tau_max_heating_predes,
                   hscale=350, hFixed=False, stageIndex=0)


# %% Stage 2 - Nutzphase (A1) & Desorption (A2)
#
ocp.addStage()

u1 = np.array([1, 1, 0, T_use_phase_inlet, 
               1, 0, 1, T_med])
uScale1 = np.array([1, 1, 1, T_use_phase_inlet, 
                    1, 1, 1, T_med])
xFixed1=np.zeros(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+35,dtype=bool)

ocp.setInitialValues(xInit=x0, xFixed=xFixed1,
                     pInit=p0, pFixed=pFixed,
                     uInit=u1, uFixed=uFixed, stageIndex=1)

ocp.setLowerBounds(xBounds=xLB, pBounds=pLB, uBounds=uLB, stageIndex=1)
ocp.setUpperBounds(xBounds=xUB, pBounds=pUB, uBounds=uUB, stageIndex=1)
ocp.setScaleValues(xScale=xScale, pScale=pScale, cScale=c_scale, uScale=uScale1, stageIndex=1)

ocp.setTimeHorizon(nmsi=stages_use, hstart=250,
                   hlbound=5, hubound=tau_max_use_des,
                   hscale=250, hFixed=False, stageIndex=1)

	   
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
css=np.zeros([2*no_dis_evap+2*no_dis_cond+4],dtype=int)
css[0:2*no_dis_evap+2*no_dis_cond+4]=np.linspace(0,2*no_dis_evap+2*no_dis_cond+3,num=2*no_dis_evap+2*no_dis_cond+4,dtype=int)
ocp.addCyclicSteadyStateConstraints(css)

# Startzustand Ads1 (Start Adsorption) = Endzustand Ads2 (Ende Desorption)
#
for ind_css in range(2*no_dis_evap+2*no_dis_cond+4, 2*no_dis_evap+2*no_dis_cond+2*no_dis_ads+6):
    ocp.addCoupledConstraint('x' + str(int(ind_css)) + '[0;s] = x' + 
                             str(int(ind_css+2*no_dis_ads+2)) + '[1;e]')
    

# Startzustand Ads2 (Start Desorption) = Endzustand Ads1 (Ende Adsorption)
#
for ind_css in range(2*no_dis_evap+2*no_dis_cond+4, 2*no_dis_evap+2*no_dis_cond+2*no_dis_ads+6):
    ocp.addCoupledConstraint('x' + str(int(ind_css)) + '[1;e] = x' + 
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
    ocp.addConstraint(constr='((0.475-p14*p15)/(p14-1))>=0.0009', shootingNode='s', stageIndex=0)

#################
# Aufheizphasen #
#################
#
# Sorbens- und Wand-Temperaturen müssen größer als T_Nutz sein
#
#--> Nur Aufheizung mit Adsorptionenthalpie!!!!!!! Sehr wichtig und absolut notwendig!
#    
ocp.addConstraint(constr='x'+str(int(2*no_dis_evap+2*no_dis_cond+no_dis_ads+3))+'>='+str(T_high), shootingNode='s', stageIndex=1)       # Letzte Wandzelle A1
ocp.addConstraint(constr='x'+str(int(2*no_dis_evap+2*no_dis_cond+2*no_dis_ads+3))+'>='+str(T_high), shootingNode='s', stageIndex=1)     # Letzte Fluidzelle A1
ocp.addConstraint(constr='x'+str(int(2*no_dis_evap+2*no_dis_cond+2*no_dis_ads+4))+'>='+str(T_high), shootingNode='s', stageIndex=1)     # Letzte Sorbenszelle A1
    
    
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
ocp.addConstraint(constr='x'+str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+5))+'>='+str(T_high), shootingNode='s', stageIndex=0)     # Letzte Fluidzelle A2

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

##########################
# Mindest-COP/COP_ex/EER #
##########################
#    
# Mindest-eta_ex, der erreicht werden muss
#
if (ensure_COP_EER_min or optimize_pareto_frontier) and costFunction_eta_ex:
    ocp.addConstraint(constr=\
                      '-(x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+23)) + \
                      '+x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+25)) + \
                      ')/(x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+16)) + \
                      '+x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+22)) + \
                      '+x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+24)) + \
                      '+x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+26)) + \
                      '+x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+27)) + \
                      '+x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+28)) + \
                      '+x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+29)) + \
                      '+x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+30)) + \
                      '+x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+31)) + \
                      ')>p0', shootingNode='e', stageIndex=1)
    
# Mindest-COP, der erreicht werden muss
#
if (ensure_COP_EER_min or optimize_pareto_frontier) and costFunction_COP:
    ocp.addConstraint(constr=\
                      '-(x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+20)) + \
                      '+x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+21)) + \
                      ')/(x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+8)) + \
                      '+x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+12)) + \
                      '+x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+14)) + \
                      ')>p0', shootingNode='e', stageIndex=1)
    
# Mindest-COP_ex, der erreicht werden muss
#
if (ensure_COP_EER_min or optimize_pareto_frontier) and costFunction_COP_ex:
    ocp.addConstraint(constr=\
                      '-(x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+23)) + \
                      '+x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+25)) + \
                      ')/(x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+16)) + \
                      '+x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+22)) + \
                      '+x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+24)) + \
                      ')>p0', shootingNode='e', stageIndex=1)

# Mindest-EER, der erreicht werden muss
#
if (ensure_COP_EER_min or optimize_pareto_frontier) and costFunction_EER:
    ocp.addConstraint(constr=\
                      '-(x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+20)) + \
                      '+x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+21)) + \
                      ')/(x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+26)) + \
                      '+x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+27)) + \
                      '+x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+28)) + \
                      '+x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+29)) + \
                      '+x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+30)) + \
                      '+x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+31)) + \
                      ')>p0', shootingNode='e', stageIndex=1)
    
##########################
# Mindest-Nutzwärmestrom #
##########################
#
# Insbesondere für Investiationskosten relevant (Use-Cases)
#
if ensure_Q_flow_avg_use:
    ocp.addConstraint(constr=\
                      '-(x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+20)) + \
                      '+x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+21)) + \
                      ')/ *ts>p19', shootingNode='e', stageIndex=1)

#################
# Cost function #
#################
#
# Maximize Exergy efficiency
#
if costFunction_eta_ex and not optimize_pareto_frontier:
    ocp.setCostFunction(mval  =\
                        '(x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+23)) + \
                        '+x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+25)) + \
                        ')/(x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+16)) + \
                        '+x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+22)) + \
                        '+x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+24)) + \
                        '+x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+26)) + \
                        '+x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+27)) + \
                        '+x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+28)) + \
                        '+x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+29)) + \
                        '+x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+30)) + \
                        '+x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+31)) + \
                        ')', stageIndex=1)
    
# Maximize Coefficient of Performance
#
if costFunction_COP and not optimize_pareto_frontier:
    ocp.setCostFunction(mval  =\
                        '(x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+20)) + \
                        '+x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+21)) + \
                        ')/(x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+8)) + \
                        '+x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+12)) + \
                        '+x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+14)) + \
                        ')', stageIndex=1) 
    
# Maximize Exergetic Coefficient of Performance
#
if costFunction_COP_ex and not optimize_pareto_frontier:
    ocp.setCostFunction(mval  = \
                        '(x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+23)) + \
                        '+x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+25)) + \
                        ')/(x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+16)) + \
                        '+x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+22)) + \
                        '+x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+24)) + \
                        ')', stageIndex=1)
    
# Maximize Energy Efficiency Ratio
#
if costFunction_EER and not optimize_pareto_frontier:
    ocp.setCostFunction(mval  =\
                        '(x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+20)) + \
                        '+x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+21)) + \
                        ')/(x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+26)) + \
                        '+x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+27)) + \
                        '+x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+28)) + \
                        '+x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+29)) + \
                        '+x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+30)) + \
                        '+x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+31)) + \
                        ')', stageIndex=1)
    
# Maximize Specific Heating Power normalized to sorbent
#
if costFunction_SHP_sor:
    ocp.setCostFunction(mval  = \
                        'x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+32)) + ' / *ts', 
                        stageIndex=1)
    
# Maximize Specific Heating Power normalized to sorbent, condenser, evaporator and adsorber masses
#
if costFunction_SHP_sor_ads_evp_cond:
    ocp.setCostFunction(mval  = \
                        'x' + str(int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+34)) + ' / *ts', 
                        stageIndex=1)                       # SHP_sor_ads_evp_cond Modelica
    
# Minimize costs (i.e., investment and operation)
#
if constFunction_I:
    ocp.setCostFunction(mval = constr_I, stageIndex=1)       # Total costs
    
    
#%% Optimisation
#
ocp.config.acc = k_tol
#ocp.config.itol = 1e-6
#ocp.config.nhtopy = 5
ocp.config.ftol = k_tol/100
ocp.config.qp_featol = k_tol/100

ocp.config.itmax = 500
ocp.config.qp_itmax = 10000
#ocp.config.rfac = 10
#ocp.config.qp_relax = 5

ocp.config.libcond = 'cond_std'    # Standard condensing method
#ocp.config.libcond = 'cond_min'    # Minimal condensing algorithm

ocp.config.libhessian = 'hess_limitedmemoryupdate'     # BFGS update with limited memory update
#ocp.config.libhessian = 'hess_update'                  # BFGS update
#ocp.config.libhessian = 'hess_finitediff'              # Exact computation
#ocp.config.libhessian = 'hess_gaussnewton'             # Gauss-Newton approximation
#ocp.config.libhessian = 'hess_gaussnewton_up'          # Updated Gauss-Newton approximation

ocp.config.libqps='qps_qpopt'
#
ocp.config.libsolve = 'solve_slse'         # Standard line search
#ocp.config.libsolve = 'solve_fullstep'     # full line search
#ocp.config.libsolve = 'solve_tbox'         # Boxstep trust region technique
#ocp.config.libsolve = 'solve_alf'          # Schittkowski augmented line search
#ocp.config.libsolve = 'solve_vmcwd'        # Line search with a watchdog technique
#ocp.config.libsolve = 'solve_wdog'         # Watchdog technique using Powell’s penalty function

# Correct CPP-file if necessary
#
highestStageIndex = 1
ocp.writeCPP()

if ((ensure_COP_EER_min or optimize_pareto_frontier) and costFunction_eta_ex) or \
    ((ensure_COP_EER_min or optimize_pareto_frontier) and costFunction_COP) or \
    ((ensure_COP_EER_min or optimize_pareto_frontier) and costFunction_COP_ex) or \
    ((ensure_COP_EER_min or optimize_pareto_frontier) and costFunction_EER) or \
    ensure_Q_flow_avg_use:    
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
    
if constFunction_I:
    with open(name+'.cpp', 'r+') as file:
        content = file.read()
        file.seek(0, 0)
        file.write('#include <math.h>'.rstrip('\r\n') + '\n' + content)
    
if not (optimize_pareto_frontier or loop_economic):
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
    tau_predes_ph = tau_ph_predes
    tau_des_use = tau_use_des
    
    tau = tau_ph_predes + tau_use_des + tau_predes_ph + tau_des_use 
        
    # Get volume flow rates
    #       
    if optimize_volumeFlowEvap:
        V_flow_evap = results.p[0]        
    else:
        V_flow_evap = p0[4]
        
    if optimize_volumeFlowCond:
        V_flow_cond = results.p[sum([optimize_volumeFlowEvap])]
    else:
        V_flow_cond = p0[5]
        
    if optimize_volumeFlowAds:
        V_flow_ads = results.p[sum([optimize_volumeFlowEvap,
                                    optimize_volumeFlowCond])]
    else:
        V_flow_ads = p0[6]
        
    if optimize_volumeFlowDes:
        V_flow_des = results.p[sum([optimize_volumeFlowEvap,
                                    optimize_volumeFlowCond,
                                    optimize_volumeFlowAds])]
    else:
        V_flow_des = p0[7]
        
    if optimize_speedCondCooler:
        V_flow_rec_rel = results.p[sum([optimize_volumeFlowEvap,
                                        optimize_volumeFlowCond,
                                        optimize_volumeFlowAds,
                                        optimize_volumeFlowDes])]
    else:
        V_flow_rec_rel = p0[8]
        
    # Get scaling
    #    
    if optimize_scalesEvapCond:
        scale_evap = results.p[sum([optimize_volumeFlowEvap,
                                    optimize_volumeFlowCond,
                                    optimize_volumeFlowAds,
                                    optimize_volumeFlowDes,
                                    optimize_speedCondCooler])]
        scale_cond = results.p[sum([optimize_volumeFlowEvap,
                                    optimize_volumeFlowCond,
                                    optimize_volumeFlowAds,
                                    optimize_volumeFlowDes,
                                    optimize_speedCondCooler])+1]        
    else:
        scale_evap = p0[9]
        scale_cond = p0[10]  
        
    if optimize_scaleAds:
        scale_ads = results.p[sum([optimize_volumeFlowEvap,
                                    optimize_volumeFlowCond,
                                    optimize_volumeFlowAds,
                                    optimize_volumeFlowDes,
                                    optimize_speedCondCooler,
                                    optimize_scalesEvapCond,
                                    optimize_scalesEvapCond])]
    else:
        scale_ads = p0[11]  
        
    if optimize_scalesCondCooler:
        scale_rec = results.p[sum([optimize_volumeFlowEvap,
                                   optimize_volumeFlowCond,
                                   optimize_volumeFlowAds,
                                   optimize_volumeFlowDes,
                                   optimize_speedCondCooler,
                                   optimize_scalesEvapCond,
                                   optimize_scalesEvapCond,
                                   optimize_scaleAds])]
    else:
        scale_rec = p0[12]  
        
    # Get adsorber desing
    #
    if optimize_adsorberDesign:
        n_fin = results.p[-3]
        t_fin = results.p[-2]
        h_fin = results.p[-1]        
    else:
        n_fin = p0[14]
        t_fin = p0[15]
        h_fin = p0[16] 
           
    # Calculate investment and operation costs
    #
    (costs_I0, costs_Iop) = \
        calc_print_economic_values(results, scale_evap, scale_cond, scale_ads, 
                                   scale_rec, n_fin, t_fin, h_fin)
        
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
    print('Relative Drehzahl Rückkühler: ' + str(V_flow_rec_rel) + ' 1/1.')
    
    print('\nFinnenanzahl: ' + str(n_fin) + '.')
    print('Finnendicke: ' + str(t_fin*1000) + ' mm.')
    print('Finnenlänge: ' + str(h_fin*1000) + ' mm.')
    
    print('\nSkalierung Kondensator: ' + str(scale_cond))
    print('Skalierung Verdampfer: ' + str(scale_evap))
    print('Skalierung Adsorber: ' + str(scale_ads))
    print('Skalierung Rückkühler: ' + str(scale_rec))
        
    print('\nAufheizzeit & Vordesorption: ' + str(tau_ph_predes) + ' s.')    
    print('Nutzzeit & Desorptionszeit: ' + str(tau_use_des) + ' s.')
    print('Vordesorptionszeit & Aufheizzeit: ' + str(tau_predes_ph) + ' s.')
    print('Desorptionszeit & Nutzzeit: ' + str(tau_des_use) + ' s.')
    print('Zykluszeit: ' + str(tau) + ' s.')  
    
    print('\nMittlere Nutzwärmestrom: ' + \
          str(-(results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+20)]+\
                results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+21)]) / \
                (tau_ph_predes+tau_use_des)) + ' W.')
    
    print('\neta_ex: ' + str(-(results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+23)]+\
                             results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+25)]) / \
                           (results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+16)] + \
                            results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+22)] + \
                            results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+24)] + \
                            results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+26)] + \
                            results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+27)] + \
                            results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+28)] + \
                            results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+29)] + \
                            results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+30)] + \
                            results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+31)])) + ' J/J.')
    
    print('\nCOP: ' + str(-(results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+20)]+\
                            results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+21)]) / \
                          (results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+8)] + \
                           results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+12)] + \
                           results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+14)])) + ' J/J.')
    print('COP_ex: ' + str(-(results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+23)]+\
                             results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+25)]) / \
                           (results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+16)] + \
                            results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+22)] + \
                            results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+24)])) + ' J/J.')
    
    print('\nEER: ' + str(-(results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+20)]+\
                            results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+21)]) / \
                          (results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+26)] + \
                           results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+27)] + \
                           results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+28)] + \
                           results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+29)] + \
                           results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+30)] + \
                           results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+31)])) + ' J/J.')
                
    print('\nSHP_sor: ' + str(-results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+32)] / \
                            (tau_ph_predes+tau_use_des)) + ' W/kg.')
    print('SHP_sor_ads_evp_cond: ' + str(-results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+34)] / \
                                         (tau_ph_predes+tau_use_des)) + ' W/kg.')
    
    print('\nInvestiationskosten: ' + str(costs_I0/1000) + ' k€/a')
    print('Betriebskosten: ' + str(costs_Iop/1000) + ' k€/a')
    print('Gesamtkosten: ' + str((costs_I0 + costs_Iop)/1000) + ' k€/a')
    print('Spezifische Kosten: ' + str((costs_I0 + costs_Iop)/(Q_flow_min/1000*tau_fl)) + ' €/kWh_th')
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
               'V_flow_rec_rel',
               'n_fin',
               't_fin',
               'h_fin',
               'scale_cond',
               'scale_evp',
               'scale_ads',
               'scale_rec',
               'tau',
               'tau_ph_predes',
               'tau_use_des',
               'tau_predes_ph',
               'tau_des_use',
               'VAL_min',
               'eta_ex',
               'COP',
               'COP_ex',
               'EER',
               'SHP_sor',
               'SHP_sor_ads',
               'SHP_sor_ads_evp_cond',
               'Kosten_Invest',
               'Kosten_Betrieb',
               'Kosten_spez',
               'Q_flow_use_avg']
    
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
                if loop_economic:
                    ocp.config.pstart[19] = val      
                    
                else:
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
                        
                    elif constFunction_I:
                        ocp.config.of_scale = \
                           10*(df_results['Kosten_Invest'].tolist()[ind-1]+\
                               df_results['Kosten_Betrieb'].tolist()[ind-1])
                                
                    # Control parameters
                    #
                    ocp.config.stagesList[0].hscale = \
                        min(ocp.config.stagesList[0].hubound,
                            max(1.5 * df_results['tau_ph_predes'].tolist()[ind-1], 
                                ocp.config.stagesList[0].hlbound))
                        
                    ocp.config.stagesList[1].hscale = \
                        min(ocp.config.stagesList[1].hubound,
                            max(1.5 * df_results['tau_use_des'].tolist()[ind-1], 
                                ocp.config.stagesList[1].hlbound))
                        
                    if optimize_volumeFlowEvap:
                        ocp.config.pscale[4] = \
                            min(ocp.config.pubound[4],
                                max(1.5 * df_results['V_flow_evp'].tolist()[ind-1], 
                                    ocp.config.plbound[4]))
                        
                    if optimize_volumeFlowCond:
                        ocp.config.pscale[5] = \
                            min(ocp.config.pubound[5],
                                max(1.5 * df_results['V_flow_cond'].tolist()[ind-1], 
                                    ocp.config.plbound[5]))
                        
                    if optimize_volumeFlowAds:
                        ocp.config.pscale[6] = \
                            min(ocp.config.pubound[6],
                                max(1.5 * df_results['V_flow_ads'].tolist()[ind-1], 
                                    ocp.config.plbound[6]))
                        
                    if optimize_volumeFlowDes:
                        ocp.config.pscale[7] = \
                            min(ocp.config.pubound[7],
                                max(1.5 * df_results['V_flow_des'].tolist()[ind-1], 
                                    ocp.config.plbound[7]))
                        
                    if optimize_speedCondCooler:
                        ocp.config.pscale[8] = \
                            min(ocp.config.pubound[8],
                                max(1.5 * df_results['V_flow_rec_rel'].tolist()[ind-1], 
                                    ocp.config.plbound[8]))
                     
                    # Design parameters
                    #                            
                    if optimize_scalesEvapCond:
                        ocp.config.pscale[9] = \
                            min(ocp.config.pubound[9],
                                max(1.5 * df_results['scale_evp'].tolist()[ind-1], 
                                    ocp.config.plbound[9]))
                            
                        ocp.config.pscale[10] = \
                            min(ocp.config.pubound[10],
                                max(1.5 * df_results['scale_cond'].tolist()[ind-1], 
                                    ocp.config.plbound[10]))
                            
                    if optimize_scaleAds:
                        ocp.config.pscale[11] = \
                            min(ocp.config.pubound[11],
                                max(1.5 * df_results['scale_ads'].tolist()[ind-1], 
                                    ocp.config.plbound[11]))
                            
                    if optimize_scalesCondCooler:
                        ocp.config.pscale[12] = \
                            min(ocp.config.pubound[12],
                                max(1.5 * df_results['scale_rec'].tolist()[ind-1], 
                                    ocp.config.plbound[12]))
                            
                    if optimize_adsorberDesign:
                        ocp.config.pscale[14] = \
                            min(ocp.config.pubound[14],
                                max(1.5 * df_results['n_fin'].tolist()[ind-1], 
                                    ocp.config.plbound[14]))
                            
                        ocp.config.pscale[15] = \
                            min(ocp.config.pubound[15],
                                max(1.5 * df_results['t_fin'].tolist()[ind-1], 
                                    ocp.config.plbound[15]))
                            
                        ocp.config.pscale[16] = \
                            min(ocp.config.pubound[16],
                                max(1.5 * df_results['h_fin'].tolist()[ind-1], 
                                    ocp.config.plbound[16]))
                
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
                    
                        
                    if optimize_volumeFlowEvap:
                        tmp_low = max(ocp.config.plbound[4],
                                      (1-factor) * ocp.config.pstart[4])
                        tmp_max = min(ocp.config.pubound[4],
                                      (1+factor) * ocp.config.pstart[4])
                        ocp.config.pstart[4] = tmp_low + np.random.rand() * (tmp_max-tmp_low)
                        
                    if optimize_volumeFlowCond:
                        tmp_low = max(ocp.config.plbound[5],
                                      (1-factor) * ocp.config.pstart[5])
                        tmp_max = min(ocp.config.pubound[5],
                                      (1+factor) * ocp.config.pstart[5])
                        ocp.config.pstart[5] = tmp_low + np.random.rand() * (tmp_max-tmp_low)
                        
                    if optimize_volumeFlowAds:
                        tmp_low = max(ocp.config.plbound[6],
                                      (1-factor) * ocp.config.pstart[6])
                        tmp_max = min(ocp.config.pubound[6],
                                      (1+factor) * ocp.config.pstart[6])
                        ocp.config.pstart[6] = tmp_low + np.random.rand() * (tmp_max-tmp_low)
                        
                    if optimize_volumeFlowDes:
                        tmp_low = max(ocp.config.plbound[7],
                                      (1-factor) * ocp.config.pstart[7])
                        tmp_max = min(ocp.config.pubound[7],
                                      (1+factor) * ocp.config.pstart[7])
                        ocp.config.pstart[7] = tmp_low + np.random.rand() * (tmp_max-tmp_low)
                        
                    if optimize_speedCondCooler:
                        tmp_low = max(ocp.config.plbound[8],
                                      (1-factor) * ocp.config.pstart[8])
                        tmp_max = min(ocp.config.pubound[8],
                                      (1+factor) * ocp.config.pstart[8])
                        ocp.config.pstart[8] = tmp_low + np.random.rand() * (tmp_max-tmp_low)
                     
                    # Design parameters
                    #                            
                    if optimize_scalesEvapCond:
                        tmp_low = max(ocp.config.plbound[9],
                                      (1-factor) * ocp.config.pstart[9])
                        tmp_max = min(ocp.config.pubound[9],
                                      (1+factor) * ocp.config.pstart[9])
                        ocp.config.pstart[9] = tmp_low + np.random.rand() * (tmp_max-tmp_low)
                            
                        tmp_low = max(ocp.config.plbound[10],
                                      (1-factor) * ocp.config.pstart[10])
                        tmp_max = min(ocp.config.pubound[10],
                                      (1+factor) * ocp.config.pstart[10])
                        ocp.config.pstart[10] = tmp_low + np.random.rand() * (tmp_max-tmp_low)
                            
                    if optimize_scaleAds:
                        tmp_low = max(ocp.config.plbound[11],
                                      (1-factor) * ocp.config.pstart[11])
                        tmp_max = min(ocp.config.pubound[11],
                                      (1+factor) * ocp.config.pstart[11])
                        ocp.config.pstart[11] = tmp_low + np.random.rand() * (tmp_max-tmp_low)
                            
                    if optimize_scalesCondCooler:
                        tmp_low = max(ocp.config.plbound[12],
                                      (1-factor) * ocp.config.pstart[12])
                        tmp_max = min(ocp.config.pubound[12],
                                      (1+factor) * ocp.config.pstart[12])
                        ocp.config.pstart[12] = tmp_low + np.random.rand() * (tmp_max-tmp_low)
                            
                    if optimize_adsorberDesign:
                        tmp_low = max(ocp.config.plbound[14],
                                      (1-factor) * ocp.config.pstart[14])
                        tmp_max = min(ocp.config.pubound[14],
                                      (1+factor) * ocp.config.pstart[14])
                        ocp.config.pstart[14] = tmp_low + np.random.rand() * (tmp_max-tmp_low)
                            
                        tmp_low = max(ocp.config.plbound[15],
                                      (1-factor) * ocp.config.pstart[15])
                        tmp_max = min(ocp.config.pubound[15],
                                      (1+factor) * ocp.config.pstart[15])
                        ocp.config.pstart[15] = tmp_low + np.random.rand() * (tmp_max-tmp_low)
                            
                        tmp_low = max(ocp.config.plbound[16],
                                      (1-factor) * ocp.config.pstart[16])
                        tmp_max = min(ocp.config.pubound[16],
                                      (1+factor) * ocp.config.pstart[16])
                        ocp.config.pstart[16] = tmp_low + np.random.rand() * (tmp_max-tmp_low)
                            
                    
                elif use_extrapolate_start and ind > 1 and COUNT_ROPT == 0:
                    # Control variables
                    #
                    if costFunction_COP:
                        tmp_cop = df_results['COP'].tolist()[ind-2:ind]
                        
                    elif costFunction_COP_ex:
                        tmp_cop = df_results['COP_ex'].tolist()[ind-2:ind]
                        
                    elif costFunction_eta_ex:
                        tmp_cop = df_results['eta_ex'].tolist()[ind-2:ind]
                        
                    elif costFunction_EER:
                        tmp_cop = df_results['EER'].tolist()[ind-2:ind]
                        
                    elif constFunction_I:
                        tmp_cop = \
                           np.array(df_results['Kosten_Invest'].tolist()[ind-2:ind])+\
                           np.array(df_results['Kosten_Betrieb'].tolist()[ind-2:ind]).tolist()
                        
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
                        
                    if optimize_volumeFlowEvap:
                        tmp_fit = \
                            np.poly1d(np.polyfit(tmp_cop, 
                                                 df_results['V_flow_evp'].tolist()[ind-2:ind], 1))
                        ocp.config.pstart[4] = \
                            min(ocp.config.pubound[4],
                                max(tmp_fit(val), ocp.config.plbound[4]))
                        
                    if optimize_volumeFlowCond:
                        tmp_fit = \
                            np.poly1d(np.polyfit(tmp_cop, 
                                                 df_results['V_flow_cond'].tolist()[ind-2:ind], 1))
                        ocp.config.pstart[5] = \
                            min(ocp.config.pubound[5],
                                max(tmp_fit(val), ocp.config.plbound[5]))
                        
                    if optimize_volumeFlowAds:
                        tmp_fit = \
                            np.poly1d(np.polyfit(tmp_cop, 
                                                 df_results['V_flow_ads'].tolist()[ind-2:ind], 1))
                        ocp.config.pstart[6] = \
                            min(ocp.config.pubound[6],
                                max(tmp_fit(val), ocp.config.plbound[6]))
                        
                    if optimize_volumeFlowDes:
                        tmp_fit = \
                            np.poly1d(np.polyfit(tmp_cop, 
                                                 df_results['V_flow_des'].tolist()[ind-2:ind], 1))
                        ocp.config.pstart[7] = \
                            min(ocp.config.pubound[7],
                                max(tmp_fit(val), ocp.config.plbound[7]))
                        
                    if optimize_speedCondCooler:
                        tmp_fit = \
                            np.poly1d(np.polyfit(tmp_cop, 
                                                 df_results['V_flow_rec_rel'].tolist()[ind-2:ind], 1))
                        ocp.config.pstart[8] = \
                            min(ocp.config.pubound[8],
                                max(tmp_fit(val), ocp.config.plbound[8]))
                        
                    # Design paramters
                    #
                    if optimize_scalesEvapCond:
                        tmp_fit = \
                            np.poly1d(np.polyfit(tmp_cop, 
                                                 df_results['scale_evp'].tolist()[ind-2:ind], 1))
                        ocp.config.pstart[9] = \
                            min(ocp.config.pubound[9],
                                max(tmp_fit(val), ocp.config.plbound[9]))
                            
                        tmp_fit = \
                            np.poly1d(np.polyfit(tmp_cop, 
                                                 df_results['scale_cond'].tolist()[ind-2:ind], 1))
                        ocp.config.pstart[10] = \
                            min(ocp.config.pubound[10],
                                max(tmp_fit(val), ocp.config.plbound[10]))
                            
                    if optimize_scaleAds:
                        tmp_fit = \
                            np.poly1d(np.polyfit(tmp_cop, 
                                                 df_results['scale_ads'].tolist()[ind-2:ind], 1))
                        ocp.config.pstart[11] = \
                            min(ocp.config.pubound[11],
                                max(tmp_fit(val), ocp.config.plbound[11]))
                            
                    if optimize_scalesCondCooler:
                        tmp_fit = \
                            np.poly1d(np.polyfit(tmp_cop, 
                                                 df_results['scale_rec'].tolist()[ind-2:ind], 1))
                        ocp.config.pstart[12] = \
                            min(ocp.config.pubound[12],
                                max(tmp_fit(val), ocp.config.plbound[12]))
                            
                    if optimize_adsorberDesign:
                        tmp_fit = \
                            np.poly1d(np.polyfit(tmp_cop, 
                                                 df_results['n_fin'].tolist()[ind-2:ind], 1))
                        ocp.config.pstart[14] = \
                            min(ocp.config.pubound[14],
                                max(tmp_fit(val), ocp.config.plbound[14]))
                            
                        tmp_fit = \
                            np.poly1d(np.polyfit(tmp_cop, 
                                                 df_results['t_fin'].tolist()[ind-2:ind], 1))
                        ocp.config.pstart[15] = \
                            min(ocp.config.pubound[15],
                                max(tmp_fit(val), ocp.config.plbound[15]))
                            
                        tmp_fit = \
                            np.poly1d(np.polyfit(tmp_cop, 
                                                 df_results['h_fin'].tolist()[ind-2:ind], 1))
                        ocp.config.pstart[16] = \
                            min(ocp.config.pubound[16],
                                max(tmp_fit(val), ocp.config.plbound[16]))
                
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
        tau_predes_ph = tau_ph_predes
        tau_des_use = tau_use_des
        
        tau = tau_ph_predes + tau_use_des + tau_predes_ph + tau_des_use 
        
        # Calculate KPIs
        #
        COP_min = val
        
        eta_ex = -(results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+23)]+\
                 results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+25)]) / \
                   (results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+16)] + \
                    results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+22)] + \
                    results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+24)] + \
                    results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+26)] + \
                    results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+27)] + \
                    results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+28)] + \
                    results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+29)] + \
                    results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+30)] + \
                    results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+31)])
                               
        COP = -(results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+20)]+\
                results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+21)]) / \
                  (results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+8)] + \
                   results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+12)] + \
                   results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+14)])
        COP_ex = -(results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+23)]+\
                 results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+25)]) / \
                   (results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+16)] + \
                    results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+22)] + \
                    results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+24)])
                               
        EER = -(results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+20)]+\
                results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+21)]) / \
                  (results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+26)] + \
                   results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+27)] + \
                   results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+28)] + \
                   results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+29)] + \
                   results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+30)] + \
                   results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+31)])
        
        SHP_sor = -results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+32)] / \
                  (tau_ph_predes+tau_use_des)
        SHP_sor_ads = -results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+33)] / \
                      (tau_ph_predes+tau_use_des)
        SHP_sor_ads_evp_cond = -results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+34)] / \
                                (tau_ph_predes+tau_use_des)
                                                                
        Q_flow_use_avg = -(results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+20)]+\
                    results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+21)]) / \
                    (tau_ph_predes+tau_use_des)
  
        # Get volume flow rates
        #       
        if optimize_volumeFlowEvap:
            V_flow_evap = results.p[0]        
        else:
            V_flow_evap = p0[4]
            
        if optimize_volumeFlowCond:
            V_flow_cond = results.p[sum([optimize_volumeFlowEvap])]
        else:
            V_flow_cond = p0[5]
            
        if optimize_volumeFlowAds:
            V_flow_ads = results.p[sum([optimize_volumeFlowEvap,
                                        optimize_volumeFlowCond])]
        else:
            V_flow_ads = p0[6]
            
        if optimize_volumeFlowDes:
            V_flow_des = results.p[sum([optimize_volumeFlowEvap,
                                        optimize_volumeFlowCond,
                                        optimize_volumeFlowAds])]
        else:
            V_flow_des = p0[7]
            
        if optimize_speedCondCooler:
            V_flow_rec_rel = results.p[sum([optimize_volumeFlowEvap,
                                            optimize_volumeFlowCond,
                                            optimize_volumeFlowAds,
                                            optimize_volumeFlowDes])]
        else:
            V_flow_rec_rel = p0[8]
            
        # Get scaling
        #    
        if optimize_scalesEvapCond:
            scale_evap = results.p[sum([optimize_volumeFlowEvap,
                                        optimize_volumeFlowCond,
                                        optimize_volumeFlowAds,
                                        optimize_volumeFlowDes,
                                        optimize_speedCondCooler])]
            scale_cond = results.p[sum([optimize_volumeFlowEvap,
                                        optimize_volumeFlowCond,
                                        optimize_volumeFlowAds,
                                        optimize_volumeFlowDes,
                                        optimize_speedCondCooler])+1]        
        else:
            scale_evap = p0[9]
            scale_cond = p0[10]  
            
        if optimize_scaleAds:
            scale_ads = results.p[sum([optimize_volumeFlowEvap,
                                        optimize_volumeFlowCond,
                                        optimize_volumeFlowAds,
                                        optimize_volumeFlowDes,
                                        optimize_speedCondCooler,
                                        optimize_scalesEvapCond,
                                        optimize_scalesEvapCond])]
        else:
            scale_ads = p0[11]  
            
        if optimize_scalesCondCooler:
            scale_rec = results.p[sum([optimize_volumeFlowEvap,
                                       optimize_volumeFlowCond,
                                       optimize_volumeFlowAds,
                                       optimize_volumeFlowDes,
                                       optimize_speedCondCooler,
                                       optimize_scalesEvapCond,
                                       optimize_scalesEvapCond,
                                       optimize_scaleAds])]
        else:
            scale_rec = p0[12]  
            
        # Get adsorber desing
        #
        if optimize_adsorberDesign:
            n_fin = results.p[-3]
            t_fin = results.p[-2]
            h_fin = results.p[-1]        
        else:
            n_fin = p0[14]
            t_fin = p0[15]
            h_fin = p0[16]                     
           
        # Calculate investment and operation costs
        #
        (costs_I0, costs_Iop) = \
            calc_print_economic_values(results, scale_evap, scale_cond, scale_ads, 
                                       scale_rec, n_fin, t_fin, h_fin)
                    
        # Stora data in data frame
        #
        df_results.loc[ind, 'T_low'] = T_low
        df_results.loc[ind, 'T_med'] = T_med
        df_results.loc[ind, 'T_high'] = T_high
        df_results.loc[ind, 'V_flow_cond'] = V_flow_cond
        df_results.loc[ind, 'V_flow_ads'] = V_flow_ads
        df_results.loc[ind, 'V_flow_des'] = V_flow_des
        df_results.loc[ind, 'V_flow_evp'] = V_flow_evap
        df_results.loc[ind, 'V_flow_rec_rel'] = V_flow_rec_rel
        df_results.loc[ind, 'n_fin'] = n_fin
        df_results.loc[ind, 't_fin'] = t_fin
        df_results.loc[ind, 'h_fin'] = h_fin
        df_results.loc[ind, 'scale_cond'] = scale_cond
        df_results.loc[ind, 'scale_evp'] = scale_evap
        df_results.loc[ind, 'scale_ads'] = scale_ads
        df_results.loc[ind, 'scale_rec'] = scale_rec
        df_results.loc[ind, 'tau'] = tau
        df_results.loc[ind, 'tau_ph_predes'] = tau_ph_predes        
        df_results.loc[ind, 'tau_use_des'] = tau_use_des
        df_results.loc[ind, 'tau_predes_ph'] = tau_predes_ph                
        df_results.loc[ind, 'tau_des_use'] = tau_des_use
        df_results.loc[ind, 'VAL_min'] = COP_min
        df_results.loc[ind, 'eta_ex'] = eta_ex
        df_results.loc[ind, 'COP'] = COP
        df_results.loc[ind, 'COP_ex'] = COP_ex
        df_results.loc[ind, 'EER'] = EER
        df_results.loc[ind, 'SHP_sor'] = SHP_sor
        df_results.loc[ind, 'SHP_sor_ads'] = SHP_sor_ads
        df_results.loc[ind, 'SHP_sor_ads_evp_cond'] = SHP_sor_ads_evp_cond
        df_results.loc[ind, 'Kosten_Invest'] = costs_I0
        df_results.loc[ind, 'Kosten_Betrieb'] = costs_Iop
        df_results.loc[ind, 'Kosten_spez'] = (costs_I0 + costs_Iop)/(val/1000*tau_fl)
        df_results.loc[ind, 'Q_flow_use_avg'] = Q_flow_use_avg
        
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
        print('Relative Drehzahl Rückkühler: ' + str(V_flow_rec_rel) + ' 1/1.')
        
        print('\nFinnenanzahl: ' + str(n_fin) + '.')
        print('Finnendicke: ' + str(t_fin*1000) + ' mm.')
        print('Finnenlänge: ' + str(h_fin*1000) + ' mm.')
        
        print('\nSkalierung Kondensator: ' + str(scale_cond))
        print('Skalierung Verdampfer: ' + str(scale_evap))
        print('Skalierung Adsorber: ' + str(scale_ads))
        print('Skalierung Rückkühler: ' + str(scale_rec))
            
        print('\nAufheizzeit & Vordesorption: ' + str(tau_ph_predes) + ' s.')    
        print('Nutzzeit & Desorptionszeit: ' + str(tau_use_des) + ' s.')
        print('Vordesorptionszeit & Aufheizzeit: ' + str(tau_predes_ph) + ' s.')
        print('Desorptionszeit & Nutzzeit: ' + str(tau_des_use) + ' s.')
        print('Zykluszeit: ' + str(tau) + ' s.')  
        
        print('\nMittlere Nutzwärmestrom: ' + \
              str(-(results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+20)]+\
                    results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+21)]) / \
                    (tau_ph_predes+tau_use_des)) + ' W.')
        
        print('\neta_ex: ' + str(-(results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+23)]+\
                                 results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+25)]) / \
                               (results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+16)] + \
                                results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+22)] + \
                                results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+24)] + \
                                results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+26)] + \
                                results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+27)] + \
                                results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+28)] + \
                                results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+29)] + \
                                results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+30)] + \
                                results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+31)])) + ' J/J.')
        
        print('\nCOP: ' + str(-(results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+20)]+\
                                results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+21)]) / \
                              (results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+8)] + \
                               results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+12)] + \
                               results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+14)])) + ' J/J.')
        print('COP_ex: ' + str(-(results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+23)]+\
                                 results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+25)]) / \
                               (results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+16)] + \
                                results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+22)] + \
                                results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+24)])) + ' J/J.')
        
        print('\nEER: ' + str(-(results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+20)]+\
                                results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+21)]) / \
                              (results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+26)] + \
                               results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+27)] + \
                               results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+28)] + \
                               results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+29)] + \
                               results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+30)] + \
                               results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+31)])) + ' J/J.')
                    
        print('\nSHP_sor: ' + str(-results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+32)] / \
                                (tau_ph_predes+tau_use_des)) + ' W/kg.')
        print('SHP_sor_ads_evp_cond: ' + str(-results.sd[-1][int(2*no_dis_evap+2*no_dis_cond+4*no_dis_ads+34)] / \
                                             (tau_ph_predes+tau_use_des)) + ' W/kg.')
    
        print('\nInvestiationskosten: ' + str(costs_I0/1000) + ' k€/a')
        print('Betriebskosten: ' + str(costs_Iop/1000) + ' k€/a')
        print('Gesamtkosten: ' + str((costs_I0 + costs_Iop)/1000) + ' k€/a')
        print('Spezifische Kosten: ' + str((costs_I0 + costs_Iop)/(val/1000*tau_fl)) + ' €/kWh_th')
        print('XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX\n')

# %% Remove data not needed
#
for name_dict in ['binaries', 'DAT', 'documentation', 'SRC']:
    try:
        shutil.rmtree(os.path.realpath(os.path.join('.', name_dict)))
    except OSError as e:
        print("Error: %s - %s." % (e.filename, e.strerror))

for name_file in ['modelDescription.xml', 'System_TB_SG123_5_5_5.cpp']:
    try:
        os.remove(os.path.realpath(os.path.join('.', name_file)))
    except OSError as e:
        print("Error: %s - %s." % (e.filename, e.strerror))
