function [x1, n, history, info] = tieptuyen(fx, a, b, saiso, maxIter)
% TIEPTUYEN Tim nghiem gan dung f(x) = 0 bang phuong phap Newton-Raphson (Tiep tuyen).
%   [x1, n, history, info] = tieptuyen(fx, a, b, saiso, maxIter)
%   Tuan thu Giao trinh Thuc hanh PPT 2026 (Bai 3, tr. 23):
%   - Chon x0 thoa dieu kien Fourier f(x0)*f''(x0) > 0; neu ca a va b khong thoa,
%     tu dong thu hep khoang bang vai buoc chia doi roi thu lai.
%   - Chay 100% thuan so hoc (sai phan thich ung O(h^4)), khong phu thuoc syms.
%   - Dieu kien dung: |x_n - x_{n-1}| < saiso hoac f(x_n) == 0.

    if nargin < 5 || isempty(maxIter)
        maxIter = 500;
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
        error('PPT:NonFiniteValue', 'Hàm f(x) không xác định hoặc nhận giá trị phức tại đầu mút a hoặc b.');
    end
    if fa == 0
        x1 = a0; n = 0; history = [0, a0, a0, 0, 0];
        info = buildNewtonInfo(a0, b0, a0, a0, 0, 0, 'Sai phân thích ứng O(h⁴)', true, 'Nghiệm chính xác tại a.');
        return;
    end
    if fb == 0
        x1 = b0; n = 0; history = [0, b0, b0, 0, 0];
        info = buildNewtonInfo(a0, b0, b0, b0, 0, 0, 'Sai phân thích ứng O(h⁴)', true, 'Nghiệm chính xác tại b.');
        return;
    end

    % Dao ham thuan so thich ung ty le (khong dung Symbolic Toolbox)
    derivMode = 'Sai phân thích ứng O(h⁴)';
    df = @(x) safeFirstDeriv(fx, x);
    d2f = @(x) safeSecondDeriv(fx, x);

    % Chon x0 theo dieu kien Fourier f(x0)*f''(x0) > 0 (co fallback thu hep chia doi)
    [x0, fourierNote] = selectFourierStart(fx, df, d2f, a0, b0);

    % Neu diem khoi tao trung dung nghiem (vi du thu hep chia doi cham f(x0) == 0)
    fInit = double(fx(x0));
    if isfinite(fInit) && isreal(fInit) && fInit == 0
        x1 = x0; n = 1; history = [1, x0, x0, 0, 0];
        note = sprintf('Tìm thấy nghiệm chính xác tại x₀ = %.5g (%s; đạo hàm: %s).', x0, fourierNote, derivMode);
        info = buildNewtonInfo(a0, b0, x0, x1, 0, 0, derivMode, true, note);
        return;
    end

    % Vong lap Newton-Raphson: x_n = x_{n-1} - f(x_{n-1})/f'(x_{n-1})
    history = zeros(maxIter, 5); % [k, x_{k-1}, x_k, f(x_k), |x_k - x_{k-1}|]
    n = 0;
    xPrev = x0;
    x1 = x0;
    converged = false;
    err = inf;
    multiRootNote = '';

    while n < maxIter
        n = n + 1;
        fVal = double(fx(xPrev));
        dfVal = double(df(xPrev));
        if ~isfinite(fVal) || ~isreal(fVal) || ~isfinite(dfVal) || ~isreal(dfVal)
            error('PPT:NonFiniteValue', 'Giá trị f(x) hoặc f''(x) không xác định tại bước %d (x = %.6g).', n, xPrev);
        end
        if abs(dfVal) < 1e-14
            if abs(fVal) <= saiso
                x1 = xPrev;
                err = abs(fVal);
                history(n, :) = [n, xPrev, x1, fVal, err];
                converged = true;
                multiRootNote = ' Lưu ý: f''(x*) ≈ 0 (nghi ngờ nghiệm bội).';
                break;
            end
            error('PPT:ZeroDerivative', ...
                'Đạo hàm f''(x) = 0 tại x = %.6g (bước %d), không thể tiếp tục phương pháp Tiếp tuyến.', xPrev, n);
        end

        x1 = xPrev - fVal / dfVal;
        if ~isfinite(x1) || ~isreal(x1) || abs(x1) > 1e12
            error('PPT:Diverged', 'Phương pháp Tiếp tuyến phân kỳ tại bước %d.', n);
        end

        err = abs(x1 - xPrev);
        fNext = double(fx(x1));
        if ~isreal(fNext)
            error('PPT:NonFiniteValue', 'Hàm f(x) nhận giá trị phức tại x = %.6g (bước %d).', x1, n);
        end
        history(n, :) = [n, xPrev, x1, fNext, err];

        if err < saiso || fNext == 0
            converged = true;
            break;
        end
        xPrev = x1;
    end

    history = history(1:n, :);
    if ~converged
        error('PPT:MaxIterExceeded', ...
            'Phương pháp Tiếp tuyến không hội tụ sau %d bước (|x_n - x_{n-1}| = %.3e).', maxIter, err);
    end

    fRoot = double(fx(x1));
    note = sprintf('Hội tụ sau %d bước từ x₀ = %.5g (%s; đạo hàm: %s).%s', n, x0, fourierNote, derivMode, multiRootNote);
    if x1 < a0 - 1e-9 || x1 > b0 + 1e-9
        note = [note ' Cảnh báo: nghiệm hội tụ nằm ngoài khoảng [a, b] ban đầu.'];
    end
    info = buildNewtonInfo(a0, b0, x0, x1, fRoot, err, derivMode, converged, note);
