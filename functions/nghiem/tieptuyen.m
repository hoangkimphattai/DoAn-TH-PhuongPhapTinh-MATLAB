function [x1, n, history, info] = tieptuyen(fx, a, b, saiso, maxIter)
% TIEPTUYEN Tim nghiem gan dung f(x) = 0 bang phuong phap Newton-Raphson (Tiep tuyen).
%   [x1, n, history, info] = tieptuyen(fx, a, b, saiso, maxIter)
%   Tuan thu Giao trinh Thuc hanh PPT 2026 (Bai 3, tr. 23):
%   - Chon x0 thoa dieu kien Fourier f(x0)*f''(x0) > 0; neu ca a va b khong thoa,
%     tu dong thu hep khoang bang vai buoc chia doi roi thu lai.
%   - Uu tien dao ham symbolic (neu co Toolbox) va tu dong fallback sang sai phan O(h^4).
%   - Dieu kien dung: |x_n - x_{n-1}| < saiso.

    if nargin < 5 || isempty(maxIter)
        maxIter = 500;
    end

    if ischar(fx) || isstring(fx)
        [fx, ~, symExpr] = parseFunctionInput(fx);
    else
        symExpr = [];
        if license('test', 'Symbolic_Toolbox') && exist('syms', 'file') > 0
            try
                xSym = sym('x');
                symExpr = fx(xSym);
            catch
                symExpr = [];
            end
        end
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
        error('PPT:NonFiniteValue', 'Hàm f(x) không xác định tại đầu mút a hoặc b.');
    end
    if fa == 0
        x1 = a0; n = 0; history = [0, a0, a0, 0, 0];
        info = buildNewtonInfo(a0, b0, a0, a0, 0, 0, 'symbolic/numeric', 'Nghiệm chính xác tại a.');
        return;
    end
    if fb == 0
        x1 = b0; n = 0; history = [0, b0, b0, 0, 0];
        info = buildNewtonInfo(a0, b0, b0, b0, 0, 0, 'symbolic/numeric', 'Nghiệm chính xác tại b.');
        return;
    end

    % Xay dung f'(x) va f''(x): uu tien symbolic, luon co fallback so thuan
    [df, d2f, derivMode] = buildDerivatives(fx, symExpr);

    % Chon x0 theo dieu kien Fourier f(x0)*f''(x0) > 0 (co fallback thu hep chia doi)
    [x0, fourierNote] = selectFourierStart(fx, df, d2f, a0, b0);

    % Vong lap Newton-Raphson: x_n = x_{n-1} - f(x_{n-1})/f'(x_{n-1})
    history = zeros(maxIter, 5); % [k, x_{k-1}, x_k, f(x_k), |x_k - x_{k-1}|]
    n = 0;
    xPrev = x0;
    x1 = x0;
    converged = false;
    err = inf;

    while n < maxIter
        n = n + 1;
        fVal = double(fx(xPrev));
        dfVal = double(df(xPrev));
        if ~isfinite(fVal) || ~isfinite(dfVal)
            error('PPT:NonFiniteValue', 'Giá trị f(x) hoặc f''(x) không xác định tại bước %d (x = %.6g).', n, xPrev);
        end
        if abs(dfVal) < 1e-14
            error('PPT:ZeroDerivative', ...
                'Đạo hàm f''(x) = 0 tại x = %.6g (bước %d), không thể tiếp tục phương pháp Tiếp tuyến.', xPrev, n);
        end

        x1 = xPrev - fVal / dfVal;
        if ~isfinite(x1) || ~isreal(x1) || abs(x1) > 1e12
            error('PPT:Diverged', 'Phương pháp Tiếp tuyến phân kỳ tại bước %d.', n);
        end

        err = abs(x1 - xPrev);
        fNext = double(fx(x1));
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
    note = sprintf('Hội tụ sau %d bước từ x₀ = %.5g (%s; đạo hàm: %s).', n, x0, fourierNote, derivMode);
    if x1 < a0 - 1e-9 || x1 > b0 + 1e-9
        note = [note ' Cảnh báo: nghiệm hội tụ nằm ngoài khoảng [a, b] ban đầu.'];
    end
    info = buildNewtonInfo(a0, b0, x0, x1, fRoot, err, derivMode, note);
