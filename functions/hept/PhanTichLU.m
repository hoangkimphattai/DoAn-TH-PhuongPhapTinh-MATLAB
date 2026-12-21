function [x, L, U, P, info] = PhanTichLU(A, b)
% PHANTICHLU Phan tich Doolittle PA = LU (duong cheo L bang 1, chon tru tung phan) va giai Ax = b.
%   [x, L, U, P, info] = PhanTichLU(A, b)
%   Thoi gian O(n^3) (~2/3 n^3 phep toan), bo nho O(n^2).

    [A, b] = parseMatrixInput(A, b, false);
    n = size(A, 1);

    scaleA = max(1, norm(A, inf));
    pivTol = n * eps * scaleA;

    U = A;
    L = eye(n);
    P = eye(n);
    swaps = 0;

    for k = 1:n
        [maxVal, relIdx] = max(abs(U(k:n, k)));
        pIdx = k + relIdx - 1;
        if ~isfinite(maxVal) || maxVal <= pivTol
            error('PPT:SingularMatrix', ...
                'Ma trận A suy biến tại cột %d (|trụ| = %.3e <= ngưỡng %.3e), không thể giải duy nhất bằng phân tích LU.', ...
                k, maxVal, pivTol);
        end
        if pIdx ~= k
            U([k, pIdx], :) = U([pIdx, k], :);
            P([k, pIdx], :) = P([pIdx, k], :);
            if k > 1
                L([k, pIdx], 1:(k - 1)) = L([pIdx, k], 1:(k - 1));
            end
            swaps = swaps + 1;
        end
        piv = U(k, k);
        for i = (k + 1):n
            L(i, k) = U(i, k) / piv;
            U(i, k) = 0;
            U(i, (k + 1):n) = U(i, (k + 1):n) - L(i, k) * U(k, (k + 1):n);
        end
    end

    % The xuoi: L * y = P * b
    pb = P * b;
    y = zeros(n, 1);
    for i = 1:n
        if i > 1
            y(i) = pb(i) - L(i, 1:(i - 1)) * y(1:(i - 1));
        else
            y(i) = pb(i);
        end
    end

    % The nguoc: U * x = y
    x = zeros(n, 1);
    for i = n:-1:1
        if abs(U(i, i)) <= pivTol
            error('PPT:SingularMatrix', 'Ma trận U suy biến tại hàng %d.', i);
        end
        if i < n
            x(i) = (y(i) - U(i, (i + 1):n) * x((i + 1):n)) / U(i, i);
        else
            x(i) = y(i) / U(i, i);
        end
    end

    factErr = norm(P * A - L * U, inf);
    detA = ((-1)^swaps) * prod(diag(U));
    resInf = norm(A * x - b, inf);
    relRes = resInf / max(1, norm(A, inf) * norm(x, inf) + norm(b, inf));
    condA = cond(A);

    if ~isfinite(condA) || condA > 1e8
        condLevel = 'severe';
        condWarning = sprintf('Cảnh báo: Ma trận có điều kiện xấu nặng (cond₂(A) = %.3e > 1e8).', condA);
    elseif condA >= 1e3
        condLevel = 'moderate';
        condWarning = sprintf('Lưu ý: Ma trận có điều kiện trung bình/xấu (cond₂(A) = %.3e ∈ [1e3, 1e8]).', condA);
    else
        condLevel = 'good';
        condWarning = '';
    end

    if isempty(condWarning)
        noteStr = sprintf('Phân tích PA = LU hoàn tất: ‖PA - LU‖∞ = %.2e, det(A) = %.6g, ‖Ax - b‖∞ = %.2e.', ...
            factErr, detA, resInf);
    else
        noteStr = sprintf('PA = LU hoàn tất (‖PA - LU‖∞ = %.2e, det(A) = %.6g). %s', ...
            factErr, detA, condWarning);
    end

    info = struct( ...
        'method', 'Phân tích LU (PA = LU)', ...
        'n', n, ...
        'swaps', swaps, ...
        'y', y, ...
        'factErr', factErr, ...
        'detA', detA, ...
        'resInf', resInf, ...
        'relRes', relRes, ...
        'condA', condA, ...
        'condLevel', condLevel, ...
        'condWarning', condWarning, ...
        'note', noteStr);
end
