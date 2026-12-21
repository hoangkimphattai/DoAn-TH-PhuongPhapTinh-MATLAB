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

    xMean = mean(x);
    yMean = mean(y);
    dx = x - xMean;
    dy = y - yMean;
    Sxx = sum(dx .^ 2);

    if max(abs(dx)) <= 100 * eps(max(abs(x))) || Sxx <= 0
        error('PPT:DegenerateX', 'Tất cả giá trị x trùng nhau, không thể dựng đường hồi quy tuyến tính.');
    end

    a1 = sum(dx .* dy) / Sxx;
    a0 = yMean - a1 * xMean;

    predictFcn = @(xq) yMean + a1 .* (xq - xMean);
    yHat = predictFcn(x);
    St = sum(dy .^ 2);
    Sr = sum((y - yHat).^2);
    stTol = (1e-12 * max(abs(y)))^2 * n;
    if St <= stTol
        r2 = double(Sr <= stTol);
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
        'predictFcn', predictFcn, ...
        'r2Linear', r2, ...
        'r2Original', r2, ...
        'rmse', rmse, ...
        'Sr', Sr, ...
        'St', St);
end
