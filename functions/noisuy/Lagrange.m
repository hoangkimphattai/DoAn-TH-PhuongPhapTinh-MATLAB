function y = Lagrange(xa, ya, x)
% LAGRANGE Tinh gia tri noi suy tai diem (hoac mang diem) x bang cong thuc Lagrange.
%   y = Lagrange(xa, ya, x)
%   Tuong thich truc tiep chu ky ham Lab5 Giao trinh PPT 2026.

    xa = parseNumericVector(xa, 'x');
    ya = parseNumericVector(ya, 'y');
    if numel(xa) ~= numel(ya)
        error('PPT:LengthMismatch', 'Số phần tử của x (%d) và y (%d) phải bằng nhau.', numel(xa), numel(ya));
    end
    n = numel(xa);
    if n < 2
        error('PPT:InsufficientPoints', 'Cần ít nhất 2 điểm dữ liệu để nội suy.');
    end
    xScale = max(1, max(abs(xa)));
    if min(diff(sort(xa))) <= 100 * eps * xScale
        error('PPT:DuplicateNodes', 'Các mốc nội suy x phải đôi một khác nhau.');
    end

    if ischar(x) || isstring(x)
        xEval = parseNumericVector(x, 'x*');
    else
        validateattributes(x, {'numeric'}, {'nonempty', 'real', 'finite'});
        xEval = double(x);
    end

    y = zeros(size(xEval));
    for i = 1:n
        Li = ones(size(xEval));
        for j = 1:n
            if j ~= i
                Li = Li .* (xEval - xa(j)) ./ (xa(i) - xa(j));
            end
        end
        y = y + ya(i) .* Li;
    end
end
