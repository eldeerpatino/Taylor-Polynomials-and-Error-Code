function [eps_S] = significantDigitsPercentTolerance(n)

% This function computes the approximate percent relative error tolerance 
% that corresponds to n significant digits. The function returns eps_S in 
% a percentage such that the formula eps_S = 50 * 10^(1 - n) gives us our 
% convergence limit
%
% Inputs:
% n: This is the desired number of significant digits
%
% Outputs:
% eps_S: This is our convergence limit. It is the percent tolerance
%
% Author: Eldeer Patino
% Section: ME 2016 - C
% Assignment: HW 2
% Date: Sunday, February 15, 2026

% This part validates our input

if ~(isnumeric(n) && isscalar(n) && n == floor(n) && n >= 1)
    error('significantDigitsPercentTolerance:InvalidInput', 'n must be a positive integer scalar.');
end

% This part computes our percent tolerance

eps_S = 50 * 10^(1 - n);
end