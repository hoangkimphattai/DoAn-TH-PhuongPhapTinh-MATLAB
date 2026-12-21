function [I, info] = TichPhanHinhThangXY(x, y)
% TICHPHANHINHTHANGXY Tinh tich phan bang quy tac Hinh thang tu bang du lieu (x, y).
%   [I, info] = TichPhanHinhThangXY(x, y)
%   Ho tro ca luoi cach deu lan luoi khong deu (tieu chi #21).

    x = parseNumericVector(x, 'x');
    y = parseNumericVector(y, 'y');
    if numel(x) ~= numel(y)
        error('PPT:LengthMismatch', 'Số phần tử của x (%d) và y (%d) phải bằng nhau.', numel(x), numel(y));
    end
    n = numel(x);
    if n < 2
        error('PPT:InsufficientPoints', 'Cần ít nhất 2 điểm dữ liệu để tính tích phân hình thang.');
    end

    [x, perm] = sort(x);
    y = y(perm);
    dx = diff(x);
    dupTol = 100 * eps(max(abs(x)));
    if any(dx <= 0 | dx <= dupTol)
        error('PPT:DuplicateNodes', 'Các mốc x phải đôi một khác nhau.');
    end

    I = sum(0.5 .* (y(1:end-1) + y(2:end)) .* dx);
    h = mean(dx);
    isUniform = max(abs(dx - h)) <= 1e-5 * abs(h);
    N = n - 1;

    if isUniform
        note = sprintf('Lưới đều %d đoạn chia (h = %.5g).', N, h);
    else
        note = sprintf('Lưới không đều %d đoạn chia (Δx từ %.5g đến %.5g).', N, min(dx), max(dx));
    end

    info = struct( ...
        'mode', 'Dữ liệu (x, y)', ...
        'methodLabel', 'Hình thang', ...
        'a', x(1), ...
        'b', x(end), ...
        'N', N, ...
        'h', h, ...
        'isUniform', isUniform, ...
        'xNodes', x, ...
        'yNodes', y, ...
        'exactI', NaN, ...
        'absErr', NaN, ...
        'relErrPct', NaN, ...
        'note', note);
end
