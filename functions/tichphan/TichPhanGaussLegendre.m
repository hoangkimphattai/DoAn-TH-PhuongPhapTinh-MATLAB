function [I, info] = TichPhanGaussLegendre(fx, a, b, nPts, nSub)
% TICHPHANGAUSSLEGENDRE Cau phuong Gauss-Legendre 2..5 diem (ho tro chia doan con nSub).
%   [I, info] = TichPhanGaussLegendre(fx, a, b, nPts, nSub)
%   Chinh xac tuyet doi (den sai so may) cho moi da thuc bac <= 2*nPts - 1.
%   Ho tro can bang nhau (a == b) va can dao (a > b giu dung dau am).

    if nargin < 4 || isempty(nPts)
        nPts = 3;
    end
    if nargin < 5 || isempty(nSub)
        nSub = 1;
    end
    if ischar(fx) || isstring(fx)
        fx = parseFunctionInput(fx, 'expr');
    end
    validateattributes(a, {'numeric'}, {'scalar', 'real', 'finite'});
    validateattributes(b, {'numeric'}, {'scalar', 'real', 'finite'});
    validateattributes(nPts, {'numeric'}, {'scalar', 'real', 'finite', 'integer', '>=', 2, '<=', 5});
    validateattributes(nSub, {'numeric'}, {'scalar', 'real', 'finite', 'integer', '>=', 1, '<=', 100000});

    a = double(a);
    b = double(b);
    nPts = double(nPts);
    nSub = double(nSub);

    methodLabel = sprintf('Gauss-Legendre (%d điểm)', nPts);
    if a == b
        yA = double(fx(a));
        if ~isfinite(yA) || ~isreal(yA)
            error('PPT:NonFiniteValue', 'Hàm f(x) không xác định tại cận a = %.5g.', a);
        end
        I = 0;
        info = struct('mode', 'Hàm số f(x)', 'methodLabel', methodLabel, ...
            'a', a, 'b', b, 'N', nSub * nPts, 'nPts', nPts, 'nSub', nSub, 'h', 0, ...
            'isUniform', false, 'xNodes', a, 'yNodes', yA, ...
            'exactI', 0, 'absErr', 0, 'relErrPct', 0, ...
            'note', 'Hai cận a = b nên tích phân bằng 0.');
        return;
    end

    [tRef, wRef] = gaussLegendreNodesWeights(nPts);

    edges = linspace(a, b, nSub + 1);
    leftE = edges(1:end-1).';
    rightE = edges(2:end).';
    midE = 0.5 * (leftE + rightE);
    halfE = 0.5 * (rightE - leftE);

    % Ma tran nSub x nPts cac diem danh gia Gauss-Legendre
    XMat = midE + halfE * tRef;
    YMat = double(fx(XMat));
    if any(~isfinite(YMat(:))) || ~isreal(YMat)
        error('PPT:NonFiniteValue', 'Hàm f(x) không xác định tại một hoặc nhiều nút Gauss-Legendre trên [a, b].');
    end

    I = sum((halfE .* (YMat * wRef.')));

    xNodes = reshape(XMat.', 1, []);
    yNodes = reshape(YMat.', 1, []);
    if numel(xNodes) > 400
        step = ceil(numel(xNodes) / 400);
        xNodes = xNodes(1:step:end);
        yNodes = yNodes(1:step:end);
    end

    exactI = NaN;
    try
        exactCand = integral(@(t) double(fx(t)), a, b, 'RelTol', 1e-11, 'AbsTol', 1e-13);
        if isfinite(exactCand) && isreal(exactCand)
            exactI = exactCand;
        end
    catch
    end

    absErr = NaN; relErrPct = NaN;
    if isfinite(exactI)
        absErr = abs(I - exactI);
        if abs(exactI) > 1e-12
            relErrPct = 100 * absErr / abs(exactI);
        end
    end

    note = sprintf('Gauss-Legendre %d điểm × %d đoạn con (%d nút, chính xác đa thức bậc ≤ %d).', ...
        nPts, nSub, nPts * nSub, 2 * nPts - 1);

    info = struct( ...
        'mode', 'Hàm số f(x)', ...
        'methodLabel', methodLabel, ...
        'a', a, ...
        'b', b, ...
        'N', nSub * nPts, ...
        'nPts', nPts, ...
        'nSub', nSub, ...
        'h', (b - a) / nSub, ...
        'isUniform', false, ...
        'xNodes', xNodes, ...
        'yNodes', yNodes, ...
        'exactI', exactI, ...
        'absErr', absErr, ...
        'relErrPct', relErrPct, ...
        'note', note);
end

function [t, w] = gaussLegendreNodesWeights(nPts)
    switch nPts
        case 2
            a2 = 1 / sqrt(3);
            t = [-a2, a2];
            w = [1, 1];
        case 3
            a3 = sqrt(3 / 5);
            t = [-a3, 0, a3];
            w = [5/9, 8/9, 5/9];
        case 4
            s = sqrt(6 / 5);
            a4 = sqrt(3/7 - (2/7) * s);
            b4 = sqrt(3/7 + (2/7) * s);
            wa = (18 + sqrt(30)) / 36;
            wb = (18 - sqrt(30)) / 36;
            t = [-b4, -a4, a4, b4];
            w = [wb, wa, wa, wb];
        case 5
            s = sqrt(10 / 7);
            a5 = (1/3) * sqrt(5 - 2 * s);
            b5 = (1/3) * sqrt(5 + 2 * s);
            wa = (322 + 13 * sqrt(70)) / 900;
            wb = (322 - 13 * sqrt(70)) / 900;
            w0 = 128 / 225;
            t = [-b5, -a5, 0, a5, b5];
            w = [wb, wa, w0, wa, wb];
    end
end
