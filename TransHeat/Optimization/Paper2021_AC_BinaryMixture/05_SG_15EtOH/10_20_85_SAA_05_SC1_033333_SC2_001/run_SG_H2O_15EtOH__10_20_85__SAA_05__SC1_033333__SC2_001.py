# -*- coding: utf-8 -*-
"""
Created on Fri Aug 23 15:59:13 2019

@author: engelpracht
"""


# %% Imports
#
from autodymola import dymolainterface as dymi


# %% Simulation setup
#
NO_CORES = 7

PATH_DYMOLA = "C:\\Program Files\\Dymola 2021\\bin64\\Dymola.exe"
PATH_DYMOLA_LIBS = ["C:\\Program Files (x86)\\TLK\\Modelica\\TILMedia 3.9.1\\package.moe",
                    "C:\\Program Files (x86)\\TLK\\Modelica\\TIL 3.9.1\\package.moe",
                    "D:\\Engelpracht\\01-Modelica\\01-Bib\\TransHeat\\TransHeat\\package.mo"]

NAME_MODELICA_MODEL = \
    "TransHeat.Publications.Paper2021_AC_BinaryMixture.Tester.TwoBedAdsorptionChiller_SG_H2O_15EtOH"

IS_PURE_FLUID = False
SAVE_DATA_FRAME = False

PATH_PYTHON_WORKING_DIRECTORY = \
    "D:\\Engelpracht\\02-Python\\SG_H2O_15EtOH__10_20_85__SAA_05__SC1_033333__SC2_001"

FIXED_PARAMETERS = {"cyclicSteadyState": 50,
                    "cycleController.T_low": 283.15,
                    "cycleController.T_med": 293.15,
                    "cycleController.T_hot": 358.15,
                    "twoBedAdsorptionChiller.scale_alphaA_evp": 0.5,
                    "twoBedAdsorptionChiller.scale_alphaA_cond": 0.5,
                    "twoBedAdsorptionChiller.scale_D_des_comp1": 0.33333,
                    "twoBedAdsorptionChiller.scale_D_ads_comp1": 0.33333,
                    "twoBedAdsorptionChiller.scale_D_des_comp2": 0.01,
                    "twoBedAdsorptionChiller.scale_D_ads_comp2": 0.01}

HALF_CYCLE_TIME = {"cycleController.t_firstHalfe": [i for i in range(240, 1805, 5)]}

SETUP_INTEGRATION = {'Integration_Method':      'Cvode',
                     'Integration_Tolerance':   0.00001,
                     'Cycles_Per_Result':       1}


