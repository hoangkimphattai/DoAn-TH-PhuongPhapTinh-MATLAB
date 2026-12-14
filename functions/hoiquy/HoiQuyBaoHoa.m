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
    if abs(intercept) < 1e-14
        error('PPT:DegenerateModel', 'Hệ số chặn 1/a xấp xỉ 0, mô hình bão hòa không phù hợp bộ dữ liệu này.');
    end
    a = 1 / intercept;
    b = slope * a;
    r2 = r2Lin;

    predictFcn = @(xq) (a .* xq) ./ (b + xq);
    yHat = predictFcn(x);
    St = sum((y - mean(y)).^2);
    Sr = sum((y - yHat).^2);
    if St <= 1e-24
        r2Orig = double(Sr <= 1e-24);
    else
        r2Orig = 1 - Sr / St;
    end
    rmse = sqrt(Sr / numel(y));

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
        'St', St);
end
