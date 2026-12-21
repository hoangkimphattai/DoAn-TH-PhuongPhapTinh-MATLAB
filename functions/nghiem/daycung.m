function [c, n, history, info] = daycung(fx, a, b, saiso, maxIter, mode)
% DAYCUNG Tim nghiem gan dung f(x) = 0 bang phuong phap Day cung (Regula Falsi).
%   [c, n, history, info] = daycung(fx, a, b, saiso, maxIter)
%   [c, n, history, info] = daycung(fx, a, b, saiso, maxIter, mode)
%   mode: 'standard' (mac dinh, dung Giao trinh PPT tr. 23-24)
%         'illinois' (bien the Illinois chia doi f cua dau mut bi ket -> hoi tu sieu tuyen tinh)

    if nargin < 5 || isempty(maxIter)
        maxIter = 500;
    end
    if nargin < 6 || isempty(mode)
        mode = 'standard';
    end
    mode = lower(strtrim(char(mode)));
    if ~any(strcmp(mode, {'standard', 'illinois'}))
        error('PPT:InvalidMode', 'Chế độ daycung phải là ''standard'' hoặc ''illinois''.');
    end
    useIllinois = strcmp(mode, 'illinois');
    if useIllinois
        methodLabel = 'Dây cung (Illinois)';
    else
        methodLabel = 'Dây cung';
    end

    if ischar(fx) || isstring(fx)
        fx = parseFunctionInput(fx, 'expr');
    end
    validateattributes(a, {'numeric'}, {'scalar', 'real', 'finite'});
    validateattributes(b, {'numeric'}, {'scalar', 'real', 'finite'});
    validateattributes(saiso, {'numeric'}, {'scalar', 'real', 'positive', 'finite'});
    validateattributes(maxIter, {'numeric'}, {'scalar', 'real', 'finite', 'positive', 'integer'});
    if a >= b
        error('PPT:InvalidInterval', 'Khoảng phân ly nghiệm [a, b] phải thỏa a < b.');
    end

    a0 = double(a);
    b0 = double(b);
    fa = double(fx(a0));
    fb = double(fx(b0));
    if ~isfinite(fa) || ~isreal(fa) || ~isfinite(fb) || ~isreal(fb)
        error('PPT:NonFiniteValue', 'Hàm f(x) không xác định hoặc nhận giá trị phức tại a hoặc b.');
    end

    if fa == 0
        c = a0; n = 0; history = [0, a0, b0, c, 0, 0];
        info = buildChordInfo(methodLabel, a0, b0, c, 0, 0, true, 'Nghiệm chính xác tại a.');
        return;
    end
    if fb == 0
        c = b0; n = 0; history = [0, a0, b0, c, 0, 0];
        info = buildChordInfo(methodLabel, a0, b0, c, 0, 0, true, 'Nghiệm chính xác tại b.');
        return;
    end
    if fa * fb > 0
        error('PPT:NoSignChange', ...
            'Không thỏa điều kiện f(a)*f(b) <= 0 (f(a)=%.6g, f(b)=%.6g).', fa, fb);
    end

    history = zeros(maxIter, 6); % [k, a_k, b_k, c_k, f(c_k), |c_k - c_{k-1}|]
    aCur = a0; bCur = b0;
    faCur = fa; fbCur = fb;
    cPrev = NaN;
    n = 0;
    c = a0;
    err = inf;
    converged = false;
    stuckA = 0;
    stuckB = 0;
    fScale = max(abs(fa), abs(fb));

    while n < maxIter
        denom = fbCur - faCur;
        if abs(denom) <= 10 * eps * max(1, max(abs(faCur), abs(fbCur)))
            break;
        end

        % Cong thuc on dinh tranh khu so (tuong duong (a*fb - b*fa)/(fb - fa))
        cNext = bCur - fbCur * (bCur - aCur) / denom;
        if ~isfinite(cNext) || cNext < aCur || cNext > bCur
            cNext = aCur + (bCur - aCur) / 2;
        end
        c = cNext;

        fc = double(fx(c));
        if ~isfinite(fc) || ~isreal(fc)
            error('PPT:NonFiniteValue', 'Hàm f(x) không xác định hoặc nhận giá trị phức tại bước %d (x = %.6g).', n + 1, c);
        end

        n = n + 1;
        if isnan(cPrev)
            err = abs(bCur - aCur);
        else
            err = abs(c - cPrev);
        end
        history(n, :) = [n, aCur, bCur, c, fc, err];

        if fc == 0 || (~isnan(cPrev) && err < saiso)
            converged = true;
            break;
        end

        if faCur * fc < 0
            bCur = c;
            fbCur = fc;
            stuckA = stuckA + 1;
            stuckB = 0;
            if useIllinois && stuckA >= 2
                faCur = 0.5 * faCur;
            end
        else
            aCur = c;
            faCur = fc;
            stuckB = stuckB + 1;
            stuckA = 0;
            if useIllinois && stuckB >= 2
                fbCur = 0.5 * fbCur;
            end
        end
        cPrev = c;
    end

    history = history(1:n, :);
    fRoot = double(fx(c));
    if converged
        note = sprintf('Hội tụ sau %d bước lặp (|c_n - c_{n-1}| = %.3e).', n, err);
        if ~useIllinois && max(stuckA, stuckB) >= 5 && abs(fRoot) > max(1e-2 * fScale, 100 * saiso)
            note = [note sprintf(' Cảnh báo: một đầu mút bị kẹt (%d bước) khiến |f(c)| còn lớn (%.2e); nên thử Dây cung (Illinois).', ...
                max(stuckA, stuckB), abs(fRoot))];
        end
    else
        note = sprintf('Chưa hội tụ sau %d bước lặp (sai số bước cuối %.3e).', n, err);
    end
    info = buildChordInfo(methodLabel, a0, b0, c, fRoot, err, converged, note);
end

function info = buildChordInfo(methodLabel, a0, b0, root, fRoot, err, converged, note)
    info = struct( ...
        'method', methodLabel, ...
        'interval', [a0, b0], ...
        'root', root, ...
        'fRoot', fRoot, ...
        'error', err, ...
        'converged', logical(converged), ...
        'note', note);
end
