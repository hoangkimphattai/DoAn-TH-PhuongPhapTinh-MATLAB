function [I, info] = TichPhanHinhThang(fx, a, b, N)
% TICHPHANHINHTHANG Tinh tich phan xac dinh tu ham so f(x) bang cong thuc Hinh thang.
%   [I, info] = TichPhanHinhThang(fx, a, b, N)
%   Tuan thu Lab7 Giao trinh PPT 2026 (tieu chi #22): h = (b - a) / N.

    if ischar(fx) || isstring(fx)
        fx = parseFunctionInput(fx);
    end
    validateattributes(a, {'numeric'}, {'scalar', 'real', 'finite'});
    validateattributes(b, {'numeric'}, {'scalar', 'real', 'finite'});
    validateattributes(N, {'numeric'}, {'scalar', 'real', 'finite', 'positive', 'integer'});

    a = double(a); b = double(b); N = double(N);
    if N > 1e6
        error('PPT:TooManyIntervals', 'Số đoạn chia N (%d) vượt quá giới hạn 1.000.000 để tránh tràn bộ nhớ.', N);
    end
    if a == b
        yA = double(fx(a));
        if ~isfinite(yA) || ~isreal(yA)
            error('PPT:NonFiniteValue', 'Hàm f(x) không xác định tại cận a = %.5g.', a);
        end
        I = 0;
        info = struct('mode', 'Hàm số f(x)', 'methodLabel', 'Hình thang', ...
            'a', a, 'b', b, 'N', N, 'h', 0, 'isUniform', true, ...
            'xNodes', a, 'yNodes', yA, 'exactI', 0, 'absErr', 0, 'relErrPct', 0, ...
            'note', 'Hai cận a = b nên tích phân bằng 0.');
        return;
    end

    h = (b - a) / N;
    xNodes = linspace(a, b, N + 1);
    yNodes = double(fx(xNodes));
    if any(~isfinite(yNodes)) || ~isreal(yNodes)
        error('PPT:NonFiniteValue', 'Hàm f(x) không xác định tại một hoặc nhiều nút chia trên [a, b].');
    end

    if N == 1
        I = (h / 2) * (yNodes(1) + yNodes(2));
    else
        I = (h / 2) * (yNodes(1) + yNodes(end) + 2 * sum(yNodes(2:end-1)));
    end

    exactI = NaN; absErr = NaN; relErrPct = NaN;
    try
        exactCand = integral(@(t) double(fx(t)), a, b, 'RelTol', 1e-10, 'AbsTol', 1e-12);
        if isfinite(exactCand) && isreal(exactCand)
            exactI = exactCand;
            absErr = abs(I - exactI);
            if abs(exactI) > 1e-12
                relErrPct = 100 * absErr / abs(exactI);
            end
        end
    catch
    end

    info = struct( ...
        'mode', 'Hàm số f(x)', ...
        'methodLabel', 'Hình thang', ...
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
        'note', sprintf('Công thức Hình thang trên [%.5g, %.5g] với N = %d đoạn (h = %.5g).', a, b, N, h));
end
