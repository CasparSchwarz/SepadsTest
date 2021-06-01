# -*- coding: utf-8 -*-
"""
Created on Fri Mar 26 21:12:38 2021

@author: Mirko Engelpracht
"""

# %% Import relevant libraries
#
import fmpy
import matplotlib
import matplotlib.pyplot as plt
import numpy as np
import os
import pandas as pd
import pickle
import random
import time

from deap import base
from deap import creator
from deap import tools
from multiprocessing import Pool


# %% Setup
#
PATH_FMU = os.path.realpath(os.path.join('..', '..', '..', 'FMU', 'GA_Vap_HMR_SG123_5_5_10.fmu'))
PATH_CP = os.path.realpath(os.path.join('.', 'CHECKPOINT', 'CP_generation_0.pkl'))
PATH_START_VALUES = os.path.realpath(os.path.join('..', '..', '..', 'STARTVALUES', 'GA_Vap_HMR_SG123_5_5_10.pkl'))
count_start_values = 0
len_start_values = 0

DICT_SETUP = {'Solver':                 'Cvode',
              'tol_sol':                1e-8,
              'output_interval':        5,
              'timeout':                750,
              'no_individuals':         1500,
              'no_generation':          150,
              'probability_cross':      0.7,
              'probability_mut':        0.4,
              'probability_mut_prop':   0.2,
              'no_processors':          48,
              'start_checkpoint':       False,
              'frequency_checkpoint':   1}

DICT_PARAMETERS = {'cyclicSteadyState':             25,
                   'cycleController.T_low':         298.15,
                   'cycleController.T_medium':      363.15,
                   'cycleController.T_hot':         383.15,
                   'cycleController.t_ph_pc':       50,
                   'cycleController.t_use_des':     250,
                   'cycleController.t_recovery':    25,
                   'twoBedAdHT.V_flow_ads':         10/60/1000,
                   'twoBedAdHT.n_fin_outer':        350,
                   'twoBedAdHT.h_fin_outer':        5/1000,
                   'twoBedAdHT.t_fin_outer':        0.12/1000,
                   'twoBedAdHT.scale_evap':         1,
                   'twoBedAdHT.scale_cond':         1}

LIST_OUTPUTS = ['cyclicSteadyState',
                'cycleController.T_low',
                'cycleController.T_medium',
                'cycleController.T_hot',
                'cycleController.t_ph_pc',
                'cycleController.t_use_des',
                'cycleController.t_recovery',
                'twoBedAdHT.V_flow_ads',
                'twoBedAdHT.n_fin_outer',
                'twoBedAdHT.h_fin_outer',
                'twoBedAdHT.t_fin_outer',
                'twoBedAdHT.scale_evap',
                'twoBedAdHT.scale_cond',
                'COP_ex',
                'SHP_sor_ads_evp_cond',
                'T_sor1',
                'T_wall1',
                'T_fluid1',
                'T_fluid1_use',
                'T_sor2',
                'T_wall2',
                'T_fluid2',
                'T_fluid2_use']


# %% Definition of functions
#
def get_states(PATH_FMU, LIST_OUTPUTS):
    r"""Get list with differential states and add to list of outputs."""
    model_description = fmpy.read_model_description(PATH_FMU)

    list_states = []
    for state in model_description.derivatives:
        state = state.variable.name.lstrip('der')
        state = state.strip('()')
        list_states.append(state)

    return LIST_OUTPUTS + list_states


def run_simulation(PATH_FMU, DICT_SETUP, DICT_PARAMETERS, LIST_OUTPUTS):
    r"""Run simulation."""
    # Return simulation results
    #
    return fmpy.simulate_fmu(PATH_FMU,
                             start_time=0,
                             stop_time=DICT_PARAMETERS['cyclicSteadyState'] * 2 *
                             (DICT_PARAMETERS['cycleController.t_ph_pc'] +
                              DICT_PARAMETERS['cycleController.t_use_des'] +
                              DICT_PARAMETERS['cycleController.t_recovery']),
                             output_interval=DICT_SETUP['output_interval'],
                             relative_tolerance=DICT_SETUP['tol_sol'],
                             start_values=DICT_PARAMETERS,
                             output=LIST_OUTPUTS,
                             timeout=DICT_SETUP['timeout'])