end

function d1 = safeFirstDeriv(fx, x)
    h = (eps^(1/5)) * max(1, abs(x));
    fp2 = double(fx(x + 2*h)); fp1 = double(fx(x + h));
    fm1 = double(fx(x - h));   fm2 = double(fx(x - 2*h));
    if all(isfinite([fp2 fp1 fm1 fm2])) && all(isreal([fp2 fp1 fm1 fm2]))
        d1 = (-fp2 + 8*fp1 - 8*fm1 + fm2) / (12 * h);
        return;
    end
    % Fallback mot phia neu can bien mien xac dinh (vi du sqrt(x) tai x = 0)
    f0 = double(fx(x));
    if isfinite(f0) && isreal(f0) && isfinite(fp1) && isreal(fp1) && isfinite(fp2) && isreal(fp2)
        d1 = (-3*f0 + 4*fp1 - fp2) / (2 * h);
    elseif isfinite(f0) && isreal(f0) && isfinite(fm1) && isreal(fm1) && isfinite(fm2) && isreal(fm2)
        d1 = (fm2 - 4*fm1 + 3*f0) / (2 * h);
    else
        d1 = NaN;
    end
end

function d2 = safeSecondDeriv(fx, x)
    h = (eps^(1/4)) * max(1, abs(x));
    fp = double(fx(x + h)); f0 = double(fx(x)); fm = double(fx(x - h));
    if all(isfinite([fp f0 fm])) && all(isreal([fp f0 fm]))
        d2 = (fp - 2*f0 + fm) / (h^2);
        return;
    end
    fp2 = double(fx(x + 2*h));
    fm2 = double(fx(x - 2*h));
    if all(isfinite([f0 fp fp2])) && all(isreal([f0 fp fp2]))
        d2 = (f0 - 2*fp + fp2) / (h^2);
    elseif all(isfinite([f0 fm fm2])) && all(isreal([f0 fm fm2]))
        d2 = (fm2 - 2*fm + f0) / (h^2);
    else
        d2 = NaN;
    end
end

