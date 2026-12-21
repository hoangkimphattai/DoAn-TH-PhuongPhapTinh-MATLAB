function [yVal, info] = SplineBacBa(xa, ya, xq)
% SPLINEBACBA Noi suy Natural Cubic Spline bac 3 (dieu kien bien tu nhien M1 = Mn = 0).
%   [yVal, info] = SplineBacBa(xa, ya, xq)
%   Giai he tam duong cheo bang thuat toan Thomas O(n), tra doan nhi phan O(m log n).
%   Thuan so hoc 100%, khong dung ham hop den spline()/ppval().

    xa = parseNumericVector(xa, 'x');
    ya = parseNumericVector(ya, 'y');
    if numel(xa) ~= numel(ya)
        error('PPT:LengthMismatch', 'Số phần tử của x (%d) và y (%d) phải bằng nhau.', numel(xa), numel(ya));
    end
    n = numel(xa);
    if n < 2
        error('PPT:InsufficientPoints', 'Cần ít nhất 2 mốc dữ liệu để xây dựng Spline bậc 3.');
    end

    [xNodes, perm] = sort(xa);
    yNodes = ya(perm);
    h = diff(xNodes);
    dupTol = 100 * eps(max(1, max(abs(xNodes))));
    if any(h <= 0 | h <= dupTol)
        error('PPT:DuplicateNodes', 'Các mốc x phải đôi một khác nhau để xây dựng đường cong Spline.');
    end

    % Giai tim dao ham cap 2 M_i = S''(x_i) voi dieu kien tu nhien M_1 = M_n = 0
    M = zeros(1, n);
    if n >= 3
        m = n - 2;
        lower = h(1:m);           % he so M_{i-1} (luu y lower(1) khong dung)
        diagMain = 2 * (h(1:m) + h(2:m+1));
        upper = h(2:m+1);         % he so M_{i+1} (upper(m) khong dung)
        rhs = 6 * ((yNodes(3:n) - yNodes(2:n-1)) ./ h(2:n-1) ...
                 - (yNodes(2:n-1) - yNodes(1:n-2)) ./ h(1:n-2));

        % Thuat toan Thomas O(n) (ma tran cheo troi chat nen khong can doi hang)
        cPrime = zeros(1, m);
        dPrime = zeros(1, m);
        cPrime(1) = upper(1) / diagMain(1);
        dPrime(1) = rhs(1) / diagMain(1);
        for i = 2:m
            denom = diagMain(i) - lower(i) * cPrime(i - 1);
            cPrime(i) = upper(i) / denom;
            dPrime(i) = (rhs(i) - lower(i) * dPrime(i - 1)) / denom;
        end
        sol = zeros(1, m);
        sol(m) = dPrime(m);
        for i = (m - 1):-1:1
            sol(i) = dPrime(i) - cPrime(i) * sol(i + 1);
        end
        M(2:n-1) = sol;
    end

    % He so tung doan S_i(x) = a_i + b_i*t + c_i*t^2 + d_i*t^3 voi t = x - x_i
    nSeg = n - 1;
    aCoef = yNodes(1:nSeg).';
    bCoef = ((yNodes(2:n) - yNodes(1:nSeg)) ./ h - (h ./ 6) .* (2 * M(1:nSeg) + M(2:n))).';
    cCoef = (M(1:nSeg) / 2).';
    dCoef = ((M(2:n) - M(1:nSeg)) ./ (6 * h)).';
    coeffs = [aCoef, bCoef, cCoef, dCoef];

    evalFcn = @(tq) evalSplineSegments(xNodes, coeffs, tq);

    if nargin >= 3 && ~isempty(xq)
        validateattributes(xq, {'numeric'}, {'real', 'finite'});
        yVal = evalFcn(double(xq));
        isExtrap = any(xq(:) < xNodes(1) | xq(:) > xNodes(end));
    else
        yVal = [];
        isExtrap = false;
    end

    warningMsg = '';
    if isExtrap
        warningMsg = sprintf('Cảnh báo ngoại suy: điểm tính nằm ngoài đoạn [%.5g, %.5g], Spline kéo dài theo đoạn biên.', ...
            xNodes(1), xNodes(end));
    end

    % Tao tom tat phuong trinh tung doan (hien thi toi da 6 doan dau)
    nShow = min(nSeg, 6);
    segEqs = cell(nShow, 1);
    for i = 1:nShow
        segEqs{i} = sprintf('[%.4g, %.4g]: S_%d(x) = %.5g %+.5g·t %+.5g·t² %+.5g·t³  (t = x - %.4g)', ...
            xNodes(i), xNodes(i+1), i, aCoef(i), bCoef(i), cCoef(i), dCoef(i), xNodes(i));
    end
    if nSeg > nShow
        segEqs{end+1, 1} = sprintf('... (còn %d đoạn khác, tổng cộng %d đoạn Spline bậc 3)', nSeg - nShow, nSeg);
    end

    info = struct( ...
        'xNodes', xNodes, ...
        'yNodes', yNodes, ...
        'moments', M, ...
        'coeffs', coeffs, ...
        'nSegments', nSeg, ...
        'evalFcn', evalFcn, ...
        'isExtrapolation', isExtrap, ...
        'warningMsg', warningMsg, ...
        'segmentEqs', {segEqs}, ...
        'note', sprintf('Spline bậc 3 tự nhiên trên %d mốc (%d đoạn, trơn C², M₁ = M_%d = 0).', n, nSeg, n));
end

function yq = evalSplineSegments(xNodes, coeffs, xq)
    origSize = size(xq);
    xv = double(xq(:));
    m = numel(xv);
    nSeg = size(coeffs, 1);
    yv = zeros(m, 1);

    for k = 1:m
        xk = xv(k);
        if xk <= xNodes(1)
            idx = 1;
        elseif xk >= xNodes(end)
            idx = nSeg;
        else
            % Tim kiem nhi phan O(log n)
            lo = 1;
            hi = nSeg;
            while lo < hi
                mid = floor((lo + hi + 1) / 2);
                if xNodes(mid) <= xk
                    lo = mid;
                else
                    hi = mid - 1;
                end
            end
            idx = lo;
        end
        t = xk - xNodes(idx);
        c = coeffs(idx, :);
        yv(k) = c(1) + t * (c(2) + t * (c(3) + t * c(4)));
    end

    yq = reshape(yv, origSize);
end