def set_t_ph_pc():
    r"""Set pre-heating and pre-cooling time."""
    if random.random() < 0.6:
        return round(random.uniform(0, 250), 4)

    else:
        return round(random.uniform(0, 50), 4)


def set_t_use_des():
    r"""Set use and desorption time."""
    if random.random() < 0.6:
        return round(random.uniform(25, 2500), 4)

    else:
        return round(random.uniform(25, 400), 4)


def set_t_reocvery():
    r"""Set recovery time."""
    r"""Set pre-heating and pre-cooling time."""
    if random.random() < 0.6:
        return round(random.uniform(0, 250), 4)

    else:
        return round(random.uniform(0, 50), 4)


def set_volume_flow_ads():
    r"""Set volume flow during use phase."""
    r"""Set pre-heating and pre-cooling time."""
    if random.random() < 0.6:
        return round(random.uniform(0.1/60/1000, 15/60/1000), 8)

    else:
        return round(random.uniform(12.5/60/1000, 15/60/1000), 8)


def set_n_fin(t_fin=0.12/1000, l_tube=0.475, d_sorbent=0.9/1000):
    r"""Set number of fins."""
    return round(random.uniform(150, min(450, int((l_tube+d_sorbent)/(d_sorbent+t_fin)))), 4)


def set_h_fin_outer():
    r"""Set height of fins."""
    return round(random.uniform(0.001, 0.020), 8)


def set_t_fin_outer():
    r"""Set thickness of fins."""
    # return round(random.uniform(0.12/1000, 1/1000), 8)
    return 0.12/1000


def set_scale_evap():
    r"""Set scaling factor of evaporator."""
    if random.random() < 0.6:
        return round(random.uniform(0.05, 5), 8)

    else:
        return round(random.uniform(0.05, 0.5), 8)


def set_scale_cond():
    r"""Set scaling factor of evaporator."""
    if random.random() < 0.6:
        return round(random.uniform(0.05, 5), 8)

    else:
        return round(random.uniform(0.05, 0.5), 8)


def create_start_dict(DICT_PARAMETERS):
    r"""Create reandom start values."""
    # Copy dict with start parameters
    #
    start_values = DICT_PARAMETERS.copy()

    # Assign start values
    #
    global count_start_values
    global len_start_values

    if count_start_values < len_start_values or len_start_values == 0:
        # Load start values stored in file
        #
        with open(PATH_START_VALUES, 'rb') as start_file:
            START_VALUES = pickle.load(start_file)

        len_start_values = len(START_VALUES)

        # Use start values stored in file
        #
        start_values['cycleController.t_ph_pc'] = START_VALUES.loc[count_start_values, 'tau_ph_predes']
        start_values['cycleController.t_use_des'] = START_VALUES.loc[count_start_values, 'tau_use_des']
        start_values['cycleController.t_recovery'] = START_VALUES.loc[count_start_values, 'tau_rec1']
        start_values['twoBedAdHT.V_flow_ads'] = START_VALUES.loc[count_start_values, 'V_flow_ads']

        start_values['twoBedAdHT.t_fin_outer'] = START_VALUES.loc[count_start_values, 't_fin']
        start_values['twoBedAdHT.h_fin_outer'] = START_VALUES.loc[count_start_values, 'h_fin']
        start_values['twoBedAdHT.n_fin_outer'] = START_VALUES.loc[count_start_values, 'n_fin']

        start_values['twoBedAdHT.scale_evap'] = START_VALUES.loc[count_start_values, 'scale_evp']
        start_values['twoBedAdHT.scale_cond'] = START_VALUES.loc[count_start_values, 'scale_cond']

        count_start_values += 1

    else:
        # Use random start values
        #
        start_values['cycleController.t_ph_pc'] = set_t_ph_pc()
        start_values['cycleController.t_use_des'] = set_t_use_des()
        start_values['cycleController.t_recovery'] = set_t_reocvery()
        start_values['twoBedAdHT.V_flow_ads'] = set_volume_flow_ads()

        start_values['twoBedAdHT.t_fin_outer'] = set_t_fin_outer()
        start_values['twoBedAdHT.h_fin_outer'] = set_h_fin_outer()
        start_values['twoBedAdHT.n_fin_outer'] = \
            set_n_fin(t_fin=start_values['twoBedAdHT.t_fin_outer'])

        start_values['twoBedAdHT.scale_evap'] = set_scale_evap()
        start_values['twoBedAdHT.scale_cond'] = set_scale_cond()

    time.sleep(0.1)
    return start_values


