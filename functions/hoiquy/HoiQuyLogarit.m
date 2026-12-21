function [a, b, r2, info] = HoiQuyLogarit(x, y)
% HOIQUYLOGARIT Hoi quy logarit y = a + b * ln(x) (dung wireframe de bai trang 2).
%   [a, b, r2, info] = HoiQuyLogarit(x, y)

    x = parseNumericVector(x, 'x');
    y = parseNumericVector(y, 'y');
    if numel(x) ~= numel(y)
        error('PPT:LengthMismatch', 'Số phần tử của x (%d) và y (%d) phải bằng nhau.', numel(x), numel(y));
    end
    if any(x <= 0)
        error('PPT:DomainError', 'Hồi quy logarit y = a + b*ln(x) yêu cầu tất cả giá trị x > 0.');
    end

    X = log(x);
    [b, a, r2, infoLin] = HoiQuyTuyenTinh(X, y);

    linPred = infoLin.predictFcn;
    predictFcn = @(xq) evalLogSafe(linPred, xq);
    yHat = predictFcn(x);
    St = sum((y - mean(y)).^2);
    Sr = sum((y - yHat).^2);
    stTol = (1e-12 * max(abs(y)))^2 * numel(y);
    if St <= stTol
        r2Orig = double(Sr <= stTol);
    else
        r2Orig = 1 - Sr / St;
    end
    rmse = sqrt(Sr / numel(y));

    if b >= 0
        eqStr = sprintf('y = %.5g + %.5g*ln(x)', a, b);
    else
        eqStr = sprintf('y = %.5g - %.5g*ln(x)', a, abs(b));
    end

    info = struct( ...
        'key', 'logarit', ...
        'modelName', 'Logarit (y = a + b·ln(x))', ...
        'params', [a, b], ...
        'eqStr', eqStr, ...
        'predictFcn', predictFcn, ...
        'r2Linear', r2, ...
        'r2Original', r2Orig, ...
        'rmse', rmse, ...
        'Sr', Sr, ...
        'St', St);
end

function yq = evalLogSafe(linPred, xq)
    xq = double(xq);
    yq = nan(size(xq));
    valid = isfinite(xq) & isreal(xq) & (xq > 0);
    if any(valid(:))
        yq(valid) = linPred(log(xq(valid)));
    end
end
