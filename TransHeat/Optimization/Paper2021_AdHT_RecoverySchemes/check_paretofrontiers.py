# -*- coding: utf-8 -*-
"""
Created on Fri Mar 19 15:58:15 2021

@author: Engelpracht
"""


#%% Imports
#
import matplotlib
import matplotlib.pyplot as plt
import numpy as np
import os
import pandas as pd
import pickle


#%% Paths
#
PATH = [\
        os.path.realpath(os.path.join('.','25_90_110','01-TB','03-PFexall_AD_SC_VAds','ParetoFrontier.pkl')),
        os.path.realpath(os.path.join('.','25_90_110','01-TB','05-PFexall_AD_SC_VAds_ScalesAndBounds','ParetoFrontier.pkl')),
        os.path.realpath(os.path.join('.','25_90_110','02-HR','03-PFexall_AD_SC_VAds','ParetoFrontier.pkl')),
        os.path.realpath(os.path.join('.','25_90_110','02-HR','05-PFexall_AD_SC_VAds_ScalesAndBounds','ParetoFrontier.pkl')),
        os.path.realpath(os.path.join('.','25_90_110','03-MR','03-PFexall_AD_SC_VAds','ParetoFrontier.pkl')),
        os.path.realpath(os.path.join('.','25_90_110','03-MR','05-PFexall_AD_SC_VAds_ScalesAndBounds','ParetoFrontier.pkl')),
        os.path.realpath(os.path.join('.','25_90_110','04-HMR','03-PFexall_AD_SC_VAds','ParetoFrontier.pkl')),
        os.path.realpath(os.path.join('.','25_90_110','04-HMR','05-PFexall_AD_SC_VAds_ScalesAndBounds','ParetoFrontier.pkl'))\
        ]

RECOVERY = [\
            False,
            False,
            True,
            True,
            True,
            True,
            True,
            True
            ]

PATH = [\
        os.path.realpath(os.path.join('.','25_90_110_K','01-TB','03-PFexall_AD_SC_VAds','ParetoFrontier.pkl')),
        os.path.realpath(os.path.join('.','25_90_110_K','02-HR','03-PFexall_AD_SC_VAds','ParetoFrontier.pkl')),
        os.path.realpath(os.path.join('.','25_90_110_K','02-HR','04-PFexall_AD_SC_VAds_ReOpt','ParetoFrontier.pkl')),
        os.path.realpath(os.path.join('.','25_90_110_K','03-MR','03-PFexall_AD_SC_VAds','ParetoFrontier.pkl')),
        os.path.realpath(os.path.join('.','25_90_110_K','04-HMR','03-PFexall_AD_SC_VAds','ParetoFrontier.pkl')),
        os.path.realpath(os.path.join('.','25_90_110_K','04-HMR','04-PFexall_AD_SC_VAds_ReOpt','ParetoFrontier.pkl'))
        ]

#RECOVERY = [\
#            False,
#            True,
#            True,
#            True,
#            True,
#            True
#            ]
#
#PATH = [os.path.realpath(os.path.join('.','25_90_90_110','01-TB','03-PFexall_AD_SC_VAds','ParetoFrontier.pkl')),
#        os.path.realpath(os.path.join('.','25_90_90_110','01-TB','05-PFexall_AD_SC_VAds_ScalesAndBounds','ParetoFrontier.pkl')),
#        os.path.realpath(os.path.join('.','25_90_90_110','02-HR','03-PFexall_AD_SC_VAds','ParetoFrontier.pkl')),
#        os.path.realpath(os.path.join('.','25_90_90_110','02-HR','05-PFexall_AD_SC_VAds_ScalesAndBounds','ParetoFrontier.pkl')),
#        os.path.realpath(os.path.join('.','25_90_90_110','03-MR','03-PFexall_AD_SC_VAds','ParetoFrontier.pkl')),
#        os.path.realpath(os.path.join('.','25_90_90_110','03-MR','05-PFexall_AD_SC_VAds_ScalesAndBounds','ParetoFrontier.pkl')),
#        os.path.realpath(os.path.join('.','25_90_90_110','04-HMR','03-PFexall_AD_SC_VAds','ParetoFrontier.pkl')),
#        os.path.realpath(os.path.join('.','25_90_90_110','04-HMR','05-PFexall_AD_SC_VAds_ScalesAndBounds','ParetoFrontier.pkl'))]
#
#RECOVERY = [False,
#            False,
#            True,
#            True,
#            True,
#            True,
#            True,
#            True]
#
#PATH = [os.path.realpath(os.path.join('.','25_90_90_110_K','01-TB','03-PFexall_AD_SC_VAds','ParetoFrontier.pkl')),
#        os.path.realpath(os.path.join('.','25_90_90_110_K','02-HR','03-PFexall_AD_SC_VAds','ParetoFrontier.pkl')),
#        os.path.realpath(os.path.join('.','25_90_90_110_K','03-MR','03-PFexall_AD_SC_VAds','ParetoFrontier.pkl')),
#        os.path.realpath(os.path.join('.','25_90_90_110_K','04-HMR','03-PFexall_AD_SC_VAds','ParetoFrontier.pkl'))]
#
#RECOVERY = [False,
#            True,
#            True,
#            True]

