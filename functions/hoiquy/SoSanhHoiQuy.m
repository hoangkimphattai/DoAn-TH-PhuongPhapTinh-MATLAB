function [results, bestModel] = SoSanhHoiQuy(x, y)
% SOSANHHOIQUY Chay va xep hang tat ca 5 mo hinh hoi quy theo R^2 tren mien goc.
%   [results, bestModel] = SoSanhHoiQuy(x, y)

    x = parseNumericVector(x, 'x');
    y = parseNumericVector(y, 'y');
    if numel(x) ~= numel(y)
        error('PPT:LengthMismatch', 'Số phần tử của x (%d) và y (%d) phải bằng nhau.', numel(x), numel(y));
    end
    if numel(x) < 2
        error('PPT:InsufficientPoints', 'Cần ít nhất 2 điểm dữ liệu để so sánh các mô hình hồi quy.');
    end

    specs = { ...
        'tuyentinh', 'Tuyến tính (a₀ + a₁x)', @HoiQuyTuyenTinh; ...
        'hammu',     'Hàm mũ (a·x^b)',         @HoiQuyHamMu; ...
        'mue',       'Hàm mũ e (a·e^(bx))',    @HoiQuyMuE; ...
        'logarit',   'Logarit (a + b·ln(x))',  @HoiQuyLogarit; ...
        'baohoa',    'Bão hòa (ax/(b+x))',     @HoiQuyBaoHoa};

    nM = size(specs, 1);
    results = repmat(struct( ...
        'key', '', 'name', '', 'valid', false, 'eqStr', '', ...
        'r2Linear', NaN, 'r2Original', NaN, 'rmse', NaN, ...
        'predictFcn', [], 'errorMsg', '', ...
        'hasPoleInRange', false, 'warningMsg', ''), nM, 1);

    for k = 1:nM
        results(k).key = specs{k, 1};
        results(k).name = specs{k, 2};
        fn = specs{k, 3};
        try
            [~, ~, ~, info] = fn(x, y);
            results(k).valid = true;
            results(k).eqStr = info.eqStr;
            results(k).r2Linear = info.r2Linear;
            results(k).r2Original = info.r2Original;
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
