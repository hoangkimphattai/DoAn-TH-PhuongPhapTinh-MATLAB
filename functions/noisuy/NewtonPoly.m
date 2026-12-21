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

    polyStr = ['P(x) = ' formatPolynomial(coeffs, 'x')];

    % Chuoi dang Newton nguyen goc: d1 + d2*(x - x1) + ...
    maxDa = max(abs(da));
    if maxDa == 0
        newtonStr = 'N(x) = 0';
        return;
    end
    tol = 1e-13 * maxDa;
    terms = {};

    d1 = round(da(1), 12, 'significant');
    if abs(d1) > tol
        terms{end+1} = sprintf('%.6g', d1);
    end
    for k = 2:n
        dk = round(da(k), 12, 'significant');
        if abs(dk) <= tol
            continue;
        end
        if isempty(terms)
            if dk < 0, sgn = '-'; else, sgn = ''; end
        else
            if dk < 0, sgn = ' - '; else, sgn = ' + '; end
        end
        factors = cell(1, k - 1);
        for j = 1:(k - 1)
            xj = round(xa(j), 12, 'significant');
            if abs(xj) <= 1e-13 * max(1, max(abs(xa)))
                factors{j} = 'x';
            elseif xj > 0
                factors{j} = sprintf('(x - %.6g)', xj);
            else
                factors{j} = sprintf('(x + %.6g)', abs(xj));
            end
        end
        coefStr = sprintf('%.6g', abs(dk));
        if strcmp(coefStr, '1')
            terms{end+1} = sprintf('%s%s', sgn, strjoin(factors, '*')); %#ok<AGROW>
        else
            terms{end+1} = sprintf('%s%s*%s', sgn, coefStr, strjoin(factors, '*')); %#ok<AGROW>
        end
    end
    if isempty(terms)
        newtonStr = 'N(x) = 0';
    else
        newtonStr = ['N(x) = ' strjoin(terms, '')];
    end
end