# %% Run simulations and summarize main results
#
if __name__ == '__main__':
    if IS_PURE_FLUID:        
        VARIABLES = ["cycleController.t_cycle",
                      "cycleController.T_low",
                      "cycleController.T_med",
                      "cycleController.T_hot",
                      "twoBedAdsorptionChiller.scale_alphaA_evp",
                      "twoBedAdsorptionChiller.scale_alphaA_cond",
                      "twoBedAdsorptionChiller.scale_D_des_comp1",
                      "twoBedAdsorptionChiller.scale_D_ads_comp1",
                      "twoBedAdsorptionChiller.scale_D_des_comp2",
                      "twoBedAdsorptionChiller.scale_D_ads_comp2",
                      "twoBedAdsorptionChiller.alphaA_evp",
                      "twoBedAdsorptionChiller.alphaA_adsorber",
                      "twoBedAdsorptionChiller.alphaA_cond",
                      "twoBedAdsorptionChiller.D_des_comp1",
                      "twoBedAdsorptionChiller.D_ads_comp1",
                      "twoBedAdsorptionChiller.D_des_comp2",
                      "twoBedAdsorptionChiller.D_ads_comp2",
                      "twoBedAdsorptionChiller.adsorptionChiller.summary.mass_sorbent",
                      "twoBedAdsorptionChiller.adsorptionChiller.summary.mass_hx_ads",
                      "integrate",
                      "COP",
                      "SCP_sor",
                      "twoBedAdsorptionChiller.adsorptionChiller.summary.Q_E",
                      "twoBedAdsorptionChiller.adsorptionChiller.summary.Q_A_ads1_input",
                      "twoBedAdsorptionChiller.adsorptionChiller.summary.Q_A_ads2_input",
                      "twoBedAdsorptionChiller.adsorptionChiller.summary.der(Q_E)",
                      "twoBedAdsorptionChiller.adsorptionChiller.summary.Q_flow_ads1_input",
                      "twoBedAdsorptionChiller.adsorptionChiller.summary.Q_flow_ads2_input",
                      "twoBedAdsorptionChiller.adsorptionChiller.summary.adsorberBedOne.x_adsorpt_avg",
                      "twoBedAdsorptionChiller.adsorptionChiller.summary.adsorberBedTwo.x_adsorpt_avg",
                      "twoBedAdsorptionChiller.adsorptionChiller.summary.adsorberBedOne.p_adsorpt_avg",
                      "twoBedAdsorptionChiller.adsorptionChiller.summary.adsorberBedTwo.p_adsorpt_avg",
                      "twoBedAdsorptionChiller.adsorptionChiller.summary.adsorberBedOne.T_adsorpt_avg",
                      "twoBedAdsorptionChiller.adsorptionChiller.summary.adsorberBedTwo.T_adsorpt_avg",
                      "twoBedAdsorptionChiller.adsorptionChiller.summary.adsorberBedOne.T_wall_avg",
                      "twoBedAdsorptionChiller.adsorptionChiller.summary.adsorberBedTwo.T_wall_avg",
                      "twoBedAdsorptionChiller.adsorptionChiller.summary.adsorberBedOne.T_liq_avg",
                      "twoBedAdsorptionChiller.adsorptionChiller.summary.adsorberBedTwo.T_liq_avg",
                      "twoBedAdsorptionChiller.adsorptionChiller.summary.evaporator.p_VLE",
                      "twoBedAdsorptionChiller.adsorptionChiller.summary.evaporator.T_VLE",
                      "twoBedAdsorptionChiller.adsorptionChiller.summary.evaporator.T_wall_avg",
                      "twoBedAdsorptionChiller.adsorptionChiller.summary.evaporator.T_liq_avg",
                      "twoBedAdsorptionChiller.adsorptionChiller.summary.condenser.p_VLE",
                      "twoBedAdsorptionChiller.adsorptionChiller.summary.condenser.T_VLE",
                      "twoBedAdsorptionChiller.adsorptionChiller.summary.condenser.T_wall_avg",
                      "twoBedAdsorptionChiller.adsorptionChiller.summary.condenser.T_liq_avg",
                      "twoBedAdsorptionChiller.adsorptionChiller.adsorberBedOne.WPairCell[1].workingPair.cp_adsorpt",
                      "twoBedAdsorptionChiller.adsorptionChiller.adsorberBedTwo.WPairCell[1].workingPair.cp_adsorpt",
                      "twoBedAdsorptionChiller.adsorptionChiller.adsorberBedOne.WPairCell[1].workingPair.du_avg_dT_x[1]",
                      "twoBedAdsorptionChiller.adsorptionChiller.adsorberBedOne.liquidHeatExchanger.wallCells[1].c",
                      "twoBedAdsorptionChiller.adsorptionChiller.adsorberBedOne.WPairCell[1].workingPair.dh_ads",
                      "twoBedAdsorptionChiller.adsorptionChiller.adsorberBedTwo.WPairCell[1].workingPair.dh_ads",
                      "twoBedAdsorptionChiller.adsorptionChiller.evaporator.phaseSeperator.h_liq",
                      "twoBedAdsorptionChiller.adsorptionChiller.evaporator.phaseSeperator.h_vap",
                      "twoBedAdsorptionChiller.adsorptionChiller.condenser.phaseSeperator.h_liq"]
        
    else:
        VARIABLES = ["cycleController.t_cycle",
                      "cycleController.T_low",
                      "cycleController.T_med",
                      "cycleController.T_hot",
                      "twoBedAdsorptionChiller.scale_alphaA_evp",
                      "twoBedAdsorptionChiller.scale_alphaA_cond",
                      "twoBedAdsorptionChiller.scale_D_des_comp1",
                      "twoBedAdsorptionChiller.scale_D_ads_comp1",
                      "twoBedAdsorptionChiller.scale_D_des_comp2",
                      "twoBedAdsorptionChiller.scale_D_ads_comp2",
                      "twoBedAdsorptionChiller.alphaA_evp",
                      "twoBedAdsorptionChiller.alphaA_adsorber",
                      "twoBedAdsorptionChiller.alphaA_cond",
                      "twoBedAdsorptionChiller.D_des_comp1",
                      "twoBedAdsorptionChiller.D_ads_comp1",
                      "twoBedAdsorptionChiller.D_des_comp2",
                      "twoBedAdsorptionChiller.D_ads_comp2",
                      "twoBedAdsorptionChiller.adsorptionChiller.summary.mass_sorbent",
                      "twoBedAdsorptionChiller.adsorptionChiller.summary.mass_hx_ads",
                      "twoBedAdsorptionChiller.adsorptionChiller.summary.M[1]",
                      "twoBedAdsorptionChiller.adsorptionChiller.summary.M[2]",
                      "integrate",
                      "COP",
                      "SCP_sor",
                      "twoBedAdsorptionChiller.adsorptionChiller.summary.z[1]",
                      "twoBedAdsorptionChiller.adsorptionChiller.summary.z[2]",
                      "twoBedAdsorptionChiller.adsorptionChiller.summary.z_m[1]",
                      "twoBedAdsorptionChiller.adsorptionChiller.summary.z_m[2]",
                      "twoBedAdsorptionChiller.adsorptionChiller.summary.Q_E",
                      "twoBedAdsorptionChiller.adsorptionChiller.summary.Q_A_ads1_input",
                      "twoBedAdsorptionChiller.adsorptionChiller.summary.Q_A_ads2_input",
                      "twoBedAdsorptionChiller.adsorptionChiller.summary.der(Q_E)",
                      "twoBedAdsorptionChiller.adsorptionChiller.summary.Q_flow_ads1_input",
                      "twoBedAdsorptionChiller.adsorptionChiller.summary.Q_flow_ads2_input",
                      "twoBedAdsorptionChiller.adsorptionChiller.summary.adsorberBedOne.x_adsorpt_total_avg",
                      "twoBedAdsorptionChiller.adsorptionChiller.summary.adsorberBedOne.x_adsorpt_avg[1]",
                      "twoBedAdsorptionChiller.adsorptionChiller.summary.adsorberBedOne.x_adsorpt_avg[2]",
                      "twoBedAdsorptionChiller.adsorptionChiller.summary.adsorberBedTwo.x_adsorpt_total_avg",
                      "twoBedAdsorptionChiller.adsorptionChiller.summary.adsorberBedTwo.x_adsorpt_avg[1]",
                      "twoBedAdsorptionChiller.adsorptionChiller.summary.adsorberBedTwo.x_adsorpt_avg[2]",
                      "twoBedAdsorptionChiller.adsorptionChiller.summary.adsorberBedOne.p_adsorpt_total_avg",
                      "twoBedAdsorptionChiller.adsorptionChiller.summary.adsorberBedOne.p_adsorpt_avg[1]",
                      "twoBedAdsorptionChiller.adsorptionChiller.summary.adsorberBedOne.p_adsorpt_avg[2]",
                      "twoBedAdsorptionChiller.adsorptionChiller.summary.adsorberBedTwo.p_adsorpt_total_avg",
                      "twoBedAdsorptionChiller.adsorptionChiller.summary.adsorberBedTwo.p_adsorpt_avg[1]",
                      "twoBedAdsorptionChiller.adsorptionChiller.summary.adsorberBedTwo.p_adsorpt_avg[2]",
                      "twoBedAdsorptionChiller.adsorptionChiller.summary.adsorberBedOne.T_adsorpt_avg",
                      "twoBedAdsorptionChiller.adsorptionChiller.summary.adsorberBedTwo.T_adsorpt_avg",
                      "twoBedAdsorptionChiller.adsorptionChiller.summary.adsorberBedOne.T_wall_avg",
                      "twoBedAdsorptionChiller.adsorptionChiller.summary.adsorberBedTwo.T_wall_avg",
                      "twoBedAdsorptionChiller.adsorptionChiller.summary.adsorberBedOne.T_liq_avg",
                      "twoBedAdsorptionChiller.adsorptionChiller.summary.adsorberBedTwo.T_liq_avg",
                      "twoBedAdsorptionChiller.adsorptionChiller.summary.evaporator.x_m[1]",
                      "twoBedAdsorptionChiller.adsorptionChiller.summary.evaporator.x_m[2]",
                      "twoBedAdsorptionChiller.adsorptionChiller.summary.evaporator.y_m[1]",
                      "twoBedAdsorptionChiller.adsorptionChiller.summary.evaporator.y_m[2]",
                      "twoBedAdsorptionChiller.adsorptionChiller.summary.evaporator.p_VLE",
                      "twoBedAdsorptionChiller.adsorptionChiller.summary.evaporator.T_VLE",
                      "twoBedAdsorptionChiller.adsorptionChiller.summary.evaporator.T_wall_avg",
                      "twoBedAdsorptionChiller.adsorptionChiller.summary.evaporator.T_liq_avg",
                      "twoBedAdsorptionChiller.adsorptionChiller.summary.condenser.x_m[1]",
                      "twoBedAdsorptionChiller.adsorptionChiller.summary.condenser.x_m[2]",
                      "twoBedAdsorptionChiller.adsorptionChiller.summary.condenser.y_m[1]",
                      "twoBedAdsorptionChiller.adsorptionChiller.summary.condenser.y_m[2]",
                      "twoBedAdsorptionChiller.adsorptionChiller.summary.condenser.p_VLE",
                      "twoBedAdsorptionChiller.adsorptionChiller.summary.condenser.T_VLE",
                      "twoBedAdsorptionChiller.adsorptionChiller.summary.condenser.T_wall_avg",
                      "twoBedAdsorptionChiller.adsorptionChiller.summary.condenser.T_liq_avg",
                      "twoBedAdsorptionChiller.adsorptionChiller.adsorberBedOne.WPairCell[1].workingPair.cp_adsorpt[1]",
                      "twoBedAdsorptionChiller.adsorptionChiller.adsorberBedOne.WPairCell[1].workingPair.cp_adsorpt[2]",
                      "twoBedAdsorptionChiller.adsorptionChiller.adsorberBedOne.WPairCell[1].workingPair.du_avg_dT_x[1]",
                      "twoBedAdsorptionChiller.adsorptionChiller.adsorberBedTwo.WPairCell[1].workingPair.cp_adsorpt[1]",
                      "twoBedAdsorptionChiller.adsorptionChiller.adsorberBedTwo.WPairCell[1].workingPair.cp_adsorpt[2]",
                      "twoBedAdsorptionChiller.adsorptionChiller.adsorberBedTwo.WPairCell[1].workingPair.du_avg_dT_x[1]",
                      "twoBedAdsorptionChiller.adsorptionChiller.adsorberBedOne.liquidHeatExchanger.wallCells[1].c",
                      "twoBedAdsorptionChiller.adsorptionChiller.adsorberBedOne.WPairCell[1].workingPair.dh_ads[1]",
                      "twoBedAdsorptionChiller.adsorptionChiller.adsorberBedOne.WPairCell[1].workingPair.dh_ads[2]",
                      "twoBedAdsorptionChiller.adsorptionChiller.adsorberBedTwo.WPairCell[1].workingPair.dh_ads[1]",
                      "twoBedAdsorptionChiller.adsorptionChiller.adsorberBedTwo.WPairCell[1].workingPair.dh_ads[2]",
                      "twoBedAdsorptionChiller.adsorptionChiller.evaporator.phaseSeperator.flash_calculation.h_liq_avg_m",
                      "twoBedAdsorptionChiller.adsorptionChiller.evaporator.phaseSeperator.flash_calculation.h_vap_avg_m",
                      "twoBedAdsorptionChiller.adsorptionChiller.condenser.phaseSeperator.flash_calculation.h_liq_avg_m",
                      "twoBedAdsorptionChiller.adsorptionChiller.summary.evaporator.Dh_vap"]
        
    PATHS_WDRED = dymi.create_directories(PATH_PYTHON_WORKING_DIRECTORY,
                                          NO_CORES)
    
    REAL_CORES = \
        dymi.simulate_extended_model_parallel(NO_CORES,
                                              PATH_DYMOLA,
                                              PATH_DYMOLA_LIBS,
                                              NAME_MODELICA_MODEL,
                                              PATHS_WDRED,
                                              FIXED_PARAMETERS,
                                              HALF_CYCLE_TIME,
                                              SETUP_INTEGRATION,
                                              FIXED_PARAMETERS["cyclicSteadyState"],
                                              SAVE_DATA_FRAME,
                                              VARIABLES)

    RESULTS = dymi.delete_directories(NO_CORES,
                                      REAL_CORES,
                                      PATH_PYTHON_WORKING_DIRECTORY,
                                      PATHS_WDRED)

    PF = dymi.delete_results(PATH_PYTHON_WORKING_DIRECTORY,
                              RESULTS,
                              SAVE_DATA_FRAME = SAVE_DATA_FRAME)

    if IS_PURE_FLUID:
        RESULTS_CSS = \
            dymi.summarize_results_single_adsorption(PATH_PYTHON_WORKING_DIRECTORY,
                                                      PATH_DYMOLA,
                                                      SAVE_DATA_FRAME = SAVE_DATA_FRAME)
    else:
        RESULTS_CSS = \
            dymi.summarize_results_multi_adsorption(PATH_PYTHON_WORKING_DIRECTORY,
                                                    PATH_DYMOLA,
                                                    SAVE_DATA_FRAME = SAVE_DATA_FRAME)
