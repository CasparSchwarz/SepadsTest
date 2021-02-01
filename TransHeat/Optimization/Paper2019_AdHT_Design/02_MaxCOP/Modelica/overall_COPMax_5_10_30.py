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


name = 'Ideal_AdHT_Modelica'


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
#
#Found differential states:
#
#x0:  adsorber.heatExchanger.wallCell[1].T
#x1:  adsorber.heatExchanger.wallCell[2].T
#x2:  adsorber.heatExchanger.wallCell[3].T
#x3:  adsorber.heatExchanger.wallCell[4].T
#x4:  adsorber.heatExchanger.wallCell[5].T
#x5:  adsorber.heatExchanger.wallCell[6].T
#x6:  adsorber.heatExchanger.wallCell[7].T
#x7:  adsorber.heatExchanger.wallCell[8].T
#x8:  adsorber.heatExchanger.wallCell[9].T
#x9:  adsorber.heatExchanger.wallCell[10].T
#x10:  adsorber.heatExchanger.liquidCell[1].T
#x11:  adsorber.heatExchanger.liquidCell[2].T
#x12:  adsorber.heatExchanger.liquidCell[3].T
#x13:  adsorber.heatExchanger.liquidCell[4].T
#x14:  adsorber.heatExchanger.liquidCell[5].T
#x15:  adsorber.heatExchanger.liquidCell[6].T
#x16:  adsorber.heatExchanger.liquidCell[7].T
#x17:  adsorber.heatExchanger.liquidCell[8].T
#x18:  adsorber.heatExchanger.liquidCell[9].T
#x19:  adsorber.heatExchanger.liquidCell[10].T
#x20:  adsorber.heatExchanger.liquidCell[11].T
#x21:  adsorber.heatExchanger.liquidCell[12].T
#x22:  adsorber.heatExchanger.liquidCell[13].T
#x23:  adsorber.heatExchanger.liquidCell[14].T
#x24:  adsorber.heatExchanger.liquidCell[15].T
#x25:  adsorber.heatExchanger.liquidCell[16].T
#x26:  adsorber.heatExchanger.liquidCell[17].T
#x27:  adsorber.heatExchanger.liquidCell[18].T
#x28:  adsorber.heatExchanger.liquidCell[19].T
#x29:  adsorber.heatExchanger.liquidCell[20].T
#x30:  adsorber.heatExchanger.liquidCell[21].T
#x31:  adsorber.heatExchanger.liquidCell[22].T
#x32:  adsorber.heatExchanger.liquidCell[23].T
#x33:  adsorber.heatExchanger.liquidCell[24].T
#x34:  adsorber.heatExchanger.liquidCell[25].T
#x35:  adsorber.heatExchanger.liquidCell[26].T
#x36:  adsorber.heatExchanger.liquidCell[27].T
#x37:  adsorber.heatExchanger.liquidCell[28].T
#x38:  adsorber.heatExchanger.liquidCell[29].T
#x39:  adsorber.heatExchanger.liquidCell[30].T
#x40:  adsorber.workingPairCell[1].T
#x41:  adsorber.workingPairCell[1].x
#x42:  adsorber.workingPairCell[2].T
#x43:  adsorber.workingPairCell[2].x
#x44:  adsorber.workingPairCell[3].T
#x45:  adsorber.workingPairCell[3].x
#x46:  adsorber.workingPairCell[4].T
#x47:  adsorber.workingPairCell[4].x
#x48:  adsorber.workingPairCell[5].T
#x49:  adsorber.workingPairCell[5].x
#x50:  Q_A -> Output + and -
#x51:  Q_C -> Output +
#x52:  Q_E -> Output +
#x53:  Q_A_use -> Output +
#x54:  Q_A_input -> Output -
#x55:  COP_num -> Output +
#x56:  SHP_sor_num -> Output +
#x57:  SHP_sor_hx_num -> Output +
#x58:  SHP_sor_hx_fl_num -> Output +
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
x0=np.ones(59)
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
x0[50:55] = 0               # Energien
x0[55] = 0                  # COP
x0[56:59] = 0               # SHP
     

xLB=np.ones(59)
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
xLB[50:55] = -1e20        # Energien
xLB[55] = -1e20           # COP
xLB[56:59] = -1e4         # SHP
     