function [x0, fourierNote] = selectFourierStart(fx, df, d2f, a, b)
    fa = double(fx(a));
    fb = double(fx(b));

    % Kiem tra du dieu kien dinh ly Fourier: f'(x) va f''(x) giu nguyen dau tren [a, b]
    if isMonotoneConvex(df, d2f, a, b)
        [ok, xCand, noteCand] = pickFourierEndpoint(fx, df, d2f, a, b);
        if ok
            x0 = xCand;
            fourierNote = noteCand;
            return;
        end
    end

    % Thu hep khoang bang chia doi cho den khi khoang con thoa day du dieu kien Fourier
    if fa * fb < 0
        lo = a; hi = b; flo = fa;
        for k = 1:10
            mid = lo + (hi - lo) / 2;
            fmid = double(fx(mid));
            if ~isfinite(fmid) || ~isreal(fmid)
                break;
            end
            if fmid == 0
                x0 = mid;
                fourierNote = sprintf('thu hẹp chia đôi %d bước gặp đúng nghiệm', k);
                return;
            elseif flo * fmid < 0
                hi = mid;
            else
                lo = mid;
                flo = fmid;
            end

            if isMonotoneConvex(df, d2f, lo, hi)
                [ok, xCand, ~] = pickFourierEndpoint(fx, df, d2f, lo, hi);
                if ok
                    x0 = xCand;
                    fourierNote = sprintf('thu hẹp chia đôi %d bước về [%.4g, %.4g] để thỏa đầy đủ Fourier', k, lo, hi);
                    return;
                end
            end
        end
        [ok, xCand, ~] = pickFourierEndpoint(fx, df, d2f, lo, hi);
        if ok
            x0 = xCand;
            fourierNote = 'chọn đầu mút thỏa f(x₀)f''''(x₀) > 0 sau thu hẹp chia đôi';
        else
            x0 = lo + (hi - lo) / 2;
            fourierNote = 'cảnh báo: không thỏa Fourier chặt, dùng tâm khoảng sau thu hẹp chia đôi';
        end
        return;
    end

    % Truong hop f(a)*f(b) > 0
    [ok, xCand, noteCand] = pickFourierEndpoint(fx, df, d2f, a, b);
    if ok
        x0 = xCand;
        fourierNote = noteCand;
        return;
    end

    cands = [a, a + (b - a)/2, b];
    bestScore = -inf;
    x0 = a + (b - a) / 2;
    for k = 1:numel(cands)
        dVal = abs(double(df(cands(k))));
        if isfinite(dVal) && dVal > bestScore
            bestScore = dVal;
            x0 = cands(k);
        end
    end
    fourierNote = 'cảnh báo: không thỏa điều kiện Fourier tại a, b; chọn điểm có |f''(x)| lớn nhất';
end

function tf = isMonotoneConvex(df, d2f, lo, hi)
    xs = linspace(lo, hi, 17);
    d1 = arrayfun(@(t) double(df(t)), xs);
    d2 = arrayfun(@(t) double(d2f(t)), xs);
    if any(~isfinite(d1)) || any(~isfinite(d2)) || ~isreal(d1) || ~isreal(d2)
        tf = false;
        return;
    end
    d1Max = max(abs(d1));
    d2Max = max(abs(d2));
    d1ConstSign = (all(d1 > 1e-6 * max(1, d1Max)) || all(d1 < -1e-6 * max(1, d1Max)));
    % Chap nhan ca ham bac nhat (f'' == 0 tren toan khoang)
    if d2Max <= 1e-10 * max(1, d1Max)
        d2ConstSign = true;
    else
        d2ConstSign = (all(d2 >= -1e-9 * max(1, d2Max)) && any(d2 > 1e-9 * max(1, d2Max))) || ...
                      (all(d2 <= 1e-9 * max(1, d2Max)) && any(d2 < -1e-9 * max(1, d2Max)));
    end
    tf = d1ConstSign && d2ConstSign;
end

function [ok, x0, note] = pickFourierEndpoint(fx, df, d2f, lo, hi)
    fa = double(fx(lo)); d2fa = double(d2f(lo)); dfa = double(df(lo));
    fb = double(fx(hi)); d2fb = double(d2f(hi)); dfb = double(df(hi));

    % Truong hop ham tuyen tinh (f'' ~ 0): Newton hoi tu trong 1 buoc tu bat ky diem nao
    if isfinite(dfa) && abs(dfa) > 1e-12 && isfinite(d2fa) && isfinite(d2fb) && ...
            max(abs(d2fa), abs(d2fb)) <= 1e-10 * max(1, max(abs(dfa), abs(dfb)))
        ok = true;
        x0 = lo + (hi - lo) / 2;
        note = 'hàm tuyến tính (f'''' ≈ 0), chọn tâm khoảng [a, b]';
        return;
    end

    okA = isfinite(fa*d2fa) && (fa * d2fa > 0) && abs(dfa) > 1e-12;
    okB = isfinite(fb*d2fb) && (fb * d2fb > 0) && abs(dfb) > 1e-12;

    if okA && ~okB
        ok = true; x0 = lo; note = 'chọn x₀ = a theo điều kiện Fourier f(a)f''''(a) > 0';
    elseif okB && ~okA
        ok = true; x0 = hi; note = 'chọn x₀ = b theo điều kiện Fourier f(b)f''''(b) > 0';
    elseif okA && okB
        stepA = lo - fa / dfa;
        stepB = hi - fb / dfb;
        inA = (stepA >= lo && stepA <= hi);
        inB = (stepB >= lo && stepB <= hi);
        if inA && ~inB
            x0 = lo; note = 'chọn x₀ = a (Fourier thỏa và x₁ ∈ [a, b])';
        elseif inB && ~inA
            x0 = hi; note = 'chọn x₀ = b (Fourier thỏa và x₁ ∈ [a, b])';
        elseif abs(dfa) >= abs(dfb)
            x0 = lo; note = 'chọn x₀ = a theo điều kiện Fourier f(a)f''''(a) > 0';
        else
            x0 = hi; note = 'chọn x₀ = b theo điều kiện Fourier f(b)f''''(b) > 0';
        end
        ok = true;
    else
        ok = false; x0 = lo + (hi - lo) / 2; note = '';
    end
end

function info = buildNewtonInfo(a0, b0, x0, root, fRoot, err, derivMode, converged, note)
    info = struct( ...
        'method', 'Tiếp tuyến (Newton)', ...
        'interval', [a0, b0], ...
        'x0', x0, ...
        'root', root, ...
        'fRoot', fRoot, ...
        'error', err, ...
        'derivMode', derivMode, ...
        'converged', logical(converged), ...
        'note', note);
end
