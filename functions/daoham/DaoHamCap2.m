function [d2y, info] = DaoHamCap2(varargin)
% DAOHAMCAP2 Tinh gan dung dao ham cap 2 f''(x0) o ca che do ham so va du lieu (x, y).
%   Che do ham so : [d2y, info] = DaoHamCap2(fx, x0, h, method, order)
%   Che do du lieu: [d2y, info] = DaoHamCap2(x, y, x0, method, order)
%   method: 'tien' | 'lui' | 'trungtam' (mac dinh 'trungtam')
%   order : 'Oh' | 'Oh2' | 'Oh4' (trung tam ho tro Oh2, Oh4; tien/lui ho tro Oh, Oh2)

    if nargin < 3 || nargin > 5
        error('PPT:InvalidArgs', 'Cú pháp: DaoHamCap2(fx, x0, h[, method, order]) hoặc DaoHamCap2(x, y, x0[, method, order]).');
    end

    arg1 = varargin{1};
    arg2 = varargin{2};
    isFuncMode = isa(arg1, 'function_handle') || ...
        ((ischar(arg1) || isstring(arg1)) && isnumeric(arg2) && isscalar(arg2));

    if nargin >= 4 && ~isempty(varargin{4})
        method = lower(strtrim(char(varargin{4})));
    else
        method = 'trungtam';
    end
    if nargin >= 5 && ~isempty(varargin{5})
        order = lower(strtrim(char(varargin{5})));
    else
        order = 'oh2';
    end
    if ~any(strcmp(order, {'oh', 'oh2', 'oh4'}))
        error('PPT:InvalidOrder', 'Bậc sai số phải là O(h), O(h²) hoặc O(h⁴).');
    end

    note = '';
    warningMsg = '';

    if isFuncMode
        fx = arg1;
        if ischar(fx) || isstring(fx)
            fx = parseFunctionInput(fx, 'expr');
        end
        x0 = varargin{2};
        h = varargin{3};
        validateattributes(x0, {'numeric'}, {'scalar', 'real', 'finite'});
        validateattributes(h, {'numeric'}, {'scalar', 'real', 'positive', 'finite'});
        x0 = double(x0);
        h = double(h);

        y0 = double(fx(x0));
        switch method
            case {'tien', 'forward'}
                methodLabel = 'Đạo hàm cấp 2 (Tiến)';
                if strcmp(order, 'oh')
                    d2y = (double(fx(x0)) - 2*double(fx(x0+h)) + double(fx(x0+2*h))) / (h^2);
                    orderLabel = 'O(h)';
                    formulaStr = 'f''''(x₀) ≈ [f(x₀) - 2f(x₀+h) + f(x₀+2h)] / h²';
                else
                    d2y = (2*double(fx(x0)) - 5*double(fx(x0+h)) + 4*double(fx(x0+2*h)) - double(fx(x0+3*h))) / (h^2);
                    orderLabel = 'O(h²)';
                    formulaStr = 'f''''(x₀) ≈ [2f(x₀) - 5f(x₀+h) + 4f(x₀+2h) - f(x₀+3h)] / h²';
                end
            case {'lui', 'backward'}
                methodLabel = 'Đạo hàm cấp 2 (Lùi)';
                if strcmp(order, 'oh')
                    d2y = (double(fx(x0)) - 2*double(fx(x0-h)) + double(fx(x0-2*h))) / (h^2);
                    orderLabel = 'O(h)';
                    formulaStr = 'f''''(x₀) ≈ [f(x₀) - 2f(x₀-h) + f(x₀-2h)] / h²';
                else
                    d2y = (2*double(fx(x0)) - 5*double(fx(x0-h)) + 4*double(fx(x0-2*h)) - double(fx(x0-3*h))) / (h^2);
                    orderLabel = 'O(h²)';
                    formulaStr = 'f''''(x₀) ≈ [2f(x₀) - 5f(x₀-h) + 4f(x₀-2h) - f(x₀-3h)] / h²';
                end
            case {'trungtam', 'central'}
                methodLabel = 'Đạo hàm cấp 2 (Trung tâm)';
                if strcmp(order, 'oh4')
                    d2y = (-double(fx(x0+2*h)) + 16*double(fx(x0+h)) - 30*y0 + 16*double(fx(x0-h)) - double(fx(x0-2*h))) / (12 * h^2);
                    orderLabel = 'O(h⁴)';
                    formulaStr = 'f''''(x₀) ≈ [-f(x₀+2h) + 16f(x₀+h) - 30f(x₀) + 16f(x₀-h) - f(x₀-2h)] / (12h²)';
                else
                    d2y = (double(fx(x0+h)) - 2*y0 + double(fx(x0-h))) / (h^2);
                    orderLabel = 'O(h²)';
                    formulaStr = 'f''''(x₀) ≈ [f(x₀+h) - 2f(x₀) + f(x₀-h)] / h²';
                    if strcmp(order, 'oh')
                        note = 'Sai phân trung tâm cấp 2 tự đạt bậc O(h²).';
                    end
                end
            otherwise
                error('PPT:InvalidMethod', 'Phương pháp đạo hàm cấp 2 phải là tiến, lùi hoặc trung tâm.');
        end

        if ~isfinite(d2y) || ~isreal(d2y) || ~isfinite(y0) || ~isreal(y0)
            error('PPT:NonFiniteValue', 'Hàm f(x) không xác định hoặc nhận giá trị phức quanh x₀ = %.6g.', x0);
        end
        if h < 1e-6 * max(1, abs(x0))
            warningMsg = 'Cảnh báo: bước h quá nhỏ cho đạo hàm cấp 2 (mẫu h² làm khuếch đại nhiễu làm tròn).';
        end

        [exactD2, exactSource] = computeRefDeriv2(fx, x0);
        absErr = NaN; relErrPct = NaN;
        if isfinite(exactD2)
            absErr = abs(d2y - exactD2);
            if abs(exactD2) > 1e-12
                relErrPct = 100 * absErr / abs(exactD2);
            end
        end

        info = struct( ...
            'mode', 'Hàm số f(x)', ...
            'methodLabel', methodLabel, ...
            'orderLabel', orderLabel, ...
            'formulaStr', formulaStr, ...
            'x0', x0, 'y0', y0, 'h', h, ...
            'exactDy', exactD2, 'exactSource', exactSource, ...
            'absErr', absErr, 'relErrPct', relErrPct, ...
            'note', note, 'warningMsg', warningMsg);
    else
        x = parseNumericVector(arg1, 'x');
        y = parseNumericVector(arg2, 'y');
        x0 = varargin{3};
        validateattributes(x0, {'numeric'}, {'scalar', 'real', 'finite'});
        x0 = double(x0);
        if numel(x) ~= numel(y)
            error('PPT:LengthMismatch', 'Số phần tử của x (%d) và y (%d) phải bằng nhau.', numel(x), numel(y));
        end
        n = numel(x);
        if n < 3
            error('PPT:InsufficientPoints', 'Cần ít nhất 3 mốc dữ liệu để tính đạo hàm cấp 2.');
        end
        [x, perm] = sort(x);
        y = y(perm);
        dx = diff(x);
        dupTol = 100 * eps(max(1, max(abs(x))));
        if any(dx <= 0 | dx <= dupTol)
            error('PPT:DuplicateNodes', 'Các mốc x phải đôi một khác nhau.');
        end
        h = mean(dx);
        if max(abs(dx - h)) > 1e-5 * abs(h)
            error('PPT:NonUniformGrid', 'Đạo hàm cấp 2 trên dữ liệu yêu cầu lưới x cách đều.');
        end

        [dist, idx] = min(abs(x - x0));
        if dist > 1e-6 * max(1e-12, abs(h))
            error('PPT:PointNotFound', 'Điểm x₀ = %.6g không trùng mốc nào trong lưới dữ liệu.', x0);
        end
        y0 = y(idx);

        switch method
            case {'tien', 'forward'}
                methodLabel = 'Đạo hàm cấp 2 (Tiến)';
                if strcmp(order, 'oh')
                    if idx + 2 > n
                        error('PPT:OutOfBounds', 'Thiếu 2 điểm bên phải x₀ để tính sai phân tiến cấp 2 O(h).');
                    end
                    d2y = (y(idx) - 2*y(idx+1) + y(idx+2)) / (h^2);
                    orderLabel = 'O(h)';
                    formulaStr = 'f''''(x_i) ≈ [y_i - 2y_{i+1} + y_{i+2}] / h²';
                else
                    if idx + 3 > n
                        error('PPT:OutOfBounds', 'Thiếu 3 điểm bên phải x₀ để tính sai phân tiến cấp 2 O(h²).');
                    end
                    d2y = (2*y(idx) - 5*y(idx+1) + 4*y(idx+2) - y(idx+3)) / (h^2);
                    orderLabel = 'O(h²)';
                    formulaStr = 'f''''(x_i) ≈ [2y_i - 5y_{i+1} + 4y_{i+2} - y_{i+3}] / h²';
                end
            case {'lui', 'backward'}
                methodLabel = 'Đạo hàm cấp 2 (Lùi)';
                if strcmp(order, 'oh')
                    if idx - 2 < 1
                        error('PPT:OutOfBounds', 'Thiếu 2 điểm bên trái x₀ để tính sai phân lùi cấp 2 O(h).');
                    end
                    d2y = (y(idx) - 2*y(idx-1) + y(idx-2)) / (h^2);
                    orderLabel = 'O(h)';
                    formulaStr = 'f''''(x_i) ≈ [y_i - 2y_{i-1} + y_{i-2}] / h²';
                else
                    if idx - 3 < 1
                        error('PPT:OutOfBounds', 'Thiếu 3 điểm bên trái x₀ để tính sai phân lùi cấp 2 O(h²).');
                    end
                    d2y = (2*y(idx) - 5*y(idx-1) + 4*y(idx-2) - y(idx-3)) / (h^2);
                    orderLabel = 'O(h²)';
                    formulaStr = 'f''''(x_i) ≈ [2y_i - 5y_{i-1} + 4y_{i-2} - y_{i-3}] / h²';
                end
            case {'trungtam', 'central'}
                methodLabel = 'Đạo hàm cấp 2 (Trung tâm)';
                if strcmp(order, 'oh4')
                    if idx - 2 < 1 || idx + 2 > n
                        error('PPT:OutOfBounds', 'Cần ít nhất 2 điểm ở mỗi phía của x₀ để tính trung tâm cấp 2 O(h⁴).');
                    end
                    d2y = (-y(idx+2) + 16*y(idx+1) - 30*y(idx) + 16*y(idx-1) - y(idx-2)) / (12 * h^2);
                    orderLabel = 'O(h⁴)';
                    formulaStr = 'f''''(x_i) ≈ [-y_{i+2} + 16y_{i+1} - 30y_i + 16y_{i-1} - y_{i-2}] / (12h²)';
                else
                    if idx - 1 < 1 || idx + 1 > n
                        error('PPT:OutOfBounds', 'Cần ít nhất 1 điểm ở mỗi phía của x₀ để tính trung tâm cấp 2 O(h²).');
                    end
                    d2y = (y(idx+1) - 2*y(idx) + y(idx-1)) / (h^2);
                    orderLabel = 'O(h²)';
                    formulaStr = 'f''''(x_i) ≈ [y_{i+1} - 2y_i + y_{i-1}] / h²';
                end
            otherwise
                error('PPT:InvalidMethod', 'Phương pháp đạo hàm cấp 2 phải là tiến, lùi hoặc trung tâm.');
        end

        info = struct( ...
            'mode', 'Dữ liệu (x, y)', ...
            'methodLabel', methodLabel, ...
            'orderLabel', orderLabel, ...
            'formulaStr', formulaStr, ...
            'x0', x(idx), 'y0', y0, 'h', h, ...
            'exactDy', NaN, 'exactSource', 'N/A', ...
            'absErr', NaN, 'relErrPct', NaN, ...
            'note', note, 'warningMsg', warningMsg);
    end
