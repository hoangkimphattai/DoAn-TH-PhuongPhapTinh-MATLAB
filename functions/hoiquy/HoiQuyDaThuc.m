function [coeffs, r2Orig, r2Adj, info] = HoiQuyDaThuc(x, y, deg)
% HOIQUYDATHUC Hoi quy da thuc bac m (m = 1..6) bang quy chuan u = (x-mu)/sigma va QR.
%   [coeffs, r2Orig, r2Adj, info] = HoiQuyDaThuc(x, y, deg)
%   On dinh so hoc tren mien x lon (vi du nam 2020..2025), tinh R^2 goc, R^2 hieu chinh va RMSE.

    if nargin < 3 || isempty(deg)
        deg = 2;
    end
    x = parseNumericVector(x, 'x');
    y = parseNumericVector(y, 'y');
    if numel(x) ~= numel(y)
        error('PPT:LengthMismatch', 'Số phần tử của x (%d) và y (%d) phải bằng nhau.', numel(x), numel(y));
    end
    validateattributes(deg, {'numeric'}, {'scalar', 'real', 'finite', 'integer', '>=', 1, '<=', 6});
    deg = double(deg);
    n = numel(x);
    if n < deg + 1
        error('PPT:InsufficientPoints', ...
            'Hồi quy đa thức bậc %d cần ít nhất %d điểm dữ liệu (hiện có %d điểm).', deg, deg + 1, n);
    end

    mu = mean(x);
    dx = x - mu;
    sigma = sqrt(mean(dx .^ 2));
    if sigma <= 100 * eps(max(1, max(abs(x))))
        error('PPT:DegenerateX', 'Các giá trị x trùng nhau nên không thể hồi quy đa thức.');
    end

    u = (x(:) - mu) ./ sigma;
    % Ma tran Vandermonde theo luy thua giam dan [u^m, u^(m-1), ..., u, 1]
    V = zeros(n, deg + 1);
    V(:, deg + 1) = 1;
    for j = deg:-1:1
        V(:, j) = V(:, j + 1) .* u;
    end

    [Q, R] = qr(V, 0);
    if any(abs(diag(R)) <= 1e-13 * max(abs(diag(R))))
        error('PPT:RankDeficient', ...
            'Số mốc x phân biệt không đủ để xác định duy nhất đa thức bậc %d.', deg);
    end
    condNum = cond(R);
    cScaled = (R \ (Q' * y(:))).';

    % Ham du doan danh gia theo bien quy chuan u de chong mat chu so
    predictFcn = @(xq) evaluateShiftedPoly(cScaled, mu, sigma, xq);

    % Quy doi he so ve bien goc x bang tich chap de hien thi phuong trinh
    coeffs = unshiftPolynomial(cScaled, mu, sigma);

    yFit = predictFcn(x);
    Sr = sum((y - yFit) .^ 2);
    St = sum((y - mean(y)) .^ 2);
    stTol = (1e-12 * max(1, max(abs(y)))) ^ 2 * n;
    if St <= stTol
        if Sr <= stTol
            r2Orig = 1;
        else
            r2Orig = 0;
        end
    else
        r2Orig = 1 - Sr / St;
    end
    rmse = sqrt(Sr / n);

    warningMsg = '';
    if n > deg + 1
        r2Adj = 1 - (1 - r2Orig) * (n - 1) / (n - deg - 1);
    else
        r2Adj = NaN;
        warningMsg = sprintf('Cảnh báo quá khớp (overfitting): bậc đa thức m = %d bằng n - 1 (%d điểm), R² hiệu chỉnh không xác định.', deg, n);
    end

    % Kiem tra do chinh xac cua he so chua quy chuan truoc khi chon chuoi hien thi
    yCheck = polyval(coeffs, x);
    yScale = max(1, max(abs(y)));
    if all(isfinite(coeffs)) && max(abs(yCheck - yFit)) <= 1e-4 * yScale
        eqStr = ['y = ' formatPolynomial(coeffs, 6)];
    else
        eqStr = sprintf('y = %s  (u = (x - %.6g)/%.6g)', ...
            strrep(formatPolynomial(cScaled, 6), 'x', 'u'), mu, sigma);
    end

    info = struct( ...
        'key', sprintf('dathuc%d', deg), ...
        'modelName', sprintf('Đa thức bậc %d', deg), ...
        'deg', deg, ...
        'coeffs', coeffs, ...
        'cScaled', cScaled, ...
        'mu', mu, ...
        'sigma', sigma, ...
        'condNum', condNum, ...
        'r2Linear', r2Orig, ...
        'r2Original', r2Orig, ...
        'r2Adj', r2Adj, ...
        'rmse', rmse, ...
        'Sr', Sr, ...
        'St', St, ...
        'eqStr', eqStr, ...
        'predictFcn', predictFcn, ...
        'hasPoleInRange', false, ...
        'warningMsg', warningMsg);
end

function yq = evaluateShiftedPoly(cScaled, mu, sigma, xq)
    u = (double(xq) - mu) ./ sigma;
    yq = polyval(cScaled, u);
end

function cOrig = unshiftPolynomial(cScaled, mu, sigma)
    m = numel(cScaled) - 1;
    lin = [1 / sigma, -mu / sigma];
    cOrig = zeros(1, m + 1);
    curPow = 1;
    for k = 0:m
        coef = cScaled(m + 1 - k);
        padTerm = [zeros(1, m - k), coef * curPow];
        cOrig = cOrig + padTerm;
        if k < m
            curPow = conv(curPow, lin);
        end
    end
end
