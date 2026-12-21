function [xPart, nullBasis, info] = GiaiGaussJordan(A, b)
% GIAIGAUSSJORDAN Dua ma tran mo rong [A|b] ve dang bac thang rut gon RREF.
%   [xPart, nullBasis, info] = GiaiGaussJordan(A, b)
%   Ho tro ca he vuong n x n lan he chu nhat m x n.
%   Phan loai 3 truong hop: NGHIEM_DUY_NHAT, VO_NGHIEM, VO_SO_NGHIEM (tham so t / t_1..t_k).

    [A, b] = parseMatrixInput(A, b, true);
    [m, n] = size(A);

    Aug = [A, b];
    tol = max(m, n) * eps * max(1, norm(Aug, inf));

    pivotCols = [];
    swaps = 0;
    row = 1;

    for col = 1:n
        if row > m
            break;
        end
        [maxVal, relIdx] = max(abs(Aug(row:m, col)));
        pIdx = row + relIdx - 1;
        if ~isfinite(maxVal) || maxVal <= tol
            Aug(row:m, col) = 0;
            continue;
        end
        if pIdx ~= row
            Aug([row, pIdx], :) = Aug([pIdx, row], :);
            swaps = swaps + 1;
        end

        Aug(row, :) = Aug(row, :) / Aug(row, col);
        Aug(row, col) = 1;

        for r = 1:m
            if r ~= row && abs(Aug(r, col)) > 0
                Aug(r, :) = Aug(r, :) - Aug(r, col) * Aug(row, :);
                Aug(r, col) = 0;
            end
        end

        pivotCols(end + 1) = col; %#ok<AGROW>
        row = row + 1;
    end

    % Khu nhieu dau phay dong nho hon nguong tol
    Aug(abs(Aug) <= tol) = 0;

    rankA = numel(pivotCols);
    inconsistent = false;
    for r = (rankA + 1):m
        if abs(Aug(r, n + 1)) > tol
            inconsistent = true;
            break;
        end
    end

    freeCols = setdiff(1:n, pivotCols);
    nFree = numel(freeCols);
    if m == n
        condA = cond(A);
    else
        condA = NaN;
    end

    if inconsistent
        rankAb = rankA + 1;
        status = 'VO_NGHIEM';
        xPart = [];
        nullBasis = zeros(n, 0);
        resInf = NaN;
        resCheckT1 = NaN;
        paramFormula = {'Hệ vô nghiệm vì rank(A) < rank([A|b]).'};
        noteStr = sprintf('Hệ vô nghiệm: rank(A) = %d < rank([A|b]) = %d.', rankA, rankAb);
    else
        rankAb = rankA;
        xPart = zeros(n, 1);
        for i = 1:rankA
            xPart(pivotCols(i)) = Aug(i, n + 1);
        end
        nullBasis = zeros(n, nFree);
        for j = 1:nFree
            fc = freeCols(j);
            nullBasis(fc, j) = 1;
            for i = 1:rankA
                nullBasis(pivotCols(i), j) = -Aug(i, fc);
            end
        end

        resInf = norm(A * xPart - b, inf);
        if nFree == 0
            status = 'NGHIEM_DUY_NHAT';
            resCheckT1 = resInf;
            paramFormula = cell(n, 1);
            for i = 1:n
                paramFormula{i} = sprintf('x_%d = %s', i, fmtNum(xPart(i)));
            end
            noteStr = sprintf('Hệ có nghiệm duy nhất (rank(A) = rank([A|b]) = %d), ‖Ax - b‖∞ = %.3e.', rankA, resInf);
        else
            status = 'VO_SO_NGHIEM';
            xAtOnes = xPart + nullBasis * ones(nFree, 1);
            resCheckT1 = norm(A * xAtOnes - b, inf);
            paramFormula = buildParamFormulas(xPart, nullBasis);
            noteStr = sprintf('Hệ có vô số nghiệm (rank = %d < n = %d, %d tham số tự do); dư tại t=0: %.2e, tại t=1: %.2e.', ...
                rankA, n, nFree, resInf, resCheckT1);
        end
    end

    info = struct( ...
        'method', 'Gauss-Jordan (RREF)', ...
        'm', m, ...
        'n', n, ...
        'swaps', swaps, ...
        'tol', tol, ...
        'status', status, ...
        'rankA', rankA, ...
        'rankAb', rankAb, ...
        'pivotCols', pivotCols, ...
        'freeCols', freeCols, ...
        'nFree', nFree, ...
        'rrefAug', Aug, ...
        'paramFormula', {paramFormula}, ...
        'resInf', resInf, ...
        'resCheckT1', resCheckT1, ...
        'condA', condA, ...
        'note', noteStr);
end

function formulas = buildParamFormulas(xPart, nullBasis)
    [n, k] = size(nullBasis);
    paramNames = cell(1, k);
    if k == 1
        paramNames{1} = 't';
    else
        for j = 1:k
            paramNames{j} = sprintf('t_%d', j);
        end
    end

    formulas = cell(n, 1);
    for i = 1:n
        terms = {};
        c0 = xPart(i);
        if abs(c0) <= 1e-12
            c0 = 0;
        end
        if c0 ~= 0
            terms{end + 1} = fmtNum(c0); %#ok<AGROW>
        end
        for j = 1:k
            coef = nullBasis(i, j);
            if abs(coef) <= 1e-12
                continue;
            end
            pName = paramNames{j};
            absC = abs(coef);
            if abs(absC - 1) <= 1e-12
                magStr = pName;
            else
                magStr = sprintf('%s*%s', fmtNum(absC), pName);
            end
            if isempty(terms)
                if coef < 0
                    terms{end + 1} = ['-' magStr]; %#ok<AGROW>
                else
                    terms{end + 1} = magStr; %#ok<AGROW>
                end
            else
                if coef < 0
                    terms{end + 1} = [' - ' magStr]; %#ok<AGROW>
                else
                    terms{end + 1} = [' + ' magStr]; %#ok<AGROW>
                end
            end
        end
        if isempty(terms)
            rhsStr = '0';
        else
            rhsStr = strjoin(terms, '');
        end
        formulas{i} = sprintf('x_%d = %s', i, rhsStr);
    end
end

function s = fmtNum(v)
    if abs(v) <= 1e-12
        v = 0;
    end
    s = sprintf('%.6g', v);
    if strcmp(s, '-0')
        s = '0';
    end
end
