# Simulation of Logistic Population Growth

Numerical analysis project that simulates the logistic population growth model using MATLAB. The project compares Euler's method and the fourth-order Runge-Kutta method (RK4) against the exact logistic solution to measure accuracy across different growth rates, carrying capacities, and step sizes.

## Project Overview

The model uses the logistic differential equation:

```text
dP/dt = rP(1 - P/K)
```

where:

- `P` = population at time `t`
- `r` = growth rate
- `K` = carrying capacity
- `P0` = initial population
- `h` = numerical time step

The expected population pattern is an S-shaped curve. The population grows slowly at first, increases rapidly during the middle of the simulation, and then levels off as it approaches the carrying capacity.

## Methods Compared

### Euler Method

Euler's method estimates the next population value using one slope calculation per time step. It is simple and fast, but it can produce larger errors when the time step is too large.

### Fourth-Order Runge-Kutta Method

RK4 uses four slope estimates per time step. It requires more computation than Euler's method, but it produces much smaller numerical error for the same step size.

## Repository Structure

```text
logistic-population-growth-github/
├── README.md
├── RESUME_SUMMARY.md
├── .gitignore
├── data/
│   ├── input_parameters.csv
│   └── expected_results.csv
├── figures/
│   ├── baseline_growth.png
│   ├── parameter_comparison.png
│   └── error_comparison.png
├── src/
│   └── logistic_population_growth.m
└── docs/
    ├── project_report.docx
    └── project_presentation.pptx
```

## Input Cases

| Case | Growth Rate `r` | Carrying Capacity `K` | Initial Population `P0` | End Time | Step Size `h` |
|---|---:|---:|---:|---:|---:|
| Baseline | 0.45 | 1000 | 50 | 30 | 0.1 |
| Fast growth | 0.80 | 1000 | 50 | 20 | 0.1 |
| Large carrying capacity | 0.45 | 2000 | 50 | 30 | 0.1 |
| Coarse step test | 0.45 | 1000 | 50 | 30 | 1.0 |

## Results Summary

| Case | Step `h` | Euler Final | RK4 Final | Exact Final | Euler Max Error | RK4 Max Error |
|---|---:|---:|---:|---:|---:|---:|
| Baseline | 0.1 | 999.978 | 999.974 | 999.974 | 9.330517 | 0.000009 |
| Fast growth | 0.1 | 999.999 | 999.998 | 999.998 | 16.562364 | 0.000090 |
| Large carrying capacity | 0.1 | 1999.907 | 1999.893 | 1999.893 | 26.116794 | 0.000028 |
| Coarse step test | 1.0 | 999.998 | 999.974 | 999.974 | 91.468354 | 0.073812 |

Main findings:

- Logistic growth approaches the carrying capacity over time.
- A higher growth rate reaches equilibrium faster.
- A larger carrying capacity increases the final stable population.
- RK4 closely matches the exact solution and is much more accurate than Euler's method.
- Larger step sizes increase numerical error, especially for Euler's method.

## Figures

### Baseline Logistic Growth

![Baseline logistic growth](figures/baseline_growth.png)

### Effect of Growth Rate and Carrying Capacity

![Parameter comparison](figures/parameter_comparison.png)

### Numerical Error Comparison

![Error comparison](figures/error_comparison.png)

## How to Run

1. Open MATLAB.
2. Set the current folder to the repository folder.
3. Make sure `src/logistic_population_growth.m` and `data/input_parameters.csv` are available.
4. If running the script from the repository root, either move `input_parameters.csv` into the same folder as the script or update the input filename path in the MATLAB file.
5. Run:

```matlab
run('src/logistic_population_growth.m')
```

The program creates a results CSV and exports three graph files.

## Skills Demonstrated

- Numerical methods for ordinary differential equations
- Euler's method and fourth-order Runge-Kutta method
- Exact solution comparison and error analysis
- MATLAB programming
- CSV input/output handling
- Data visualization with plots and bar charts
- Parameter testing and model validation
- Technical documentation and project presentation

## Notes

For a public GitHub repository, avoid including private identifiers such as student ID numbers. Rename files or remove identifying information from documents before publishing if needed.
