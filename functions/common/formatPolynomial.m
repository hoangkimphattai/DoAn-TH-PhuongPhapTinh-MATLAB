function polyStr = formatPolynomial(coeffs, varName, sigDigits)
% FORMATPOLYNOMIAL Dinh dang vector he so da thuc (bac giam dan) thanh chuoi toan hoc.
%   Khong phu thuoc Symbolic Math Toolbox.

    if nargin < 2 || isempty(varName)
        varName = 'x';
    end
    if nargin < 3 || isempty(sigDigits)
        sigDigits = 5;
    end

    coeffs = double(coeffs(:)).';
    if isempty(coeffs)
        polyStr = '0';
        return;
    end

    maxMag = max(abs(coeffs));
    if maxMag == 0
        polyStr = '0';
        return;
    end

    tol = 1e-11 * maxMag;
    deg = numel(coeffs) - 1;
    parts = {};
    fmt = sprintf('%%.%dg', sigDigits);

    for k = 1:numel(coeffs)
        c = coeffs(k);
        p = deg - (k - 1);
        if abs(c) <= tol
            continue;
        end

        isNeg = c < 0;
        ac = abs(c);

        if isempty(parts)
            if isNeg
                signStr = '-';
            else
                signStr = '';
            end
        else
            if isNeg
                signStr = ' - ';
            else
                signStr = ' + ';
            end
        end

        if p == 0
            termStr = sprintf(fmt, ac);
        else
            if abs(ac - 1) <= 1e-10
                coeffStr = '';
            else
                coeffStr = [sprintf(fmt, ac) '*'];
            end
            if p == 1
                varStr = varName;
            else
                varStr = sprintf('%s^%d', varName, p);
            end
            termStr = [coeffStr varStr];
        end

        parts{end+1} = [signStr termStr]; %#ok<AGROW>
    end

    if isempty(parts)
        polyStr = '0';
    else
        polyStr = strjoin(parts, '');
    end
end
