function [coeffs, polyStr, basisPolys] = LagrangePoly(xa, ya)
% LAGRANGEPOLY Xay dung da thuc noi suy Lagrange dang he so so thuan (khong can syms).
%   [coeffs, polyStr, basisPolys] = LagrangePoly(xa, ya)
%   coeffs: vector he so bac giam dan [c_{n-1}, ..., c_1, c_0] (dung duoc voi polyval).

    xa = parseNumericVector(xa, 'x');
    ya = parseNumericVector(ya, 'y');
    if numel(xa) ~= numel(ya)
        error('PPT:LengthMismatch', 'Số phần tử của x (%d) và y (%d) phải bằng nhau.', numel(xa), numel(ya));
    end
    n = numel(xa);
    if n < 2
        error('PPT:InsufficientPoints', 'Cần ít nhất 2 điểm dữ liệu để xây dựng đa thức nội suy.');
    end
    xScale = max(1, max(abs(xa)));
    if min(diff(sort(xa))) <= 100 * eps * xScale
        error('PPT:DuplicateNodes', 'Các mốc nội suy x phải đôi một khác nhau.');
    end

    coeffs = zeros(1, n);
    basisPolys = zeros(n, n);
    for i = 1:n
        Li = 1;
        for j = 1:n
            if j ~= i
                Li = conv(Li, [1, -xa(j)]) / (xa(i) - xa(j));
            end
        end
        basisPolys(i, :) = Li;
        coeffs = coeffs + ya(i) * Li;
    end

    polyStr = ['P(x) = ' formatPolynomial(coeffs, 'x')];
end