xUB=np.ones(59)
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
xUB[50:55] = 1e20         # Energien
xUB[55] =1e20             # COP
xUB[56:59] = 1e4          # SHP
     

xScale=np.ones(59)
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
xScale[50:55] = 2e5          # Energien
xScale[55] =0.7              # COP
xScale[56:59] = 1500         # SHP
      

xFixed=np.zeros(59,dtype=bool)
xFixed[50:55] = 1           # Energien
xFixed[55] = 1              # COP
xFixed[56:59] = 1           # SHP


# %% Parameters - Not used yet
#
ocp.selectParameters(['n_fin_outer',
                      't_fin_outer',
                      'h_fin_outer',
                      'COP_min',
                      'fin_pich'])

cop_min = 0.1

p0=np.array([100, 0.0001, 0.007, cop_min, 0.0007])
pLB=np.array([100, 0.00001, 0.001, 0.1, 0.0007])
pUB=np.array([699, 0.001, 0.1, 0.8, 0.0007])
pScale=np.array([400, 0.0001, 0.01, 0.5, 0.0007])

pFixed=np.zeros(5,dtype=bool)
#pFixed[0:5]=1 # Designs fix
#pFixed[1:5]=1 # n frei
#pFixed[2:5]=1 # n und t frei
pFixed[3:5]=1 # n und t und h frei
#pFixed[4]=1 # Designs frei


# %% Inputs: 
# Ventil Verdampfer | Ventil Kondensator | V_flow Adsorber | T_ein Adsorber
#
uLB=np.array([0, 0, -10/60/1000, 363.15])
uUB=np.array([1, 1, 0, 383.15])
uFixed=np.ones(4)


# %% Stage 1 - Pre-heating
# Adsorber wird nicht druchströmt und heizt sich auf
#
u0 = np.array([1, 0, -0, 363.15])
uScale = np.array([1, 1, 10/60/1000, 363.15])

ocp.setInitialValues(xInit=x0, xFixed=xFixed,
                     pInit=p0, pFixed=pFixed,
                     uInit=u0, uFixed=uFixed, stageIndex=0)

ocp.setLowerBounds(xBounds=xLB, pBounds=pLB, uBounds=uLB, stageIndex=0)
ocp.setUpperBounds(xBounds=xUB, pBounds=pUB, uBounds=uUB, stageIndex=0)
ocp.setScaleValues(xScale=xScale, pScale=pScale, cScale=0.500, uScale=uScale, stageIndex=0)

ocp.setTimeHorizon(nmsi=1, hstart=20,
                   hlbound=0, hubound=50,
                   hscale=7, hFixed=False, stageIndex=0)


# %% Stage 2 - Use phase
# Adsorber wird durchströmt und gibt Nutzwärmestrom auf höherem T-Niveau ab
#
ocp.addStage()

u1=np.array([1, 0, -10/60/1000, 383.15])
uScale1=np.array([1, 1, -10/60/1000, 383.15])
xFixed1=np.zeros(59,dtype=bool)

ocp.setInitialValues(xInit=x0, xFixed=xFixed1,
                     pInit=p0, pFixed=pFixed,
                     uInit=u1, uFixed=uFixed, stageIndex=1)

ocp.setLowerBounds(xBounds=xLB, pBounds=pLB, uBounds=uLB, stageIndex=1)
ocp.setUpperBounds(xBounds=xUB, pBounds=pUB, uBounds=uUB, stageIndex=1)
ocp.setScaleValues(xScale=xScale, pScale=pScale, cScale=0.500, uScale=uScale1, stageIndex=1)

ocp.setTimeHorizon(nmsi=1, hstart=500,
                   hlbound=50, hubound=1500,
                   hscale=300, hFixed=False, stageIndex=1)


# %% Stage 2 - Cooling ohase
# Adsorber wird nicht durchströmt und sensible Wärme des Adsorbers wird für Desorption genutzt
#
ocp.addStage()

u1=np.array([0, 1, -0, 363.15])
uScale1=np.array([1, 1, 10/60/1000, 363.15])
xFixed1=np.zeros(59,dtype=bool)

ocp.setInitialValues(xInit=x0, xFixed=xFixed1,
                     pInit=p0, pFixed=pFixed,
                     uInit=u1, uFixed=uFixed, stageIndex=2)

