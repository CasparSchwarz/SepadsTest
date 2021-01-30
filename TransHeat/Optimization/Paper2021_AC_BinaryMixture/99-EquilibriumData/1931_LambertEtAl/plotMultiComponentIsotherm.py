# -*- coding: utf-8 -*-
"""
Created on Sat Jan 30 13:19:55 2021

@author: Mirko
"""

# %% Import relevant libraries
#
import matplotlib
import matplotlib.pyplot as plt
from matplotlib import rc
import numpy as np
import pandas as pd


# %% Definition of functions
#
# RWTH colors
#
def set_rwth_color(name, brightness=100):
    """
    set_color
    =========

    Return color according to RWTH Aachen University corporate design.

    Parameters
    ----------
    name: string
        String indicating name of color
    brightness: float
        Brightness of color, i.e. 10, 25, 50, 75, 100 %

    Results
    -------
    color: string
        Hex-code of color

    """

    if name == 'blue':
        if brightness == 100:
            return '#00549F'
        elif brightness == 75:
            return '#407FB7'
        elif brightness == 50:
            return '#8EBAE5'
        elif brightness == 25:
            return '#C7DDF2'
        else:
            return '#E8F1FA'

    elif name == 'black':
        if brightness == 100:
            return '#000000'
        elif brightness == 75:
            return '#646567'
        elif brightness == 50:
            return '#9C9E9F'
        elif brightness == 25:
            return '#CFD1D2'
        else:
            return '#ECEDED'

    elif name == 'magenta':
        if brightness == 100:
            return '#E30066'
        elif brightness == 75:
            return '#E96088'
        elif brightness == 50:
            return '#F19EB1'
        elif brightness == 25:
            return '#F9D2DA'
        else:
            return '#FDEEF0'

    elif name == 'yellow':
        if brightness == 100:
            return '#FFED00'
        elif brightness == 75:
            return '#FFF055'
        elif brightness == 50:
            return '#FFF59B'
        elif brightness == 25:
            return '#FFFAD1'
        else:
            return '#FFFDEE'

    elif name == 'petrol':
        if brightness == 100:
            return '#006165'
        elif brightness == 75:
            return '#2D7F83'
        elif brightness == 50:
            return '#7DA4A7'
        elif brightness == 25:
            return '#BFD0D1'
        else:
            return '#E6ECEC'

    elif name == 'cyan':
        if brightness == 100:
            return '#0098A1'
        elif brightness == 75:
            return '#00B1B7'
        elif brightness == 50:
            return '#89CCCF'
        elif brightness == 25:
            return '#CAE7E7'
        else:
            return '#EBF6F6'

    elif name == 'green':
        if brightness == 100:
            return '#57AB27'
        elif brightness == 75:
            return '#8DC060'
        elif brightness == 50:
            return '#B8D698'
        elif brightness == 25:
            return '#DDEBCE'
        else:
            return '#F2F7EC'

    elif name == 'maygreen':
        if brightness == 100:
            return '#BDCD00'
        elif brightness == 75:
            return '#D0D95C'
        elif brightness == 50:
            return '#E0E69A'
        elif brightness == 25:
            return '#F0F3D0'
        else:
            return '#F9FAED'

    elif name == 'orange':
        if brightness == 100:
            return '#F6A800'
        elif brightness == 75:
            return '#FABE50'
        elif brightness == 50:
            return '#FDD48F'
        elif brightness == 25:
            return '#FEEAC9'
        else:
            return '#FFF7EA'

    elif name == 'red':
        if brightness == 100:
            return '#CC071E'
        elif brightness == 75:
            return '#D85C41'
        elif brightness == 50:
            return '#E69679'
        elif brightness == 25:
            return '#F3CDBB'
        else:
            return '#FAEBE3'

    elif name == 'bordeaux':
        if brightness == 100:
            return '#A11035'
        elif brightness == 75:
            return '#B65256'
        elif brightness == 50:
            return '#CD8B87'
        elif brightness == 25:
            return '#E5C5C0'
        else:
            return '#F5E8E5'

    elif name == 'purple':
        if brightness == 100:
            return '#612158'
        elif brightness == 75:
            return '#834E75'
        elif brightness == 50:
            return '#A8859E'
        elif brightness == 25:
            return '#D2C0CD'
        else:
            return '#EDE5EA'

    elif name == 'lilac':
        if brightness == 100:
            return '#7A6FAC'
        elif brightness == 75:
            return '#9B91C1'
        elif brightness == 50:
            return '#BCB5D7'
        elif brightness == 25:
            return '#DEDAEB'
        else:
            return '#F2F0F7'

    else:
        print('Color not known. Use black instead.')
        return '#000000'

