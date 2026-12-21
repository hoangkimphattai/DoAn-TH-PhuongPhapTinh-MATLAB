function [a, b, r2, info] = HoiQuyMuE(x, y)
% HOIQUYMUE Hoi quy ham mu e: y = a * e^(b*x) (tieu chi #17, Giao trinh PPT 2026).
%   Tuyen tinh hoa bang ln: ln(y) = ln(a) + b*x.
%   [a, b, r2, info] = HoiQuyMuE(x, y)

    x = parseNumericVector(x, 'x');
    y = parseNumericVector(y, 'y');
    if numel(x) ~= numel(y)
        error('PPT:LengthMismatch', 'Số phần tử của x (%d) và y (%d) phải bằng nhau.', numel(x), numel(y));
    end
    if any(y <= 0)
        error('PPT:DomainError', 'Hồi quy hàm mũ e (y = a*e^(b*x)) yêu cầu tất cả giá trị y > 0.');
    end

    Y = log(y);
    [b, lnA, r2Lin, infoLin] = HoiQuyTuyenTinh(x, Y);
    a = exp(lnA);
    r2 = r2Lin;

    linPred = infoLin.predictFcn;
    predictFcn = @(xq) exp(linPred(xq));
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
    if isfinite(a) && a > 0
        eqStr = sprintf('y = %.5g * e^(%.5g*x)', a, b);
    elseif b >= 0
        eqStr = sprintf('y = exp(%.5g + %.5g*x)', lnA, b);
    else
        eqStr = sprintf('y = exp(%.5g - %.5g*x)', lnA, abs(b));
    end

    info = struct( ...
        'key', 'mue', ...
        'modelName', 'Hàm mũ e (y = a·e^(bx))', ...
        'params', [a, b], ...
        'eqStr', eqStr, ...
        'predictFcn', predictFcn, ...
        'r2Linear', r2Lin, ...
        'r2Original', r2Orig, ...
        'rmse', rmse, ...
        'Sr', Sr, ...
        'St', St);
end