def get_end_points(RESULT, LIST_OUTPUTS_COMPLETE):
    r"""Get end points of results for evaluation purpose."""
    end_point = []
    for _, val in enumerate(LIST_OUTPUTS_COMPLETE):
        end_point.append(RESULT[val][-1])

    return dict(zip(LIST_OUTPUTS_COMPLETE, end_point))


def set_dummy_end_points(DICT_PARAMETERS, LIST_OUTPUTS_COMPLETE):
    r"""Set dummy end points of results for invalid results."""
    end_point = [0] * len(LIST_OUTPUTS_COMPLETE)
    end_point = dict(zip(LIST_OUTPUTS_COMPLETE, end_point))

    for key, value in DICT_PARAMETERS.items():
        end_point[key] = value

    return end_point


def eval_result(individual):
    r"""Evaluate result stored in each individual."""
    # Get results from simulation
    #
    COP_ex = individual[0]['COP_ex']
    SHP_all = individual[0]['SHP_sor_ads_evp_cond']

    # Check constraints
    #
    T_set = individual[0]['cycleController.T_hot']

    T_sor_ads1 = individual[0]['T_sor1']
    T_wall1 = individual[0]['T_wall1']
    T_fluid1 = individual[0]['T_fluid1']
    T_fluid1_use = individual[0]['T_fluid1_use']
    T_sor_ads2 = individual[0]['T_sor2']
    T_wall2 = individual[0]['T_wall2']
    T_fluid2 = individual[0]['T_fluid2']
    T_fluid2_use = individual[0]['T_fluid2_use']

    if T_sor_ads1 < T_set or T_wall1 < T_set or T_fluid1 < T_set:
        COP_ex = COP_ex * ((T_fluid1/T_set)**2 - 0.025)
        SHP_all = SHP_all * ((T_fluid1/T_set)**2 - 0.025)

    if T_sor_ads2 < T_set or T_wall2 < T_set or T_fluid2 < T_set:
        COP_ex = COP_ex * ((T_fluid2/T_set)**2 - 0.025)
        SHP_all = SHP_all * ((T_fluid2/T_set)**2 - 0.025)
        
    if T_fluid1_use < T_set:
        COP_ex = COP_ex * ((T_fluid1_use/T_set)**2 - 0.025)
        SHP_all = SHP_all * ((T_fluid1_use/T_set)**2 - 0.025)
        
    if T_fluid2_use < T_set:
        COP_ex = COP_ex * ((T_fluid2_use/T_set)**2 - 0.025)
        SHP_all = SHP_all * ((T_fluid2_use/T_set)**2 - 0.025)

    # Return fitness values
    #
    return (COP_ex, SHP_all)


