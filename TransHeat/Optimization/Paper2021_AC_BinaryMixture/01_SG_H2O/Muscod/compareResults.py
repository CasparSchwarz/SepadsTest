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
PF_10_20_85 = pickle.load(open( "PF_10_20_85.pkl", "rb" ) )
PF_5_20_85 = pickle.load(open( "PF_5_20_85.pkl", "rb" ) )

#%% Plot data
#
fig, (ax1) = plt.subplots(1, 1)

ax1.plot(PF_10_20_85['COP'].values[:-4], 
         PF_10_20_85['SHP_sor'][:-4].values, 
         'k',
         label='10/20/85 - H2O')

ax1.plot(PF_5_20_85['COP'].values[:-4], 
         PF_5_20_85['SHP_sor'][:-4].values, 
         'k',
         label='5/20/85 - H2O')

ax1.set_xlabel('COP')
ax1.set_ylabel('SCP_all')
ax1.legend()