end

function [exactD2, source] = computeRefDeriv2(fx, x0)
    exactD2 = NaN;
    source = 'Sai phân cấp 2 bậc O(h⁴)';
    hr = (eps ^ (1/6)) * max(1, abs(x0));
    f0 = double(fx(x0));
    fp1 = double(fx(x0 + hr));   fp2 = double(fx(x0 + 2*hr));
    fm1 = double(fx(x0 - hr));   fm2 = double(fx(x0 - 2*hr));
    if all(isfinite([f0 fp1 fp2 fm1 fm2])) && all(isreal([f0 fp1 fp2 fm1 fm2]))
        exactD2 = (-fp2 + 16*fp1 - 30*f0 + 16*fm1 - fm2) / (12 * hr^2);
        return;
    end
    fp3 = double(fx(x0 + 3*hr));
    if all(isfinite([f0 fp1 fp2 fp3])) && all(isreal([f0 fp1 fp2 fp3]))
        exactD2 = (2*f0 - 5*fp1 + 4*fp2 - fp3) / (hr^2);
        source = 'Sai phân tiến cấp 2 O(h²) tại biên';
        return;
    end
    fm3 = double(fx(x0 - 3*hr));
    if all(isfinite([f0 fm1 fm2 fm3])) && all(isreal([f0 fm1 fm2 fm3]))
        exactD2 = (2*f0 - 5*fm1 + 4*fm2 - fm3) / (hr^2);
        source = 'Sai phân lùi cấp 2 O(h²) tại biên';
    end
end
