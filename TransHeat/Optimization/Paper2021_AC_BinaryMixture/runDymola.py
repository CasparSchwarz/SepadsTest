# -*- coding: utf-8 -*-
"""
Created on Fri Aug 23 15:59:13 2019

@author: engelpracht
"""

# %% Imports
#
import matplotlib
import matplotlib.pyplot as plt
import multiprocessing as mp
import numpy as np
import os
import pandas as pd
import pickle
import shutil

from dymola.dymola_interface import DymolaInterface
from math import ceil
from modelicares import SimRes


# %% Simulation setup
#
NO_CORES = 5

PATH_DYMOLA = "C:\\Program Files\\Dymola 2021\\bin64\\Dymola.exe"
PATH_DYMOLA_LIBS = ["C:\\Program Files (x86)\\TLK\\Modelica\\TILMedia 3.9.1\\package.moe",
                    "C:\\Program Files (x86)\\TLK\\Modelica\\TIL 3.9.1\\package.moe",
                    "D:\\Engelpracht\\01-Modelica\\01-Bib\\TransHeat\\TransHeat\\package.mo"]

NAME_MODELICA_MODEL = \
    "TransHeat.Publications.Paper2021_AC_BinaryMixture.Tester.TwoBedAdsorptionChiller_SG_H2O_10EtOH"

IS_PURE_FLUID = False
SAVE_DATA_FRAME = True

PATH_PYTHON_WORKING_DIRECTORY = \
    "D:\\Engelpracht\\02-Python\\SG_H2O_10EtOH__10_20_85__SAA_1__SC1_1__SC2_1"

FIXED_PARAMETERS = {"cycleController.T_low": 283.15,
                    "cycleController.T_med": 293.15,
                    "cycleController.T_hot": 358.15,
                    "twoBedAdsorptionChiller.scale_alphaA_evp": 1,
                    "twoBedAdsorptionChiller.scale_alphaA_cond": 1,
                    "twoBedAdsorptionChiller.scale_D_des_comp1": 1,
                    "twoBedAdsorptionChiller.scale_D_ads_comp1": 1,
                    "twoBedAdsorptionChiller.scale_D_des_comp2": 1,
                    "twoBedAdsorptionChiller.scale_D_ads_comp2": 1}

HALF_CYCLE_TIME = {"cycleController.t_firstHalfe": [i for i in range(125, 1905, 5)]}


