function [a, b, r2, info] = HoiQuyBaoHoa(x, y)
% HOIQUYBAOHOA Hoi quy tang truong bao hoa y = (a*x)/(b + x) (Giao trinh PPT tr. 40).
%   Tuyen tinh hoa nghich dao: 1/y = (1/a) + (b/a)*(1/x).
%   [a, b, r2, info] = HoiQuyBaoHoa(x, y)

    x = parseNumericVector(x, 'x');
    y = parseNumericVector(y, 'y');
    if numel(x) ~= numel(y)
        error('PPT:LengthMismatch', 'Số phần tử của x (%d) và y (%d) phải bằng nhau.', numel(x), numel(y));
    end
    if any(x == 0) || any(y == 0)
        error('PPT:DomainError', 'Hồi quy bão hòa y = a*x/(b+x) yêu cầu tất cả giá trị x ≠ 0 và y ≠ 0.');
    end

    X = 1 ./ x;
    Y = 1 ./ y;
    [slope, intercept, r2Lin] = HoiQuyTuyenTinh(X, Y);
    yInvScale = max(abs(Y));
    if abs(intercept) <= 1e-12 * max(1e-15, yInvScale)
        error('PPT:DegenerateModel', 'Hệ số chặn 1/a xấp xỉ 0, mô hình bão hòa không phù hợp bộ dữ liệu này.');
    end
    a = 1 / intercept;
    b = slope * a;
    r2 = r2Lin;

    poleX = -b;
    xMin = min(x);
    xMax = max(x);
    xSpan = max(xMax - xMin, max(abs(x)));
    hasPoleInRange = isfinite(poleX) && (poleX >= xMin - 1e-9 * xSpan) && (poleX <= xMax + 1e-9 * xSpan);
    if hasPoleInRange
        warningMsg = sprintf('Cảnh báo: Mô hình bão hòa có tiệm cận đứng x = %.5g nằm trong miền dữ liệu.', poleX);
    else
        warningMsg = '';
    end

    predictFcn = @(xq) evalBaoHoaSafe(a, b, xq);
    yHat = predictFcn(x);
    St = sum((y - mean(y)).^2);
    stTol = (1e-12 * max(abs(y)))^2 * numel(y);
    if any(~isfinite(yHat))
        Sr = Inf;
        r2Orig = -Inf;
        rmse = Inf;
    else
        Sr = sum((y - yHat).^2);
        if St <= stTol
            r2Orig = double(Sr <= stTol);
        else
            r2Orig = 1 - Sr / St;
        end
        rmse = sqrt(Sr / numel(y));
    end

    if b >= 0
        eqStr = sprintf('y = (%.5g*x) / (%.5g + x)', a, b);
    else
        eqStr = sprintf('y = (%.5g*x) / (x - %.5g)', a, abs(b));
    end

    info = struct( ...
        'key', 'baohoa', ...
        'modelName', 'Bão hòa (y = ax/(b+x))', ...
        'params', [a, b], ...
        'eqStr', eqStr, ...
        'predictFcn', predictFcn, ...
        'r2Linear', r2Lin, ...
        'r2Original', r2Orig, ...
        'rmse', rmse, ...
        'Sr', Sr, ...
        'St', St, ...
        'poleX', poleX, ...
        'hasPoleInRange', hasPoleInRange, ...
        'warningMsg', warningMsg);
end

function yq = evalBaoHoaSafe(a, b, xq)
    xq = double(xq);
    denom = b + xq;
    tol = 1e-12 * max(1, abs(b) + abs(xq));
    yq = nan(size(xq));
    valid = isfinite(xq) & isreal(xq) & (abs(denom) > tol);
    if any(valid(:))
        yq(valid) = (a .* xq(valid)) ./ denom(valid);
    end
end
