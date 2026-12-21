function [c, n, history, info] = chiadoi(fx, a, b, saiso, maxIter)
% CHIADOI Tim nghiem gan dung phuong trinh f(x) = 0 bang phuong phap Chia doi.
%   [c, n, history, info] = chiadoi(fx, a, b, saiso, maxIter)
%   Tuan thu Giao trinh Thuc hanh PPT 2026 (Bai 3, tr. 22):
%   Dieu kien dung: |b - a| < saiso hoac f(c) == 0.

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

    % Truong hop nghiem nam dung tai dau mut
    if fa == 0
        c = a0; n = 0;
        history = [0, a0, b0, c, 0, 0];
        info = buildInfo(a0, b0, c, 0, 0, true, 'Nghiệm chính xác nằm tại đầu mút a.');
        return;
    end
    if fb == 0
        c = b0; n = 0;
        history = [0, a0, b0, c, 0, 0];
        info = buildInfo(a0, b0, c, 0, 0, true, 'Nghiệm chính xác nằm tại đầu mút b.');
        return;
    end

    if fa * fb > 0
        error('PPT:NoSignChange', ...
            'Không thỏa điều kiện f(a)*f(b) <= 0 (f(a)=%.6g, f(b)=%.6g). Hãy chọn lại khoảng phân ly nghiệm.', ...
            fa, fb);
    end

    history = zeros(maxIter, 6); % [k, a_k, b_k, c_k, f(c_k), |b_{k+1}-a_{k+1}|]
    n = 0;
    aCur = a0;
    bCur = b0;
    c = aCur + (bCur - aCur) / 2;
    converged = false;
    err = abs(bCur - aCur);

    while n < maxIter
        n = n + 1;
        aBefore = aCur;
        bBefore = bCur;
        c = aCur + (bCur - aCur) / 2;

        if c == aCur || c == bCur
            fc = double(fx(c));
            if ~isfinite(fc) || ~isreal(fc)
                error('PPT:NonFiniteValue', 'Hàm f(x) không xác định hoặc nhận giá trị phức tại x = %.6g (bước %d).', c, n);
            end
            err = abs(bCur - aCur);
            history(n, :) = [n, aBefore, bBefore, c, fc, err];
            converged = true;
            break;
        end

        fc = double(fx(c));
        if ~isfinite(fc) || ~isreal(fc)
            error('PPT:NonFiniteValue', 'Hàm f(x) không xác định hoặc nhận giá trị phức tại x = %.6g (bước %d).', c, n);
        end

        if fc == 0
            err = 0;
            history(n, :) = [n, aBefore, bBefore, c, fc, err];
            history = history(1:n, :);
            info = buildInfo(a0, b0, c, fc, err, true, 'Tìm thấy nghiệm chính xác f(c) = 0.');
            return;
        elseif fa * fc < 0
            bCur = c;
        else
            aCur = c;
            fa = fc;
        end

        err = abs(bCur - aCur);
        history(n, :) = [n, aBefore, bBefore, c, fc, err];

        if err < saiso
            converged = true;
            break;
        end
    end

    history = history(1:n, :);
    fcFinal = double(fx(c));
    if converged
        note = sprintf('Hội tụ sau %d bước lặp (|b - a| = %.3e < %.3e).', n, err, saiso);
    else
        note = sprintf('Chưa đạt sai số sau %d bước lặp tối đa; độ dài khoảng còn %.3e.', maxIter, err);
    end
    info = buildInfo(a0, b0, c, fcFinal, err, converged, note);
end

function info = buildInfo(a0, b0, root, fRoot, err, converged, note)
    info = struct( ...
        'method', 'Chia đôi', ...
        'interval', [a0, b0], ...
        'root', root, ...
        'fRoot', fRoot, ...
        'error', err, ...
        'converged', logical(converged), ...
        'note', note);
end
