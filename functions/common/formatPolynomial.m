function polyStr = formatPolynomial(coeffs, varName, sigDigits)
% FORMATPOLYNOMIAL Dinh dang vector he so da thuc (bac giam dan) thanh chuoi toan hoc.
%   Khong phu thuoc Symbolic Math Toolbox. Khu nhieu dau phay dong o 12 chu so
%   co nghia truoc khi dinh dang de dam bao tinh nhat quan giua Lagrange va Newton.

    if nargin >= 2 && isnumeric(varName) && isscalar(varName)
        if nargin < 3 || isempty(sigDigits)
            sigDigits = double(varName);
        end
        varName = 'x';
    end
    if nargin < 2 || isempty(varName)
        varName = 'x';
    end
    varName = char(varName);
    if any(double(varName) < 32)
        error('PPT:InvalidVarName', 'Tên biến đa thức phải là chuỗi ký tự in được.');
    end
    if nargin < 3 || isempty(sigDigits)
        sigDigits = 6;
    end

    coeffs = double(coeffs(:)).';
    if isempty(coeffs)
        polyStr = '0';
        return;
    end
    if any(~isfinite(coeffs)) || ~isreal(coeffs)
        error('PPT:InvalidPoly', 'Hệ số đa thức phải gồm các số thực hữu hạn.');
    end

    maxMag = max(abs(coeffs));
    if maxMag == 0
        polyStr = '0';
        return;
    end

    tol = 1e-13 * maxMag;
    deg = numel(coeffs) - 1;
    parts = {};
    fmt = sprintf('%%.%dg', sigDigits);

    for k = 1:numel(coeffs)
        c = coeffs(k);
        p = deg - (k - 1);
        if abs(c) <= tol
            continue;
        end

        % Khu nhieu lam tron dau phay dong (vi du 1.0006499999999998 vs 1.0006500000000002)
        c = round(c, 12, 'significant');
        if c == 0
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

        numStr = sprintf(fmt, ac);
        if p == 0
            termStr = numStr;
        else
            if strcmp(numStr, '1')
                coeffStr = '';
            else
                coeffStr = [numStr '*'];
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