#%% Definition of functions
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
    
    
def calculate_time_constant(n_fin, h_fin, t_fin, m_or_k=True):
    r"""Calculate time constant of adsorber heat exchanger
     """
    # Material properties
    #
    rho_alu = 2700
    c_alu = 920
    lambda_alu = 215
      
    rho_water = 1000
    c_water = 4200
    
    alpha = 0.482*331
    rho_bulk = 761
    
    # Definition of parameters describing adsorber geometry
    #
    pi = np.pi
    n_tube = 10
    d_inner = 0.0888
    t_wall = 0.00032
    l_tube = 0.5
    l_tube_wFins = 0.475
    
    n_diversions = n_tube-1
    d_diversion_inner = d_inner
    t_diversion = t_wall
    
    d_feed_inner = d_inner
    t_feed = t_wall
    l_feed = 0
    
    # Calculation of output parameters - Geometry
    #
    d_outer = d_inner + 2*t_wall
    d_mash= np.sqrt(4/pi)*(2*h_fin+d_outer)
    
    l_diversion= pi*(2*h_fin+d_outer)/2
    l_hx= n_tube*l_tube + n_diversions*l_diversion + l_feed
    
    V_inner= l_tube*(pi/4*(d_outer**2-d_inner**2))
    V_outer= n_fin*t_fin*((2*h_fin+d_outer)**2-pi/4*d_outer**2)
    V_ad= ((2*h_fin+d_outer)**2-pi/4*d_outer**2)*l_tube_wFins - V_outer
    
    # Calculation of output parameters - Masses
    #
    m_alu_feed= l_feed*pi/4*((d_feed_inner+2*t_feed)**2 - d_feed_inner**2)*rho_alu
    m_alu_diversion=n_diversions*l_diversion*pi/4*((d_diversion_inner+2*t_diversion)**2-d_diversion_inner**2)*rho_alu
    m_alu_tube = n_tube*(V_inner+V_outer)*rho_alu
    m_alu=m_alu_tube + m_alu_diversion + m_alu_feed
    
    m_water_feed=l_feed*(pi/4*d_feed_inner**2)*rho_water
    m_water_diversion=n_diversions*l_diversion*pi/4*(d_diversion_inner**2)*rho_water
    m_water_tube=n_tube*l_tube*(pi/4*d_inner**2)*rho_water
    m_water=m_water_tube +m_water_diversion + m_water_feed
    
    m_ad=n_tube*V_ad*rho_bulk
    
    # Calculation of output parameters - Heat Transfer
    #
    A_hxOuter=n_tube*pi*d_outer*(l_tube_wFins-n_fin*t_fin)
    A_fin=n_tube*2*(n_fin-1)*((2*h_fin+d_outer)**2-pi/4*d_outer**2)
    
    phi_star=1.28*(d_outer+2*h_fin)/d_outer*np.sqrt(((d_outer+2*h_fin)/(d_outer+2*h_fin))-0.2)
    phi=(phi_star-1)*(1+0.35*np.log(phi_star))
    X=phi*(d_outer/2)*np.sqrt((2*alpha)/(lambda_alu*t_fin))
    eta_fin=np.tanh(X)/X
    
    k_outer=A_hxOuter*alpha
    k_fin=A_fin*alpha*eta_fin
    alphaA=k_outer + k_fin
            
    A = A_hxOuter+A_fin
    m_sor = m_ad
    m_hx = m_alu
    k = alphaA
    
    # Calculate characteristic numbers
    #
    A_to_m = A/m_sor
    m_to_m = m_hx/m_ad
    k_to_C_sor = k/(m_sor*1000)
    k_to_C_hx = k/(m_hx*c_alu)
    k_to_C_sor_hx = k/(m_sor*1000 + m_hx*c_alu)
    k_to_C_sor_hx_fl = k/(m_sor*1000 + m_hx*c_alu + m_water*c_water)
    
    # Return time constant of heat exchanger or mass of sorbent
    #
    if m_or_k:
        return m_sor
    else:
        return 1/k_to_C_sor_hx
    
    
