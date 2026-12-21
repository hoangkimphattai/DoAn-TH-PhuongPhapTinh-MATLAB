function [x, info] = GiaiGauss(A, b)
% GIAIGAUSS Giai he phuong trinh tuyen tinh Ax = b bang khu Gauss chon tru tung phan.
%   [x, info] = GiaiGauss(A, b)
%   Thoi gian O(n^3) (~2/3 n^3 phep toan), bo nho O(n^2).
%   Ho tro chon tru tung phan, nguong suy bien tuong doi va canh bao cond_2(A) 3 muc.

    [A, b] = parseMatrixInput(A, b, false);
    n = size(A, 1);

    scaleA = max(1, norm(A, inf));
    pivTol = n * eps * scaleA;

    Aug = [A, b];
    swaps = 0;

    for k = 1:n
        [maxVal, relIdx] = max(abs(Aug(k:n, k)));
        pIdx = k + relIdx - 1;
        if ~isfinite(maxVal) || maxVal <= pivTol
            error('PPT:SingularMatrix', ...
                'Ma trận A suy biến hoặc gần suy biến tại cột %d (|trụ| = %.3e <= ngưỡng %.3e). Hãy dùng Gauss-Jordan (RREF) để biện luận nghiệm.', ...
                k, maxVal, pivTol);
        end
        if pIdx ~= k
            Aug([k, pIdx], :) = Aug([pIdx, k], :);
            swaps = swaps + 1;
        end
        piv = Aug(k, k);
        for i = (k + 1):n
            factor = Aug(i, k) / piv;
            Aug(i, k) = 0;
            Aug(i, (k + 1):(n + 1)) = Aug(i, (k + 1):(n + 1)) - factor * Aug(k, (k + 1):(n + 1));
        end
    end

    % The nguoc (Back substitution)
    U = Aug(:, 1:n);
    c = Aug(:, n + 1);
    x = zeros(n, 1);
    for i = n:-1:1
        if abs(U(i, i)) <= pivTol
            error('PPT:SingularMatrix', ...
                'Ma trận tam giác trên U suy biến tại hàng %d. Hãy dùng Gauss-Jordan (RREF) để biện luận nghiệm.', i);
        end
        if i < n
            rhs = c(i) - U(i, (i + 1):n) * x((i + 1):n);
        else
            rhs = c(i);
        end
        x(i) = rhs / U(i, i);
    end

    resInf = norm(A * x - b, inf);
    denomScale = max(1, norm(A, inf) * norm(x, inf) + norm(b, inf));
    relRes = resInf / denomScale;
    condA = cond(A);
    [condLevel, condWarning] = classifyCond(condA);
    detA = ((-1)^swaps) * prod(diag(U));

    if isempty(condWarning)
        noteStr = sprintf('Khử Gauss chọn trụ hoàn tất (%d hoán vị), ‖Ax - b‖∞ = %.3e, cond₂(A) = %.3g (tốt).', ...
            swaps, resInf, condA);
    else
        noteStr = sprintf('Khử Gauss hoàn tất (%d hoán vị), ‖Ax - b‖∞ = %.3e. %s', ...
            swaps, resInf, condWarning);
    end

    info = struct( ...
        'method', 'Khử Gauss (chọn trụ từng phần)', ...
        'n', n, ...
        'swaps', swaps, ...
        'U', U, ...
        'c', c, ...
        'detA', detA, ...
        'resInf', resInf, ...
        'relRes', relRes, ...
        'condA', condA, ...
        'condLevel', condLevel, ...
        'condWarning', condWarning, ...
        'note', noteStr);
end

function [level, warnMsg] = classifyCond(condA)
    if ~isfinite(condA) || condA > 1e8
        level = 'severe';
        warnMsg = sprintf('Cảnh báo: Ma trận có điều kiện xấu nặng (cond₂(A) = %.3e > 1e8), nghiệm nhạy cao với sai số dữ liệu.', condA);
    elseif condA >= 1e3
        level = 'moderate';
        warnMsg = sprintf('Lưu ý: Ma trận có điều kiện trung bình/xấu (cond₂(A) = %.3e ∈ [1e3, 1e8]), cần để ý sai số làm tròn.', condA);
    else
        level = 'good';
        warnMsg = '';
    end
end
