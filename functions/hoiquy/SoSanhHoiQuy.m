function [results, bestModel] = SoSanhHoiQuy(x, y)
% SOSANHHOIQUY Chay va xep hang tat ca 5 mo hinh hoi quy theo R^2 tren mien goc.
%   [results, bestModel] = SoSanhHoiQuy(x, y)

    x = parseNumericVector(x, 'x');
    y = parseNumericVector(y, 'y');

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
        'predictFcn', [], 'errorMsg', ''), nM, 1);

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
        catch ME
            results(k).valid = false;
            results(k).eqStr = 'Không khả dụng';
            results(k).errorMsg = ME.message;
        end
    end

    % Sap xep: mo hinh hop le truoc, theo R^2 goc giam dan
    scores = zeros(nM, 1);
    for k = 1:nM
        if results(k).valid && isfinite(results(k).r2Original)
            scores(k) = results(k).r2Original;
        else
            scores(k) = -1e9;
        end
    end
    [~, order] = sort(scores, 'descend');
    results = results(order);

    if results(1).valid
        bestModel = results(1);
    else
        bestModel = [];
    end
end
