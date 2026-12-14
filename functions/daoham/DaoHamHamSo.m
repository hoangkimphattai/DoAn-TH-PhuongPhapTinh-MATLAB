function [dy, info] = DaoHamHamSo(fx, x0, h, method, order)
% DAOHAMHAMSO Tinh gan dung dao ham cap 1 cua ham so f(x) tai x0 voi buoc h.
%   [dy, info] = DaoHamHamSo(fx, x0, h, method, order)
%   method: 'tien' | 'lui' | 'trungtam'
%   order : 'Oh'   | 'Oh2'
%   Tuan thu bang he so Taylor trang 42-44 Giao trinh Thuc hanh PPT 2026.

    if ischar(fx) || isstring(fx)
        [fx, ~, symExpr] = parseFunctionInput(fx);
    else
        symExpr = [];
    end
    validateattributes(x0, {'numeric'}, {'scalar', 'real', 'finite'});
    validateattributes(h, {'numeric'}, {'scalar', 'real', 'positive', 'finite'});

    x0 = double(x0);
    h = double(h);
    method = lower(strtrim(char(method)));
    order = lower(strtrim(char(order)));

    note = '';
    switch method
        case {'tien', 'forward'}
            methodLabel = 'Xấp xỉ tiến';
            if strcmp(order, 'oh')
                dy = (double(fx(x0 + h)) - double(fx(x0))) / h;
                orderLabel = 'O(h)';
                formulaStr = 'f''(x₀) ≈ [f(x₀ + h) - f(x₀)] / h';
            elseif strcmp(order, 'oh2')
                dy = (-3*double(fx(x0)) + 4*double(fx(x0 + h)) - double(fx(x0 + 2*h))) / (2 * h);
                orderLabel = 'O(h²)';
                formulaStr = 'f''(x₀) ≈ [-3f(x₀) + 4f(x₀ + h) - f(x₀ + 2h)] / (2h)';
            else
                error('PPT:InvalidOrder', 'Cấp sai số phải là O(h) hoặc O(h²).');
            end

        case {'lui', 'backward'}
            methodLabel = 'Xấp xỉ lùi';
            if strcmp(order, 'oh')
                dy = (double(fx(x0)) - double(fx(x0 - h))) / h;
                orderLabel = 'O(h)';
                formulaStr = 'f''(x₀) ≈ [f(x₀) - f(x₀ - h)] / h';
            elseif strcmp(order, 'oh2')
                dy = (double(fx(x0 - 2*h)) - 4*double(fx(x0 - h)) + 3*double(fx(x0))) / (2 * h);
                orderLabel = 'O(h²)';
                formulaStr = 'f''(x₀) ≈ [f(x₀ - 2h) - 4f(x₀ - h) + 3f(x₀)] / (2h)';
            else
                error('PPT:InvalidOrder', 'Cấp sai số phải là O(h) hoặc O(h²).');
            end

        case {'trungtam', 'central'}
            methodLabel = 'Xấp xỉ trung tâm';
            dy = (double(fx(x0 + h)) - double(fx(x0 - h))) / (2 * h);
            orderLabel = 'O(h²)';
            formulaStr = 'f''(x₀) ≈ [f(x₀ + h) - f(x₀ - h)] / (2h)';
            if strcmp(order, 'oh')
                note = 'Xấp xỉ trung tâm tự triệt tiêu số hạng bậc 1 nên mặc định đạt bậc sai số O(h²).';
            end

        otherwise
            error('PPT:InvalidMethod', 'Phương pháp đạo hàm phải là tiến, lùi hoặc trung tâm.');
    end

    if ~isfinite(dy) || ~isreal(dy)
        error('PPT:NonFiniteValue', 'Hàm số không xác định quanh điểm x₀ = %.6g với bước h = %.6g.', x0, h);
    end

    y0 = double(fx(x0));
    [exactDy, exactSource] = computeReferenceDerivative(fx, symExpr, x0);
    absErr = abs(dy - exactDy);
    if isfinite(exactDy) && abs(exactDy) > 1e-12
        relErrPct = 100 * absErr / abs(exactDy);
    else
        relErrPct = NaN;
    end

    info = struct( ...
        'mode', 'Hàm số f(x)', ...
        'methodLabel', methodLabel, ...
        'orderLabel', orderLabel, ...
        'formulaStr', formulaStr, ...
        'x0', x0, ...
        'y0', y0, ...
        'h', h, ...
        'exactDy', exactDy, ...
        'exactSource', exactSource, ...
        'absErr', absErr, ...
        'relErrPct', relErrPct, ...
        'note', note);
end

function [exactDy, source] = computeReferenceDerivative(fx, symExpr, x0)
    exactDy = NaN;
    source = 'Sai phân bậc 4 O(h⁴)';
    if ~isempty(symExpr)
        try
            xSym = sym('x');
            dfSym = diff(symExpr, xSym);
            val = double(subs(dfSym, xSym, x0));
            if isfinite(val) && isreal(val)
                exactDy = val;
                source = 'Đạo hàm giải tích (Symbolic)';
                return;
            end
        catch
            % Fallback sai phan O(h^4)
        end
    end
    hr = max(1e-6, abs(x0) * 1e-5);
    val = (-double(fx(x0 + 2*hr)) + 8*double(fx(x0 + hr)) - 8*double(fx(x0 - hr)) + double(fx(x0 - 2*hr))) / (12 * hr);
    if isfinite(val) && isreal(val)
        exactDy = val;
    end
end