def eval_individual(individual, PATH_FMU, DICT_SETUP, DICT_PARAMETERS, LIST_OUTPUTS_COMPLETE):
    r"""Perform simulation and evaluate individual."""
    try:
        # Try to perform simulation and to get end points of results
        #
        result = run_simulation(PATH_FMU, DICT_SETUP, individual[0], LIST_OUTPUTS_COMPLETE)
        individual[0] = get_end_points(result, LIST_OUTPUTS_COMPLETE)

        # Evaluate results and update dictory of individual
        #
        individual.fitness.values = eval_result(individual)

    except Exception as e:
        # Set dummy values for result and evaluate dummy results
        #
        individual[0] = set_dummy_end_points(DICT_PARAMETERS, LIST_OUTPUTS_COMPLETE)
        individual.fitness.values = eval_result(individual)

        # Log error
        #
        with open(os.path.realpath(os.path.join('.', 'logfile.log')), 'a') as log_file:
            log_file.write("Individual that raised an error {0}: {1}\n".format(str(individual[0]),
                                                                               str(e)))

    # Return individual
    #
    return individual


def cross_individuals(ind1, ind2):
    r"""Cross properties of two individuals."""
    # Choose property that will be crossed randomly
    #
    what_key = random.randint(0, 89)
    if what_key < 10:
        tmp = ind1[0]['cycleController.t_ph_pc']
        ind1[0]['cycleController.t_ph_pc'] = ind2[0]['cycleController.t_ph_pc']
        ind2[0]['cycleController.t_ph_pc'] = tmp

    elif what_key < 20:
        tmp = ind1[0]['cycleController.t_use_des']
        ind1[0]['cycleController.t_use_des'] = ind2[0]['cycleController.t_use_des']
        ind2[0]['cycleController.t_use_des'] = tmp

    elif what_key < 30:
        tmp = ind1[0]['cycleController.t_recovery']
        ind1[0]['cycleController.t_recovery'] = ind2[0]['cycleController.t_recovery']
        ind2[0]['cycleController.t_recovery'] = tmp

    elif what_key < 40:
        tmp = ind1[0]['twoBedAdHT.V_flow_ads']
        ind1[0]['twoBedAdHT.V_flow_ads'] = ind2[0]['twoBedAdHT.V_flow_ads']
        ind2[0]['twoBedAdHT.V_flow_ads'] = tmp

    elif what_key < 50:
        tmp = ind1[0]['twoBedAdHT.n_fin_outer']
        ind1[0]['twoBedAdHT.n_fin_outer'] = ind2[0]['twoBedAdHT.n_fin_outer']
        ind2[0]['twoBedAdHT.n_fin_outer'] = tmp

    elif what_key < 60:
        tmp = ind1[0]['twoBedAdHT.h_fin_outer']
        ind1[0]['twoBedAdHT.h_fin_outer'] = ind2[0]['twoBedAdHT.h_fin_outer']
        ind2[0]['twoBedAdHT.h_fin_outer'] = tmp

    elif what_key < 70:
        tmp = ind1[0]['twoBedAdHT.t_fin_outer']
        ind1[0]['twoBedAdHT.t_fin_outer'] = ind2[0]['twoBedAdHT.t_fin_outer']
        ind2[0]['twoBedAdHT.t_fin_outer'] = tmp

    elif what_key < 80:
        tmp = ind1[0]['twoBedAdHT.scale_evap']
        ind1[0]['twoBedAdHT.scale_evap'] = ind2[0]['twoBedAdHT.scale_evap']
        ind2[0]['twoBedAdHT.scale_evap'] = tmp

    else:
        tmp = ind1[0]['twoBedAdHT.scale_cond']
        ind1[0]['twoBedAdHT.scale_cond'] = ind2[0]['twoBedAdHT.scale_cond']
        ind2[0]['twoBedAdHT.scale_cond'] = tmp

    # Check if sorbent still fits between fins: If not, adapt number of fins
    #
    if not (0.475-ind1[0]['twoBedAdHT.n_fin_outer']*ind1[0]['twoBedAdHT.t_fin_outer']) / \
           (ind1[0]['twoBedAdHT.n_fin_outer']-1) >= 0.9/1000:
        # Call function to select sound number of fins
        #
        ind1[0]['twoBedAdHT.n_fin_outer'] = set_n_fin(t_fin=ind1[0]['twoBedAdHT.t_fin_outer'])

    if not (0.475-ind2[0]['twoBedAdHT.n_fin_outer']*ind2[0]['twoBedAdHT.t_fin_outer']) / \
           (ind2[0]['twoBedAdHT.n_fin_outer']-1) >= 0.9/1000:
        # Call function to select sound number of fins
        #
        ind2[0]['twoBedAdHT.n_fin_outer'] = set_n_fin(t_fin=ind2[0]['twoBedAdHT.t_fin_outer'])

    # Return crossed individuals
    #
    return ind1, ind2


