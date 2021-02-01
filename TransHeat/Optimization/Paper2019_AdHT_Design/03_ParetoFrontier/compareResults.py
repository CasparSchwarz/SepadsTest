# -*- coding: utf-8 -*-
"""
Created on Thu Sep  5 16:32:43 2019

@author: engelpracht
"""

# -*- coding: utf-8 -*-


#%% Imports
#
import matplotlib.pyplot as plt
import pickle

#%% Load data
#
PF_Modelica = pickle.load(open( "Modelica_PF.pkl", "rb" ) )
PF_TIL = pickle.load(open( "TIL_PF.pkl", "rb" ) )
PF_Old = pickle.load(open( "Old_PF.pkl", "rb" ) )

#%% Plot data
#
fig, (ax1, ax2) = plt.subplots(2, 1)

ax1.plot(PF_Old['COP'].values, 
         PF_Old['SHP_sor_hx_fl'].values, 
         'r',
         label='Old')
ax1.plot(-PF_Modelica['COP'].values[:-2], 
         -PF_Modelica['SHP_sor_hx_fl'][:-2].values, 
         'k',
         label='Modelica')
ax1.plot(-PF_TIL['COP'].values[:-1], 
         -PF_TIL['SHP_sor_hx_fl'].values[:-1],
         'b',
         label='TIL')

ax2.plot(PF_Old['COP'].values, 
         1/PF_Old['k_to_C_sor'].values, 
         'r',
         label='Old')
ax2.plot(-PF_Modelica['COP'].values[:-2], 
         1/PF_Modelica['k_to_C_sor'][:-2].values, 
         'k',
         label='Modelica')
ax2.plot(-PF_TIL['COP'].values[:-1], 
         1/PF_TIL['k_to_C_sor'].values[:-1],
         'b',
         label='TIL')

ax1.set_xlabel('COP')
ax1.set_ylabel('SHP_all')
ax1.legend()

ax2.set_xlabel('COP')
ax2.set_ylabel('tau_hx')
ax2.legend()
