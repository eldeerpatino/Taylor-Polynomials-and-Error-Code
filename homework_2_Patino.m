% Script: homework_2_Patino
%
% This script runs a sequence of computations and plots to find Maclaurin
% series approximations of e^-x and the truncation error for a given
% polynomial f = (0.5 * h.^3) - (2 * h.^2) + (2 * h) - 1. This scirpt sets
% up problem parameters to call for the function inverseExponential to
% generate partial-sum approximations for e^-x. It then computes the true 
% error, true percent relative error, approximate error, and approximate 
% percent relative error for each partial sum, then displays results in a 
% table. Then, it converts a requested number of significant digits into a
% percent tolerance by calling the significantDigitsPercentTolerance
% function. Then it uses the inverseExponentialErrorTolerance to compute an
% approximation meeting a percent relative error stopping limit. Finally,
% it computes and plots first and second-order maclaurin/taylor
% approximations for the polynomial f = (0.5 * h.^3) - (2 * h.^2) + (2 * h) - 1
% over h in [0, 1] with 1000 steps inbetween and plots the corresponding
% truncation error.
%
% Author: Eldeer Patino
% Section: ME 2016 - C
% Assignment: HW 1
% Date: Sunday, February 15, 2026

format compact
format long
clear all
close all
clc

% This part just lists our "givens" /  starting values

x = 1; % Since we are computing e^-x with an x value of 1
maxTerms = 5; % Just the number of rows, 1, 2, 3, 4, 5
trueValue = 0.3679; % True value we are using of e^-1 to 4 decimal places

% This part calls the function inverseExponential to get our approximations
val_to_n = inverseExponential(x, maxTerms);

% This part is going to preallocate arrays so we can store error metrics
% for true error [E_t], true percent relative error [e_t], approximate
% error [E_a], and true percent approximate error [e_a]

trueError = zeros(maxTerms, 1); % [E_t] = trueValue - approximation_n
truePercentRelativeError = zeros(maxTerms, 1); % [e_t] = (E_t / trueValue) * 100%
approximateError = NaN(maxTerms, 1); % [E_a] = approximation_n - approximation_n-1
approximatePercentRelativeError = NaN(maxTerms, 1); % [e_a] = (E_a / approximation_n) * 100%

% This part is going to loop over each partial sum to compute each error

for n = 1:maxTerms
    approximation_n = val_to_n(n); % Fetches the nth approximation (in this case sum of first n terms)
    
    % This part computes the true error [E_t]

    E_t = trueValue - approximation_n;
    trueError(n) = E_t;

    % This part computes the true percent relative error [e_t]

    e_t = (E_t / trueValue) * 100;
    truePercentRelativeError(n) = e_t;

    % This part computes the approimate error [E_a]
    % Since there is no previous approximation for n = 1, leave as NaN for
    % n = 1

    if n > 1
        previousApproximation = val_to_n(n - 1);
        E_a = approximation_n - previousApproximation;
        approximateError(n) = E_a;

        % This part computes the approximate percent relative error
        % If approximation_n is zero, the percent is undefined (denominator
        % is 0) so set to NaN to avoid dividing by 0

        if approximation_n ~= 0
            e_a = (E_a / approximation_n) * 100;
            approximatePercentRelativeError(n) = e_a;
        else
            approximatePercentRelativeError(n) = NaN;
        end
    end
end

% This part is going to create a table like the one in the word document

n = (1:numel(val_to_n)).';
truePercentRelativeError = categorical(compose('%.4g%%', truePercentRelativeError));
approximatePercentRelativeError = categorical(compose('%.4g%%', approximatePercentRelativeError));
T = table(n, val_to_n, trueError, truePercentRelativeError,approximateError, approximatePercentRelativeError, ...
    'VariableNames', {'# of Terms (n)', 'e^-x (Approximation)', 'E_t (True Error)','e_t (True Percent Relative Error)', 'E_a (Approximate Error)', ...
                      'e_a (Approximate Percent Relative Error)'});
disp(T);

% This part calls the significantDigitsPercentTolerance function

eps_for_5 = significantDigitsPercentTolerance(5);
disp(eps_for_5)

% This part calls the inverseExponentialErrorTolerance funtion

[val, numTerms] = inverseExponentialErrorTolerance(1, 0.005)

% This part is going to find, plot, and compare our truncation error

h = linspace(0, 1, 1000); % This creates a vector of 1000 values of x from 0 to 1
f = (0.5 * h.^3) - (2 * h.^2) + (2 * h) - 1; % This is our function given

% These are just our Maclaurin coefficients

f_0 = -1; % Zeroth derivative
fPrime_0 = 2; % First derivative
fDoublePrime_0 = -4; % Second derivative

% This part gets our our approximations

Taylor_1 = f_0 + fPrime_0.* h; % First order taylor approximation
Taylor_2 = f_0 + fPrime_0.* h + 0.5 * fDoublePrime_0.* h.^2; % Second order taylor approximation

% This part will plot our two taylor approximations onto the same figure

figure;
plot(h, f, 'g-', 'LineWidth', 1.8); 
hold on
plot(h, Taylor_1, 'b-', 'LineWidth', 1.8);
plot(h, Taylor_2, 'r-', 'LineWidth', 1.8);
xlabel('h (step)'); ylabel('Function value');
title('f(h) and First and Second-Order Maclaurin/Taylor Approximations');
legend('f(h)','Taylor_1(h)','Taylor_2(h)','Location','best');
hold off

% This part is going to find our true (truncation) error

truncationError_1 = abs(f - Taylor_1); % True error for first-order approximation
truncationError_2 = abs(f - Taylor_2); % True error for second-order approximation

% This part plots our truncation error vs our function

figure;
semilogy(h, truncationError_1, 'b-', 'LineWidth', 1.8); hold on
semilogy(h, truncationError_2, 'r-', 'LineWidth', 1.8);
xlabel('h (step)'); ylabel('True error (absolute), log scale');
title('Truncation Error for First and Second-Order Maclaurin/Taylor Approximations');
legend('|f-Taylor_1|','|f-Taylor_2|','Location','best');
hold off