def mutate_individual(individual, indpb):
    r"""Mutate properties of individual."""
    # Check each property individually
    #
    flag_mutate_t_fin = 0

    if random.random() < indpb:
        individual[0]['cycleController.t_ph_pc'] = set_t_ph_pc()

    if random.random() < indpb:
        individual[0]['cycleController.t_use_des'] = set_t_use_des()

    if random.random() < indpb:
        individual[0]['cycleController.t_recovery'] = set_t_reocvery()

    if random.random() < indpb:
        individual[0]['twoBedAdHT.V_flow_ads'] = set_volume_flow_ads()

    if random.random() < indpb:
        individual[0]['twoBedAdHT.t_fin_outer'] = set_t_fin_outer()
        flag_mutate_t_fin = 1

    if random.random() < indpb:
        individual[0]['twoBedAdHT.h_fin_outer'] = set_h_fin_outer()

    if flag_mutate_t_fin == 1:
        if not (0.475-individual[0]['twoBedAdHT.n_fin_outer'] *
                individual[0]['twoBedAdHT.t_fin_outer']) / \
               (individual[0]['twoBedAdHT.n_fin_outer']-1) >= 0.9/1000:
            # Sorbent does not fit between fins: Adapt number of fins (i.e., mutate it)
            #
            individual[0]['twoBedAdHT.n_fin_outer'] = \
                set_n_fin(t_fin=individual[0]['twoBedAdHT.t_fin_outer'])

        else:
            # Sorbent still fits between fins: Check if number of fins will mutate
            #
            if random.random() < indpb:
                individual[0]['twoBedAdHT.n_fin_outer'] = \
                    set_n_fin(t_fin=individual[0]['twoBedAdHT.t_fin_outer'])

    if random.random() < indpb:
        individual[0]['twoBedAdHT.scale_evap'] = set_scale_evap()

    if random.random() < indpb:
        individual[0]['twoBedAdHT.scale_cond'] = set_scale_cond()

    # Return mutated individual
    #
    return individual


