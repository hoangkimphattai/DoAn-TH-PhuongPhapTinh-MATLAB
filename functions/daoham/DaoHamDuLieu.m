function [dy, info] = DaoHamDuLieu(x, y, x0, method, order)
% DAOHAMDULIEU Tinh gan dung dao ham cap 1 tai diem x0 tu bang du lieu roi rac (x, y).
%   [dy, info] = DaoHamDuLieu(x, y, x0, method, order)
%   Tu dong suy buoc luoi h tu mang x (yeu cau cach deu) va kiem tra bien.

    x = parseNumericVector(x, 'x');
    y = parseNumericVector(y, 'y');
    if numel(x) ~= numel(y)
        error('PPT:LengthMismatch', 'Số phần tử của x (%d) và y (%d) phải bằng nhau.', numel(x), numel(y));
    end
    validateattributes(x0, {'numeric'}, {'scalar', 'real', 'finite'});
    x0 = double(x0);

    % Sap xep tang dan theo x
    [x, perm] = sort(x);
    y = y(perm);
    n = numel(x);
    if n < 2
        error('PPT:InsufficientPoints', 'Cần ít nhất 2 điểm dữ liệu (x, y) để tính đạo hàm.');
    end
    if min(diff(x)) < 1e-12
        error('PPT:DuplicateNodes', 'Các giá trị x phải đôi một khác nhau.');
    end

    % Kiem tra buoc luoi deu
    diffs = diff(x);
    h = mean(diffs);
    if max(abs(diffs - h)) > 1e-5 * max(1, abs(h))
        error('PPT:NonUniformGrid', ...
            'Dữ liệu x không cách đều (Δx từ %.5g đến %.5g). Hãy chọn phương pháp "Đạo hàm nội suy Lagrange" cho lưới không đều.', ...
            min(diffs), max(diffs));
    end

    % Tim chi so diem x0 trong mang x
    [minDist, idx] = min(abs(x - x0));
    if minDist > 1e-7 * max(1, abs(h))
        error('PPT:PointNotOnGrid', ...
            'Điểm x₀ = %.6g không trùng mốc dữ liệu nào trong x. Hãy chọn 1 mốc trong x hoặc dùng "Đạo hàm nội suy Lagrange".', x0);
    end

    method = lower(strtrim(char(method)));
    order = lower(strtrim(char(order)));
    note = '';

    switch method
        case {'tien', 'forward'}
            methodLabel = 'Xấp xỉ tiến';
            if strcmp(order, 'oh')
                if idx + 1 > n
                    error('PPT:BoundaryError', ...
                        'Không đủ điểm bên phải tại x₀ = %.6g để tính xấp xỉ tiến O(h). Hãy chuyển sang xấp xỉ lùi.', x0);
                end
                dy = (y(idx + 1) - y(idx)) / h;
                orderLabel = 'O(h)';
                formulaStr = 'f''(x_i) ≈ (y_{i+1} - y_i) / h';
            elseif strcmp(order, 'oh2')
                if idx + 2 > n
                    error('PPT:BoundaryError', ...
                        'Không đủ 2 điểm bên phải tại x₀ = %.6g để tính xấp xỉ tiến O(h²). Hãy giảm xuống O(h) hoặc chuyển xấp xỉ lùi/trung tâm.', x0);
                end
                dy = (-3*y(idx) + 4*y(idx + 1) - y(idx + 2)) / (2 * h);
                orderLabel = 'O(h²)';
                formulaStr = 'f''(x_i) ≈ (-3y_i + 4y_{i+1} - y_{i+2}) / (2h)';
            else
                error('PPT:InvalidOrder', 'Cấp sai số phải là O(h) hoặc O(h²).');
            end

        case {'lui', 'backward'}
            methodLabel = 'Xấp xỉ lùi';
            if strcmp(order, 'oh')
                if idx - 1 < 1
                    error('PPT:BoundaryError', ...
                        'Không đủ điểm bên trái tại x₀ = %.6g để tính xấp xỉ lùi O(h). Hãy chuyển sang xấp xỉ tiến.', x0);
                end
                dy = (y(idx) - y(idx - 1)) / h;
                orderLabel = 'O(h)';
                formulaStr = 'f''(x_i) ≈ (y_i - y_{i-1}) / h';
            elseif strcmp(order, 'oh2')
                if idx - 2 < 1
                    error('PPT:BoundaryError', ...
                        'Không đủ 2 điểm bên trái tại x₀ = %.6g để tính xấp xỉ lùi O(h²). Hãy giảm xuống O(h) hoặc chuyển xấp xỉ tiến/trung tâm.', x0);
                end
                dy = (y(idx - 2) - 4*y(idx - 1) + 3*y(idx)) / (2 * h);
                orderLabel = 'O(h²)';
                formulaStr = 'f''(x_i) ≈ (y_{i-2} - 4y_{i-1} + 3y_i) / (2h)';
            else
                error('PPT:InvalidOrder', 'Cấp sai số phải là O(h) hoặc O(h²).');
            end

        case {'trungtam', 'central'}
            methodLabel = 'Xấp xỉ trung tâm';
            if idx - 1 < 1 || idx + 1 > n
                error('PPT:BoundaryError', ...
                    'Điểm x₀ = %.6g nằm ở biên, không đủ điểm hai bên để tính xấp xỉ trung tâm. Hãy chọn xấp xỉ tiến (biên trái) hoặc lùi (biên phải).', x0);
            end
            dy = (y(idx + 1) - y(idx - 1)) / (2 * h);
            orderLabel = 'O(h²)';
            formulaStr = 'f''(x_i) ≈ (y_{i+1} - y_{i-1}) / (2h)';
            if strcmp(order, 'oh')
                note = 'Xấp xỉ trung tâm mặc định đạt bậc sai số O(h²).';
            end

        otherwise
            error('PPT:InvalidMethod', 'Phương pháp đạo hàm phải là tiến, lùi hoặc trung tâm.');
    end

    info = struct( ...
        'mode', 'Dữ liệu (x, y)', ...
        'methodLabel', methodLabel, ...
        'orderLabel', orderLabel, ...
        'formulaStr', formulaStr, ...
        'x0', x(idx), ...
        'y0', y(idx), ...
        'h', h, ...
        'index', idx, ...
        'exactDy', NaN, ...
        'exactSource', '', ...
        'absErr', NaN, ...
        'relErrPct', NaN, ...
        'note', note);
end
