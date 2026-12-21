function [x, nIter, history, info] = LapGaussSeidel(A, b, x0, tol, maxIter)
% LAPGAUSSSEIDEL Giai he Ax = b bang phuong phap lap Gauss-Seidel cap nhat tai cho.
%   [x, nIter, history, info] = LapGaussSeidel(A, b, x0, tol, maxIter)
%   history: moi hang [k, ||x^(k) - x^(k-1)||_inf, ||Ax^(k) - b||_inf, x_1..x_n].
%   Tinh chinh xac ban kinh pho rho(B_GS) = max|eig(-(D+L)^-1 U)|; chan phan ky > 1e12.

    [A, b] = parseMatrixInput(A, b, false);
    n = size(A, 1);

    if nargin < 3 || isempty(x0)
        xCur = zeros(n, 1);
    else
        xVec = parseNumericVector(x0, 'nghiệm đầu x(0)');
        if numel(xVec) ~= n
            error('PPT:DimensionMismatch', ...
                'Nghiệm đầu x(0) có %d phần tử nhưng hệ có %d ẩn.', numel(xVec), n);
        end
        xCur = xVec(:);
    end

    if nargin < 4 || isempty(tol)
        tol = 1e-6;
    end
    if nargin < 5 || isempty(maxIter)
        maxIter = 200;
    end
    validateattributes(tol, {'numeric'}, {'scalar', 'real', 'finite', '>', 0});
    validateattributes(maxIter, {'numeric'}, {'scalar', 'real', 'finite', 'integer', '>=', 1, '<=', 1e5});
    tol = double(tol);
    maxIter = double(maxIter);

    diagA = diag(A);
    diagTol = eps * max(1, norm(A, inf));
    zeroIdx = find(abs(diagA) <= diagTol, 1);
    if ~isempty(zeroIdx)
        error('PPT:ZeroDiagonal', ...
            'Phần tử đường chéo a(%d,%d) bằng 0, không thể chia trong phương pháp lặp Gauss-Seidel.', zeroIdx, zeroIdx);
    end

    offRow = sum(abs(A), 2) - abs(diagA);
    offCol = sum(abs(A), 1).' - abs(diagA);
    isRowDD = all(abs(diagA) > offRow);
    isColDD = all(abs(diagA) > offCol);
    isDiagDominant = isRowDD || isColDD;

    isSym = norm(A - A.', inf) <= 1e-12 * max(1, norm(A, inf));
    isSPD = isSym && all(eig(0.5 * (A + A.')) > 0);

    Llow = tril(A);
    Uup = triu(A, 1);
    B_GS = -Llow \ Uup;
    spectralRadius = max(abs(eig(B_GS)));
    condA = cond(A);

    history = zeros(maxIter, 3 + n);
    converged = false;
    diverged = false;
    nIter = 0;
    stepNorm = Inf;
    resInf = norm(A * xCur - b, inf);

    for k = 1:maxIter
        xNew = xCur;
        for i = 1:n
            s1 = 0;
            if i > 1
                s1 = A(i, 1:(i - 1)) * xNew(1:(i - 1));
            end
            s2 = 0;
            if i < n
                s2 = A(i, (i + 1):n) * xCur((i + 1):n);
            end
            xNew(i) = (b(i) - s1 - s2) / diagA(i);
        end

        nIter = k;
        if ~all(isfinite(xNew)) || norm(xNew, inf) > 1e12
            diverged = true;
            stepNorm = Inf;
            resInf = Inf;
            history(k, :) = [k, stepNorm, resInf, xNew(:).'];
            xCur = xNew;
            break;
        end
        stepNorm = norm(xNew - xCur, inf);
        resInf = norm(A * xNew - b, inf);
        history(k, :) = [k, stepNorm, resInf, xNew(:).'];
        xCur = xNew;

        if stepNorm <= tol
            converged = true;
            break;
        end
    end

    history = history(1:nIter, :);
    x = xCur;

    if isDiagDominant
        diagMsg = sprintf('Ma trận chéo trội nghiêm ngặt (điều kiện đủ thỏa), bán kính phổ ρ(B_GS) = %.4f < 1.', spectralRadius);
    elseif isSPD
        diagMsg = sprintf('Không chéo trội (điều kiện đủ không thỏa) nhưng đối xứng xác định dương (SPD), ρ(B_GS) = %.4f < 1.', spectralRadius);
    else
        diagMsg = sprintf('Không chéo trội (điều kiện đủ không thỏa), xét bán kính phổ ρ(B_GS) = %.4f.', spectralRadius);
    end

    if converged
        noteStr = sprintf('Gauss-Seidel hội tụ sau %d bước (‖Δx‖∞ = %.2e, ‖Ax - b‖∞ = %.2e). %s', ...
            nIter, stepNorm, resInf, diagMsg);
    elseif diverged
        noteStr = sprintf('Gauss-Seidel phân kỳ (vượt ngưỡng 1e12 tại bước %d). %s', nIter, diagMsg);
    else
        noteStr = sprintf('Gauss-Seidel chưa đạt sai số %.2e sau %d bước (‖Δx‖∞ = %.2e). %s', ...
            tol, maxIter, stepNorm, diagMsg);
    end

    info = struct( ...
        'method', 'Lặp Gauss-Seidel', ...
        'n', n, ...
        'converged', converged, ...
        'diverged', diverged, ...
        'nIter', nIter, ...
        'stepNorm', stepNorm, ...
        'resInf', resInf, ...
        'spectralRadius', spectralRadius, ...
        'isRowDD', isRowDD, ...
        'isColDD', isColDD, ...
        'isDiagDominant', isDiagDominant, ...
        'isSPD', isSPD, ...
        'condA', condA, ...
        'diagMsg', diagMsg, ...
        'note', noteStr);
end
