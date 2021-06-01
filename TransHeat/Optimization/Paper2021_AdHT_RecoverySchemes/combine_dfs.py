# -*- coding: utf-8 -*-
"""
Created on Fri Mar 19 14:08:35 2021

@author: Engelpracht
"""

import pickle
import pandas as pd

#%%
df_results = pickle.load(open("ParetoFrontier.pkl", "rb"))
#df_results1 = pickle.load(open("ParetoFrontier1.pkl", "rb"))

#%%
#df_results1=df_results1.drop([val for val in range(10,32)])
df_results=df_results.drop([79])
#df_results=df_results.drop([val for val in range(103,120)])


#%%
#df_results = df_results.append(df_results1, ignore_index=True)
pickle.dump(df_results,open("ParetoFrontier.pkl", "wb"))