def run_ga(TOOLBOX, PATH_FMU, PATH_CP, DICT_SETUP, DICT_PARAMETERS, LIST_OUTPUTS):
    r"""Run genetic algorithm."""
    # Create directories to save data like pareto frontier, log files, ...
    #
    directory_data = 'DATA'
    directory_cp = 'CHECKPOINT'
    directory_log = 'LOG'

    if not os.path.exists(os.path.realpath(os.path.join('.', directory_data))):
        os.makedirs(os.path.realpath(os.path.join('.', directory_data)))
    if not os.path.exists(os.path.realpath(os.path.join('.', directory_cp))):
        os.makedirs(os.path.realpath(os.path.join('.', directory_cp)))
    if not os.path.exists(os.path.realpath(os.path.join('.', directory_log))):
        os.makedirs(os.path.realpath(os.path.join('.', directory_log)))

    # Create data frame to store data of individuals in hall of fame
    #
    pd.options.display.float_format

    columns = get_states(PATH_FMU, LIST_OUTPUTS)
    df_results = pd.DataFrame(columns=columns)
    df_results = df_results.fillna(0)

    # Register statistics and logbook to store statistics
    #
    stats = tools.Statistics(key=lambda ind: ind.fitness.values)
    stats.register("avg", np.mean, axis=0)
    stats.register("std", np.std, axis=0)
    stats.register("min", np.min, axis=0)
    stats.register("max", np.max, axis=0)

    logbook = tools.Logbook()
    logbook.header = "gen", "evals", "std", "min", "avg", "max"

    # Check if checkpoint is used: If true, load relevant data
    #
    if DICT_SETUP['start_checkpoint']:
        # Load relevant data
        #
        with open(PATH_CP, 'rb') as cp_file:
            cp = pickle.load(cp_file)
        pop = cp['population']
        start_gen = cp['generation']
        hof = cp['halloffame']

    else:
        # Start new generation
        #
        pop = TOOLBOX.population(DICT_SETUP['no_individuals'])
        hof = tools.ParetoFront()
        start_gen = 0

        # Create initial population and evaluate it
        #
        pool = Pool(DICT_SETUP['no_processors'])
        fitnesses = list(pool.imap(TOOLBOX.evaluate, pop))
        pool.close()
        pool.join()

        # Assign crowding distance for selTournamentDCD: No selection is made
        #
        pop = toolbox.select(fitnesses, len(fitnesses))

        # Calculate statistics and dump it
        #
        hof.update(pop)
        record = stats.compile(pop)
        logbook.record(gen=start_gen, evals=len(pop), **record)

        with open(os.path.realpath(os.path.join('.', directory_log,
                                                'Log_generation_' + str(start_gen) + '.pkl')),
                  'wb') as log_file:
            pickle.dump(logbook, log_file)

        print(logbook.stream)

        # Save data of hall of fame and dump it
        #
        ind_res = 0
        for ind in hof:
            df_tmp = pd.DataFrame.from_records(ind)
            df_results.loc[ind_res] = df_tmp.loc[0]
            ind_res = ind_res + 1

        tmp_name = "Pareto_frontier_generation_" + str(start_gen) + ".pkl"
        with open(os.path.realpath(os.path.join('.', directory_data, tmp_name)), 'wb') as dat_file:
            pickle.dump(df_results, dat_file)

        # Save checkpoint if necessary
        #
        if start_gen % DICT_SETUP['frequency_checkpoint'] == 0:
            cp = dict(population=pop, generation=start_gen, halloffame=hof, logbook=logbook)
            with open(os.path.realpath(os.path.join('.', directory_cp,
                                                    'CP_generation_' + str(start_gen) + ".pkl")),
                      'wb') as cp_file:
                pickle.dump(cp, cp_file)

    # Start genetic algorithm, i.e., calculate new generations
    #
    gen = start_gen

    while gen < DICT_SETUP['no_generation']:
        # A new generation
        #
        pool = Pool(DICT_SETUP['no_processors'])
        gen = gen + 1
        print("-- Generation %i --" % gen)

        # Select the next individuals of the generation and clone them (i.e., no references)
        #
        offspring = tools.selTournamentDCD(pop, len(pop))
        offspring = list(map(TOOLBOX.clone, offspring))

        # Apply crossover and mutation on the offspring
        #
        for child1, child2 in zip(offspring[::2], offspring[1::2]):
            if random.random() < DICT_SETUP['probability_cross']:
                # Crossover
                #
                TOOLBOX.mate(child1, child2)

                # Adapt result dict and fitness values
                #
                tmp_dict = {}
                for key in DICT_PARAMETERS.keys():
                    tmp_dict[key] = child1[0][key]

                child1[0] = tmp_dict.copy()

                tmp_dict = {}
                for key in DICT_PARAMETERS.keys():
                    tmp_dict[key] = child2[0][key]

                child2[0] = tmp_dict.copy()

                del child1.fitness.values
                del child2.fitness.values

        for mutant in offspring:
            if random.random() < DICT_SETUP['probability_mut']:
                # Mutation
                #
                TOOLBOX.mutate(mutant)

                # Adapt result dict and fitness values
                #
                tmp_dict = {}
                for key in DICT_PARAMETERS.keys():
                    tmp_dict[key] = mutant[0][key]

                mutant[0] = tmp_dict.copy()

                del mutant.fitness.values

        # Evaluate the individuals with an invalid fitness
        #
        invalid_ind = [ind for ind in offspring if not ind.fitness.valid]
        fitnesses = list(pool.imap(TOOLBOX.evaluate, invalid_ind))
        pool.close()
        pool.join()

        # NSGA2 selection for new population
        #
        pop = toolbox.select(pop + fitnesses, len(pop))

        # Update the Pareto Front
        #
        hof.update(pop)
        record = stats.compile(pop)
        logbook.record(gen=gen, evals=len(invalid_ind), **record)

        with open(os.path.realpath(os.path.join('.', directory_log,
                                                'Log_generation_' + str(gen) + '.pkl')),
                  'wb') as log_file:
            pickle.dump(logbook, log_file)

        print(logbook.stream)

        # Save data of hall of fame and dump it
        #
        ind_res = 0
        for ind in hof:
            df_tmp = pd.DataFrame.from_records(ind)
            df_results.loc[ind_res] = df_tmp.loc[0]
            ind_res = ind_res + 1

        tmp_name = "Pareto_frontier_generation_" + str(gen) + ".pkl"
        with open(os.path.realpath(os.path.join('.', directory_data, tmp_name)), 'wb') as dat_file:
            pickle.dump(df_results, dat_file)

        # Save checkpoint if necessary
        #
        if gen % DICT_SETUP['frequency_checkpoint'] == 0:
            cp = dict(population=pop, generation=gen, halloffame=hof, logbook=logbook)
            with open(os.path.realpath(os.path.join('.', directory_cp,
                                                    'CP_generation_' + str(gen) + ".pkl")),
                      'wb') as cp_file:
                pickle.dump(cp, cp_file)

    # GA is finished
    #
    print("-- End of (successful) evolution --")

    return df_results


