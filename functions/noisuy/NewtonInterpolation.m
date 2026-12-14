function [y, da, tableDD] = NewtonInterpolation(xa, ya, x)
% NEWTONINTERPOLATION Ham gop tinh gia tri noi suy Newton tai x.
%   [y, da, tableDD] = NewtonInterpolation(xa, ya, x)

    xa = parseNumericVector(xa, 'x');
    ya = parseNumericVector(ya, 'y');
    [da, tableDD] = DividedDifference(xa, ya);
    y = NewtonForm(xa, da, x);
end
