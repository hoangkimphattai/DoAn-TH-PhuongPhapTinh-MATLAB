function [coeffs, polyStr, newtonStr, da, tableDD] = NewtonPoly(xa, ya)
% NEWTONPOLY Xay dung da thuc noi suy Newton bang so thuan (khong can syms).
%   [coeffs, polyStr, newtonStr, da, tableDD] = NewtonPoly(xa, ya)
%   Tra ve ca da thuc rut gon (polyStr) lan dang nhan tu Newton (newtonStr).

    xa = parseNumericVector(xa, 'x');
    ya = parseNumericVector(ya, 'y');
    [da, tableDD] = DividedDifference(xa, ya);
    n = numel(xa);

    % Khai trien he so rut gon bang conv (bac giam dan)
    coeffs = zeros(1, n);
    basis = 1;
    coeffs(end) = da(1);
    for k = 2:n
        basis = conv(basis, [1, -xa(k - 1)]);
        degBasis = numel(basis);
        coeffs((end - degBasis + 1):end) = coeffs((end - degBasis + 1):end) + da(k) * basis;
    end

    polyStr = ['P(x) = ' formatPolynomial(coeffs, 'x', 5)];

    % Chuoi dang Newton nguyen goc: d1 + d2(x - x1) + ...
    terms = {};
    tol = 1e-11 * max(1, max(abs(da)));
    if abs(da(1)) > tol
        terms{end+1} = sprintf('%.5g', da(1));
    end
    for k = 2:n
        if abs(da(k)) <= tol
            continue;
        end
        if isempty(terms)
            sgn = '';
            if da(k) < 0, sgn = '-'; end
        else
            if da(k) < 0, sgn = ' - '; else, sgn = ' + '; end
        end
        factors = cell(1, k - 1);
        for j = 1:(k - 1)
            if abs(xa(j)) < 1e-12
                factors{j} = 'x';
            elseif xa(j) > 0
                factors{j} = sprintf('(x - %.5g)', xa(j));
            else
                factors{j} = sprintf('(x + %.5g)', abs(xa(j)));
            end
        end
        terms{end+1} = sprintf('%s%.5g*%s', sgn, abs(da(k)), strjoin(factors, '*')); %#ok<AGROW>
    end
    if isempty(terms)
        newtonStr = 'N(x) = 0';
    else
        newtonStr = ['N(x) = ' strjoin(terms, '')];
    end
end
