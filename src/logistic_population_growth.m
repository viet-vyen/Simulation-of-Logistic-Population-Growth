% COSC 4397 Numerical Analysis Project
% Project: Simulation of Logistic Population Growth
% Student: Viet Nguyen
% UH ID: 2135334
%
% Purpose:
% This MATLAB program simulates the logistic population growth differential
% equation using two numerical methods: explicit Euler and fourth-order
% Runge-Kutta (RK4). The program compares the numerical approximations with
% the exact analytical solution so that numerical error can be measured.
%
% Logistic model:
%     dP/dt = r * P * (1 - P / K)
%
% Variable list:
%     input_file_name       - CSV file containing simulation cases
%     output_file_name      - CSV file where results are saved
%     case_table            - table imported from the input CSV file
%     number_of_cases       - number of rows/cases in the input CSV file
%     growth_rate           - model parameter r
%     carrying_capacity     - model parameter K
%     initial_population    - starting population P0
%     final_time            - last time value for simulation
%     step_size             - time step h
%     time_values           - vector of time values from 0 to final_time
%     euler_population      - population values computed by Euler method
%     rk4_population        - population values computed by RK4 method
%     exact_population      - exact logistic solution values
%     euler_max_error       - maximum absolute Euler error
%     rk4_max_error         - maximum absolute RK4 error
%
% Required input file:
%     2135334_input_parameters.csv
%
% Files produced by this program:
%     2135334_results.csv
%     2135334_baseline_growth.png
%     2135334_parameter_comparison.png
%     2135334_error_comparison.png

clear;
clc;
close all;

% Store the required input and output filenames.
input_file_name = "2135334_input_parameters.csv";
output_file_name = "2135334_results.csv";

% Read the simulation cases from the CSV input file.
case_table = readtable(input_file_name, 'TextType', 'string');

% Count how many simulation cases are included in the input file.
number_of_cases = height(case_table);

% Preallocate arrays for the summary results.
case_name_output = strings(number_of_cases, 1);
growth_rate_output = zeros(number_of_cases, 1);
carrying_capacity_output = zeros(number_of_cases, 1);
initial_population_output = zeros(number_of_cases, 1);
end_time_output = zeros(number_of_cases, 1);
step_size_output = zeros(number_of_cases, 1);
euler_final_output = zeros(number_of_cases, 1);
rk4_final_output = zeros(number_of_cases, 1);
exact_final_output = zeros(number_of_cases, 1);
euler_error_output = zeros(number_of_cases, 1);
rk4_error_output = zeros(number_of_cases, 1);

% Save exact-solution curves for the first three parameter cases.
comparison_time_cells = cell(3, 1);
comparison_exact_cells = cell(3, 1);
comparison_label_cells = cell(3, 1);

% Loop through each input case in the CSV file.
for case_index = 1:number_of_cases
    % Extract the input parameters from the current table row.
    current_case_name = case_table.case_name(case_index);
    growth_rate = case_table.growth_rate_r(case_index);
    carrying_capacity = case_table.carrying_capacity_K(case_index);
    initial_population = case_table.initial_population_P0(case_index);
    final_time = case_table.end_time(case_index);
    step_size = case_table.step_size_h(case_index);

    % Build the time grid used by both numerical methods.
    time_values = 0:step_size:final_time;

    % Compute the population values using Euler's method.
    euler_population = logistic_euler(growth_rate, carrying_capacity, initial_population, time_values);

    % Compute the population values using the fourth-order Runge-Kutta method.
    rk4_population = logistic_rk4(growth_rate, carrying_capacity, initial_population, time_values);

    % Compute the exact analytical logistic solution at each time value.
    exact_population = logistic_exact(growth_rate, carrying_capacity, initial_population, time_values);

    % Compute the maximum absolute error for each numerical method.
    euler_max_error = max(abs(euler_population - exact_population));
    rk4_max_error = max(abs(rk4_population - exact_population));

    % Store the summary values for the results table.
    case_name_output(case_index) = current_case_name;
    growth_rate_output(case_index) = growth_rate;
    carrying_capacity_output(case_index) = carrying_capacity;
    initial_population_output(case_index) = initial_population;
    end_time_output(case_index) = final_time;
    step_size_output(case_index) = step_size;
    euler_final_output(case_index) = euler_population(end);
    rk4_final_output(case_index) = rk4_population(end);
    exact_final_output(case_index) = exact_population(end);
    euler_error_output(case_index) = euler_max_error;
    rk4_error_output(case_index) = rk4_max_error;

    % Print a short summary in the MATLAB Command Window.
    fprintf("Case: %s\n", current_case_name);
    fprintf("  Euler final population: %.6f\n", euler_population(end));
    fprintf("  RK4 final population: %.6f\n", rk4_population(end));
    fprintf("  Exact final population: %.6f\n", exact_population(end));
    fprintf("  Euler max error: %.6f\n", euler_max_error);
    fprintf("  RK4 max error: %.6f\n\n", rk4_max_error);

    % Save data for the parameter-comparison graph.
    if case_index <= 3
        comparison_time_cells{case_index} = time_values;
        comparison_exact_cells{case_index} = exact_population;
        comparison_label_cells{case_index} = sprintf('%s: r=%.2f, K=%.0f', current_case_name, growth_rate, carrying_capacity);
    end

    % Make a baseline graph comparing Euler, RK4, and the exact solution.
    if case_index == 1
        figure;
        plot(time_values, euler_population, 'LineWidth', 1.5);
        hold on;
        plot(time_values, rk4_population, 'LineWidth', 1.5);
        plot(time_values, exact_population, '--', 'LineWidth', 1.5);
        yline(carrying_capacity, ':', 'LineWidth', 1.5);
        xlabel('Time');
        ylabel('Population P(t)');
        title('Baseline logistic population growth');
        legend('Euler method', 'RK4 method', 'Exact solution', 'Carrying capacity K', 'Location', 'southeast');
        grid on;
        saveas(gcf, '2135334_baseline_growth.png');
    end