# %% Definition of functions
#
def set_rwth_color(name, brightness=100):
    r"""Write hex-code of color.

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


def create_directories(PATH_PYTHON_WORKING_DIRECTORY: str, NO_CORES: int) -> dict:
    r"""Create directories required for parellel processing.

    Parameters
    ----------
    PATH_PYTHON_WORKING_DIRECTORY : str
        Path of main python working directory.
    NO_CORES : int
        Number of cores used for parellel processing.

    Returns
    -------
    dict
        Dict containing paths of all working and result directories.

    """
    # Create path names
    #
    PATHS = {"WD":  [None] * NO_CORES,
             "RES": [None] * NO_CORES}

    for ind in range(0, NO_CORES, 1):
        PATHS["WD"][ind] = os.path.join(PATH_PYTHON_WORKING_DIRECTORY, "WD_"+str(ind+1))
        PATHS["RES"][ind] = os.path.join(PATH_PYTHON_WORKING_DIRECTORY, "RES_"+str(ind+1))

    # Create working and result directories
    #
    try:
        os.makedirs(os.path.join(PATH_PYTHON_WORKING_DIRECTORY, "RES"))

    except OSError as ex:
        print((str(ex)))

    for key in PATHS.keys():
        for _, path in enumerate(PATHS[key]):
            try:
                os.makedirs(path)

            except OSError as ex:
                print((str(ex)))

    # Return list with path names
    #
    return PATHS


def create_problem_name(NAME_MODELICA_MODEL: str,
                        FIXED_PARAMETERS: dict,
                        HALF_CYCLE_TIME: dict) -> str:
    r"""Create name of extended model.

    Parameters
    ----------
    NAME_MODELICA_MODEL : str
        Name of Modelica model in main library.
    FIXED_PARAMETERS : dict
        Dict containing names and values of parameters.
    HALF_CYCLE_TIME : dict
        Dict containing values of half cycle time that shall be simulated.

    Returns
    -------
    str
        Name of extended model.

    """
    # Extend model name by fixed parameters
    #
    extended_model_name = NAME_MODELICA_MODEL

    tmp_ind = 0
    for key, item in FIXED_PARAMETERS.items():
        if tmp_ind == 0:
            extended_model_name = extended_model_name + "(" + key + "=" + str(item) + ","
            tmp_ind += 1

        else:
            extended_model_name = extended_model_name + key + "=" + str(item) + ","

    # Extend model by parameter describing halfe cycle time
    #
    return extended_model_name + list(HALF_CYCLE_TIME.keys())[0] + "=" + \
        str(HALF_CYCLE_TIME[list(HALF_CYCLE_TIME.keys())[0]]) + ")"


def simulate_extended_model(PATH_DYMOLA: str,
                            PATH_DYMOLA_LIBS: list,
                            NAME_MODELICA_MODEL: str,
                            PATHS_WDRED: dict,
                            FIXED_PARAMETERS: dict,
                            HALF_CYCLE_TIME: dict,
                            CYCLICSTEADYSTATE: int = 30,
                            SAVE_DATA_FRAME: bool = False,
                            VARIABLES_DATA_FRAME: list = None) -> pd.core.frame.DataFrame:
    r"""Simulate Modelica model according to varied parameter.

    Parameters
    ----------
    PATH_DYMOLA : str
        Path to Dymola.exe.
    PATH_DYMOLA_LIBS : list
        List containing pathes to Modelica libraries required by Modelica model.
    NAME_MODELICA_MODEL : str
        Name of Modelica model in main library.
    PATHS_WDRED : dict
        Dict containing path of working and result directories.
    FIXED_PARAMETERS : dict
        Dict containing names and values of parameters.
    HALF_CYCLE_TIME : dict
        Dict containing values of half cycle time that shall be simulated.
    CYCLICSTEADYSTATE : int = 30
        Cycle at which cyclic-steady-state condition is reached.
    SAVE_DATA_FRAME : bool = False
        Save results at cyclic-state-state condition as data frame instead of saving all results.
        Also uses fixed intervall length of 1 s (i.e., detailed values).
    VARIABLES_DATA_FRAME : list = None
        Variables that are stored at cyclic-steady-state condition to data frame.

    Returns
    -------
    DataFrame :
        Data frame with half cycle time, COP and SCP at cyclic-steady-state condition.

    """
    # Initiate Dymola interface to start dymola
    #
    DYMOLA = None
    COUNTER = 0
    while DYMOLA == None and COUNTER < 100:
        DYMOLA = DymolaInterface(PATH_DYMOLA)
        COUNTER += 1

    # Load libraries and change working directory
    #
    for _, lib in enumerate(PATH_DYMOLA_LIBS):
        DYMOLA.openModel(path=lib)

    DYMOLA.cd(PATHS_WDRED["WD"])
    DYMOLA.experimentSetupOutput(events=True)

    # Create empty data frame to store main results: Dict is only allowed to contain one parameter
    #
    columns = [list(HALF_CYCLE_TIME.keys())[0]]

    for keys in FIXED_PARAMETERS.keys():
        columns.append(keys)

    columns.append('COP')
    columns.append('SCP_sor')

    df_results = pd.DataFrame(index=np.arange(len(HALF_CYCLE_TIME[list(HALF_CYCLE_TIME.keys())[0]])),
                              columns=columns)
    df_results = df_results.fillna(0)

    # Run simulations
    #
    for ind, val in enumerate(HALF_CYCLE_TIME[list(HALF_CYCLE_TIME.keys())[0]]):
        # For debugging
        #
        print("Cycle time t_half = " + str(val) + " s")

        # Simulation of extended model
        #
        if SAVE_DATA_FRAME:
            # Run simulation
            #
            result = \
                DYMOLA.simulateExtendedModel(problem=\
                                                  create_problem_name(NAME_MODELICA_MODEL,
                                                                      FIXED_PARAMETERS,
                                                                      {list(HALF_CYCLE_TIME.keys())[0]: val}),
                                              startTime=0,
                                              stopTime=(2*val)*(CYCLICSTEADYSTATE+1),
                                              outputInterval=1.0,
                                              method="Dassl",
                                              tolerance=0.001,
                                              resultFile=\
                                                  os.path.join(PATHS_WDRED["RES"],
                                                              "HalfCycleTime__"+str(val)),
                                              finalNames=['COP',
                                                          'SCP_sor'])

            # Load results, export results to data frame, find css condition, and save data frame
            #
            sim_result = SimRes(os.path.join(PATHS_WDRED["RES"], "HalfCycleTime__"+str(val)+".mat"))
            sim_result = sim_result.to_pandas(names=VARIABLES_DATA_FRAME)
            sim_names = sim_result.columns.to_list()

            for ind_names, val_names in enumerate(sim_names):
                sim_names[ind_names] = val_names[:val_names.find('/')-1]

            sim_result.columns = sim_names
            sim_result = sim_result.reset_index()
            sim_result.rename(columns={'Time / s': 'Time'}, inplace=True)

            sim_result = sim_result[sim_result["integrate"] == 1]

            with open(os.path.join(PATHS_WDRED["RES"],
                                   "HalfCycleTime__" + str(val) + ".pkl"), "wb") as output_file:
                pickle.dump(sim_result, output_file)

            os.remove(os.path.join(PATHS_WDRED["RES"], "HalfCycleTime__" + str(val) + ".mat"))

        else:
            # Run simulation
            #
            result = \
                DYMOLA.simulateExtendedModel(problem=\
                                                  create_problem_name(NAME_MODELICA_MODEL,
                                                                      FIXED_PARAMETERS,
                                                                      {list(HALF_CYCLE_TIME.keys())[0]: val}),
                                              startTime=0,
                                              stopTime=(2*val)*(CYCLICSTEADYSTATE+1),
                                              method="Dassl",
                                              tolerance=0.001,
                                              resultFile=\
                                                  os.path.join(PATHS_WDRED["RES"],
                                                              "HalfCycleTime__"+str(val)),
                                              finalNames=['COP',
                                                          'SCP_sor'])

        # Stora data in data frame
        #
        df_results.loc[ind, list(HALF_CYCLE_TIME.keys())[0]] = val

        for key, item in FIXED_PARAMETERS.items():
            df_results.loc[ind, key] = item

        df_results.loc[ind, 'COP'] = result[1][0]
        df_results.loc[ind, 'SCP_sor'] = result[1][1]

        with open(os.path.join(PATHS_WDRED["RES"],
                               "DataFrame.pkl"), "wb") as output_file:
            pickle.dump(df_results, output_file)

    # Return results
    #
    DYMOLA.close()

    return df_results


def simulate_extended_model_parallel(NO_CORES: int,
                                     PATH_DYMOLA: str,
                                     PATH_DYMOLA_LIBS: list,
                                     NAME_MODELICA_MODEL: str,
                                     PATHS_WDRED: dict,
                                     FIXED_PARAMETERS: dict,
                                     HALF_CYCLE_TIME: dict,
                                     CYCLICSTEADYSTATE: int = 30,
                                     SAVE_DATA_FRAME: bool = False,
                                     VARIABLES_DATA_FRAME: list = None) -> int:
    r"""Simulate Modelica model in parallel according to varied parameter.

    Parameters
    ----------
    NO_CORES : int
        Number of cores used for parellel processing.
    PATH_DYMOLA : str
        Path to Dymola.exe.
    PATH_DYMOLA_LIBS : list
        List containing pathes to Modelica libraries required by Modelica model.
    NAME_MODELICA_MODEL : str
        Name of Modelica model in main library.
    PATHS_WDRED : dict
        Dict containing path of working and result directories.
    FIXED_PARAMETERS : dict
        Dict containing names and values of parameters.
    HALF_CYCLE_TIME : dict
        Dict containing values of half cycle time that shall be simulated.
    CYCLICSTEADYSTATE : int = 30
        Cycle at which cyclic-steady-state condition is reached.
    SAVE_DATA_FRAME : bool = False
        Save results at cyclic-state-state condition as data frame instead of saving all results.
        Also uses fixed intervall length of 1 s (i.e., detailed values).
    VARIABLES_DATA_FRAME : list = None
        Variables that are stored at cyclic-steady-state condition to data frame.

    Returns
    -------
    int :
        Real number of cores used for parellel processing.

    """
    # Divide cycle times equally
    #
    CYCLE_TIMES_LIST = HALF_CYCLE_TIME[list(HALF_CYCLE_TIME.keys())[0]]
    NO_ELEMENTS = ceil(len(CYCLE_TIMES_LIST)/NO_CORES)

    CYCLE_TIMES = [CYCLE_TIMES_LIST[i * NO_ELEMENTS:(i + 1) * NO_ELEMENTS]
                   for i in range((len(CYCLE_TIMES_LIST) + NO_ELEMENTS - 1) // NO_ELEMENTS)]

    # Execute simulations
    #
    print("Start " + str(len(CYCLE_TIMES_LIST)) + " simulations using " +
          str(min(len(CYCLE_TIMES), NO_CORES)) + " cores!")

    PROCESS_LIST = []
    for no_core in range(0, min(len(CYCLE_TIMES),NO_CORES), 1):
        p = mp.Process(target=simulate_extended_model,
                       args=(PATH_DYMOLA,
                             PATH_DYMOLA_LIBS,
                             NAME_MODELICA_MODEL,
                             {"WD": PATHS_WDRED["WD"][no_core],
                             "RES": PATHS_WDRED["RES"][no_core]},
                             FIXED_PARAMETERS,
                             {list(HALF_CYCLE_TIME.keys())[0]: CYCLE_TIMES[no_core]},
                             CYCLICSTEADYSTATE,
                             SAVE_DATA_FRAME,
                             VARIABLES_DATA_FRAME))
        PROCESS_LIST.append(p)
        p.start()

    # Wait until all processes are finished
    #
    for process in PROCESS_LIST:
        process.join()

    print("Requested simulations are finished!")

    return min(len(CYCLE_TIMES),NO_CORES)


def delete_directories(NO_CORES: int,
                       REAL_CORES: int,
                       PATH_PYTHON_WORKING_DIRECTORY: str,
                       PATHS_WDRED: dict) -> pd.core.frame.DataFrame:
    r"""Moves results and deletes auxillary directories.

    Parameters
    ----------
    NO_CORES : int
        Number of cores used for parellel processing.
    REAL_CORES : int
        Real number of cores used for parellel processing.
    PATH_PYTHON_WORKING_DIRECTORY : str
        Path of main python working directory.
    PATHS_WDRED : dict
        Dict containing path of working and result directories.

    Returns
    -------
    df_result : TYPE
        Data frame containing COP, SCP_sor, and changed parameters.

    """
    # Load pandas dataframes
    #
    tmp_df = [None] * REAL_CORES

    for ind, val in enumerate(PATHS_WDRED["RES"]):
        if ind < REAL_CORES:
            with open(os.path.join(val, "DataFrame.pkl"), "rb") as input_file:
                tmp_df[ind] = pickle.load(input_file)

    df_result = pd.concat(tmp_df, ignore_index=True)

    # Save overall data frame and move results
    #
    with open(os.path.join(PATH_PYTHON_WORKING_DIRECTORY,
                           "RES",
                           "DataFrame.pkl"), "wb") as output_file:
        pickle.dump(df_result, output_file)

    # Move results
    #
    for ind, val in enumerate(PATHS_WDRED["RES"]):
        if ind < REAL_CORES:
            tmp_content = os.listdir(val)
            tmp_content.remove("DataFrame.pkl")

            for file in tmp_content:
                shutil.move(os.path.join(val, file),
                            os.path.join(PATH_PYTHON_WORKING_DIRECTORY,
                                         "RES",
                                         file))

    # Delete directories
    #
    for _, path in enumerate(PATHS_WDRED["RES"]):
        try:
            shutil.rmtree(path)
        except OSError as e:
            print("Error: %s : %s" % (path, e.strerror))

    for _, path in enumerate(PATHS_WDRED["WD"]):
        try:
            shutil.rmtree(path)
        except OSError as e:
            print("Error: %s : %s" % (path, e.strerror))

    # Return overall data frame
    #
    return df_result


def pareto_frontier(x_p, y_p, max_x=True, max_y=True):
    r""" Calculate the pareto frontier of 2D data points.

    Parameters
    ----------
    x_p: list-like
        List containing x data points
    x_p: list-like
        List containing y data points
    max_x: boolean
        Boolean indicating if maximum x data points are required
    max_y: boolean
        Boolean indicating if maximum y data points are required

    Results
    -------
    p_front_x: list-like
        List containing x data points of pareto frontier
    p_front_y: list-like
        List containing y data points of pareto frontier

    """
    # Create sorted list containing data points
    #
    d_list = sorted([[x_p[i], y_p[i]] for i in range(len(x_p))], reverse=max_x)
    p_front = [d_list[0]]

    # Check if fruther y data points are bigger or smaller than last one
    #
    for pair in d_list[1:]:
        if max_y:
            if pair[1] >= p_front[-1][1]:
                p_front.append(pair)
        else:
            if pair[1] <= p_front[-1][1]:
                p_front.append(pair)

    # Save pareto data points
    #
    p_front_x = [pair[0] for pair in p_front]
    p_front_y = [pair[1] for pair in p_front]

    return p_front_x, p_front_y


def delete_results(PATH_PYTHON_WORKING_DIRECTORY: str,
                   RESULTS: pd.core.frame.DataFrame,
                   SAVE_DATA_FRAME: bool = False) ->  pd.core.frame.DataFrame:
    r"""Identify Pareto-optimal solutions.

    Parameters
    ----------
    PATH_PYTHON_WORKING_DIRECTORY : str
        Path of main python working directory.
    RESULTS : pd.core.frame.DataFrame
        Data frame containing COP, SCP_sor, and changed parameters.
    SAVE_DATA_FRAME : bool = False
        Save results at cyclic-state-state condition as data frame instead of saving all results.
        Also uses fixed intervall length of 1 s (i.e., detailed values).

    Returns
    -------
    PF : pd.core.frame.DataFrame
        Data frame containing most important information of Pareto-optimal solutions.

    """
    # Identify Pareto-optimal solutions
    #
    PF_COP, PF_SCP = pareto_frontier(RESULTS["COP"].tolist(),
                                      RESULTS["SCP_sor"].tolist())

    PF = [None] * len(PF_COP)

    for ind, val in enumerate(PF_COP):
        PF[ind] = RESULTS[(RESULTS["COP"] == val) &
                          (RESULTS["SCP_sor"] == PF_SCP[ind])]

    PF = pd.concat(PF, ignore_index=True)

    # Move other solutions in directory that can be removed in future
    #
    try:
        os.makedirs(os.path.join(PATH_PYTHON_WORKING_DIRECTORY, "RES", "DEL"))
    except OSError as ex:
        print((str(ex)))

    tmp_content = os.listdir(os.path.join(PATH_PYTHON_WORKING_DIRECTORY, "RES"))
    tmp_content.remove("DataFrame.pkl")
    tmp_content.remove("DEL")

    if SAVE_DATA_FRAME:
        for ind, val in enumerate(PF["cycleController.t_firstHalfe"].tolist()):
            tmp_content.remove("HalfCycleTime__"+str(val)+".pkl")

    else:
        for ind, val in enumerate(PF["cycleController.t_firstHalfe"].tolist()):
            tmp_content.remove("HalfCycleTime__"+str(val)+".mat")

    for file in tmp_content:
        shutil.move(os.path.join(PATH_PYTHON_WORKING_DIRECTORY,
                                 "RES",
                                 file),
                    os.path.join(PATH_PYTHON_WORKING_DIRECTORY,
                                 "RES",
                                 "DEL",
                                 file))

    # Return Pareto-optimal solutions
    #
    return PF


def summarize_results_single_adsorption(PATH_PYTHON_WORKING_DIRECTORY: str,
                                        PATH_DYMOLA: str,
                                        SAVE_DATA_FRAME: bool = False) -> pd.core.frame.DataFrame:
    r"""Summarize results and create summary plots.

    Parameters
    ----------
    PATH_PYTHON_WORKING_DIRECTORY : str
        Path of main python working directory.
    PATH_DYMOLA : str
        Path to Dymola.exe.
    SAVE_DATA_FRAME : bool = False
        Save results at cyclic-state-state condition as data frame instead of saving all results.
        Also uses fixed intervall length of 1 s (i.e., detailed values).

    Returns
    -------
    DF_CSS : pd.core.frame.DataFrame
        Main results at cyclic-steady-state condition.

    """
    # Definition of variables names
    #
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

    VARIABLES_CSS = ["tau_cycle",
                     "T_low",
                     "T_med",
                     "T_hot",
                     "scale_alphaA_evp",
                     "scale_alphaA_cond",
                     "scale_D_des_comp1",
                     "scale_D_ads_comp1",
                     "scale_D_des_comp2",
                     "scale_D_ads_comp2",
                     "alphaA_evp",
                     "alphaA_adsorber",
                     "alphaA_cond",
                     "D_des_comp1",
                     "D_ads_comp1",
                     "D_des_comp2",
                     "D_ads_comp2",
                     "mass_sorbent",
                     "mass_hx_ads",
                     "COP",
                     "SCP_sor",
                     "Q_E",
                     "Q_A_ads1_input",
                     "Q_A_ads2_input",
                     "Q_flow_evap_avg",
                     "Q_flow_ads1_input_avg",
                     "Q_flow_ads2_input_avg",
                     "x_adsorpt_ads1_min",
                     "x_adsorpt_ads1_max",
                     "x_adsorpt_ads1_avg",
                     "x_adsorpt_ads1_delta",
                     "x_adsorpt_ads2_min",
                     "x_adsorpt_ads2_max",
                     "x_adsorpt_ads2_avg",
                     "x_adsorpt_ads2_delta",
                     "p_adsorpt_ads1_avg",
                     "p_adsorpt_ads2_avg",
                     "T_adsorpt_ads1_avg",
                     "T_adsorpt_ads2_avg",
                     "T_wall_ads1_avg",
                     "T_wall_ads2_avg",
                     "T_liquid_ads1_avg",
                     "T_liquid_ads2_avg",
                     "p_VLE_evap_avg",
                     "T_VLE_evap_min",
                     "T_VLE_evap_max",
                     "T_VLE_evap_avg",
                     "T_wall_evap_avg",
                     "T_liquid_evap_avg",
                     "p_VLE_cond_avg",
                     "T_VLE_cond_min",
                     "T_VLE_cond_max",
                     "T_VLE_cond_avg",
                     "T_wall_cond_avg",
                     "T_liquid_cond_avg",
                     "c_sorbent",
                     "cp_adsorpt_ads1_avg",
                     "cp_adsorpt_ads2_avg",
                     "c_hx_adsorber",
                     "dh_ads_ads1_avg",
                     "dh_ads_ads2_avg",
                     "h_sat_liq_evap_avg",
                     "h_sat_vap_evap_avg",
                     "dh_vap_evap_avg",
                     "h_sat_liq_cond_avg"]

    # Read content of result directory
    #
    tmp_content = os.listdir(os.path.join(PATH_PYTHON_WORKING_DIRECTORY, "RES"))
    tmp_content.remove("DataFrame.pkl")
    tmp_content.remove("DEL")

    DF_CSS = pd.DataFrame(index=np.arange(len(tmp_content)), columns=VARIABLES_CSS)
    DF_CSS = DF_CSS.fillna(0)

    # Initiate Dymola interface to start dymola and read all results
    #
    DYMOLA = DymolaInterface(PATH_DYMOLA)

    for ind, val in enumerate(tmp_content):
        if SAVE_DATA_FRAME:
            # Read trajectories from result file that already is a data frame
            #
            with open(os.path.join(PATH_PYTHON_WORKING_DIRECTORY, "RES", val), "rb") as input_file:
                DF_TMP = pickle.load(input_file)

        else:
            # Read trajectories from result file
            #
            tmp_path = os.path.join(PATH_PYTHON_WORKING_DIRECTORY, "RES", val)
            tmp_size = DYMOLA.readTrajectorySize(tmp_path)
            trajectories = DYMOLA.readTrajectory(tmp_path, VARIABLES, tmp_size)

            # Create temporary data frame
            #
            DF_TMP = pd.DataFrame(trajectories)
            DF_TMP = DF_TMP.transpose()
            DF_TMP.columns = VARIABLES

        # Finde indices at which cyclic-steady-state condition is reached and save variables
        #
        DF_TMP = DF_TMP[DF_TMP["integrate"] == 1]

        DF_CSS.loc[ind, 'tau_cycle'] = DF_TMP['cycleController.t_cycle'].to_list()[0]
        DF_CSS.loc[ind, 'T_low'] = DF_TMP['cycleController.T_low'].to_list()[0]
        DF_CSS.loc[ind, 'T_med'] = DF_TMP['cycleController.T_med'].to_list()[0]
        DF_CSS.loc[ind, 'T_hot'] = DF_TMP['cycleController.T_hot'].to_list()[0]
        DF_CSS.loc[ind, 'scale_alphaA_evp'] = \
            DF_TMP['twoBedAdsorptionChiller.scale_alphaA_evp'].to_list()[0]
        DF_CSS.loc[ind, 'scale_alphaA_cond'] = \
            DF_TMP['twoBedAdsorptionChiller.scale_alphaA_cond'].to_list()[0]
        DF_CSS.loc[ind, 'scale_D_des_comp1'] = \
            DF_TMP['twoBedAdsorptionChiller.scale_D_des_comp1'].to_list()[0]
        DF_CSS.loc[ind, 'scale_D_ads_comp1'] = \
            DF_TMP['twoBedAdsorptionChiller.scale_D_ads_comp1'].to_list()[0]
        DF_CSS.loc[ind, 'scale_D_des_comp2'] = \
            DF_TMP['twoBedAdsorptionChiller.scale_D_des_comp2'].to_list()[0]
        DF_CSS.loc[ind, 'scale_D_ads_comp2'] = \
            DF_TMP['twoBedAdsorptionChiller.scale_D_ads_comp2'].to_list()[0]
        DF_CSS.loc[ind, 'alphaA_evp'] = DF_TMP['twoBedAdsorptionChiller.alphaA_evp'].to_list()[0]
        DF_CSS.loc[ind, 'alphaA_adsorber'] = \
            DF_TMP['twoBedAdsorptionChiller.alphaA_adsorber'].to_list()[0]
        DF_CSS.loc[ind, 'alphaA_cond'] = DF_TMP['twoBedAdsorptionChiller.alphaA_cond'].to_list()[0]
        DF_CSS.loc[ind, 'D_des_comp1'] = DF_TMP['twoBedAdsorptionChiller.D_des_comp1'].to_list()[0]
        DF_CSS.loc[ind, 'D_ads_comp1'] = DF_TMP['twoBedAdsorptionChiller.D_ads_comp1'].to_list()[0]
        DF_CSS.loc[ind, 'D_des_comp2'] = DF_TMP['twoBedAdsorptionChiller.D_des_comp2'].to_list()[0]
        DF_CSS.loc[ind, 'D_ads_comp2'] = DF_TMP['twoBedAdsorptionChiller.D_ads_comp2'].to_list()[0]
        DF_CSS.loc[ind, 'mass_sorbent'] = \
            DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.mass_sorbent'].to_list()[0]
        DF_CSS.loc[ind, 'mass_hx_ads'] = \
            DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.mass_hx_ads'].to_list()[0]
        DF_CSS.loc[ind, 'COP'] = DF_TMP['COP'].to_list()[-1]
        DF_CSS.loc[ind, 'SCP_sor'] = DF_TMP['SCP_sor'].to_list()[-1]
        DF_CSS.loc[ind, 'Q_E'] = \
            DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.Q_E'].to_list()[-1] - \
            DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.Q_E'].to_list()[0]
        DF_CSS.loc[ind, 'Q_A_ads1_input'] = \
            DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.Q_A_ads1_input'].to_list()[-1] - \
            DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.Q_A_ads1_input'].to_list()[0]
        DF_CSS.loc[ind, 'Q_A_ads2_input'] = \
            DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.Q_A_ads2_input'].to_list()[-1] - \
            DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.Q_A_ads2_input'].to_list()[0]
        DF_CSS.loc[ind, 'Q_flow_evap_avg'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.der(Q_E)'].to_list())
        DF_CSS.loc[ind, 'Q_flow_ads1_input_avg'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.Q_flow_ads1_input'].to_list())
        DF_CSS.loc[ind, 'Q_flow_ads2_input_avg'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.Q_flow_ads2_input'].to_list())
        DF_CSS.loc[ind, 'x_adsorpt_ads1_min'] = \
            min(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.adsorberBedOne.x_adsorpt_avg'].to_list())
        DF_CSS.loc[ind, 'x_adsorpt_ads1_max'] = \
            max(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.adsorberBedOne.x_adsorpt_avg'].to_list())
        DF_CSS.loc[ind, 'x_adsorpt_ads1_avg'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.adsorberBedOne.x_adsorpt_avg'].to_list())
        DF_CSS.loc[ind, 'x_adsorpt_ads1_delta'] = \
            DF_CSS.loc[ind, 'x_adsorpt_ads1_max'] - DF_CSS.loc[ind, 'x_adsorpt_ads1_min']
        DF_CSS.loc[ind, 'x_adsorpt_ads2_min'] = \
            min(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.adsorberBedTwo.x_adsorpt_avg'].to_list())
        DF_CSS.loc[ind, 'x_adsorpt_ads2_max'] = \
            max(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.adsorberBedTwo.x_adsorpt_avg'].to_list())
        DF_CSS.loc[ind, 'x_adsorpt_ads2_avg'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.adsorberBedTwo.x_adsorpt_avg'].to_list())
        DF_CSS.loc[ind, 'x_adsorpt_ads2_delta'] = \
            DF_CSS.loc[ind, 'x_adsorpt_ads2_max'] - DF_CSS.loc[ind, 'x_adsorpt_ads2_min']
        DF_CSS.loc[ind, 'p_adsorpt_ads1_avg'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.adsorberBedOne.p_adsorpt_avg'].to_list())
        DF_CSS.loc[ind, 'p_adsorpt_ads2_avg'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.adsorberBedTwo.p_adsorpt_avg'].to_list())
        DF_CSS.loc[ind, 'T_adsorpt_ads1_avg'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.adsorberBedOne.T_adsorpt_avg'].to_list())
        DF_CSS.loc[ind, 'T_adsorpt_ads2_avg'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.adsorberBedTwo.T_adsorpt_avg'].to_list())
        DF_CSS.loc[ind, 'T_wall_ads1_avg'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.adsorberBedOne.T_wall_avg'].to_list())
        DF_CSS.loc[ind, 'T_wall_ads2_avg'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.adsorberBedTwo.T_wall_avg'].to_list())
        DF_CSS.loc[ind, 'T_liquid_ads1_avg'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.adsorberBedOne.T_liq_avg'].to_list())
        DF_CSS.loc[ind, 'T_liquid_ads2_avg'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.adsorberBedTwo.T_liq_avg'].to_list())
        DF_CSS.loc[ind, 'p_VLE_evap_avg'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.evaporator.p_VLE'].to_list())
        DF_CSS.loc[ind, 'T_VLE_evap_min'] = \
            min(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.evaporator.T_VLE'].to_list())
        DF_CSS.loc[ind, 'T_VLE_evap_max'] = \
            max(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.evaporator.T_VLE'].to_list())
        DF_CSS.loc[ind, 'T_VLE_evap_avg'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.evaporator.T_VLE'].to_list())
        DF_CSS.loc[ind, 'T_wall_evap_avg'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.evaporator.T_wall_avg'].to_list())
        DF_CSS.loc[ind, 'T_liquid_evap_avg'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.evaporator.T_liq_avg'].to_list())
        DF_CSS.loc[ind, 'p_VLE_cond_avg'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.condenser.p_VLE'].to_list())
        DF_CSS.loc[ind, 'T_VLE_cond_min'] =  \
            min(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.condenser.T_VLE'].to_list())
        DF_CSS.loc[ind, 'T_VLE_cond_max'] =  \
            max(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.condenser.T_VLE'].to_list())
        DF_CSS.loc[ind, 'T_VLE_cond_avg'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.condenser.T_VLE'].to_list())
        DF_CSS.loc[ind, 'T_wall_cond_avg'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.condenser.T_wall_avg'].to_list())
        DF_CSS.loc[ind, 'T_liquid_cond_avg'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.condenser.T_liq_avg'].to_list())
        DF_CSS.loc[ind, 'c_sorbent'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.adsorberBedOne.WPairCell[1].workingPair.du_avg_dT_x[1]'].to_list())
        DF_CSS.loc[ind, 'cp_adsorpt_ads1_avg'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.adsorberBedOne.WPairCell[1].workingPair.cp_adsorpt'].to_list())
        DF_CSS.loc[ind, 'cp_adsorpt_ads2_avg'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.adsorberBedTwo.WPairCell[1].workingPair.cp_adsorpt'].to_list())
        DF_CSS.loc[ind, 'c_hx_adsorber'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.adsorberBedOne.liquidHeatExchanger.wallCells[1].c'].to_list())
        DF_CSS.loc[ind, 'dh_ads_ads1_avg'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.adsorberBedOne.WPairCell[1].workingPair.dh_ads'].to_list())
        DF_CSS.loc[ind, 'dh_ads_ads2_avg'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.adsorberBedTwo.WPairCell[1].workingPair.dh_ads'].to_list())
        DF_CSS.loc[ind, 'h_sat_liq_evap_avg'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.evaporator.phaseSeperator.h_liq'].to_list())
        DF_CSS.loc[ind, 'h_sat_vap_evap_avg'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.evaporator.phaseSeperator.h_vap'].to_list())
        DF_CSS.loc[ind, 'dh_vap_evap_avg'] = \
            DF_CSS.loc[ind, 'h_sat_vap_evap_avg'] - DF_CSS.loc[ind, 'h_sat_liq_evap_avg']
        DF_CSS.loc[ind, 'h_sat_liq_cond_avg'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.condenser.phaseSeperator.h_liq'].to_list())

    DF_CSS = DF_CSS.sort_values('tau_cycle')

    # Close dymola interface
    #
    DYMOLA.close()

    # Create figure showing Pareto frontier
    #
    fig, ax = plt.subplots(figsize=(15/2.54, 15/2.54))

    # Plot data
    #
    ax.plot(DF_CSS['COP'].to_list(),
            DF_CSS['SCP_sor'].to_list(),
            c=set_rwth_color('blue'))

    # Plot setup
    #
    ax.spines['top'].set_visible(False)
    ax.spines['right'].set_visible(False)
    ax.spines['left'].set_linewidth(0.5)
    ax.spines['bottom'].set_linewidth(0.5)
    ax.xaxis.set_tick_params(width=0.5)
    ax.yaxis.set_tick_params(width=0.5)

    ax.set_xlabel(r'COP / J J$^{-1} \longrightarrow$')
    ax.set_ylabel(r'SCP / W kg$^{-1} \longrightarrow$')

    # Tight layout
    #
    fontdict = {'family': 'Arial',
                'size': 10}
    matplotlib.rc('font', **fontdict)

    fig.align_ylabels()
    fig.tight_layout()

    fig.savefig(os.path.join(PATH_PYTHON_WORKING_DIRECTORY, "RES", "Pareto_Frontier.pdf"),
                format="pdf")
    fig.savefig(os.path.join(PATH_PYTHON_WORKING_DIRECTORY, "RES", "Pareto_Frontier.svg"),
                format="svg")

    # Create summary figure
    #
    fig, ax = plt.subplots(2, 2, sharex=True, figsize=(30/2.54, 20/2.54))

    # Plot data
    #
    ax[0,0].plot(DF_CSS['COP'].to_list(),
                 DF_CSS['Q_E'].to_list(),
                 ls='-',
                 c=set_rwth_color('blue'),
                 label = 'Verdampfer')
    ax[0,0].plot(DF_CSS['COP'].to_list(),
                 DF_CSS['Q_A_ads1_input'].to_list(),
                 ls='--',
                 c=set_rwth_color('red'),
                 label = 'Adsorberinput 1')
    ax[0,0].plot(DF_CSS['COP'].to_list(),
                 DF_CSS['Q_A_ads2_input'].to_list(),
                 ls='-.',
                 c=set_rwth_color('red'),
                 label = 'Adsorberinput 2')

    ax[0,1].plot(DF_CSS['COP'].to_list(),
                 DF_CSS['mass_sorbent'].to_numpy() / 2 *
                 (DF_CSS['x_adsorpt_ads1_delta'].to_numpy() + DF_CSS['x_adsorpt_ads2_delta'].to_numpy()) *
                 (DF_CSS['dh_vap_evap_avg'].to_numpy() -
                  (DF_CSS['h_sat_liq_cond_avg'].to_numpy() - DF_CSS['h_sat_liq_evap_avg'].to_numpy())),
                 ls='-',
                 c=set_rwth_color('blue'),
                 label = 'Verdampfer')
    ax[0,1].plot(DF_CSS['COP'].to_list(),
                 (DF_CSS['T_hot'].to_numpy() - DF_CSS['T_med'].to_numpy()) *
                 (DF_CSS['mass_hx_ads'].to_numpy() * DF_CSS['c_hx_adsorber'].to_numpy() +
                  DF_CSS['mass_sorbent'].to_numpy() * DF_CSS['c_sorbent'].to_numpy() +
                  DF_CSS['mass_sorbent'].to_numpy() / 2 *
                  (DF_CSS['x_adsorpt_ads1_avg'].to_numpy() * DF_CSS['cp_adsorpt_ads1_avg'].to_numpy() +
                   DF_CSS['x_adsorpt_ads2_avg'].to_numpy() * DF_CSS['cp_adsorpt_ads2_avg'].to_numpy())),
                 ls='--',
                 c=set_rwth_color('red'),
                 label = 'Thermische Massen')
    # ax[0,1].plot(DF_CSS['COP'].to_list(),
    #               DF_CSS['mass_sorbent'].to_numpy() / 2 *
    #               (DF_CSS['x_adsorpt_ads1_delta'].to_numpy() * DF_CSS['dh_ads_ads1_avg'].to_numpy() +
    #               DF_CSS['x_adsorpt_ads2_delta'].to_numpy() * DF_CSS['dh_ads_ads2_avg'].to_numpy()),
    #               ls='-.',
    #               c=set_rwth_color('red'),
    #               label = 'Adsorptionsenthalpien')
    ax[0,1].plot(DF_CSS['COP'].to_list(),
                 DF_CSS['Q_A_ads1_input'].to_numpy() + DF_CSS['Q_A_ads2_input'].to_numpy() -
                 (DF_CSS['T_hot'].to_numpy() - DF_CSS['T_med'].to_numpy()) *
                 (DF_CSS['mass_hx_ads'].to_numpy() * DF_CSS['c_hx_adsorber'].to_numpy() +
                  DF_CSS['mass_sorbent'].to_numpy() * DF_CSS['c_sorbent'].to_numpy() +
                  DF_CSS['mass_sorbent'].to_numpy() / 2 *
                  (DF_CSS['x_adsorpt_ads1_avg'].to_numpy() * DF_CSS['cp_adsorpt_ads1_avg'].to_numpy() +
                   DF_CSS['x_adsorpt_ads2_avg'].to_numpy() * DF_CSS['cp_adsorpt_ads2_avg'].to_numpy())),
                 ls='-.',
                 c=set_rwth_color('red'),
                 label = 'Adsorptionsenthalpien')

    ax[1,0].plot(DF_CSS['COP'].to_list(),
                 DF_CSS['x_adsorpt_ads1_delta'].to_list(),
                 ls='-',
                 c=set_rwth_color('blue'),
                 label = 'Adsorber 1')
    ax[1,0].plot(DF_CSS['COP'].to_list(),
                 DF_CSS['x_adsorpt_ads2_delta'].to_list(),
                 ls='--',
                 c=set_rwth_color('blue'),
                 label = 'Adsorber 2')


    ax[1,1].plot(DF_CSS['COP'].to_list(),
                 DF_CSS['x_adsorpt_ads1_avg'].to_list(),
                 ls='-',
                 c=set_rwth_color('blue'),
                 label = 'Adsorber 1')
    ax[1,1].plot(DF_CSS['COP'].to_list(),
                 DF_CSS['x_adsorpt_ads2_avg'].to_list(),
                 ls='--',
                 c=set_rwth_color('blue'),
                 label = 'Adsorber 2')

    # Plot setup
    #
    ax[0,0].spines['top'].set_visible(False)
    ax[0,0].spines['right'].set_visible(False)
    ax[0,0].spines['left'].set_linewidth(0.5)
    ax[0,0].spines['bottom'].set_linewidth(0.5)
    ax[0,0].xaxis.set_tick_params(width=0.5)
    ax[0,0].yaxis.set_tick_params(width=0.5)

    ax[0,1].spines['top'].set_visible(False)
    ax[0,1].spines['right'].set_visible(False)
    ax[0,1].spines['left'].set_linewidth(0.5)
    ax[0,1].spines['bottom'].set_linewidth(0.5)
    ax[0,1].xaxis.set_tick_params(width=0.5)
    ax[0,1].yaxis.set_tick_params(width=0.5)

    ax[1,0].spines['top'].set_visible(False)
    ax[1,0].spines['right'].set_visible(False)
    ax[1,0].spines['left'].set_linewidth(0.5)
    ax[1,0].spines['bottom'].set_linewidth(0.5)
    ax[1,0].xaxis.set_tick_params(width=0.5)
    ax[1,0].yaxis.set_tick_params(width=0.5)

    ax[1,1].spines['top'].set_visible(False)
    ax[1,1].spines['right'].set_visible(False)
    ax[1,1].spines['left'].set_linewidth(0.5)
    ax[1,1].spines['bottom'].set_linewidth(0.5)
    ax[1,1].xaxis.set_tick_params(width=0.5)
    ax[1,1].yaxis.set_tick_params(width=0.5)

    ax[1,0].set_xlabel(r'COP / J J$^{-1} \longrightarrow$')
    ax[1,1].set_xlabel(r'COP / J J$^{-1} \longrightarrow$')

    ax[0,0].set_ylabel(r'Energien / J$\longrightarrow$')
    ax[0,1].set_ylabel(r'Energien / J$\longrightarrow$')
    ax[1,0].set_ylabel(r'Beladungsdifferenz / kg kg$^{-1} \longrightarrow$')
    ax[1,1].set_ylabel(r'Mittlere Beladung / kg kg$^{-1} \longrightarrow$')

    ax[0,0].legend(loc="best",
                   borderaxespad=0,
                   labelspacing  = 0.065,
                   frameon=False)
    ax[0,1].legend(loc="best",
                   borderaxespad=0,
                   labelspacing  = 0.065,
                   frameon=False)
    ax[1,0].legend(loc="best",
                   borderaxespad=0,
                   labelspacing  = 0.065,
                   frameon=False)
    ax[1,1].legend(loc="best",
                   borderaxespad=0,
                   labelspacing  = 0.065,
                   frameon=False)

    # Tight layout
    #
    fontdict = {'family': 'Arial',
                'size': 10}
    matplotlib.rc('font', **fontdict)

    fig.align_ylabels()
    fig.tight_layout()

    fig.savefig(os.path.join(PATH_PYTHON_WORKING_DIRECTORY, "RES", "Summary.pdf"), format="pdf")
    fig.savefig(os.path.join(PATH_PYTHON_WORKING_DIRECTORY, "RES", "Summary.svg"), format="svg")

    # Return reslts
    #
    with open(os.path.join(PATH_PYTHON_WORKING_DIRECTORY,
                           "RES",
                           "DataFrame_CSS.pkl"), "wb") as output_file:
        pickle.dump(DF_CSS, output_file)

    return DF_CSS


def summarize_results_multi_adsorption(PATH_PYTHON_WORKING_DIRECTORY: str,
                                       PATH_DYMOLA: str,
                                       SAVE_DATA_FRAME: bool = False) -> pd.core.frame.DataFrame:
    r"""Summarize results and create summary plots.

    Parameters
    ----------
    PATH_PYTHON_WORKING_DIRECTORY : str
        Path of main python working directory.
    PATH_DYMOLA : str
        Path to Dymola.exe.
    SAVE_DATA_FRAME : bool = False
        Save results at cyclic-state-state condition as data frame instead of saving all results.
        Also uses fixed intervall length of 1 s (i.e., detailed values).

    Returns
    -------
    DF_CSS : pd.core.frame.DataFrame
        Main results at cyclic-steady-state condition.

    """
    # Definition of variables names
    #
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

    VARIABLES_CSS = ["tau_cycle",
                     "T_low",
                     "T_med",
                     "T_hot",
                     "scale_alphaA_evp",
                     "scale_alphaA_cond",
                     "scale_D_des_comp1",
                     "scale_D_ads_comp1",
                     "scale_D_des_comp2",
                     "scale_D_ads_comp2",
                     "alphaA_evp",
                     "alphaA_adsorber",
                     "alphaA_cond",
                     "D_des_comp1",
                     "D_ads_comp1",
                     "D_des_comp2",
                     "D_ads_comp2",
                     "mass_sorbent",
                     "mass_hx_ads",
                     "M_comp1",
                     "M_comp2",
                     "z_comp1",
                     "z_comp2",
                     "z_m_comp1",
                     "z_m_comp2",
                     "COP",
                     "SCP_sor",
                     "Q_E",
                     "Q_A_ads1_input",
                     "Q_A_ads2_input",
                     "Q_flow_evap_avg",
                     "Q_flow_ads1_input_avg",
                     "Q_flow_ads2_input_avg",
                     "x_adsorpt_ads1_min",
                     "x_adsorpt_ads1_max",
                     "x_adsorpt_ads1_avg",
                     "x_adsorpt_ads1_delta",
                     "x_adsorpt_ads1_comp1_min",
                     "x_adsorpt_ads1_comp1_max",
                     "x_adsorpt_ads1_comp1_avg",
                     "x_adsorpt_ads1_comp1_delta",
                     "x_adsorpt_ads1_comp2_min",
                     "x_adsorpt_ads1_comp2_max",
                     "x_adsorpt_ads1_comp2_avg",
                     "x_adsorpt_ads1_comp2_delta",
                     "x_adsorpt_ads2_min",
                     "x_adsorpt_ads2_max",
                     "x_adsorpt_ads2_avg",
                     "x_adsorpt_ads2_delta",
                     "x_adsorpt_ads2_comp1_min",
                     "x_adsorpt_ads2_comp1_max",
                     "x_adsorpt_ads2_comp1_avg",
                     "x_adsorpt_ads2_comp1_delta",
                     "x_adsorpt_ads2_comp2_min",
                     "x_adsorpt_ads2_comp2_max",
                     "x_adsorpt_ads2_comp2_avg",
                     "x_adsorpt_ads2_comp2_delta",
                     "p_adsorpt_ads1_avg",
                     "p_adsorpt_ads1_comp1_avg",
                     "p_adsorpt_ads1_comp2_avg",
                     "p_adsorpt_ads2_avg",
                     "p_adsorpt_ads2_comp1_avg",
                     "p_adsorpt_ads2_comp2_avg",
                     "T_adsorpt_ads1_avg",
                     "T_adsorpt_ads2_avg",
                     "T_wall_ads1_avg",
                     "T_wall_ads2_avg",
                     "T_liquid_ads1_avg",
                     "T_liquid_ads2_avg",
                     "x_m_evap_comp1_min",
                     "x_m_evap_comp1_max",
                     "x_m_evap_comp1_avg",
                     "x_m_evap_comp2_min",
                     "x_m_evap_comp2_max",
                     "x_m_evap_comp2_avg",
                     "y_m_evap_comp1_min",
                     "y_m_evap_comp1_max",
                     "y_m_evap_comp1_avg",
                     "y_m_evap_comp2_min",
                     "y_m_evap_comp2_max",
                     "y_m_evap_comp2_avg",
                     "p_VLE_evap_avg",
                     "T_VLE_evap_min",
                     "T_VLE_evap_max",
                     "T_VLE_evap_avg",
                     "T_wall_evap_avg",
                     "T_liquid_evap_avg",
                     "x_m_cond_comp1_min",
                     "x_m_cond_comp1_max",
                     "x_m_cond_comp1_avg",
                     "x_m_cond_comp2_min",
                     "x_m_cond_comp2_max",
                     "x_m_cond_comp2_avg",
                     "y_m_cond_comp1_min",
                     "y_m_cond_comp1_max",
                     "y_m_cond_comp1_avg",
                     "y_m_cond_comp2_min",
                     "y_m_cond_comp2_max",
                     "y_m_cond_comp2_avg",
                     "p_VLE_cond_avg",
                     "T_VLE_cond_min",
                     "T_VLE_cond_max",
                     "T_VLE_cond_avg",
                     "T_wall_cond_avg",
                     "T_liquid_cond_avg",
                     "c_sorbent",
                     "cp_adsorpt_ads1_comp1_avg",
                     "cp_adsorpt_ads1_comp2_avg",
                     "cp_adsorpt_ads2_comp1_avg",
                     "cp_adsorpt_ads2_comp2_avg",
                     "c_hx_adsorber",
                     "dh_ads_ads1_comp1_avg",
                     "dh_ads_ads1_comp2_avg",
                     "dh_ads_ads2_comp1_avg",
                     "dh_ads_ads2_comp2_avg",
                     "h_sat_liq_evap_avg",
                     "h_sat_vap_evap_avg",
                     "dh_vap_evap_avg",
                     "h_sat_liq_cond_avg"]

    # Read content of result directory
    #
    tmp_content = os.listdir(os.path.join(PATH_PYTHON_WORKING_DIRECTORY, "RES"))
    tmp_content.remove("DataFrame.pkl")
    tmp_content.remove("DEL")

    DF_CSS = pd.DataFrame(index=np.arange(len(tmp_content)), columns=VARIABLES_CSS)
    DF_CSS = DF_CSS.fillna(0)

    # Initiate Dymola interface to start dymola and read all results
    #
    DYMOLA = DymolaInterface(PATH_DYMOLA)

    for ind, val in enumerate(tmp_content):
        if SAVE_DATA_FRAME:
            # Read trajectories from result file that already is a data frame
            #
            with open(os.path.join(PATH_PYTHON_WORKING_DIRECTORY, "RES", val), "rb") as input_file:
                DF_TMP = pickle.load(input_file)

        else:
            # Read trajectories from result file
            #
            tmp_path = os.path.join(PATH_PYTHON_WORKING_DIRECTORY, "RES", val)
            tmp_size = DYMOLA.readTrajectorySize(tmp_path)
            trajectories = DYMOLA.readTrajectory(tmp_path, VARIABLES, tmp_size)

            # Create temporary data frame
            #
            DF_TMP = pd.DataFrame(trajectories)
            DF_TMP = DF_TMP.transpose()
            DF_TMP.columns = VARIABLES

        # Finde indices at which cyclic-steady-state condition is reached and save variables
        #
        DF_TMP = DF_TMP[DF_TMP["integrate"] == 1]

        DF_CSS.loc[ind, 'tau_cycle'] = DF_TMP['cycleController.t_cycle'].to_list()[0]
        DF_CSS.loc[ind, 'T_low'] = DF_TMP['cycleController.T_low'].to_list()[0]
        DF_CSS.loc[ind, 'T_med'] = DF_TMP['cycleController.T_med'].to_list()[0]
        DF_CSS.loc[ind, 'T_hot'] = DF_TMP['cycleController.T_hot'].to_list()[0]
        DF_CSS.loc[ind, 'scale_alphaA_evp'] = \
            DF_TMP['twoBedAdsorptionChiller.scale_alphaA_evp'].to_list()[0]
        DF_CSS.loc[ind, 'scale_alphaA_cond'] = \
            DF_TMP['twoBedAdsorptionChiller.scale_alphaA_cond'].to_list()[0]
        DF_CSS.loc[ind, 'scale_D_des_comp1'] = \
            DF_TMP['twoBedAdsorptionChiller.scale_D_des_comp1'].to_list()[0]
        DF_CSS.loc[ind, 'scale_D_ads_comp1'] = \
            DF_TMP['twoBedAdsorptionChiller.scale_D_ads_comp1'].to_list()[0]
        DF_CSS.loc[ind, 'scale_D_des_comp2'] = \
            DF_TMP['twoBedAdsorptionChiller.scale_D_des_comp2'].to_list()[0]
        DF_CSS.loc[ind, 'scale_D_ads_comp2'] = \
            DF_TMP['twoBedAdsorptionChiller.scale_D_ads_comp2'].to_list()[0]
        DF_CSS.loc[ind, 'alphaA_evp'] = DF_TMP['twoBedAdsorptionChiller.alphaA_evp'].to_list()[0]
        DF_CSS.loc[ind, 'alphaA_adsorber'] = \
            DF_TMP['twoBedAdsorptionChiller.alphaA_adsorber'].to_list()[0]
        DF_CSS.loc[ind, 'alphaA_cond'] = DF_TMP['twoBedAdsorptionChiller.alphaA_cond'].to_list()[0]
        DF_CSS.loc[ind, 'D_des_comp1'] = DF_TMP['twoBedAdsorptionChiller.D_des_comp1'].to_list()[0]
        DF_CSS.loc[ind, 'D_ads_comp1'] = DF_TMP['twoBedAdsorptionChiller.D_ads_comp1'].to_list()[0]
        DF_CSS.loc[ind, 'D_des_comp2'] = DF_TMP['twoBedAdsorptionChiller.D_des_comp2'].to_list()[0]
        DF_CSS.loc[ind, 'D_ads_comp2'] = DF_TMP['twoBedAdsorptionChiller.D_ads_comp2'].to_list()[0]
        DF_CSS.loc[ind, 'mass_sorbent'] = \
            DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.mass_sorbent'].to_list()[0]
        DF_CSS.loc[ind, 'mass_hx_ads'] = \
            DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.mass_hx_ads'].to_list()[0]
        DF_CSS.loc[ind, 'M_comp1'] = \
            DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.M[1]'].to_list()[0]
        DF_CSS.loc[ind, 'M_comp2'] = \
            DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.M[2]'].to_list()[0]
        DF_CSS.loc[ind, 'z_comp1'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.z[1]'].to_list())
        DF_CSS.loc[ind, 'z_comp2'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.z[2]'].to_list())
        DF_CSS.loc[ind, 'z_m_comp1'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.z_m[1]'].to_list())
        DF_CSS.loc[ind, 'z_m_comp2'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.z_m[2]'].to_list())
        DF_CSS.loc[ind, 'COP'] = DF_TMP['COP'].to_list()[-1]
        DF_CSS.loc[ind, 'SCP_sor'] = DF_TMP['SCP_sor'].to_list()[-1]
        DF_CSS.loc[ind, 'Q_E'] = \
            DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.Q_E'].to_list()[-1] - \
            DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.Q_E'].to_list()[0]
        DF_CSS.loc[ind, 'Q_A_ads1_input'] = \
            DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.Q_A_ads1_input'].to_list()[-1] - \
            DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.Q_A_ads1_input'].to_list()[0]
        DF_CSS.loc[ind, 'Q_A_ads2_input'] = \
            DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.Q_A_ads2_input'].to_list()[-1] - \
            DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.Q_A_ads2_input'].to_list()[0]
        DF_CSS.loc[ind, 'Q_flow_evap_avg'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.der(Q_E)'].to_list())
        DF_CSS.loc[ind, 'Q_flow_ads1_input_avg'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.Q_flow_ads1_input'].to_list())
        DF_CSS.loc[ind, 'Q_flow_ads2_input_avg'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.Q_flow_ads2_input'].to_list())
        DF_CSS.loc[ind, 'x_adsorpt_ads1_min'] = \
            min(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.adsorberBedOne.x_adsorpt_total_avg'].to_list())
        DF_CSS.loc[ind, 'x_adsorpt_ads1_max'] = \
            max(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.adsorberBedOne.x_adsorpt_total_avg'].to_list())
        DF_CSS.loc[ind, 'x_adsorpt_ads1_avg'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.adsorberBedOne.x_adsorpt_total_avg'].to_list())
        DF_CSS.loc[ind, 'x_adsorpt_ads1_delta'] = \
            DF_CSS.loc[ind, 'x_adsorpt_ads1_max'] - DF_CSS.loc[ind, 'x_adsorpt_ads1_min']
        DF_CSS.loc[ind, 'x_adsorpt_ads1_comp1_min'] = \
            min(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.adsorberBedOne.x_adsorpt_avg[1]'].to_list())
        DF_CSS.loc[ind, 'x_adsorpt_ads1_comp1_max'] = \
            max(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.adsorberBedOne.x_adsorpt_avg[1]'].to_list())
        DF_CSS.loc[ind, 'x_adsorpt_ads1_comp1_avg'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.adsorberBedOne.x_adsorpt_avg[1]'].to_list())
        DF_CSS.loc[ind, 'x_adsorpt_ads1_comp1_delta'] = \
            DF_CSS.loc[ind, 'x_adsorpt_ads1_comp1_max'] - DF_CSS.loc[ind, 'x_adsorpt_ads1_comp1_min']
        DF_CSS.loc[ind, 'x_adsorpt_ads1_comp2_min'] = \
            min(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.adsorberBedOne.x_adsorpt_avg[2]'].to_list())
        DF_CSS.loc[ind, 'x_adsorpt_ads1_comp2_max'] = \
            max(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.adsorberBedOne.x_adsorpt_avg[2]'].to_list())
        DF_CSS.loc[ind, 'x_adsorpt_ads1_comp2_avg'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.adsorberBedOne.x_adsorpt_avg[2]'].to_list())
        DF_CSS.loc[ind, 'x_adsorpt_ads1_comp2_delta'] = \
            DF_CSS.loc[ind, 'x_adsorpt_ads1_comp2_max'] - DF_CSS.loc[ind, 'x_adsorpt_ads1_comp2_min']
        DF_CSS.loc[ind, 'x_adsorpt_ads2_min'] = \
            min(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.adsorberBedTwo.x_adsorpt_total_avg'].to_list())
        DF_CSS.loc[ind, 'x_adsorpt_ads2_max'] = \
            max(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.adsorberBedTwo.x_adsorpt_total_avg'].to_list())
        DF_CSS.loc[ind, 'x_adsorpt_ads2_avg'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.adsorberBedTwo.x_adsorpt_total_avg'].to_list())
        DF_CSS.loc[ind, 'x_adsorpt_ads2_delta'] = \
            DF_CSS.loc[ind, 'x_adsorpt_ads2_max'] - DF_CSS.loc[ind, 'x_adsorpt_ads2_min']
        DF_CSS.loc[ind, 'x_adsorpt_ads2_comp1_min'] = \
            min(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.adsorberBedTwo.x_adsorpt_avg[1]'].to_list())
        DF_CSS.loc[ind, 'x_adsorpt_ads2_comp1_max'] = \
            max(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.adsorberBedTwo.x_adsorpt_avg[1]'].to_list())
        DF_CSS.loc[ind, 'x_adsorpt_ads2_comp1_avg'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.adsorberBedTwo.x_adsorpt_avg[1]'].to_list())
        DF_CSS.loc[ind, 'x_adsorpt_ads2_comp1_delta'] = \
            DF_CSS.loc[ind, 'x_adsorpt_ads2_comp1_max'] - DF_CSS.loc[ind, 'x_adsorpt_ads2_comp1_min']
        DF_CSS.loc[ind, 'x_adsorpt_ads2_comp2_min'] = \
            min(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.adsorberBedTwo.x_adsorpt_avg[2]'].to_list())
        DF_CSS.loc[ind, 'x_adsorpt_ads2_comp2_max'] = \
            max(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.adsorberBedTwo.x_adsorpt_avg[2]'].to_list())
        DF_CSS.loc[ind, 'x_adsorpt_ads2_comp2_avg'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.adsorberBedTwo.x_adsorpt_avg[2]'].to_list())
        DF_CSS.loc[ind, 'x_adsorpt_ads2_comp2_delta'] = \
            DF_CSS.loc[ind, 'x_adsorpt_ads2_comp2_max'] - DF_CSS.loc[ind, 'x_adsorpt_ads2_comp2_min']
        DF_CSS.loc[ind, 'p_adsorpt_ads1_avg'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.adsorberBedOne.p_adsorpt_total_avg'].to_list())
        DF_CSS.loc[ind, 'p_adsorpt_ads1_comp1_avg'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.adsorberBedOne.p_adsorpt_avg[1]'].to_list())
        DF_CSS.loc[ind, 'p_adsorpt_ads1_comp2_avg'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.adsorberBedOne.p_adsorpt_avg[2]'].to_list())
        DF_CSS.loc[ind, 'p_adsorpt_ads2_avg'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.adsorberBedTwo.p_adsorpt_total_avg'].to_list())
        DF_CSS.loc[ind, 'p_adsorpt_ads2_comp1_avg'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.adsorberBedTwo.p_adsorpt_avg[1]'].to_list())
        DF_CSS.loc[ind, 'p_adsorpt_ads2_comp2_avg'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.adsorberBedTwo.p_adsorpt_avg[2]'].to_list())
        DF_CSS.loc[ind, 'T_adsorpt_ads1_avg'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.adsorberBedOne.T_adsorpt_avg'].to_list())
        DF_CSS.loc[ind, 'T_adsorpt_ads2_avg'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.adsorberBedTwo.T_adsorpt_avg'].to_list())
        DF_CSS.loc[ind, 'T_wall_ads1_avg'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.adsorberBedOne.T_wall_avg'].to_list())
        DF_CSS.loc[ind, 'T_wall_ads2_avg'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.adsorberBedTwo.T_wall_avg'].to_list())
        DF_CSS.loc[ind, 'T_liquid_ads1_avg'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.adsorberBedOne.T_liq_avg'].to_list())
        DF_CSS.loc[ind, 'T_liquid_ads2_avg'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.adsorberBedTwo.T_liq_avg'].to_list())
        DF_CSS.loc[ind, 'x_m_evap_comp1_min'] = \
            min(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.evaporator.x_m[1]'].to_list())
        DF_CSS.loc[ind, 'x_m_evap_comp1_max'] = \
            max(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.evaporator.x_m[1]'].to_list())
        DF_CSS.loc[ind, 'x_m_evap_comp1_avg'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.evaporator.x_m[1]'].to_list())
        DF_CSS.loc[ind, 'x_m_evap_comp2_min'] = \
            min(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.evaporator.x_m[2]'].to_list())
        DF_CSS.loc[ind, 'x_m_evap_comp2_max'] = \
            max(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.evaporator.x_m[2]'].to_list())
        DF_CSS.loc[ind, 'x_m_evap_comp2_avg'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.evaporator.x_m[2]'].to_list())
        DF_CSS.loc[ind, 'y_m_evap_comp1_min'] = \
            min(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.evaporator.y_m[1]'].to_list())
        DF_CSS.loc[ind, 'y_m_evap_comp1_max'] = \
            max(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.evaporator.y_m[1]'].to_list())
        DF_CSS.loc[ind, 'y_m_evap_comp1_avg'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.evaporator.y_m[1]'].to_list())
        DF_CSS.loc[ind, 'y_m_evap_comp2_min'] = \
            min(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.evaporator.y_m[2]'].to_list())
        DF_CSS.loc[ind, 'y_m_evap_comp2_max'] = \
            max(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.evaporator.y_m[2]'].to_list())
        DF_CSS.loc[ind, 'y_m_evap_comp2_avg'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.evaporator.y_m[2]'].to_list())
        DF_CSS.loc[ind, 'p_VLE_evap_avg'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.evaporator.p_VLE'].to_list())
        DF_CSS.loc[ind, 'T_VLE_evap_min'] = \
            min(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.evaporator.T_VLE'].to_list())
        DF_CSS.loc[ind, 'T_VLE_evap_max'] = \
            max(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.evaporator.T_VLE'].to_list())
        DF_CSS.loc[ind, 'T_VLE_evap_avg'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.evaporator.T_VLE'].to_list())
        DF_CSS.loc[ind, 'T_wall_evap_avg'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.evaporator.T_wall_avg'].to_list())
        DF_CSS.loc[ind, 'T_liquid_evap_avg'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.evaporator.T_liq_avg'].to_list())
        DF_CSS.loc[ind, 'x_m_cond_comp1_min'] = \
            min(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.condenser.x_m[1]'].to_list())
        DF_CSS.loc[ind, 'x_m_cond_comp1_max'] = \
            max(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.condenser.x_m[1]'].to_list())
        DF_CSS.loc[ind, 'x_m_cond_comp1_avg'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.condenser.x_m[1]'].to_list())
        DF_CSS.loc[ind, 'x_m_cond_comp2_min'] = \
            min(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.condenser.x_m[2]'].to_list())
        DF_CSS.loc[ind, 'x_m_cond_comp2_max'] = \
            max(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.condenser.x_m[2]'].to_list())
        DF_CSS.loc[ind, 'x_m_cond_comp2_avg'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.condenser.x_m[2]'].to_list())
        DF_CSS.loc[ind, 'y_m_cond_comp1_min'] = \
            min(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.condenser.y_m[1]'].to_list())
        DF_CSS.loc[ind, 'y_m_cond_comp1_max'] = \
            max(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.condenser.y_m[1]'].to_list())
        DF_CSS.loc[ind, 'y_m_cond_comp1_avg'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.condenser.y_m[1]'].to_list())
        DF_CSS.loc[ind, 'y_m_cond_comp2_min'] = \
            min(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.condenser.y_m[2]'].to_list())
        DF_CSS.loc[ind, 'y_m_cond_comp2_max'] = \
            max(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.condenser.y_m[2]'].to_list())
        DF_CSS.loc[ind, 'y_m_cond_comp2_avg'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.condenser.y_m[2]'].to_list())
        DF_CSS.loc[ind, 'p_VLE_cond_avg'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.condenser.p_VLE'].to_list())
        DF_CSS.loc[ind, 'T_VLE_cond_min'] =  \
            min(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.condenser.T_VLE'].to_list())
        DF_CSS.loc[ind, 'T_VLE_cond_max'] =  \
            max(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.condenser.T_VLE'].to_list())
        DF_CSS.loc[ind, 'T_VLE_cond_avg'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.condenser.T_VLE'].to_list())
        DF_CSS.loc[ind, 'T_wall_cond_avg'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.condenser.T_wall_avg'].to_list())
        DF_CSS.loc[ind, 'T_liquid_cond_avg'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.condenser.T_liq_avg'].to_list())
        DF_CSS.loc[ind, 'c_sorbent'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.adsorberBedOne.WPairCell[1].workingPair.du_avg_dT_x[1]'].to_list())
        DF_CSS.loc[ind, 'cp_adsorpt_ads1_comp1_avg'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.adsorberBedOne.WPairCell[1].workingPair.cp_adsorpt[1]'].to_list())
        DF_CSS.loc[ind, 'cp_adsorpt_ads1_comp2_avg'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.adsorberBedOne.WPairCell[1].workingPair.cp_adsorpt[2]'].to_list())
        DF_CSS.loc[ind, 'cp_adsorpt_ads2_comp1_avg'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.adsorberBedTwo.WPairCell[1].workingPair.cp_adsorpt[1]'].to_list())
        DF_CSS.loc[ind, 'cp_adsorpt_ads2_comp2_avg'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.adsorberBedTwo.WPairCell[1].workingPair.cp_adsorpt[2]'].to_list())
        DF_CSS.loc[ind, 'c_hx_adsorber'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.adsorberBedOne.liquidHeatExchanger.wallCells[1].c'].to_list())
        DF_CSS.loc[ind, 'dh_ads_ads1_comp1_avg'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.adsorberBedOne.WPairCell[1].workingPair.dh_ads[1]'].to_list())
        DF_CSS.loc[ind, 'dh_ads_ads1_comp2_avg'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.adsorberBedOne.WPairCell[1].workingPair.dh_ads[2]'].to_list())
        DF_CSS.loc[ind, 'dh_ads_ads2_comp1_avg'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.adsorberBedTwo.WPairCell[1].workingPair.dh_ads[1]'].to_list())
        DF_CSS.loc[ind, 'dh_ads_ads2_comp2_avg'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.adsorberBedTwo.WPairCell[1].workingPair.dh_ads[2]'].to_list())
        DF_CSS.loc[ind, 'h_sat_liq_evap_avg'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.evaporator.phaseSeperator.flash_calculation.h_liq_avg_m'].to_list()) / \
            (DF_CSS.loc[ind, 'M_comp1'] * DF_CSS.loc[ind, 'x_m_evap_comp1_avg'] +
              DF_CSS.loc[ind, 'M_comp2'] * DF_CSS.loc[ind, 'x_m_evap_comp2_avg'])
        DF_CSS.loc[ind, 'h_sat_vap_evap_avg'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.evaporator.phaseSeperator.flash_calculation.h_vap_avg_m'].to_list()) / \
            (DF_CSS.loc[ind, 'M_comp1'] * DF_CSS.loc[ind, 'y_m_evap_comp1_avg'] +
              DF_CSS.loc[ind, 'M_comp2'] * DF_CSS.loc[ind, 'y_m_evap_comp2_avg'])
        DF_CSS.loc[ind, 'dh_vap_evap_avg'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.summary.evaporator.Dh_vap'].to_list())
        DF_CSS.loc[ind, 'h_sat_liq_cond_avg'] = \
            np.average(DF_TMP['twoBedAdsorptionChiller.adsorptionChiller.condenser.phaseSeperator.flash_calculation.h_liq_avg_m'].to_list()) / \
            (DF_CSS.loc[ind, 'M_comp1'] * DF_CSS.loc[ind, 'x_m_cond_comp1_avg'] +
              DF_CSS.loc[ind, 'M_comp2'] * DF_CSS.loc[ind, 'x_m_cond_comp2_avg'])

    DF_CSS = DF_CSS.sort_values('tau_cycle')

    # Close dymola interface
    #
    DYMOLA.close()

    # Create figure showing Pareto frontier
    #
    fig, ax = plt.subplots(figsize=(15/2.54, 15/2.54))

    # Plot data
    #
    ax.plot(DF_CSS['COP'].to_list(),
            DF_CSS['SCP_sor'].to_list(),
            c=set_rwth_color('blue'))

    # Plot setup
    #
    ax.spines['top'].set_visible(False)
    ax.spines['right'].set_visible(False)
    ax.spines['left'].set_linewidth(0.5)
    ax.spines['bottom'].set_linewidth(0.5)
    ax.xaxis.set_tick_params(width=0.5)
    ax.yaxis.set_tick_params(width=0.5)

    ax.set_xlabel(r'COP / J J$^{-1} \longrightarrow$')
    ax.set_ylabel(r'SCP / W kg$^{-1} \longrightarrow$')

    # Tight layout
    #
    fontdict = {'family': 'Arial',
                'size': 10}
    matplotlib.rc('font', **fontdict)

    fig.align_ylabels()
    fig.tight_layout()

    fig.savefig(os.path.join(PATH_PYTHON_WORKING_DIRECTORY, "RES", "Pareto_Frontier.pdf"),
                format="pdf")
    fig.savefig(os.path.join(PATH_PYTHON_WORKING_DIRECTORY, "RES", "Pareto_Frontier.svg"),
                format="svg")

    # Create summary figure
    #
    fig, ax = plt.subplots(3, 2, sharex=True, figsize=(30/2.54, 30/2.54))

    # Plot data
    #
    ax[0, 0].plot(DF_CSS['COP'].to_list(),
                  DF_CSS['Q_E'].to_list(),
                  ls='-',
                  c=set_rwth_color('blue'),
                  label = 'Verdampfer')
    ax[0, 0].plot(DF_CSS['COP'].to_list(),
                  DF_CSS['Q_A_ads1_input'].to_list(),
                  ls='--',
                  c=set_rwth_color('red'),
                  label = 'Adsorberinput 1')
    ax[0, 0].plot(DF_CSS['COP'].to_list(),
                  DF_CSS['Q_A_ads2_input'].to_list(),
                  ls='-.',
                  c=set_rwth_color('red'),
                  label = 'Adsorberinput 2')

    ax[0, 1].plot(DF_CSS['COP'].to_list(),
                  DF_CSS['mass_sorbent'].to_numpy() / 2 *
                  (DF_CSS['x_adsorpt_ads1_delta'].to_numpy() + DF_CSS['x_adsorpt_ads2_delta'].to_numpy()) *
                  (DF_CSS['dh_vap_evap_avg'].to_numpy() -
                  (DF_CSS['h_sat_liq_cond_avg'].to_numpy() - DF_CSS['h_sat_liq_evap_avg'].to_numpy())),
                  ls='-',
                  c=set_rwth_color('blue'),
                  label = 'Verdampfer')
    ax[0, 1].plot(DF_CSS['COP'].to_list(),
                  (DF_CSS['T_hot'].to_numpy() - DF_CSS['T_med'].to_numpy()) *
                  (DF_CSS['mass_hx_ads'].to_numpy() * DF_CSS['c_hx_adsorber'].to_numpy() +
                  DF_CSS['mass_sorbent'].to_numpy() * DF_CSS['c_sorbent'].to_numpy() +
                  DF_CSS['mass_sorbent'].to_numpy() / 2 *
                  (DF_CSS['x_adsorpt_ads1_comp1_avg'].to_numpy() * DF_CSS['cp_adsorpt_ads1_comp1_avg'].to_numpy() +
                   DF_CSS['x_adsorpt_ads1_comp2_avg'].to_numpy() * DF_CSS['cp_adsorpt_ads1_comp2_avg'].to_numpy() +
                   DF_CSS['x_adsorpt_ads2_comp1_avg'].to_numpy() * DF_CSS['cp_adsorpt_ads2_comp1_avg'].to_numpy() +
                   DF_CSS['x_adsorpt_ads2_comp2_avg'].to_numpy() * DF_CSS['cp_adsorpt_ads2_comp2_avg'].to_numpy())),
                  ls='--',
                  c=set_rwth_color('red'),
                  label = 'Thermische Massen')
    ax[0, 1].plot(DF_CSS['COP'].to_list(),
                  DF_CSS['Q_A_ads1_input'].to_numpy() + DF_CSS['Q_A_ads2_input'].to_numpy() -
                  (DF_CSS['T_hot'].to_numpy() - DF_CSS['T_med'].to_numpy()) *
                  (DF_CSS['mass_hx_ads'].to_numpy() * DF_CSS['c_hx_adsorber'].to_numpy() +
                  DF_CSS['mass_sorbent'].to_numpy() * DF_CSS['c_sorbent'].to_numpy() +
                  DF_CSS['mass_sorbent'].to_numpy() / 2 *
                  (DF_CSS['x_adsorpt_ads1_comp1_avg'].to_numpy() * DF_CSS['cp_adsorpt_ads1_comp1_avg'].to_numpy() +
                   DF_CSS['x_adsorpt_ads1_comp2_avg'].to_numpy() * DF_CSS['cp_adsorpt_ads1_comp2_avg'].to_numpy() +
                   DF_CSS['x_adsorpt_ads2_comp1_avg'].to_numpy() * DF_CSS['cp_adsorpt_ads2_comp1_avg'].to_numpy() +
                   DF_CSS['x_adsorpt_ads2_comp2_avg'].to_numpy() * DF_CSS['cp_adsorpt_ads2_comp2_avg'].to_numpy())),
                  ls='-.',
                  c=set_rwth_color('red'),
                  label = 'Adsorptionsenthalpien')

    ax[1, 0].plot(DF_CSS['COP'].to_list(),
                  DF_CSS['x_adsorpt_ads1_delta'].to_list(),
                  ls='-',
                  c=set_rwth_color('blue'),
                  label = 'Adsorber 1 - Gesamt')
    ax[1, 0].plot(DF_CSS['COP'].to_list(),
                  DF_CSS['x_adsorpt_ads1_comp1_delta'].to_list(),
                  ls='--',
                  c=set_rwth_color('blue'),
                  label = 'Adsorber 1 - Komponente 1')
    ax[1, 0].plot(DF_CSS['COP'].to_list(),
                  DF_CSS['x_adsorpt_ads1_comp2_delta'].to_list(),
                  ls='-.',
                  c=set_rwth_color('blue'),
                  label = 'Adsorber 1 - Komponente 2')
    ax[1, 0].plot(DF_CSS['COP'].to_list(),
                  DF_CSS['x_adsorpt_ads2_delta'].to_list(),
                  ls='-',
                  c=set_rwth_color('red'),
                  label = 'Adsorber 2 - Gesamt')
    ax[1, 0].plot(DF_CSS['COP'].to_list(),
                  DF_CSS['x_adsorpt_ads2_comp1_delta'].to_list(),
                  ls='--',
                  c=set_rwth_color('red'),
                  label = 'Adsorber 2 - Komponente 1')
    ax[1, 0].plot(DF_CSS['COP'].to_list(),
                  DF_CSS['x_adsorpt_ads2_comp2_delta'].to_list(),
                  ls='-.',
                  c=set_rwth_color('red'),
                  label = 'Adsorber 2 - Komponente 2')


    ax[1, 1].plot(DF_CSS['COP'].to_list(),
                  DF_CSS['x_adsorpt_ads1_avg'].to_list(),
                  ls='-',
                  c=set_rwth_color('blue'),
                  label = 'Adsorber 1 - Gesamt')
    ax[1, 1].plot(DF_CSS['COP'].to_list(),
                  DF_CSS['x_adsorpt_ads1_comp1_avg'].to_list(),
                  ls='--',
                  c=set_rwth_color('blue'),
                  label = 'Adsorber 1 - Komponente 1')
    ax[1, 1].plot(DF_CSS['COP'].to_list(),
                  DF_CSS['x_adsorpt_ads1_comp2_avg'].to_list(),
                  ls='-.',
                  c=set_rwth_color('blue'),
                  label = 'Adsorber 1 - Komponente 2')
    ax[1, 1].plot(DF_CSS['COP'].to_list(),
                  DF_CSS['x_adsorpt_ads2_avg'].to_list(),
                  ls='-',
                  c=set_rwth_color('red'),
                  label = 'Adsorber 2 - Gesamt')
    ax[1, 1].plot(DF_CSS['COP'].to_list(),
                  DF_CSS['x_adsorpt_ads2_comp1_avg'].to_list(),
                  ls='--',
                  c=set_rwth_color('red'),
                  label = 'Adsorber 2 - Komponente 1')
    ax[1, 1].plot(DF_CSS['COP'].to_list(),
                  DF_CSS['x_adsorpt_ads2_comp2_avg'].to_list(),
                  ls='-.',
                  c=set_rwth_color('red'),
                  label = 'Adsorber 2 - Komponente 2')

    ax[2, 0].plot(DF_CSS['COP'].to_list(),
                  DF_CSS['x_m_evap_comp1_avg'].to_list(),
                  ls='-',
                  c=set_rwth_color('blue'),
                  label = 'Flüssig - Komponente 1')
    ax[2, 0].plot(DF_CSS['COP'].to_list(),
                  DF_CSS['x_m_evap_comp2_avg'].to_list(),
                  ls='-',
                  c=set_rwth_color('red'),
                  label = 'Flüssig - Komponente 2')
    ax[2, 0].plot(DF_CSS['COP'].to_list(),
                  DF_CSS['x_m_evap_comp2_min'].to_list(),
                  ls='-.',
                  c=set_rwth_color('red'),
                  label = 'Flüssig - Komponente 2 (Min)')
    ax[2, 0].plot(DF_CSS['COP'].to_list(),
                  DF_CSS['y_m_evap_comp1_avg'].to_list(),
                  ls='--',
                  c=set_rwth_color('blue'),
                  label = 'Dampf - Komponente 1')
    ax[2, 0].plot(DF_CSS['COP'].to_list(),
                  DF_CSS['y_m_evap_comp2_avg'].to_list(),
                  ls='--',
                  c=set_rwth_color('red'),
                  label = 'Dampf - Komponente 2')

    ax[2, 1].plot(DF_CSS['COP'].to_list(),
                  DF_CSS['x_m_cond_comp1_avg'].to_list(),
                  ls='-',
                  c=set_rwth_color('blue'),
                  label = 'Flüssig - Komponente 1')
    ax[2, 1].plot(DF_CSS['COP'].to_list(),
                  DF_CSS['x_m_cond_comp2_avg'].to_list(),
                  ls='-',
                  c=set_rwth_color('red'),
                  label = 'Flüssig - Komponente 2')
    ax[2, 1].plot(DF_CSS['COP'].to_list(),
                  DF_CSS['x_m_cond_comp2_min'].to_list(),
                  ls='-.',
                  c=set_rwth_color('red'),
                  label = 'Flüssig - Komponente 2 (Min)')
    ax[2, 1].plot(DF_CSS['COP'].to_list(),
                  DF_CSS['y_m_cond_comp1_avg'].to_list(),
                  ls='--',
                  c=set_rwth_color('blue'),
                  label = 'Dampf - Komponente 1')
    ax[2, 1].plot(DF_CSS['COP'].to_list(),
                  DF_CSS['y_m_cond_comp2_avg'].to_list(),
                  ls='--',
                  c=set_rwth_color('red'),
                  label = 'Dampf - Komponente 2')

    # Plot setup
    #
    ax[0,0].spines['top'].set_visible(False)
    ax[0,0].spines['right'].set_visible(False)
    ax[0,0].spines['left'].set_linewidth(0.5)
    ax[0,0].spines['bottom'].set_linewidth(0.5)
    ax[0,0].xaxis.set_tick_params(width=0.5)
    ax[0,0].yaxis.set_tick_params(width=0.5)

    ax[0,1].spines['top'].set_visible(False)
    ax[0,1].spines['right'].set_visible(False)
    ax[0,1].spines['left'].set_linewidth(0.5)
    ax[0,1].spines['bottom'].set_linewidth(0.5)
    ax[0,1].xaxis.set_tick_params(width=0.5)
    ax[0,1].yaxis.set_tick_params(width=0.5)

    ax[1,0].spines['top'].set_visible(False)
    ax[1,0].spines['right'].set_visible(False)
    ax[1,0].spines['left'].set_linewidth(0.5)
    ax[1,0].spines['bottom'].set_linewidth(0.5)
    ax[1,0].xaxis.set_tick_params(width=0.5)
    ax[1,0].yaxis.set_tick_params(width=0.5)

    ax[1,1].spines['top'].set_visible(False)
    ax[1,1].spines['right'].set_visible(False)
    ax[1,1].spines['left'].set_linewidth(0.5)
    ax[1,1].spines['bottom'].set_linewidth(0.5)
    ax[1,1].xaxis.set_tick_params(width=0.5)
    ax[1,1].yaxis.set_tick_params(width=0.5)

    ax[2,0].spines['top'].set_visible(False)
    ax[2,0].spines['right'].set_visible(False)
    ax[2,0].spines['left'].set_linewidth(0.5)
    ax[2,0].spines['bottom'].set_linewidth(0.5)
    ax[2,0].xaxis.set_tick_params(width=0.5)
    ax[2,0].yaxis.set_tick_params(width=0.5)

    ax[2,1].spines['top'].set_visible(False)
    ax[2,1].spines['right'].set_visible(False)
    ax[2,1].spines['left'].set_linewidth(0.5)
    ax[2,1].spines['bottom'].set_linewidth(0.5)
    ax[2,1].xaxis.set_tick_params(width=0.5)
    ax[2,1].yaxis.set_tick_params(width=0.5)

    ax[2,0].set_xlabel(r'COP / J J$^{-1} \longrightarrow$')
    ax[2,1].set_xlabel(r'COP / J J$^{-1} \longrightarrow$')

    ax[0,0].set_ylabel(r'Energien / J$\longrightarrow$')
    ax[0,1].set_ylabel(r'Energien / J$\longrightarrow$')
    ax[1,0].set_ylabel(r'Beladungsdifferenz / kg kg$^{-1} \longrightarrow$')
    ax[1,1].set_ylabel(r'Mittlere Beladung / kg kg$^{-1} \longrightarrow$')
    ax[2,0].set_ylabel(r'Zusammensetzung Verdampfer / mol mol$^{-1} \longrightarrow$')
    ax[2,1].set_ylabel(r'Zusammensetzung Kondensator / mol mol$^{-1} \longrightarrow$')

    ax[0,0].legend(loc="best",
                    borderaxespad=0,
                    labelspacing  = 0.065,
                    frameon=False)
    ax[0,1].legend(loc="best",
                    borderaxespad=0,
                    labelspacing  = 0.065,
                    frameon=False)
    ax[1,0].legend(loc="best",
                    borderaxespad=0,
                    labelspacing  = 0.065,
                    frameon=False)
    ax[1,1].legend(loc="best",
                    borderaxespad=0,
                    labelspacing  = 0.065,
                    frameon=False)
    ax[2,0].legend(loc="best",
                    borderaxespad=0,
                    labelspacing  = 0.065,
                    frameon=False)
    ax[2,1].legend(loc="best",
                    borderaxespad=0,
                    labelspacing  = 0.065,
                    frameon=False)

    # Tight layout
    #
    fontdict = {'family': 'Arial',
                'size': 10}
    matplotlib.rc('font', **fontdict)

    fig.align_ylabels()
    fig.tight_layout()

    fig.savefig(os.path.join(PATH_PYTHON_WORKING_DIRECTORY, "RES", "Summary.pdf"), format="pdf")
    fig.savefig(os.path.join(PATH_PYTHON_WORKING_DIRECTORY, "RES", "Summary.svg"), format="svg")

    # Return reslts
    #
    with open(os.path.join(PATH_PYTHON_WORKING_DIRECTORY,
                           "RES",
                           "DataFrame_CSS.pkl"), "wb") as output_file:
        pickle.dump(DF_CSS, output_file)

    return DF_CSS


# %% Definition of main program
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
        
    
    PATHS_WDRED = create_directories(PATH_PYTHON_WORKING_DIRECTORY, NO_CORES)

    REAL_CORES = simulate_extended_model_parallel(NO_CORES,
                                                  PATH_DYMOLA,
                                                  PATH_DYMOLA_LIBS,
                                                  NAME_MODELICA_MODEL,
                                                  PATHS_WDRED,
                                                  FIXED_PARAMETERS,
                                                  HALF_CYCLE_TIME,
                                                  CYCLICSTEADYSTATE = 30,
                                                  SAVE_DATA_FRAME = SAVE_DATA_FRAME,
                                                  VARIABLES_DATA_FRAME = VARIABLES)

    RESULTS = delete_directories(NO_CORES,
                                 REAL_CORES,
                                 PATH_PYTHON_WORKING_DIRECTORY,
                                 PATHS_WDRED)

    PF = delete_results(PATH_PYTHON_WORKING_DIRECTORY,
                        RESULTS,
                        SAVE_DATA_FRAME = SAVE_DATA_FRAME)

    if IS_PURE_FLUID:
        RESULTS_CSS = \
            summarize_results_single_adsorption(PATH_PYTHON_WORKING_DIRECTORY,
                                                PATH_DYMOLA,
                                                SAVE_DATA_FRAME = SAVE_DATA_FRAME)
    else:
        RESULTS_CSS = \
            summarize_results_multi_adsorption(PATH_PYTHON_WORKING_DIRECTORY,
                                                PATH_DYMOLA,
                                                SAVE_DATA_FRAME = SAVE_DATA_FRAME)