# %% Set up DEAP, i.e., everything to run genetic algorithm
#
# Create classes at run-time: Maximize two values, and the individual shall be of type list
#
creator.create("FitnessTwoMax", base.Fitness, weights=(1.0, 1.0))
creator.create("Individual", list, fitness=creator.FitnessTwoMax)

# Each Individual shall contain dicht with start values as attribute. These dicts will be replaced
# with the dict containing end points of all results.
# As Individuals are of type list, we fix the list to length 1.
# We also create a function to create a whole population containing of n Individuals.
#
toolbox = base.Toolbox()
toolbox.register("attr_end_points", create_start_dict, DICT_PARAMETERS)
toolbox.register("individual", tools.initRepeat, creator.Individual, toolbox.attr_end_points, 1)
toolbox.register("population", tools.initRepeat, list, toolbox.individual)

# Generic operators
#
toolbox.register("evaluate", eval_individual,
                 PATH_FMU=PATH_FMU, DICT_SETUP=DICT_SETUP, DICT_PARAMETERS=DICT_PARAMETERS,
                 LIST_OUTPUTS_COMPLETE=get_states(PATH_FMU, LIST_OUTPUTS))
toolbox.register("mate", cross_individuals)
toolbox.register("mutate", mutate_individual, indpb=DICT_SETUP['probability_mut_prop'])
toolbox.register("select", tools.selNSGA2)


# %% Run main program
#
if __name__ == "__main__":
    # Run GA
    #
    results = run_ga(toolbox, PATH_FMU, PATH_CP, DICT_SETUP, DICT_PARAMETERS, LIST_OUTPUTS)

    # Plot results
    #
    fig, ax = plt.subplots(1, 1, figsize=(15/2.54, 15/2.54))

    ax.plot(results['COP_ex'].values, results['SHP_sor_ads_evp_cond'].values)

    ax.spines['top'].set_visible(False)
    ax.spines['right'].set_visible(False)
    ax.spines['left'].set_linewidth(0.5)
    ax.spines['bottom'].set_linewidth(0.5)
    ax.set_xlabel('COP$_\mathrm{exergetic}$ / J J$^{-1} \longrightarrow$')
    ax.set_ylabel(r'SHP / W kg$^{-1} \longrightarrow$')

    fontdict = {'family': 'Arial',
                'size': 10}
    matplotlib.rc('font', **fontdict)

    fig.align_ylabels()
    fig.tight_layout()

    fig.savefig('ParetoFrontier')