end

% Create and save a summary table of all results.
results_table = table(case_name_output, growth_rate_output, carrying_capacity_output, ...
    initial_population_output, end_time_output, step_size_output, euler_final_output, ...
    rk4_final_output, exact_final_output, euler_error_output, rk4_error_output, ...
    'VariableNames', {'Case', 'GrowthRate_r', 'CarryingCapacity_K', 'InitialPopulation_P0', ...
    'EndTime', 'StepSize_h', 'EulerFinal', 'RK4Final', 'ExactFinal', ...
    'EulerMaxError', 'RK4MaxError'});

writetable(results_table, output_file_name);

% Create a graph showing how parameter choices affect the exact solution.
figure;
hold on;
for comparison_index = 1:3
    plot(comparison_time_cells{comparison_index}, comparison_exact_cells{comparison_index}, 'LineWidth', 1.5);
end
xlabel('Time');
ylabel('Population P(t)');
title('Effect of growth rate and carrying capacity');
legend(comparison_label_cells, 'Location', 'southeast');
grid on;
saveas(gcf, '2135334_parameter_comparison.png');

% Create a graph comparing the maximum errors of Euler and RK4.
figure;
bar([euler_error_output, rk4_error_output]);
set(gca, 'XTickLabel', case_name_output);
xtickangle(20);
ylabel('Maximum absolute error');
title('Numerical error compared with exact solution');
legend('Euler', 'RK4', 'Location', 'northwest');
grid on;
saveas(gcf, '2135334_error_comparison.png');

% Report completion to the MATLAB Command Window.
fprintf('Simulation finished. Results saved to %s.\n', output_file_name);

% Function: logistic_euler
% This function applies explicit Euler time stepping to the logistic equation.
function population_values = logistic_euler(growth_rate, carrying_capacity, initial_population, time_values)
    % Count how many time values are in the simulation grid.
    number_of_time_values = length(time_values);

    % Preallocate the population vector for speed and clarity.
    population_values = zeros(size(time_values));

    % Store the starting population at time zero.
    population_values(1) = initial_population;

    % Loop from the first time value to the next-to-last time value.
    for time_index = 1:(number_of_time_values - 1)
        % Compute the time step from the current and next time values.
        step_size = time_values(time_index + 1) - time_values(time_index);

        % Evaluate the logistic slope at the current population value.
        current_slope = growth_rate * population_values(time_index) * ...
            (1 - population_values(time_index) / carrying_capacity);

        % Use Euler's formula to move one step forward in time.
        population_values(time_index + 1) = population_values(time_index) + step_size * current_slope;
    end
end

% Function: logistic_rk4
% This function applies fourth-order Runge-Kutta time stepping.
function population_values = logistic_rk4(growth_rate, carrying_capacity, initial_population, time_values)
    % Count how many time values are in the simulation grid.
    number_of_time_values = length(time_values);

    % Preallocate the population vector for speed and clarity.
    population_values = zeros(size(time_values));

    % Store the starting population at time zero.
    population_values(1) = initial_population;

    % Loop through each time interval.
    for time_index = 1:(number_of_time_values - 1)
        % Compute the current time step.
        step_size = time_values(time_index + 1) - time_values(time_index);

        % Store the current population value.
        current_population = population_values(time_index);

        % Compute the four RK4 slope estimates.
        k1 = logistic_slope(growth_rate, carrying_capacity, current_population);
        k2 = logistic_slope(growth_rate, carrying_capacity, current_population + 0.5 * step_size * k1);
        k3 = logistic_slope(growth_rate, carrying_capacity, current_population + 0.5 * step_size * k2);
        k4 = logistic_slope(growth_rate, carrying_capacity, current_population + step_size * k3);

        % Combine the slopes using the RK4 weighted average formula.
        population_values(time_index + 1) = current_population + (step_size / 6) * (k1 + 2*k2 + 2*k3 + k4);
    end
end

% Function: logistic_slope
% This function evaluates the right side of the logistic differential equation.
function slope_value = logistic_slope(growth_rate, carrying_capacity, population_value)
    % Apply dP/dt = rP(1 - P/K).
    slope_value = growth_rate * population_value * (1 - population_value / carrying_capacity);
end

% Function: logistic_exact
% This function computes the analytical solution of the logistic equation.
function exact_values = logistic_exact(growth_rate, carrying_capacity, initial_population, time_values)
    % Compute the exact logistic solution for all time values.
    exact_values = carrying_capacity ./ (1 + ((carrying_capacity - initial_population) ./ initial_population) .* exp(-growth_rate .* time_values));
end
