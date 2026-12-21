function [x, nIter, history, info] = LapJacobi(A, b, x0, tol, maxIter)
% LAPJACOBI Giai he Ax = b bang phuong phap lap Jacobi dong thoi.
%   [x, nIter, history, info] = LapJacobi(A, b, x0, tol, maxIter)
%   history: moi hang [k, ||x^(k) - x^(k-1)||_inf, ||Ax^(k) - b||_inf, x_1..x_n].
%   Tinh chinh xac ban kinh pho rho(B_J) = max|eig(-D^-1 (L+U))|; chan phan ky > 1e12.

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
            'Phần tử đường chéo a(%d,%d) bằng 0, không thể chia trong phương pháp lặp Jacobi.', zeroIdx, zeroIdx);
    end

    offRow = sum(abs(A), 2) - abs(diagA);
    offCol = sum(abs(A), 1).' - abs(diagA);
    isRowDD = all(abs(diagA) > offRow);
    isColDD = all(abs(diagA) > offCol);
    isDiagDominant = isRowDD || isColDD;

    R = A - diag(diagA);
    B_J = bsxfun(@rdivide, -R, diagA);
    spectralRadius = max(abs(eig(B_J)));
    condA = cond(A);

    history = zeros(maxIter, 3 + n);
    converged = false;
    diverged = false;
    nIter = 0;
    stepNorm = Inf;
    resInf = norm(A * xCur - b, inf);

    for k = 1:maxIter
        xNew = (b - R * xCur) ./ diagA;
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
        diagMsg = sprintf('Ma trận chéo trội nghiêm ngặt (điều kiện đủ thỏa), bán kính phổ ρ(B_J) = %.4f < 1.', spectralRadius);
    else
        diagMsg = sprintf('Không chéo trội (điều kiện đủ không thỏa), xét bán kính phổ ρ(B_J) = %.4f.', spectralRadius);
    end

    if converged
        noteStr = sprintf('Jacobi hội tụ sau %d bước (‖Δx‖∞ = %.2e, ‖Ax - b‖∞ = %.2e). %s', ...
            nIter, stepNorm, resInf, diagMsg);
    elseif diverged
        noteStr = sprintf('Jacobi phân kỳ (vượt ngưỡng 1e12 tại bước %d). %s', nIter, diagMsg);
    else
        noteStr = sprintf('Jacobi chưa đạt sai số %.2e sau %d bước (‖Δx‖∞ = %.2e). %s', ...
            tol, maxIter, stepNorm, diagMsg);
    end

    info = struct( ...
        'method', 'Lặp Jacobi', ...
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
        'condA', condA, ...
        'diagMsg', diagMsg, ...
        'note', noteStr);
end
