function [results, bestModel] = SoSanhHoiQuy(x, y, polyDeg)
% SOSANHHOIQUY Chay va xep hang cac mo hinh hoi quy theo R^2 tren mien goc.
%   [results, bestModel] = SoSanhHoiQuy(x, y)           -> 5 mo hinh co ban
%   [results, bestModel] = SoSanhHoiQuy(x, y, polyDeg)  -> 6 mo hinh (them Da thuc bac polyDeg)

    x = parseNumericVector(x, 'x');
    y = parseNumericVector(y, 'y');
    if numel(x) ~= numel(y)
        error('PPT:LengthMismatch', 'Số phần tử của x (%d) và y (%d) phải bằng nhau.', numel(x), numel(y));
    end
    n = numel(x);
    if n < 2
        error('PPT:InsufficientPoints', 'Cần ít nhất 2 điểm dữ liệu để so sánh các mô hình hồi quy.');
    end

    specs = { ...
        'tuyentinh', 'Tuyến tính (a₀ + a₁x)', @HoiQuyTuyenTinh, 2; ...
        'hammu',     'Hàm mũ (a·x^b)',         @HoiQuyHamMu,     2; ...
        'mue',       'Hàm mũ e (a·e^(bx))',    @HoiQuyMuE,       2; ...
        'logarit',   'Logarit (a + b·ln(x))',  @HoiQuyLogarit,   2; ...
        'baohoa',    'Bão hòa (ax/(b+x))',     @HoiQuyBaoHoa,    2};

    if nargin >= 3 && ~isempty(polyDeg)
        validateattributes(polyDeg, {'numeric'}, {'scalar', 'real', 'finite', 'integer', '>=', 2, '<=', 6});
        polyDeg = double(polyDeg);
        specs(end+1, :) = {sprintf('dathuc%d', polyDeg), sprintf('Đa thức bậc %d', polyDeg), ...
            @(xv, yv) HoiQuyDaThuc(xv, yv, polyDeg), polyDeg + 1};
    end

    nM = size(specs, 1);
    results = repmat(struct( ...
        'key', '', 'name', '', 'valid', false, 'eqStr', '', ...
        'r2Linear', NaN, 'r2Original', NaN, 'r2Adj', NaN, 'rmse', NaN, ...
        'predictFcn', [], 'errorMsg', '', ...
        'hasPoleInRange', false, 'warningMsg', ''), nM, 1);

    for k = 1:nM
        results(k).key = specs{k, 1};
        results(k).name = specs{k, 2};
        fn = specs{k, 3};
        nParams = specs{k, 4};
        try
            [~, ~, ~, info] = fn(x, y);
            results(k).valid = true;
            results(k).eqStr = info.eqStr;
            results(k).r2Linear = info.r2Linear;
            results(k).r2Original = info.r2Original;
            if isfield(info, 'r2Adj')
                results(k).r2Adj = info.r2Adj;
            elseif n > nParams && isfinite(info.r2Original)
                results(k).r2Adj = 1 - (1 - info.r2Original) * (n - 1) / (n - nParams);
            else
                results(k).r2Adj = NaN;
            end
            results(k).rmse = info.rmse;
            results(k).predictFcn = info.predictFcn;
            results(k).errorMsg = '';
            if isfield(info, 'hasPoleInRange')
                results(k).hasPoleInRange = logical(info.hasPoleInRange);
            end
            if isfield(info, 'warningMsg')
                results(k).warningMsg = info.warningMsg;
            end
        catch ME
            results(k).valid = false;
            results(k).eqStr = 'Không khả dụng';
            results(k).errorMsg = ME.message;
        end
    end

    % Sap xep: mo hinh hop le (R^2 huu han) truoc, theo R^2 goc giam dan
    rankMat = zeros(nM, 2);
    for k = 1:nM
        if results(k).valid && isfinite(results(k).r2Original)
            rankMat(k, 1) = 2;
            rankMat(k, 2) = results(k).r2Original;
        elseif results(k).valid
            rankMat(k, 1) = 1;
            rankMat(k, 2) = -Inf;
        else
            rankMat(k, 1) = 0;
            rankMat(k, 2) = -Inf;
        end
    end
    [~, order] = sortrows(rankMat, [-1, -2]);
    results = results(order);

    if results(1).valid
        bestModel = results(1);
    else
        bestModel = [];
    end
end
