function [d, tableDD] = DividedDifference(xa, ya)
% DIVIDEDDIFFERENCE Tinh bang ty hieu Newton cho tap du lieu (xa, ya).
%   [d, tableDD] = DividedDifference(xa, ya)
%   d      : vector ty hieu duong cheo tren [f[x0], f[x0,x1], ..., f[x0..xn]] (khop Lab5).
%   tableDD: ma tran n x n bang ty hieu day du (o trong gan NaN).

    xa = parseNumericVector(xa, 'x');
    ya = parseNumericVector(ya, 'y');
    if numel(xa) ~= numel(ya)
        error('PPT:LengthMismatch', 'Số phần tử của x (%d) và y (%d) phải bằng nhau.', numel(xa), numel(ya));
    end
    n = numel(xa);
    if n < 2
        error('PPT:InsufficientPoints', 'Cần ít nhất 2 điểm dữ liệu để tính tỷ hiệu Newton.');
    end
    xScale = max(1, max(abs(xa)));
    if min(diff(sort(xa))) <= 100 * eps * xScale
        error('PPT:DuplicateNodes', 'Các mốc nội suy x phải đôi một khác nhau.');
    end

    tableDD = nan(n, n);
    tableDD(:, 1) = ya(:);
    for j = 2:n
        for i = 1:(n - j + 1)
            tableDD(i, j) = (tableDD(i + 1, j - 1) - tableDD(i, j - 1)) / (xa(i + j - 1) - xa(i));
        end
    end
    d = tableDD(1, :);
end
