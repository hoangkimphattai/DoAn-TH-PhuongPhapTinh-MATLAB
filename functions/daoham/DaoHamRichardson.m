function [dy, Rtable, info] = DaoHamRichardson(fx, x0, h, maxLevel, tol)
% DAOHAMRICHARDSON Ngoai suy Richardson cho dao ham cap 1 f'(x0) tu sai phan trung tam.
%   [dy, Rtable, info] = DaoHamRichardson(fx, x0, h, maxLevel, tol)
%   Tang bac chinh xac O(h^2) -> O(h^4) -> O(h^6) -> O(h^8)..., tu dung khi dat tol
%   hoac khi nhieu lam tron dau phay dong bat dau tang.

    if nargin < 4 || isempty(maxLevel)
        maxLevel = 5;
    end
    if nargin < 5 || isempty(tol)
        tol = 1e-10;
    end
    if ischar(fx) || isstring(fx)
        fx = parseFunctionInput(fx, 'expr');
    end
    validateattributes(x0, {'numeric'}, {'scalar', 'real', 'finite'});
    validateattributes(h, {'numeric'}, {'scalar', 'real', 'positive', 'finite'});
    validateattributes(maxLevel, {'numeric'}, {'scalar', 'real', 'finite', 'integer', '>=', 2, '<=', 8});
    validateattributes(tol, {'numeric'}, {'scalar', 'real', 'positive', 'finite'});

    x0 = double(x0);
    h = double(h);
    maxLevel = double(maxLevel);
    tol = double(tol);

    y0 = double(fx(x0));
    if ~isfinite(y0) || ~isreal(y0)
        error('PPT:NonFiniteValue', 'Hàm f(x) không xác định tại x₀ = %.6g.', x0);
    end

    Rtable = nan(maxLevel, maxLevel);
    bestVal = NaN;
    bestErr = inf;
    bestLevel = 1;
    kLast = 1;
    converged = false;
    stoppedByRoundoff = false;

    for k = 1:maxLevel
        hk = h / (2 ^ (k - 1));
        fp = double(fx(x0 + hk));
        fm = double(fx(x0 - hk));
        if ~isfinite(fp) || ~isreal(fp) || ~isfinite(fm) || ~isreal(fm)
            if k == 1
                error('PPT:NonFiniteValue', 'Hàm f(x) không xác định quanh x₀ = %.6g với bước h = %.6g.', x0, h);
            end
            break;
        end

        Rtable(k, 1) = (fp - fm) / (2 * hk);
        for j = 2:k
            factor = 4 ^ (j - 1);
            Rtable(k, j) = (factor * Rtable(k, j - 1) - Rtable(k - 1, j - 1)) / (factor - 1);
        end
        kLast = k;

        if k == 1
            bestVal = Rtable(1, 1);
            bestLevel = 1;
        else
            errK = abs(Rtable(k, k) - Rtable(k - 1, k - 1));
            if errK <= bestErr
                bestErr = errK;
                bestVal = Rtable(k, k);
                bestLevel = k;
            end
            if errK <= tol
                converged = true;
                break;
            end
            if k >= 3 && errK > 2 * bestErr
                stoppedByRoundoff = true;
                break;
            end
        end
    end

    Rtable = Rtable(1:kLast, 1:kLast);
    dy = bestVal;

    [exactDy, exactSource] = computeRefDeriv(fx, x0);
    absErr = NaN;
    relErrPct = NaN;
    if isfinite(exactDy)
        absErr = abs(dy - exactDy);
        if abs(exactDy) > 1e-12
            relErrPct = 100 * absErr / abs(exactDy);
        end
    end

    orderLabel = sprintf('O(h^%d)', 2 * bestLevel);
    warningMsg = '';
    if stoppedByRoundoff
        note = sprintf('Dừng sớm ở tầng %d (chọn tầng %d đạt %s) trước khi sai số làm tròn tăng.', ...
            kLast, bestLevel, orderLabel);
        warningMsg = 'Bước h chia nhỏ chạm ngưỡng nhiễu dấu phẩy động; đã giữ giá trị tầng tối ưu nhất.';
    elseif converged
        note = sprintf('Richardson hội tụ tại tầng %d (%s, sai lệch ước lượng %.2e).', ...
            bestLevel, orderLabel, bestErr);
    else
        note = sprintf('Richardson hoàn tất %d tầng (%s, sai lệch ước lượng %.2e).', ...
            bestLevel, orderLabel, bestErr);
    end

    info = struct( ...
        'mode', 'Hàm số f(x)', ...
        'methodLabel', 'Ngoại suy Richardson', ...
        'orderLabel', orderLabel, ...
        'formulaStr', 'D(k,j) = [4^(j-1)·D(k,j-1) - D(k-1,j-1)] / (4^(j-1) - 1)', ...
        'x0', x0, ...
        'y0', y0, ...
        'h', h, ...
        'level', bestLevel, ...
        'estErr', bestErr, ...
        'converged', converged, ...
        'stoppedByRoundoff', stoppedByRoundoff, ...
        'exactDy', exactDy, ...
        'exactSource', exactSource, ...
        'absErr', absErr, ...
        'relErrPct', relErrPct, ...
        'note', note, ...
        'warningMsg', warningMsg);
end

function [exactDy, source] = computeRefDeriv(fx, x0)
    exactDy = NaN;
    source = 'Sai phân bậc 4 O(h⁴)';
    hr = (eps ^ (1/5)) * max(1, abs(x0));
    fp2 = double(fx(x0 + 2*hr)); fp1 = double(fx(x0 + hr));
    fm1 = double(fx(x0 - hr));   fm2 = double(fx(x0 - 2*hr));
    if all(isfinite([fp2 fp1 fm1 fm2])) && all(isreal([fp2 fp1 fm1 fm2]))
        exactDy = (-fp2 + 8*fp1 - 8*fm1 + fm2) / (12 * hr);
    end
end
