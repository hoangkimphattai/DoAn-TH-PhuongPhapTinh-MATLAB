function [c, n, history, info] = daycung(fx, a, b, saiso, maxIter)
% DAYCUNG Tim nghiem gan dung f(x) = 0 bang phuong phap Day cung (Regula Falsi).
%   [c, n, history, info] = daycung(fx, a, b, saiso, maxIter)
%   Tuan thu Giao trinh Thuc hanh PPT 2026 (Bai 3, tr. 23-24):
%   c = (a*f(b) - b*f(a)) / (f(b) - f(a)), dung khi |c_n - c_{n-1}| < saiso.

    if nargin < 5 || isempty(maxIter)
        maxIter = 500;
    end

    if ischar(fx) || isstring(fx)
        fx = parseFunctionInput(fx);
    end
    validateattributes(a, {'numeric'}, {'scalar', 'real', 'finite'});
    validateattributes(b, {'numeric'}, {'scalar', 'real', 'finite'});
    validateattributes(saiso, {'numeric'}, {'scalar', 'real', 'positive', 'finite'});
    if a >= b
        error('PPT:InvalidInterval', 'Khoảng phân ly nghiệm [a, b] phải thỏa a < b.');
    end

    a0 = double(a);
    b0 = double(b);
    fa = double(fx(a0));
    fb = double(fx(b0));
    if ~isfinite(fa) || ~isfinite(fb)
        error('PPT:NonFiniteValue', 'Hàm f(x) không xác định tại a hoặc b.');
    end

    if fa == 0
        c = a0; n = 0; history = [0, a0, b0, c, 0, 0];
        info = buildChordInfo(a0, b0, c, 0, 0, 'Nghiệm chính xác tại a.');
        return;
    end
    if fb == 0
        c = b0; n = 0; history = [0, a0, b0, c, 0, 0];
        info = buildChordInfo(a0, b0, c, 0, 0, 'Nghiệm chính xác tại b.');
        return;
    end
    if fa * fb > 0
        error('PPT:NoSignChange', ...
            'Không thỏa điều kiện f(a)*f(b) <= 0 (f(a)=%.6g, f(b)=%.6g).', fa, fb);
    end

    history = zeros(maxIter, 6); % [k, a, b, c, f(c), |c_k - c_{k-1}|]
    aCur = a0; bCur = b0;
    faCur = fa; fbCur = fb;
    cPrev = NaN;
    n = 0;
    c = a0;
    err = inf;

    while n < maxIter
        n = n + 1;
        denom = fbCur - faCur;
        if abs(denom) < 1e-15
            break;
        end
        c = (aCur * fbCur - bCur * faCur) / denom;
        fc = double(fx(c));
        if ~isfinite(fc)
            error('PPT:NonFiniteValue', 'Hàm f(x) không xác định tại bước %d (x = %.6g).', n, c);
        end

        if isnan(cPrev)
            err = abs(bCur - aCur);
        else
            err = abs(c - cPrev);
        end
        history(n, :) = [n, aCur, bCur, c, fc, err];

        if fc == 0 || (~isnan(cPrev) && err < saiso)
            break;
        end

        if faCur * fc < 0
            bCur = c;
            fbCur = fc;
        else
            aCur = c;
            faCur = fc;
        end
        cPrev = c;
    end

    history = history(1:n, :);
    fRoot = double(fx(c));
    note = sprintf('Hội tụ sau %d bước lặp (|c_n - c_{n-1}| = %.3e).', n, err);
    if n >= maxIter && err >= saiso && abs(fRoot) > saiso
        note = sprintf('Đạt số bước lặp tối đa (%d); sai số bước cuối %.3e.', maxIter, err);
    end
    info = buildChordInfo(a0, b0, c, fRoot, err, note);
end

function info = buildChordInfo(a0, b0, root, fRoot, err, note)
    info = struct( ...
        'method', 'Dây cung', ...
        'interval', [a0, b0], ...
        'root', root, ...
        'fRoot', fRoot, ...
        'error', err, ...
        'converged', isfinite(root), ...
        'note', note);
end
