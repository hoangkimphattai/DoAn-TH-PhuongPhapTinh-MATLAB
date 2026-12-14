function [a1, a0, r2, info] = HoiQuyTuyenTinh(x, y)
% HOIQUYTUYENTINH Hoi quy tuyen tinh y = a0 + a1*x theo phuong phap binh phuong cuc tieu.
%   [a1, a0, r2, info] = HoiQuyTuyenTinh(x, y)
%   Giu dung thu tu dau ra [a1, a0, r2] theo Lab6 Giao trinh PPT 2026.

    x = parseNumericVector(x, 'x');
    y = parseNumericVector(y, 'y');
    if numel(x) ~= numel(y)
        error('PPT:LengthMismatch', 'Số phần tử của x (%d) và y (%d) phải bằng nhau.', numel(x), numel(y));
    end
    n = numel(x);
    if n < 2
        error('PPT:InsufficientPoints', 'Cần ít nhất 2 điểm dữ liệu để hồi quy tuyến tính.');
    end

    sumX = sum(x);
    sumY = sum(y);
    sumXY = sum(x .* y);
    sumX2 = sum(x .^ 2);

    denom = n * sumX2 - sumX^2;
    if abs(denom) < 1e-15
        error('PPT:DegenerateX', 'Tất cả giá trị x trùng nhau, không thể dựng đường hồi quy tuyến tính.');
    end

    a1 = (n * sumXY - sumX * sumY) / denom;
    a0 = (sumY / n) - a1 * (sumX / n);

    yHat = a0 + a1 .* x;
    St = sum((y - mean(y)).^2);
    Sr = sum((y - yHat).^2);
    if St <= 1e-24
        r2 = double(Sr <= 1e-24);
    else
        r2 = 1 - Sr / St;
    end
    rmse = sqrt(Sr / n);

    if a1 >= 0
        eqStr = sprintf('y = %.5g + %.5g*x', a0, a1);
    else
        eqStr = sprintf('y = %.5g - %.5g*x', a0, abs(a1));
    end

    info = struct( ...
        'key', 'tuyentinh', ...
        'modelName', 'Tuyến tính (y = a₀ + a₁x)', ...
        'params', [a0, a1], ...
        'eqStr', eqStr, ...
        'predictFcn', @(xq) a0 + a1 .* xq, ...
        'r2Linear', r2, ...
        'r2Original', r2, ...
        'rmse', rmse, ...
        'Sr', Sr, ...
        'St', St);
end
