function [dy, info] = DaoHamHamSo(fx, x0, h, method, order)
% DAOHAMHAMSO Tinh gan dung dao ham cap 1 cua ham so f(x) tai x0 voi buoc h.
%   [dy, info] = DaoHamHamSo(fx, x0, h, method, order)
%   method: 'tien' | 'lui' | 'trungtam'
%   order : 'Oh'   | 'Oh2'
%   Tuan thu bang he so Taylor trang 42-44 Giao trinh Thuc hanh PPT 2026.
%   Chay 100% thuan so hoc (tham chieu sai phan bac 4 thich ung).

    if ischar(fx) || isstring(fx)
        fx = parseFunctionInput(fx, 'expr');
    end
    validateattributes(x0, {'numeric'}, {'scalar', 'real', 'finite'});
    validateattributes(h, {'numeric'}, {'scalar', 'real', 'positive', 'finite'});

    x0 = double(x0);
    h = double(h);
    method = lower(strtrim(char(method)));
    order = lower(strtrim(char(order)));
    if ~any(strcmp(order, {'oh', 'oh2'}))
        error('PPT:InvalidOrder', 'Cấp sai số phải là O(h) hoặc O(h²).');
    end

    note = '';
    switch method
        case {'tien', 'forward'}
            methodLabel = 'Xấp xỉ tiến';
            if strcmp(order, 'oh')
                dy = (double(fx(x0 + h)) - double(fx(x0))) / h;
                orderLabel = 'O(h)';
                formulaStr = 'f''(x₀) ≈ [f(x₀ + h) - f(x₀)] / h';
            else
                dy = (-3*double(fx(x0)) + 4*double(fx(x0 + h)) - double(fx(x0 + 2*h))) / (2 * h);
                orderLabel = 'O(h²)';
                formulaStr = 'f''(x₀) ≈ [-3f(x₀) + 4f(x₀ + h) - f(x₀ + 2h)] / (2h)';
            end

        case {'lui', 'backward'}
            methodLabel = 'Xấp xỉ lùi';
            if strcmp(order, 'oh')
                dy = (double(fx(x0)) - double(fx(x0 - h))) / h;
                orderLabel = 'O(h)';
                formulaStr = 'f''(x₀) ≈ [f(x₀) - f(x₀ - h)] / h';
            else
                dy = (double(fx(x0 - 2*h)) - 4*double(fx(x0 - h)) + 3*double(fx(x0))) / (2 * h);
                orderLabel = 'O(h²)';
                formulaStr = 'f''(x₀) ≈ [f(x₀ - 2h) - 4f(x₀ - h) + 3f(x₀)] / (2h)';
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

    y0 = double(fx(x0));
    if ~isfinite(dy) || ~isreal(dy) || ~isfinite(y0) || ~isreal(y0)
        error('PPT:NonFiniteValue', 'Hàm số không xác định hoặc nhận giá trị phức quanh điểm x₀ = %.6g với bước h = %.6g.', x0, h);
    end
    if h < 1e-10 * max(1, abs(x0))
        note = strtrim([note ' Cảnh báo: bước h quá nhỏ, sai số làm tròn dấu phẩy động có thể lấn át.']);
    end

    [exactDy, exactSource] = computeReferenceDerivative(fx, x0);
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

function [exactDy, source] = computeReferenceDerivative(fx, x0)
    exactDy = NaN;
    source = 'Sai phân bậc 4 O(h⁴)';
    hr = (eps^(1/5)) * max(1, abs(x0));
    fp2 = double(fx(x0 + 2*hr)); fp1 = double(fx(x0 + hr));
    fm1 = double(fx(x0 - hr));   fm2 = double(fx(x0 - 2*hr));
    if all(isfinite([fp2 fp1 fm1 fm2])) && all(isreal([fp2 fp1 fm1 fm2]))
        exactDy = (-fp2 + 8*fp1 - 8*fm1 + fm2) / (12 * hr);
        return;
    end
    % Fallback mot phia neu x0 o sat bien mien xac dinh
    f0 = double(fx(x0));
    if all(isfinite([f0 fp1 fp2])) && all(isreal([f0 fp1 fp2]))
        exactDy = (-3*f0 + 4*fp1 - fp2) / (2 * hr);
        source = 'Sai phân tiến O(h²) tại biên';
    elseif all(isfinite([f0 fm1 fm2])) && all(isreal([f0 fm1 fm2]))
        exactDy = (fm2 - 4*fm1 + 3*f0) / (2 * hr);
        source = 'Sai phân lùi O(h²) tại biên';
    end
end