# Isotherms
#
def isotherm_multi_sips(X, c):
    # Convert input parameters
    #
    p, T, y_water, y_ethanol, comp1, comp2 = X

    x_water_0 = c[0]
    kappa_water = c[1]
    T_water_0 = c[2]
    b_water_0 = c[3]
    Q_water = c[4]
    t_water_0 = c[5]
    alpha_water_0 = c[6]
    x_ethanol_0 = c[7]
    kappa_ethanol = c[8]
    T_ethanol_0 = c[9]
    b_ethanol_0 = c[10]
    Q_ethanol = c[11]
    t_ethanol_0 = c[12]
    alpha_ethanol_0 = c[13]

    p_water = y_water * p
    p_ethanol = y_ethanol * p

    # Calculate temperature-dependent parameters
    #
    R_gas = 8.31446261815324

    x_water_sat = x_water_0 * np.exp(kappa_water*(1-T_water_0/T))
    b_water = b_water_0 * np.exp(Q_water / (R_gas * T))
    t_water = t_water_0 + alpha_water_0 * (1 - T_water_0/T)

    x_ethanol_sat = x_ethanol_0 * np.exp(kappa_ethanol*(1-T_ethanol_0/T))
    b_ethanol = b_ethanol_0 * np.exp(Q_ethanol / (R_gas * T))
    t_ethanol = t_ethanol_0 + alpha_ethanol_0 * (1 - T_ethanol_0/T)

    # Calculate loadings
    #
    x_water = x_water_sat * b_water * p_water ** (1/t_water) / \
        (1 + b_water * p_water ** (1/t_water) + b_ethanol * p_ethanol ** (1/t_ethanol)) #* 0.01801528
    x_ethanol = x_ethanol_sat * b_ethanol * p_ethanol ** (1/t_ethanol) / \
        (1 + b_water * p_water ** (1/t_water) + b_ethanol * p_ethanol ** (1/t_ethanol)) #* 0.04607

    return comp1 * x_water + comp2 * x_ethanol


# %% Parametrization and raw data
#
C_MULTISIPS = [0.30620863359646,
               1.3209805655838,
               -613.01592541995,
               3.8916073213789e-15,
               44595.074352637,
               0.99571012086038,
               -0.17700763275615,
               0.02564329029352,
               2.8514085417568,
               -246.60639301369,
               0.014369921390881,
               1272.3649815857,
               3.5908436839053,
               -1.090719057443]


with np.load('IAST_H2O_CH3OH.npz', allow_pickle=True) as data:
    for var in data:
        exec('{} = data[var].tolist()'.format(var))

del data,var

T = np.asarray(T)
p = np.asarray(p)
yH2O = np.asarray(y1)
yC2H6O = np.asarray(y2)
xC2H6O = np.asarray(xC2H6O)
xH2O = np.asarray(xH2O)


# %% Plot data
#
yH2OPlot = [0, 0.5, 1]
TPlot = [293.15, 323.15, 353.15]
colors = [set_rwth_color('blue'),
          set_rwth_color('orange'),
          set_rwth_color('red')]
j = 0