end

function [df, d2f, mode] = buildDerivatives(fx, symExpr)
    mode = 'Sai phân O(h^4)';
    if ~isempty(symExpr)
        try
            xSym = sym('x');
            dfSym = diff(symExpr, xSym);
            d2fSym = diff(dfSym, xSym);
            dfCand = matlabFunction(dfSym, 'Vars', xSym);
            d2fCand = matlabFunction(d2fSym, 'Vars', xSym);
            df = @(x) evalScalarOrVec(dfCand, x);
            d2f = @(x) evalScalarOrVec(d2fCand, x);
            mode = 'Symbolic';
            return;
        catch
            % Fallback sang sai phan so
        end
    end
    h1 = 1e-5;
    h2 = 1e-4;
    df = @(x) (-double(fx(x + 2*h1)) + 8*double(fx(x + h1)) - 8*double(fx(x - h1)) + double(fx(x - 2*h1))) / (12 * h1);
    d2f = @(x) (double(fx(x + h2)) - 2*double(fx(x)) + double(fx(x - h2))) / (h2^2);
end

function y = evalScalarOrVec(h, x)
    y = double(h(x));
    if isscalar(y) && ~isscalar(x)
        y = repmat(y, size(x));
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

    % Neu f' hoac f'' doi dau (hoac f' gan 0) trong [a, b], thu hep khoang bang chia doi
    % cho den khi khoang con thoa day du dieu kien Fourier (neu f(a)*f(b) < 0)
    if fa * fb < 0
        lo = a; hi = b; flo = fa;
        for k = 1:10
            mid = (lo + hi) / 2;
            fmid = double(fx(mid));
            if ~isfinite(fmid)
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
        % Fallback sau thu hep: chon dau mut trong [lo, hi] thoa f*f'' > 0 hoac trung diem
        [ok, xCand, ~] = pickFourierEndpoint(fx, df, d2f, lo, hi);
        if ok
            x0 = xCand;
            fourierNote = 'chọn đầu mút thỏa f(x₀)f''''(x₀) > 0 sau thu hẹp chia đôi';
        else
            x0 = (lo + hi) / 2;
            fourierNote = 'cảnh báo: không thỏa Fourier chặt, dùng tâm khoảng sau thu hẹp chia đôi';
        end
        return;
    end

    % Truong hop f(a)*f(b) > 0 (nguoi dung nhap khoang chua chac doi dau)
    [ok, xCand, noteCand] = pickFourierEndpoint(fx, df, d2f, a, b);
    if ok
        x0 = xCand;
        fourierNote = noteCand;
        return;
    end

    cands = [a, (a + b)/2, b];
    bestScore = -inf;
    x0 = (a + b) / 2;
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
    if any(~isfinite(d1)) || any(~isfinite(d2))
        tf = false;
        return;
    end
    d1Max = max(abs(d1));
    d2Max = max(abs(d2));
    % f' khong doi dau va khong cham 0; f'' khong doi dau
    d1ConstSign = (all(d1 > 1e-6 * max(1, d1Max)) || all(d1 < -1e-6 * max(1, d1Max)));
    d2ConstSign = (all(d2 >= -1e-9 * max(1, d2Max)) && any(d2 > 1e-9)) || ...
                  (all(d2 <= 1e-9 * max(1, d2Max)) && any(d2 < -1e-9));
    tf = d1ConstSign && d2ConstSign;
end

function [ok, x0, note] = pickFourierEndpoint(fx, df, d2f, lo, hi)
    fa = double(fx(lo)); d2fa = double(d2f(lo)); dfa = double(df(lo));
    fb = double(fx(hi)); d2fb = double(d2f(hi)); dfb = double(df(hi));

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
        ok = false; x0 = (lo + hi) / 2; note = '';
    end
end

function info = buildNewtonInfo(a0, b0, x0, root, fRoot, err, derivMode, note)
    info = struct( ...
        'method', 'Tiếp tuyến (Newton)', ...
        'interval', [a0, b0], ...
        'x0', x0, ...
        'root', root, ...
        'fRoot', fRoot, ...
        'error', err, ...
        'derivMode', derivMode, ...
        'converged', isfinite(root), ...
        'note', note);
end
