function [c, n, history, info] = chiadoi(fx, a, b, saiso, maxIter)
% CHIADOI Tim nghiem gan dung phuong trinh f(x) = 0 bang phuong phap Chia doi.
%   [c, n, history, info] = chiadoi(fx, a, b, saiso, maxIter)
%   Tuan thu dung Giao trinh Thuc hanh PPT 2026 (Bai 3, tr. 22):
%   Dieu kien dung: |b - a| < saiso hoac f(c) == 0.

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
        error('PPT:NonFiniteValue', 'Hàm f(x) không xác định tại đầu mút a hoặc b.');
    end

    % Truong hop nghiem nam dung tai dau mut
    if fa == 0
        c = a0; n = 0;
        history = [0, a0, b0, c, 0, 0];
        info = buildInfo(a0, b0, c, 0, 0, 'Nghiệm chính xác nằm tại đầu mút a.');
        return;
    end
    if fb == 0
        c = b0; n = 0;
        history = [0, a0, b0, c, 0, 0];
        info = buildInfo(a0, b0, c, 0, 0, 'Nghiệm chính xác nằm tại đầu mút b.');
        return;
    end

    if fa * fb > 0
        error('PPT:NoSignChange', ...
            'Không thỏa điều kiện f(a)*f(b) <= 0 (f(a)=%.6g, f(b)=%.6g). Hãy chọn lại khoảng phân ly nghiệm.', ...
            fa, fb);
    end

    history = zeros(maxIter, 6); % [k, a, b, c, f(c), |b-a|]
    n = 0;
    aCur = a0;
    bCur = b0;
    c = (aCur + bCur) / 2;

    while n < maxIter
        n = n + 1;
        c = (aCur + bCur) / 2;
        fc = double(fx(c));
        if ~isfinite(fc)
            error('PPT:NonFiniteValue', 'Hàm f(x) không xác định tại x = %.6g ở bước %d.', c, n);
        end

        if fa * fc < 0
            bCur = c;
        elseif fc == 0
            err = 0;
            history(n, :) = [n, aCur, bCur, c, fc, err];
            history = history(1:n, :);
            info = buildInfo(a0, b0, c, fc, err, 'Tìm thấy nghiệm chính xác f(c) = 0.');
            return;
        else
            aCur = c;
            fa = fc;
        end

        err = abs(bCur - aCur);
        history(n, :) = [n, aCur, bCur, c, fc, err];

        if err < saiso
            break;
        end
    end

    history = history(1:n, :);
    fcFinal = double(fx(c));
    note = sprintf('Hội tụ sau %d bước lặp (|b - a| = %.3e < %.3e).', n, abs(bCur - aCur), saiso);
    if abs(bCur - aCur) >= saiso
        note = sprintf('Đạt số bước lặp tối đa (%d); độ dài khoảng còn %.3e.', maxIter, abs(bCur - aCur));
    end
    info = buildInfo(a0, b0, c, fcFinal, abs(bCur - aCur), note);
end

function info = buildInfo(a0, b0, root, fRoot, err, note)
    info = struct( ...
        'method', 'Chia đôi', ...
        'interval', [a0, b0], ...
        'root', root, ...
        'fRoot', fRoot, ...
        'error', err, ...
        'converged', isfinite(root), ...
        'note', note);
end
