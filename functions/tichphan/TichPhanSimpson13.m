function [I, info] = TichPhanSimpson13(varargin)
% TICHPHANSIMPSON13 Tinh tich phan bang cong thuc Simpson 1/3 (tieu chi #23).
%   Che do ham so : [I, info] = TichPhanSimpson13(fx, a, b, N)  (N chan >= 2)
%   Che do du lieu: [I, info] = TichPhanSimpson13(x, y)         (so doan N = length(x)-1 chan >= 2, luoi deu)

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

        if N < 2 || mod(N, 2) ~= 0
            nSuggest = max(2, N + 1);
            error('PPT:InvalidSimpson13N', ...
                'Phương pháp Simpson 1/3 yêu cầu số đoạn chia N là số CHẴN >= 2 (hiện nhập N = %d). Gợi ý: đổi sang N = %d hoặc chọn "Simpson hỗn hợp (1/3 + 3/8)".', ...
                N, nSuggest);
        end

        if a == b
            yA = double(fx(a));
            if ~isfinite(yA) || ~isreal(yA)
                error('PPT:NonFiniteValue', 'Hàm f(x) không xác định tại cận a = %.5g.', a);
            end
            I = 0;
            info = struct('mode', 'Hàm số f(x)', 'methodLabel', 'Simpson 1/3', ...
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
        if N < 2 || mod(N, 2) ~= 0
            error('PPT:InvalidSimpson13N', ...
                'Simpson 1/3 cho dữ liệu (x, y) yêu cầu số đoạn chia N = số điểm - 1 là số CHẴN >= 2 (hiện có %d điểm -> N = %d). Gợi ý: dùng "Simpson hỗn hợp (1/3 + 3/8)" hoặc Hình thang.', ...
                numel(xNodes), N);
        end
        dx = diff(xNodes);
        dupTol = 100 * eps(max(abs(xNodes)));
        if any(dx <= 0 | dx <= dupTol)
            error('PPT:DuplicateNodes', 'Các mốc x phải đôi một khác nhau.');
        end
        h = mean(dx);
        if max(abs(dx - h)) > 1e-5 * abs(h)
            error('PPT:NonUniformGrid', ...
                'Simpson 1/3 yêu cầu lưới x cách đều (Δx từ %.5g đến %.5g). Hãy dùng phương pháp Hình thang cho lưới không đều.', ...
                min(dx), max(dx));
        end
        a = xNodes(1); b = xNodes(end);
        mode = 'Dữ liệu (x, y)';
        exactI = NaN;
    else
        error('PPT:InvalidArgs', 'Cú pháp: TichPhanSimpson13(fx, a, b, N) hoặc TichPhanSimpson13(x, y).');
    end

    % Cong thuc Simpson 1/3: (h/3) * [y0 + yN + 4*sum(y_odd) + 2*sum(y_even)]
    % Trong chi so MATLAB (bat dau tu 1): i=1,3,...,N-1 tuong ung chi so 2:2:N
    % i=2,4,...,N-2 tuong ung chi so 3:2:N-1
    sumOdd = sum(yNodes(2:2:N));
    if N > 2
        sumEven = sum(yNodes(3:2:(N - 1)));
    else
        sumEven = 0;
    end
    I = (h / 3) * (yNodes(1) + yNodes(end) + 4 * sumOdd + 2 * sumEven);

    absErr = NaN; relErrPct = NaN;
    if isfinite(exactI)
        absErr = abs(I - exactI);
        if abs(exactI) > 1e-12
            relErrPct = 100 * absErr / abs(exactI);
        end
    end

    info = struct( ...
        'mode', mode, ...
        'methodLabel', 'Simpson 1/3', ...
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
        'note', sprintf('Simpson 1/3 trên [%.5g, %.5g] với N = %d đoạn chẵn (h = %.5g).', a, b, N, h));
end
