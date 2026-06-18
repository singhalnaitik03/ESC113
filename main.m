% Main driver script for Heat Exchanger Project

%% Given parameters
params.m1 = 3; % kg/s
params.cp1 = 2.3; % kJ/kg°C
params.m2 = 5; % kg/s (initial)
params.cp2 = 4; % kJ/kg°C
params.T1 = 100; % °C (inlet of inner fluid)
params.T2 = 50; % °C (outlet of inner fluid)
params.T2prime = 15; % °C (inlet of outer fluid)
params.U = 1; % kW/m²°C

%% Part (a): Analytical Calculation

[T1prime, A] = calculate_initials(params);
fprintf("T1' = %.4f °C\n", T1prime);
fprintf("Area A = %.4f m^2\n", A);


%% Part (b): Newton's Method Calculation for T2

params.A = A;
T2_guess = 1000; % initial guess
[T2, iterates] = newton_T2(params, T2_guess, 1e-15, true);

%% Quadratic convergence

x_star = params.T2; % actual root
quadratic_convergence(x_star,iterates);

%% Part (c): T2 vs cooling flow rate plot

T2_vs_m2_analysis(params);