function [a, b, r2, info] = HoiQuyHamMu(x, y)
% HOIQUYHAMMU Hoi quy ham mu (luy thua) y = a * x^b (dung Lab6 Bai 2 Giao trinh PPT 2026).
%   Tuyen tinh hoa bang log10: log10(y) = log10(a) + b*log10(x).
%   [a, b, r2, info] = HoiQuyHamMu(x, y)

    x = parseNumericVector(x, 'x');
    y = parseNumericVector(y, 'y');
    if numel(x) ~= numel(y)
        error('PPT:LengthMismatch', 'Số phần tử của x (%d) và y (%d) phải bằng nhau.', numel(x), numel(y));
    end
    if any(x <= 0) || any(y <= 0)
        error('PPT:DomainError', 'Hồi quy hàm mũ y = a*x^b yêu cầu tất cả giá trị x > 0 và y > 0.');
    end

    X = log10(x);
    Y = log10(y);
    [b, logA, r2Lin] = HoiQuyTuyenTinh(X, Y);
    a = 10^logA;
    r2 = r2Lin;

    predictFcn = @(xq) a .* (xq .^ b);
    yHat = predictFcn(x);
    St = sum((y - mean(y)).^2);
    Sr = sum((y - yHat).^2);
    if St <= 1e-24
        r2Orig = double(Sr <= 1e-24);
    else
        r2Orig = 1 - Sr / St;
    end
    rmse = sqrt(Sr / numel(y));
    eqStr = sprintf('y = %.5g * x^(%.5g)', a, b);

    info = struct( ...
        'key', 'hammu', ...
        'modelName', 'Hàm mũ (y = a·x^b — Lab6)', ...
        'params', [a, b], ...
        'eqStr', eqStr, ...
        'predictFcn', predictFcn, ...
        'r2Linear', r2Lin, ...
        'r2Original', r2Orig, ...
        'rmse', rmse, ...
        'Sr', Sr, ...
        'St', St);
end