def plot_results(path, recovery, axes = None):
    # Load results
    #
    df_results = pickle.load(open(path, "rb"))
    
    # Create figure
    #
    if axes is None:
        fig, ((ax1, ax2, ax3, ax4), 
              (ax5, ax6, ax7, ax8), 
              (ax9, ax10, ax11, ax12)) = plt.subplots(3,4,
                                                      sharex=True,
                                                      figsize=(35/2.54, 20/2.54))
    else:
        fig = axes[1]
        ax1 = axes[2][0]
        ax2 = axes[2][1]
        ax3 = axes[2][2]
        ax4 = axes[2][3]
        ax5 = axes[2][4]
        ax6 = axes[2][5]
        ax7 = axes[2][6]
        ax8 = axes[2][7]
        ax9 = axes[2][8]
        ax10 = axes[2][9]
        ax11 = axes[2][10]
        ax12 = axes[2][11]
        
    ax = [ax1, ax2, ax3, ax4, ax5, ax6, ax7, ax8, ax9, ax10, ax11, ax12]
    
    # Plot Pareto frontier
    #
    ax1.plot(df_results['COP_ex'].values,
             df_results['SHP_sor_ads_evp_cond'].values,
             c=set_rwth_color('blue'))
    
    # Plot cycle time
    #
    if recovery:
        tau = 2*df_results['tau_ph_predes'].values + \
              2*df_results['tau_use_des'].values + \
              2*df_results['tau_rec1'].values
              
    else:
        tau = 2*df_results['tau_ph_predes'].values + \
              2*df_results['tau_use_des'].values
              
    ax2.plot(df_results['COP_ex'].values,
             tau,
             c=set_rwth_color('blue'))
    
    # Plot phase times
    #
    ax3.plot(df_results['COP_ex'].values,
             df_results['tau_ph_predes'].values,
             c=set_rwth_color('blue'),
             ls='-',
             label='Pre-heating / Pre-desorption')
    
    if recovery:
        ax3.plot(df_results['COP_ex'].values,
                 df_results['tau_rec1'].values,
                 c=set_rwth_color('red'),
                 ls='--',
                 label='Recovery')
    
    ax4.plot(df_results['COP_ex'].values,
             df_results['tau_use_des'].values,
             c=set_rwth_color('blue'))
    
    
    # Plot characteristic number of adsorber heat exchanger
    #
    tau_hx = calculate_time_constant(df_results['n_fin'].values,
                                     df_results['h_fin'].values,
                                     df_results['t_fin'].values,
                                     False)
    
    ax5.plot(df_results['COP_ex'].values,
             tau_hx,
             c=set_rwth_color('blue'))
    
    # Plot number of fins
    #
    ax6.plot(df_results['COP_ex'].values,
             df_results['n_fin'].values,
             c=set_rwth_color('blue'))
    
    # Plot height of fins
    #
    ax7.plot(df_results['COP_ex'].values,
             df_results['h_fin'].values*1000,
             c=set_rwth_color('blue'))
    
    # Plot thickness of fins
    #
    ax8.plot(df_results['COP_ex'].values,
             [round(val,2) for val in df_results['t_fin'].values*1000],
             c=set_rwth_color('blue'))
    
    
    # Plot scaling factors
    #
    ax9.plot(df_results['COP_ex'].values,
             df_results['scale_cond'].values,
             c=set_rwth_color('blue'))
    
    ax10.plot(df_results['COP_ex'].values,
             df_results['scale_evp'].values,
             c=set_rwth_color('blue'))
    
    # Plot volume flow rate during use phase
    #
    ax11.plot(df_results['COP_ex'].values,
             df_results['V_flow_ads'].values*60*1000,
             c=set_rwth_color('blue'))
    
    # Plot average useful heat flow rate
    #
    m_sor = calculate_time_constant(df_results['n_fin'].values,
                                    df_results['h_fin'].values,
                                    df_results['t_fin'].values,
                                    True)