while j<len(yH2OPlot):

    # Create new figures
    #
    fig, (ax0, ax1, ax2) = plt.subplots(nrows=3,
                                        sharex=True,
                                        figsize=(15/2.54, 20/2.54))

    # Plot data
    #
    i=0

    while i<len(TPlot):

        # Get IAST data
        #
        IndexT=np.array(np.where(np.logical_and(yH2O ==yH2OPlot[j],T==TPlot[i]))).flatten()

        ax0.plot(p[IndexT]/100,
                 xH2O[IndexT] + xC2H6O[IndexT],
                 '-.',
                 c=colors[i],
                 label='IAST,  T = '+str(TPlot[i]-273.15)+' °C' )
        ax1.plot(p[IndexT]/100,
                 xH2O[IndexT] ,
                 '-.',
                 c=colors[i],
                 label='IAST,  T = '+str(TPlot[i]-273.15)+' °C' )
        ax2.plot(p[IndexT]/100,
                 xC2H6O[IndexT],
                 '-.',
                 c=colors[i],
                 label='IAST,  T = '+str(TPlot[i]-273.15)+' °C' )

        # Get fitted data
        #
        p_tmp = np.array([val for val in range(0,50000,150)])
        x_W = np.array([isotherm_multi_sips((val,
                                            TPlot[i],
                                            yH2OPlot[j],
                                            1-yH2OPlot[j],
                                            1,
                                            0), C_MULTISIPS)
                        for _, val in enumerate(p_tmp)])*0.01801528
        x_E = np.array([isotherm_multi_sips((val,
                                            TPlot[i],
                                            yH2OPlot[j],
                                            1-yH2OPlot[j],
                                            0,
                                            1), C_MULTISIPS)
                        for _, val in enumerate(p_tmp)])*0.04607

        ax0.plot(p_tmp/100,
                 x_W+ x_E,
                 '-',
                 c=colors[i],
                 label='Sips,  T = '+str(TPlot[i]-273.15)+' °C' )
        ax1.plot(p_tmp/100,
                 x_W,
                 '-',
                 c=colors[i],
                 label='Sips,  T = '+str(TPlot[i]-273.15)+' °C' )
        ax2.plot(p_tmp/100,
                 x_E,
                 '-',
                 c=colors[i],
                 label='Sips,  T = '+str(TPlot[i]-273.15)+' °C' )

        i+=1

    # Setup axis
    #
    ax0.spines['top'].set_visible(False)
    ax0.spines['right'].set_visible(False)
    ax0.spines['left'].set_linewidth(0.5)
    ax0.spines['bottom'].set_linewidth(0.5)
    ax0.set_xlim(0, 500)
    ax0.set_ylim(0, 0.35)
    ax0.xaxis.set_tick_params(width=0.5)
    ax0.yaxis.set_tick_params(width=0.5)

    ax0.set_ylabel(r'Beladung x$_\mathrm{ges}$ / kg kg$^{-1} \longrightarrow$')
    ax0.legend(loc='best',
               labelspacing  = 0.05,
               frameon=False,
               ncol=2)


    ax1.spines['top'].set_visible(False)
    ax1.spines['right'].set_visible(False)
    ax1.spines['left'].set_linewidth(0.5)
    ax1.spines['bottom'].set_linewidth(0.5)
    ax1.set_xlim(0, 500)
    ax1.set_ylim(0, 0.35)
    ax1.xaxis.set_tick_params(width=0.5)
    ax1.yaxis.set_tick_params(width=0.5)

    ax1.set_ylabel(r'Beladung x$_\mathrm{H2O}$ / kg kg$^{-1} \longrightarrow$')
    # ax1.legend(loc='best',
    #            labelspacing  = 0.05,
    #            frameon=False,
    #            ncol=2)


    ax2.spines['top'].set_visible(False)
    ax2.spines['right'].set_visible(False)
    ax2.spines['left'].set_linewidth(0.5)
    ax2.spines['bottom'].set_linewidth(0.5)
    ax2.set_xlim(0, 500)
    ax2.set_ylim(0, 0.35)
    ax2.xaxis.set_tick_params(width=0.5)
    ax2.yaxis.set_tick_params(width=0.5)

    ax2.set_xlabel(r'Druck p / mbar $\longrightarrow$')
    ax2.set_ylabel(r'Beladung x$_\mathrm{EtOH}$ / kg kg$^{-1} \longrightarrow$')
    # ax2.legend(loc='best',
    #            labelspacing  = 0.05,
    #            frameon=False,
    #            ncol=2)

    j+=1


    #Tight layout
    #
    fontdict = {'family': 'Arial',
                'size': 10}
    matplotlib.rc('font', **fontdict)

    fig.align_ylabels()
    fig.tight_layout()