ocp.setLowerBounds(xBounds=xLB, pBounds=pLB, uBounds=uLB, stageIndex=2)
ocp.setUpperBounds(xBounds=xUB, pBounds=pUB, uBounds=uUB, stageIndex=2)
ocp.setScaleValues(xScale=xScale, pScale=pScale, cScale=0.500, uScale=uScale1, stageIndex=2)

ocp.setTimeHorizon(nmsi=1, hstart=10,
                   hlbound=0, hubound=250,
                   hscale=50, hFixed=False, stageIndex=2)
				  			   

# %% Stage 4 - Desorption
# Adsorber wird durchströmt und nimmt Wärmestrom auf tieferem T-Niveau auf
#
ocp.addStage()

u2=np.array([0, 1, -10/60/1000, 363.15])
uScale2=np.array([1, 1, -10/60/1000, 363.15])
xFixed2=np.zeros(59,dtype=bool)


ocp.setInitialValues(xInit=x0, xFixed=xFixed2,
                     pInit=p0, pFixed=pFixed,
                     uInit=u2, uFixed=uFixed, stageIndex=3)

ocp.setLowerBounds(xBounds=xLB, pBounds=pLB, uBounds=uLB, stageIndex=3)
ocp.setUpperBounds(xBounds=xUB, pBounds=pUB, uBounds=uUB, stageIndex=3)
ocp.setScaleValues(xScale=xScale, pScale=pScale, cScale=0.500, uScale=uScale2, stageIndex=3)

ocp.setTimeHorizon(nmsi=1, hstart=500,
                   hlbound=50, hubound=1500,
                   hscale=300, hFixed=False, stageIndex=3)
			
	   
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
css=np.zeros([50],dtype=int)
css[0:50]=np.linspace(0,49,num=50,dtype=int)
ocp.addCyclicSteadyStateConstraints(css)

# Fin-Abstand: Sorbensmaterial muss zwischen die Finnen passen!
#
ocp.addConstraint(constr='((0.475-p0*p1)/p0)>=p4', shootingNode='s', stageIndex=0)

# Pre-heating: Sorbens-Temperatur und Wand-Temperaturen müssen größer T_Nutz sein --> Nur Aufheizung mit Adsorptionenthalpie!!!!!!! Sehr wichtig !!!!
#
ocp.addConstraint(constr='x9>=383.65', shootingNode='s', stageIndex=1) # Letzte Wandzelle
ocp.addConstraint(constr='x48>=383.65', shootingNode='s', stageIndex=1) # Letzte Sorbenszelle


# Use-phase: Wärmeträger-Temperatur in letzter Wärmeübertragerzelle muss
# größer T_Nutz sein
#
ocp.addConstraint(constr='x39>=383.65', shootingNode='s', stageIndex=2) # Letzte Fluidzelle

# Pre-cooling: Sorbens-Temperatur muss kleiner/gleich T_M sein
#
#ocp.addConstraint(constr='x15<=363.15', shootingNode='s', stageIndex=3) # Zell 1

# Desorption: Identischer Pinch wie bei Adsorption
#
ocp.addConstraint(constr='x48<=372.65', shootingNode='e', stageIndex=3) # Letzte Sorbenszelle

# Pareto-Kurve: Mindest-COP, der erreicht werden muss
#
#ocp.addConstraint(constr='-x50/(x52+x54)>=p3', shootingNode='e', stageIndex=3)


# Cost function: Maximiere Nutzleistung
#
#ocp.setCostFunction(mval  = '-x58', stageIndex=3) # SHP_sor_hx_fl Modelica
ocp.setCostFunction(mval  = '-x55', stageIndex=3) # COP Modelica


#%% Optimisation
#
# Setup for Pareto Frontier
#
#ocp.loadSettings(resultAsStart="all")
ocp.config.pstart[3]=cop_min

# Correct CPP-file if necessary
#
highestStageIndex = 3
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
        
# Solving
#
ocp.config.libqps='qps_qpopt'
ocp.config.itmax = 150
#ocp.config.libhessian = 'hess_update'
#ocp.config.libhessian = 'hess_gaussnewton'
#ocp.config.libsolve = 'solve_fullstep'
results=ocp.solve(writeDAT=True, writeCPP=False, compileCPP=True)
