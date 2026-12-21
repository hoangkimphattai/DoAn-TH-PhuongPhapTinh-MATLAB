function [summaryTable, details] = SoSanhHePT(A, b, x0, tol, maxIter)
% SOSANHHEPT Chay doc lap ca 5 phuong phap giai he Ax = b va doi chieu nghiem chuan.
%   [summaryTable, details] = SoSanhHePT(A, b, x0, tol, maxIter)
%   Chi dung A \ b lam nghiem chuan khi A vuong du hang (boc tat warning bang onCleanup).
%   Khi he suy bien hoac chu nhat m x n, dung ket qua Gauss-Jordan (RREF) lam chuan.

    [A, b] = parseMatrixInput(A, b, true);
    [m, n] = size(A);
    isSquare = (m == n);

    if nargin < 3 || isempty(x0)
        x0 = zeros(n, 1);
    else
        xVec = parseNumericVector(x0, 'nghiệm đầu x(0)');
        if numel(xVec) ~= n
            error('PPT:DimensionMismatch', ...
                'Nghiệm đầu x(0) có %d phần tử nhưng hệ có %d ẩn.', numel(xVec), n);
        end
        x0 = xVec(:);
    end
    if nargin < 4 || isempty(tol)
        tol = 1e-6;
    end
    if nargin < 5 || isempty(maxIter)
        maxIter = 200;
    end

    % 1) Chay Gauss-Jordan (RREF) truoc - xu ly duoc moi he (vuong, suy bien, chu nhat)
    [xPartGJ, nullGJ, infoGJ] = GiaiGaussJordan(A, b);

    % 2) Xac dinh nghiem chuan xRef an toan (khong gay warning hay least-squares sai ngu canh)
    xRef = [];
    refSource = 'Gauss-Jordan (RREF)';
    condA = NaN;
    if isSquare
        condA = cond(A);
    end
    if isSquare && infoGJ.rankA == n
        wState1 = warning('off', 'MATLAB:singularMatrix');
        wState2 = warning('off', 'MATLAB:nearlySingularMatrix');
        wClean = onCleanup(@() restoreWarnings(wState1, wState2)); %#ok<NASGU>
        xRef = A \ b;
        refSource = 'MATLAB A\b (đủ hạng)';
    elseif strcmp(infoGJ.status, 'NGHIEM_DUY_NHAT')
        xRef = xPartGJ;
    end

    results = repmat(struct( ...
        'key', '', 'name', '', 'valid', false, 'converged', false, ...
        'status', '', 'x', [], 'nIter', NaN, 'resInf', NaN, ...
        'errVsRef', NaN, 'metricLabel', '-', 'history', [], ...
        'info', [], 'note', ''), 5, 1);

    % --- PP 1: Khu Gauss ---
    results(1).key = 'gauss';
    results(1).name = 'Khử Gauss (chọn trụ)';
    if ~isSquare
        results(1).status = 'Chỉ hỗ trợ hệ vuông';
        results(1).note = sprintf('Hệ kích thước %dx%d không vuông.', m, n);
    else
        try
            [xG, iG] = GiaiGauss(A, b);
            results(1).valid = true;
            results(1).converged = true;
            results(1).status = 'Hoàn tất';
            results(1).x = xG;
            results(1).nIter = iG.swaps;
            results(1).resInf = iG.resInf;
            results(1).errVsRef = computeErrRef(xG, xRef);
            results(1).metricLabel = sprintf('cond₂ = %.3g', iG.condA);
            results(1).info = iG;
            results(1).note = iG.note;
        catch ME
            results(1).status = mapErrStatus(ME.identifier);
            results(1).note = ME.message;
        end
    end

    % --- PP 2: Gauss-Jordan (RREF) ---
    results(2).key = 'gaussjordan';
    results(2).name = 'Gauss-Jordan (RREF)';
    results(2).valid = true;
    results(2).converged = strcmp(infoGJ.status, 'NGHIEM_DUY_NHAT');
    if strcmp(infoGJ.status, 'NGHIEM_DUY_NHAT')
        results(2).status = 'Nghiệm duy nhất';
        results(2).x = xPartGJ;
        results(2).errVsRef = computeErrRef(xPartGJ, xRef);
    elseif strcmp(infoGJ.status, 'VO_SO_NGHIEM')
        results(2).status = sprintf('Vô số nghiệm (%d tham số)', infoGJ.nFree);
        results(2).x = xPartGJ;
    else
        results(2).status = 'Vô nghiệm';
    end
    results(2).nIter = infoGJ.swaps;
    results(2).resInf = infoGJ.resInf;
    results(2).metricLabel = sprintf('rank = %d / %d', infoGJ.rankA, infoGJ.rankAb);
    results(2).info = infoGJ;
    results(2).note = infoGJ.note;

    % --- PP 3: Phan tich LU ---
    results(3).key = 'lu';
    results(3).name = 'Phân tích LU (PA = LU)';
    if ~isSquare
        results(3).status = 'Chỉ hỗ trợ hệ vuông';
        results(3).note = sprintf('Hệ kích thước %dx%d không vuông.', m, n);
    else
        try
            [xLU, ~, ~, ~, iLU] = PhanTichLU(A, b);
            results(3).valid = true;
            results(3).converged = true;
            results(3).status = 'Hoàn tất';
            results(3).x = xLU;
            results(3).nIter = iLU.swaps;
            results(3).resInf = iLU.resInf;
            results(3).errVsRef = computeErrRef(xLU, xRef);
            results(3).metricLabel = sprintf('‖PA-LU‖∞ = %.2e', iLU.factErr);
            results(3).info = iLU;
            results(3).note = iLU.note;
        catch ME
            results(3).status = mapErrStatus(ME.identifier);
            results(3).note = ME.message;
        end
    end

    % --- PP 4: Lap Jacobi ---
    results(4).key = 'jacobi';
    results(4).name = 'Lặp Jacobi';
    if ~isSquare
        results(4).status = 'Chỉ hỗ trợ hệ vuông';
        results(4).note = sprintf('Hệ kích thước %dx%d không vuông.', m, n);
    else
        try
            [xJ, nJ, hJ, iJ] = LapJacobi(A, b, x0, tol, maxIter);
            results(4).valid = true;
            results(4).converged = iJ.converged;
            if iJ.converged
                results(4).status = 'Hội tụ';
            elseif iJ.diverged
                results(4).status = 'Phân kỳ';
            else
                results(4).status = 'Chưa hội tụ';
            end
            results(4).x = xJ;
            results(4).nIter = nJ;
            results(4).resInf = iJ.resInf;
            results(4).errVsRef = computeErrRef(xJ, xRef);
            results(4).metricLabel = sprintf('ρ(B_J) = %.4f', iJ.spectralRadius);
            results(4).history = hJ;
            results(4).info = iJ;
            results(4).note = iJ.note;
        catch ME
            results(4).status = mapErrStatus(ME.identifier);
            results(4).note = ME.message;
        end
    end

    % --- PP 5: Lap Gauss-Seidel ---
    results(5).key = 'gaussseidel';
    results(5).name = 'Lặp Gauss-Seidel';
    if ~isSquare
        results(5).status = 'Chỉ hỗ trợ hệ vuông';
        results(5).note = sprintf('Hệ kích thước %dx%d không vuông.', m, n);
    else
        try
            [xGS, nGS, hGS, iGS] = LapGaussSeidel(A, b, x0, tol, maxIter);
            results(5).valid = true;
            results(5).converged = iGS.converged;
            if iGS.converged
                results(5).status = 'Hội tụ';
            elseif iGS.diverged
                results(5).status = 'Phân kỳ';
            else
                results(5).status = 'Chưa hội tụ';
            end
            results(5).x = xGS;
            results(5).nIter = nGS;
            results(5).resInf = iGS.resInf;
            results(5).errVsRef = computeErrRef(xGS, xRef);
            results(5).metricLabel = sprintf('ρ(B_GS) = %.4f', iGS.spectralRadius);
            results(5).history = hGS;
            results(5).info = iGS;
            results(5).note = iGS.note;
        catch ME
            results(5).status = mapErrStatus(ME.identifier);
            results(5).note = ME.message;
        end
    end

    Method      = {results.name}.';
    Status      = {results.status}.';
    Iterations  = [results.nIter].';
    ResidualInf = [results.resInf].';
    ErrVsRef    = [results.errVsRef].';
    Metric      = {results.metricLabel}.';
    Note        = {results.note}.';

    summaryTable = table(Method, Status, Iterations, ResidualInf, ErrVsRef, Metric, Note);

    details = struct( ...
        'm', m, ...
        'n', n, ...
        'isSquare', isSquare, ...
        'xRef', xRef, ...
        'refSource', refSource, ...
        'condA', condA, ...
        'rankA', infoGJ.rankA, ...
        'rankAb', infoGJ.rankAb, ...
        'gjStatus', infoGJ.status, ...
        'xPartGJ', xPartGJ, ...
        'nullBasisGJ', nullGJ, ...
        'infoGJ', infoGJ, ...
        'results', results, ...
        'note', sprintf('Đã đối chiếu 5 phương pháp trên hệ %dx%d (chuẩn: %s, rank(A)=%d).', ...
            m, n, refSource, infoGJ.rankA));
end

function e = computeErrRef(x, xRef)
    if isempty(x) || isempty(xRef) || numel(x) ~= numel(xRef) || ~all(isfinite(x))
        e = NaN;
    else
        e = norm(x(:) - xRef(:), inf);
    end
end

function st = mapErrStatus(errId)
    switch errId
        case 'PPT:SingularMatrix'
            st = 'Suy biến';
        case 'PPT:ZeroDiagonal'
            st = 'Đường chéo bằng 0';
        case 'PPT:NonSquareMatrix'
            st = 'Chỉ hỗ trợ hệ vuông';
        otherwise
            st = 'Không khả dụng';
    end
end

function restoreWarnings(w1, w2)
    warning(w1);
    warning(w2);
end
