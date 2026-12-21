function [I, Rtable, info] = TichPhanRomberg(fx, a, b, tol, maxLevel)
% TICHPHANROMBERG Tinh tich phan xac dinh bang phuong phap Romberg (Hinh thang de quy + Richardson).
%   [I, Rtable, info] = TichPhanRomberg(fx, a, b, tol, maxLevel)
%   Ho tro can bang nhau (a == b) va can dao (a > b giu dung dau am).

    if nargin < 4 || isempty(tol)
        tol = 1e-8;
    end
    if nargin < 5 || isempty(maxLevel)
        maxLevel = 10;
    end
    if ischar(fx) || isstring(fx)
        fx = parseFunctionInput(fx, 'expr');
    end
    validateattributes(a, {'numeric'}, {'scalar', 'real', 'finite'});
    validateattributes(b, {'numeric'}, {'scalar', 'real', 'finite'});
    validateattributes(tol, {'numeric'}, {'scalar', 'real', 'positive', 'finite'});
    validateattributes(maxLevel, {'numeric'}, {'scalar', 'real', 'finite', 'integer', '>=', 2, '<=', 16});

    a = double(a);
    b = double(b);
    tol = double(tol);
    maxLevel = double(maxLevel);

    fa = double(fx(a));
    fb = double(fx(b));
    if ~isfinite(fa) || ~isreal(fa) || ~isfinite(fb) || ~isreal(fb)
        error('PPT:NonFiniteValue', 'Hàm f(x) không xác định tại cận a = %.5g hoặc b = %.5g.', a, b);
    end

    if a == b
        I = 0;
        Rtable = 0;
        info = struct('mode', 'Hàm số f(x)', 'methodLabel', 'Tích phân Romberg', ...
            'a', a, 'b', b, 'N', 1, 'h', 0, 'isUniform', true, ...
            'xNodes', a, 'yNodes', fa, 'exactI', 0, 'absErr', 0, 'relErrPct', 0, ...
            'level', 1, 'nEvals', 1, 'converged', true, 'estErr', 0, ...
            'note', 'Hai cận a = b nên tích phân bằng 0.');
        return;
    end

    Rtable = nan(maxLevel, maxLevel);
    Rtable(1, 1) = 0.5 * (b - a) * (fa + fb);
    kLast = 1;
    converged = false;
    estErr = inf;

    for k = 2:maxLevel
        nSub = 2 ^ (k - 1);
        hk = (b - a) / nSub;
        m = 2 ^ (k - 2);
        xMid = a + (2 * (1:m) - 1) * hk;
        yMid = double(fx(xMid));
        if any(~isfinite(yMid)) || ~isreal(yMid)
            error('PPT:NonFiniteValue', 'Hàm f(x) không xác định tại các nút chia Romberg tầng %d.', k);
        end

        Rtable(k, 1) = 0.5 * Rtable(k - 1, 1) + hk * sum(yMid);
        for j = 2:k
            factor = 4 ^ (j - 1);
            Rtable(k, j) = (factor * Rtable(k, j - 1) - Rtable(k - 1, j - 1)) / (factor - 1);
        end

        kLast = k;
        estErr = abs(Rtable(k, k) - Rtable(k - 1, k - 1));
        if estErr < tol
            converged = true;
            break;
        end
    end

    Rtable = Rtable(1:kLast, 1:kLast);
    I = Rtable(kLast, kLast);
    N = 2 ^ (kLast - 1);
    h = (b - a) / N;

    % Lay toi da 257 nut bieu dien de ve do thi muot ma
    nPlotNodes = min(N + 1, 257);
    xNodes = linspace(a, b, nPlotNodes);
    yNodes = double(fx(xNodes));

    exactI = NaN;
    try
        exactCand = integral(@(t) double(fx(t)), a, b, 'RelTol', 1e-11, 'AbsTol', 1e-13);
        if isfinite(exactCand) && isreal(exactCand)
            exactI = exactCand;
        end
    catch
    end

    absErr = NaN; relErrPct = NaN;
    if isfinite(exactI)
        absErr = abs(I - exactI);
        if abs(exactI) > 1e-12
            relErrPct = 100 * absErr / abs(exactI);
        end
    end

    if converged
        note = sprintf('Romberg hội tụ ở tầng %d (%d đoạn, %d điểm đánh giá, |ΔR| = %.2e).', ...
            kLast, N, N + 1, estErr);
    else
        note = sprintf('Romberg đạt tầng tối đa %d (%d đoạn, |ΔR| = %.2e).', kLast, N, estErr);
    end

    info = struct( ...
        'mode', 'Hàm số f(x)', ...
        'methodLabel', 'Tích phân Romberg', ...
        'a', a, ...
        'b', b, ...
        'N', N, ...
        'h', h, ...
        'isUniform', true, ...
        'xNodes', xNodes, ...
        'yNodes', yNodes, ...
        'exactI', exactI, ...
        'absErr', absErr, ...
        'relErrPct', relErrPct, ...
        'level', kLast, ...
        'nEvals', N + 1, ...
        'converged', converged, ...
        'estErr', estErr, ...
        'note', note);
end
