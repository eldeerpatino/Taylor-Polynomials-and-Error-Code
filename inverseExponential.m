function [val_to_n] = inverseExponential(x, numTerms)

% This function computes the Maclaurin series partial sums for e^-x. It
% uses the taylor expansion for e^-x and returns a column vector of
% successive partial sum approximations. This function utilises the
% reccurence term_k = term{k-1} * (-x) / k to compute the terms
% efficientlty without worrying about factorials or repeated powers
%
% Inputs:
% x: A numeric scalar
% numTerms: A positive scalar and integer. It is the number of partial sums
% needed to compute
%
% Outputs:
% val_to_n: A column vector of length numTerms.
%
% Author: Eldeer Patino
% Section: ME 2016 - C
% Assignment: HW 2
% Date: Sunday, February 15, 2026

% This part validates that x is a single number (numeric and scalar)
if ~(isnumeric(x) && isscalar(x))
    error('inverseExponential:InvalidX', 'x must be a numeric scalar');
end

% This part validates that numTerms is positive single number (numeric,
% scalar, positive integer, and greater than or equal to 1)
if ~(isnumeric(numTerms) && isscalar(numTerms) && numTerms >= 1 && numTerms == floor(numTerms))
    error('inverseExponential:InvalidNumTerms', 'numTerms must be a positive integer scalar.');
end

val_to_n = zeros(numTerms, 1); % This creates an output vector as a column vector of 0's of length numTerms
term = 1; % This is our current term value (k = 0, term = 1)
partialSum = term; % This runs our partial sum which includes the current term
val_to_n(1) = partialSum; % This stores the first partial sum into the first element of the output vector

% This part is going to continously loop to compute terms for k = 1 all
% through numTerms-1 so that we can produce numTerms sums. We are going to
% use a recurrence term_k = term_{k - 1} * (-x) / k to try and avoid
% factorials and repeated powers
for k = 1:(numTerms - 1)
    term = term * (-x) / k;
    partialSum = partialSum + term;
    val_to_n(k + 1) = partialSum;
end
end
