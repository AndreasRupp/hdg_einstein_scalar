# HDG Einstein-Scalar MATLAB package by Mukul Dwivedi and Andreas Rupp

This package implements the semidiscrete HDG method for our draft "A Convergent Hybridizable Discontinuous Galerkin Method for Einstein--Scalar Equations" with explicit RK4 time stepping. We tried to write a global style Matlab code, where variables are defined globally, and easier to understand. 

## Main entry points

Run from inside this folder in MATLAB:

```matlab
run_all
```

By default, `run_all.m` uses **paper mode** and runs:

1. Example 1 convergence study
2. Example 1 profile study
3. Example 2 profile study

For a faster validation run, use:

```matlab
run_quick_demo
```

For the additional literature-inspired Gaussian-pulse test, use:

```matlab
run_literature_example
```
This produces:
1. Example 3 profile study including mass proxy


## Current paper-style defaults

- Example 1 / 2 profile plots: `N = 100`, `k = 3`, `cfl = 0.05` "One can change accordingly"
- Example 1 convergence study: `N = [50, 100, 200, 400]`, `k = 1:5`, `cfl = 0.01` "for higher k, please take smaller cfl to avoid the temporal errors"
- Example 3  profile study:  `k = 3`, `T = 20:60`, `cfl = 0.05`

## Outputs

All generated outputs are written to the `results/` folder:

- `*.pdf` figures "It is in higher resolution" and tight margins
- `*.mat` MATLAB data dumps for further plotting without running the code




## Numerical structure

The code follows the HDG structure of our draft, and the advantages are:

- only the coefficients of `u_h` are time advanced
- `\widehat w_h`, `\widehat g_h`, `\widehat z_h` are reconstructed each RK stage
- `w_h`, `g_h`, `z_h`, `\tilde u_h`, `\tilde g_h` are rebuilt from the exact discrete constraint relations, see our section 2.
- the right-going trace for `u_h` uses the neighboring element's left value exactly as in the inflow/upwind structure of the scheme

## Figure style

The figure code is set up to:

- use LaTeX interpreters
- save vector PDF output
- keep fonts and axes uniform
- use consistent margins, widths, and line weights
- place a legend box in every profile subplot with variable-specific labels
- use `k+1` slope guides for `u_h` and `k+2` slope guides for `g_h` basically dashed lines. 



