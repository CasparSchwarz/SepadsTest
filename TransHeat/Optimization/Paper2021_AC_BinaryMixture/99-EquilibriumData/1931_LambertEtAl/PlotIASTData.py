# -*- coding: utf-8 -*-
"""
Created on Mon Nov 23 08:27:11 2020

@author: postweiler
"""


import pandas as pd
import matplotlib
import matplotlib.pyplot as plt
from matplotlib import rc
import numpy as np



TPlot=(273.15+10, 273.15+20, 273.15+25, 273.15+30, 273.15+35, 273.15+40, 273.15+45,
   273.15+50, 273.15+55, 273.15+60, 273.15+70, 273.15+80, 273.15+90)

yH2OPlot=np.arange(0, 1.1, 0.1)

#%%
Import_test=np.load('IAST_H2O_CH3OH.npz')

with np.load('IAST_H2O_CH3OH.npz',allow_pickle=True) as data:
    for var in data:
        exec('{} = data[var].tolist()'.format(var))

# del data,var


T=np.asarray(T)
p=np.asarray(p)
yH2O=np.asarray(y1)
yC2H6O=np.asarray(y2)
qC2H6O=np.asarray(qC2H6O)
qH2O=np.asarray(qH2O)
xC2H6O=np.asarray(xC2H6O)
xH2O=np.asarray(xH2O)




#%%
j=0
while j<len(yH2OPlot):

    i=0

    fig = plt.figure()
    plt.title('Gemischisothermen bei der Mischung in der Gasphase von y$_{H2O}$='+str(np.round(yH2OPlot[j],2)))

    while i<len(TPlot):

        IndexT=np.array(np.where(np.logical_and(yH2O ==yH2OPlot[j],T==T[i]))).flatten()
        plt.plot(p[IndexT],xC2H6O[IndexT],'-.', label='Ethanol: Gasphase y$_{H2O}$= '+str(np.round(yH2OPlot[j],2)) +' T='+str(T[i]-273.15)+' °C' )
        plt.plot(p[IndexT],xH2O[IndexT] ,'-', label='Wasser: Gasphase y$_{H2O}$= '+str(np.round(yH2OPlot[j],2)) +' T='+str(T[i]-273.15)+' °C' )

        i+=1



    plt.xlabel('Druck in Pa')
    plt.ylabel('Beladung in g/g')
    plt.legend(bbox_to_anchor=(1.05, 1), loc='upper left')
    j+=1


    # Tight layout
    #
    fontdict = {'family': 'Arial',
                'size': 10}
    matplotlib.rc('font', **fontdict)

    fig.align_ylabels()
    fig.tight_layout()