#    print(m_sor)
#    ax12.plot(df_results['COP_ex'].values,
#             df_results['SHP_sor'].values*2*m_sor,
#             c=set_rwth_color('blue'))
    
    # Setup axis
    #
    for _, val_ax in enumerate(ax):
        val_ax.spines['top'].set_visible(False)
        val_ax.spines['right'].set_visible(False)
        val_ax.spines['left'].set_linewidth(0.5)
        val_ax.spines['bottom'].set_linewidth(0.5)
        val_ax.xaxis.set_tick_params(width=0.5)
        val_ax.yaxis.set_tick_params(width=0.5)
    
    for _, val_ax in enumerate([ax9, ax10, ax11, ax12]):
        val_ax.set_xlabel(r'COP$_\mathrm{ex}$ / J J$^{-1} \longrightarrow$')
    
    ax1.set_ylabel(r'SHP$_\mathrm{tot}$ / W kg$^{-1} \longrightarrow$')
    ax2.set_ylabel(r'$\tau_\mathrm{cycle}$ / s $\longrightarrow$')
    if recovery:
        ax3.set_ylabel(r'$\tau_\mathrm{phases}$ / s $\longrightarrow$')
    else:
        ax3.set_ylabel(r'$\tau_\mathrm{pre-heating/pre-des}$ / s $\longrightarrow$')
    ax4.set_ylabel(r'$\tau_\mathrm{ads/des}$ / s $\longrightarrow$')
    
    ax5.set_ylabel(r'$\tau_\mathrm{hx}$ / s $\longrightarrow$')
    ax6.set_ylabel(r'n$_\mathrm{fins}$ / - $\longrightarrow$')
    ax7.set_ylabel(r'h$_\mathrm{fin}$ / mm $\longrightarrow$')
    ax8.set_ylabel(r't$_\mathrm{fin}$ / mm $\longrightarrow$')
    
    ax9.set_ylabel(r'SC$_\mathrm{cond}$ / - $\longrightarrow$')
    ax10.set_ylabel(r'SC$_\mathrm{evap}$ / - $\longrightarrow$')
    ax11.set_ylabel(r'$\dot{V}_\mathrm{ads}$ / l min$^{-1} \longrightarrow$')
    ax12.set_ylabel(r'$\overline{\dot{Q}}_\mathrm{ads}$ / W $\longrightarrow$')
    
    if recovery:
        ax3.legend(loc='best',
                   labelspacing  = 0.05,
                   frameon=False)
    
    # Tight layout
    #
    fontdict = {'family': 'Arial',
                'size': 10}
    matplotlib.rc('font', **fontdict)
    
    fig.align_ylabels()
    fig.tight_layout()
    
    # Return results
    #
    return [df_results,
            fig,
            [ax1, ax2, ax3, ax4, ax5, ax6, ax7, ax8, ax9, ax10, ax11, ax12]]
    
#%% Plot results
#        
results = [None] * len(PATH)

for ind, val in enumerate(PATH):
#    if ind == 0:
    results[ind] = plot_results(val, RECOVERY[ind])
        
#    else:
#        results[ind] = plot_results(val, RECOVERY[ind], results[ind-1])


#%%
# Create figure
#
fig, ax = plt.subplots(figsize=(35/2.54, 20/2.54))

for ind, val in enumerate(results):
    val = val[0]
    ax.scatter(val['COP_ex'].values,
               val['SHP_sor_ads_evp_cond'].values,
               label='Result '+str(ind+1))

ax.spines['top'].set_visible(False)
ax.spines['right'].set_visible(False)
ax.spines['left'].set_linewidth(0.5)
ax.spines['bottom'].set_linewidth(0.5)
ax.xaxis.set_tick_params(width=0.5)
ax.yaxis.set_tick_params(width=0.5)

ax.set_xlabel(r'COP$_\mathrm{ex}$ / J J$^{-1} \longrightarrow$')
ax.set_ylabel(r'SHP$_\mathrm{tot}$ / W kg$^{-1} \longrightarrow$')
ax.set_xlim(left=0.5)
   
ax.legend(loc='best',
           labelspacing  = 0.05,
           frameon=False)     
      
fontdict = {'family': 'Arial',
            'size': 10}
matplotlib.rc('font', **fontdict)

fig.align_ylabels()
fig.tight_layout()  