function [val, numTerms] = inverseExponentialErrorTolerance(x, eps_S)

% This function computes an approximation of e^-x by summing the Maclaurin
% series terms 1 + -x / 1! + -x^2 / 2! +...+ etc until we reach our
% convergence limit set by the significantDigitsPercentTolerance function,
% in this case, 0.005%. To do this, this function uses the last-term
% stopping test to stop when the (term / current sum) * 100 is less than
% or equal to 0.005. It then returns the value it calculated and the number
% of terms it used.
%
% Inputs:
% x: Numeric scalar
% eps_S: A nonnegative numeric scalar as a percentage. In this case 0.005%
%
% Outputs:
% val: A numeric scalar which is the approximate value of e^-x which is
% computed by summing up the Maclaurin series terms until the stoppig term
% numTerms: This is an integer. The number of terms required to get our val
% up to our convergence limit
%
% Author: Eldeer Patino
% Section: ME 2016 - C
% Assignment: HW 2
% Date: Sunday, February 15, 2026

% This part validates our input

if ~(isnumeric(x) && isscalar(x))
    error('x must be a numeric scalar.');
end
if ~(isnumeric(eps_S) && isscalar(eps_S) && eps_S >= 0)
    error('eps_S must be a nonnegative numeric scalar (percent).');
end

% This part initializes

term = 1; % Term for k = 0
val = term; % Partial sum S_1 = term_0
k = 0; % Number of terms used so far

% This part will iterate until the approximate percent relative error is
% less than or equal to the eps_S we found

while true
    k = k + 1;
    term = term * (-x) / k;
    val  = val + term;
    if val ~= 0
        approxPercentRel = abs(term) / abs(val) * 100;   % last-term test
    else
        approxPercentRel = Inf;
    end
    if approxPercentRel <= eps_S
        break
    end
end

numTerms = k + 1;   % counts term_0..term_k; gives 9 for x=1, eps_S=0.005
end