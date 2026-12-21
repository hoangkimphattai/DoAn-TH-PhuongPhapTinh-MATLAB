function [I, info] = TichPhanSimpsonHonHop(varargin)
% TICHPHANSIMPSONHONHOP [Diem cong] Ghep Simpson 1/3 + Simpson 3/8 cho moi N >= 3.
%   Che do ham so : [I, info] = TichPhanSimpsonHonHop(fx, a, b, N)
%   Che do du lieu: [I, info] = TichPhanSimpsonHonHop(x, y) (luoi deu, N = length(x)-1 >= 3)
%   - Neu N chan: dung Simpson 1/3.
%   - Neu N == 3: dung Simpson 3/8.
%   - Neu N le >= 5: Simpson 1/3 tren (N - 3) doan dau + Simpson 3/8 tren 3 doan cuoi.

    if nargin == 4
        fx = varargin{1}; a = varargin{2}; b = varargin{3}; N = varargin{4};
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
        if N < 3
            error('PPT:InvalidMixedN', 'Simpson hỗn hợp yêu cầu số đoạn chia N >= 3 (hoặc dùng Simpson 1/3 khi N = 2).');
        end
        if a == b
            yA = double(fx(a));
            if ~isfinite(yA) || ~isreal(yA)
                error('PPT:NonFiniteValue', 'Hàm f(x) không xác định tại cận a = %.5g.', a);
            end
            I = 0;
            info = struct('mode', 'Hàm số f(x)', 'methodLabel', 'Simpson hỗn hợp (1/3 + 3/8)', ...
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
        mode = 'Hàm số f(x)';
        exactI = NaN;
        try
            exactCand = integral(@(t) double(fx(t)), a, b, 'RelTol', 1e-10, 'AbsTol', 1e-12);
            if isfinite(exactCand) && isreal(exactCand)
                exactI = exactCand;
            end
        catch
        end
    elseif nargin == 2
        x = parseNumericVector(varargin{1}, 'x');
        y = parseNumericVector(varargin{2}, 'y');
        if numel(x) ~= numel(y)
            error('PPT:LengthMismatch', 'Số phần tử của x (%d) và y (%d) phải bằng nhau.', numel(x), numel(y));
        end
        [xNodes, perm] = sort(x);
        yNodes = y(perm);
        N = numel(xNodes) - 1;
        if N < 3
            error('PPT:InvalidMixedN', 'Simpson hỗn hợp cho dữ liệu (x, y) yêu cầu ít nhất 4 điểm (N >= 3).');
        end
        dx = diff(xNodes);
        dupTol = 100 * eps(max(abs(xNodes)));
        if any(dx <= 0 | dx <= dupTol)
            error('PPT:DuplicateNodes', 'Các mốc x phải đôi một khác nhau.');
        end
        h = mean(dx);
        if max(abs(dx - h)) > 1e-5 * abs(h)
            error('PPT:NonUniformGrid', 'Simpson hỗn hợp yêu cầu lưới x cách đều. Hãy dùng Hình thang cho lưới không đều.');
        end
        a = xNodes(1); b = xNodes(end);
        mode = 'Dữ liệu (x, y)';
        exactI = NaN;
    else
        error('PPT:InvalidArgs', 'Cú pháp: TichPhanSimpsonHonHop(fx, a, b, N) hoặc TichPhanSimpsonHonHop(x, y).');
    end

    % Tinh truc tiep voi h co dau (giu dung dau khi a > b, khong sort lai xNodes)
    if mod(N, 2) == 0
        I = simpson13Direct(yNodes, h);
        note = sprintf('N = %d chẵn: áp dụng trực tiếp Simpson 1/3 (h = %.5g).', N, h);
    elseif N == 3
        I = simpson38Direct(yNodes, h);
        note = sprintf('N = 3: áp dụng trực tiếp Simpson 3/8 (h = %.5g).', N, h);
    else
        splitIdx = N - 2; % (N - 3) doan dau -> splitIdx diem; 3 doan cuoi -> splitIdx:(N+1)
        I13 = simpson13Direct(yNodes(1:splitIdx), h);
        I38 = simpson38Direct(yNodes(splitIdx:end), h);
        I = I13 + I38;
        note = sprintf('N = %d lẻ: ghép Simpson 1/3 (%d đoạn đầu) + Simpson 3/8 (3 đoạn cuối), h = %.5g.', N, N - 3, h);
    end

    absErr = NaN; relErrPct = NaN;
    if isfinite(exactI)
        absErr = abs(I - exactI);
        if abs(exactI) > 1e-12
            relErrPct = 100 * absErr / abs(exactI);
        end
    end

    info = struct( ...
        'mode', mode, ...
        'methodLabel', 'Simpson hỗn hợp (1/3 + 3/8)', ...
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
        'note', note);
end

function val = simpson13Direct(ySlice, h)
    m = numel(ySlice) - 1;
    sumOdd = sum(ySlice(2:2:m));
    if m > 2
        sumEven = sum(ySlice(3:2:(m - 1)));
    else
        sumEven = 0;
    end
    val = (h / 3) * (ySlice(1) + ySlice(end) + 4 * sumOdd + 2 * sumEven);
end

function val = simpson38Direct(ySlice, h)
    m = numel(ySlice) - 1;
    kMath = 1:(m - 1);
    idxMult3 = kMath(mod(kMath, 3) == 0) + 1;
    idxNonMult3 = kMath(mod(kMath, 3) ~= 0) + 1;
    val = (3 * h / 8) * (ySlice(1) + ySlice(end) + 3 * sum(ySlice(idxNonMult3)) + 2 * sum(ySlice(idxMult3)));
end
