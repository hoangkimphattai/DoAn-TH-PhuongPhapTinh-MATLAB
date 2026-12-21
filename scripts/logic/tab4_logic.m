%#CALLBACK:T4PresetChanged
switch app.T4PresetDD.Value
    case 'Hàm số: e^x tại x₀ = 1'
        app.T4ModeDD.Value = 'Hàm số f(x)';
        app.T4FxEdit.Value = 'exp(x)';
        app.T4X0Edit.Value = 1.0;
        app.T4HEdit.Value = 0.05;
        app.T4MethodDD.Value = 'Xấp xỉ trung tâm';
        msg = 'Hàm số f(x) = e^x tại x₀ = 1, h = 0.05 (Trung tâm O(h²)).';
    case 'Dữ liệu (x,y): sin(x) tại x₀ = 0.5'
        app.T4ModeDD.Value = 'Dữ liệu (x, y)';
        app.T4XEdit.Value = {'0, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7, 0.8, 0.9, 1.0'};
        app.T4YEdit.Value = {'0, 0.09983, 0.19867, 0.29552, 0.38942, 0.47943, 0.56464, 0.64422, 0.71736, 0.78333, 0.84147'};
        app.T4X0Edit.Value = 0.5;
        app.T4MethodDD.Value = 'Xấp xỉ trung tâm';
        msg = 'Dữ liệu (x, y): bảng sin(x) tại x₀ = 0.5 (tự suy bước h = 0.1).';
    case 'Lagrange lưới không đều (x₀ = 0.85)'
        app.T4ModeDD.Value = 'Dữ liệu (x, y)';
        app.T4XEdit.Value = {'0, 0.3, 1.1, 2.5'};
        app.T4YEdit.Value = {'-1, 0.401, 6.073, 45.875'};
        app.T4X0Edit.Value = 0.85;
        app.T4MethodDD.Value = 'Đạo hàm nội suy Lagrange';
        msg = 'Đạo hàm nội suy Lagrange trên lưới không đều tại điểm ngoài mốc x₀ = 0.85.';
    case 'Ngoại suy Richardson: sin(x)*e^(0.3x)'
        app.T4ModeDD.Value = 'Hàm số f(x)';
        app.T4FxEdit.Value = 'sin(x) * exp(0.3*x)';
        app.T4X0Edit.Value = 1.2;
        app.T4HEdit.Value = 0.2;
        app.T4MethodDD.Value = 'Ngoại suy Richardson';
        msg = 'Ngoại suy Richardson khử sai số từ bước thô h = 0.2 xuống độ chính xác ~1e-12.';
    otherwise
        app.T4ModeDD.Value = 'Hàm số f(x)';
        app.T4FxEdit.Value = 'x^4 - 2*x^2';
        app.T4X0Edit.Value = 1.0;
        app.T4HEdit.Value = 0.05;
        app.T4MethodDD.Value = 'Đạo hàm cấp 2 (Trung tâm)';
        updateT4Controls(app);
        app.T4OrderDD.Value = 'O(h⁴)';
        msg = 'Đạo hàm cấp 2 của x⁴ - 2x² tại x₀ = 1 (giá trị đúng f''''(1) = 8, bậc O(h⁴) đạt chính xác tuyệt đối).';
end
updateT4Controls(app);
setNote(app, app.T4NoteLbl, ['Đã nạp ví dụ: ' msg], 'normal');

%#CALLBACK:T4ModeChanged
if strcmp(app.T4ModeDD.Value, 'Hàm số f(x)') && strcmp(app.T4MethodDD.Value, 'Đạo hàm nội suy Lagrange')
    app.T4MethodDD.Value = 'Xấp xỉ trung tâm';
    setNote(app, app.T4NoteLbl, 'Đã tự chuyển sang Xấp xỉ trung tâm (Đạo hàm nội suy Lagrange chỉ dùng cho dữ liệu (x, y)).', 'normal');
elseif strcmp(app.T4ModeDD.Value, 'Dữ liệu (x, y)') && strcmp(app.T4MethodDD.Value, 'Ngoại suy Richardson')
    app.T4MethodDD.Value = 'Xấp xỉ trung tâm';
    setNote(app, app.T4NoteLbl, 'Đã tự chuyển sang Xấp xỉ trung tâm (Ngoại suy Richardson yêu cầu chế độ Hàm số f(x)).', 'normal');
end
updateT4Controls(app);

%#CALLBACK:T4MethodChanged
if strcmp(app.T4MethodDD.Value, 'Đạo hàm nội suy Lagrange') && strcmp(app.T4ModeDD.Value, 'Hàm số f(x)')
    app.T4ModeDD.Value = 'Dữ liệu (x, y)';
    setNote(app, app.T4NoteLbl, 'Đã tự chuyển sang chế độ Dữ liệu (x, y) cho Đạo hàm nội suy Lagrange.', 'normal');
elseif strcmp(app.T4MethodDD.Value, 'Ngoại suy Richardson') && strcmp(app.T4ModeDD.Value, 'Dữ liệu (x, y)')
    app.T4ModeDD.Value = 'Hàm số f(x)';
    setNote(app, app.T4NoteLbl, 'Đã tự chuyển sang chế độ Hàm số f(x) cho Ngoại suy Richardson.', 'normal');
end
updateT4Controls(app);

%#CALLBACK:T4XChanged
updateT4Controls(app);

%#CALLBACK:T4CalcPushed
try
    isFunc = strcmp(app.T4ModeDD.Value, 'Hàm số f(x)');
    x0 = app.T4X0Edit.Value;
    methodUi = app.T4MethodDD.Value;
    orderUi = app.T4OrderDD.Value;

    if strcmp(orderUi, 'O(h)')
        orderKey = 'Oh';
    elseif strcmp(orderUi, 'O(h⁴)')
        orderKey = 'Oh4';
    else
        orderKey = 'Oh2';
    end

    isSecond = startsWith(methodUi, 'Đạo hàm cấp 2');
    isRich = strcmp(methodUi, 'Ngoại suy Richardson');
    isLag = strcmp(methodUi, 'Đạo hàm nội suy Lagrange');

    switch methodUi
        case {'Xấp xỉ tiến', 'Đạo hàm cấp 2 (Tiến)'}
            mKey = 'tien';
        case {'Xấp xỉ lùi', 'Đạo hàm cấp 2 (Lùi)'}
            mKey = 'lui';
        case {'Xấp xỉ trung tâm', 'Đạo hàm cấp 2 (Trung tâm)'}
            mKey = 'trungtam';
            if ~isSecond
                orderKey = 'Oh2';
            end
        case 'Đạo hàm nội suy Lagrange'
            mKey = 'lagrange';
        otherwise
            mKey = 'richardson';
    end

    if isSecond
        app.T4KpiDyTitle.Text = 'Đạo hàm cấp 2 f''''(x₀)';
        derivSym = 'f''''';
    else
        app.T4KpiDyTitle.Text = 'Đạo hàm gần đúng f''(x₀)';
        derivSym = 'f''';
    end

    Rtbl = [];
    if isFunc && ~isLag
        fxStr = strtrim(app.T4FxEdit.Value);
        [fx, ~] = parseFunctionInput(fxStr);
        h = app.T4HEdit.Value;

        if isRich
            [dy, Rtbl, info] = DaoHamRichardson(fxStr, x0, h, 5, 1e-10);
        elseif isSecond
            [dy, info] = DaoHamCap2(fxStr, x0, h, mKey, orderKey);
        else
            [dy, info] = DaoHamHamSo(fxStr, x0, h, mKey, orderKey);
        end

        app.T4KpiErrTitle.Text = 'Sai số tuyệt đối & %';
        app.T4KpiDyVal.Text    = sprintf('%.8f', dy);
        app.T4KpiExactVal.Text = fmtFinite(app, info.exactDy, '%.8f', 'N/A');
        app.T4KpiErrVal.Text   = fmtErrPair(app, info.absErr, info.relErrPct);
        app.T4FormulaArea.Value = {info.formulaStr, sprintf('Bậc: %s | h = %.5g | Tham chiếu: %s', info.orderLabel, info.h, info.exactSource)};

        if isRich && ~isempty(Rtbl)
            nL = size(Rtbl, 1);
            rCols = cell(1, nL + 2);
            rCols{1} = 'Tầng k';
            rCols{2} = 'Bước h_k';
            for j = 1:nL
                rCols{j + 2} = sprintf('D(k,%d) O(h^%d)', j, 2 * j);
            end
            rData = cell(nL, nL + 2);
            for r = 1:nL
                rData{r, 1} = sprintf('%d', r);
                rData{r, 2} = sprintf('%.5g', h / (2 ^ (r - 1)));
                for j = 1:nL
                    if isfinite(Rtbl(r, j))
                        rData{r, j + 2} = sprintf('%.10f', Rtbl(r, j));
                    else
                        rData{r, j + 2} = '';
                    end
                end
            end
            app.T4Table = setTableSchema(app, app.T4Table, rData, rCols, [{54, 78}, repmat({'1x'}, 1, nL)]);
        else
            app.T4Table = setTableSchema(app, app.T4Table, { ...
                info.methodLabel, info.orderLabel, sprintf('%.10f', dy), ...
                fmtFinite(app, info.absErr, '%.2e', '—'), info.formulaStr}, ...
                {'Phương pháp', 'Bậc sai số', 'Giá trị đạo hàm', 'Sai số', 'Công thức / Ghi chú'}, ...
                {152, 76, 114, 92, '1x'});
        end

        ax = app.T4Axes;
        cla(ax, 'reset');
        hold(ax, 'on');
        span = max(8 * h, 1.0);
        xPlot = linspace(x0 - span, x0 + span, 300);
        yPlot = safePlotCurve(app, fx, xPlot);
        xLoc = linspace(x0 - 0.55 * span, x0 + 0.55 * span, 80);
        plot(ax, xPlot, yPlot, '-', 'Color', [0.114 0.306 0.847], 'LineWidth', 2.0, 'DisplayName', 'f(x)');
        if isSecond
            slope1 = (double(fx(x0 + h)) - double(fx(x0 - h))) / (2 * h);
            if ~isfinite(slope1) || ~isreal(slope1), slope1 = 0; end
            yOsc = info.y0 + slope1 .* (xLoc - x0) + 0.5 * dy .* ((xLoc - x0) .^ 2);
            plot(ax, xLoc, yOsc, '--', 'Color', [0.863 0.149 0.149], 'LineWidth', 1.9, 'DisplayName', sprintf('Parabol mật tiếp (f''''=%.5g)', dy));
        else
            yTan = info.y0 + dy .* (xLoc - x0);
            plot(ax, xLoc, yTan, '--', 'Color', [0.863 0.149 0.149], 'LineWidth', 1.9, 'DisplayName', sprintf('Tiếp tuyến (f''=%.5g)', dy));
        end
        plot(ax, x0, info.y0, 'o', 'Color', [0.725 0.110 0.110], 'MarkerFaceColor', [0.863 0.149 0.149], 'MarkerSize', 8, 'DisplayName', sprintf('(x₀, y₀) = (%.4g, %.4g)', x0, info.y0));
    else
        x = parseNumericVector(joinText(app, app.T4XEdit.Value), 'x');
        y = parseNumericVector(joinText(app, app.T4YEdit.Value), 'y');
        if isLag
            [dy, info] = DaoHamNoiSuyLagrange(x, y, x0);
        elseif isSecond
            [dy, info] = DaoHamCap2(x, y, x0, mKey, orderKey);
        else
            [dy, info] = DaoHamDuLieu(x, y, x0, mKey, orderKey);
        end
        app.T4HEdit.Value = info.h;
        app.T4KpiErrTitle.Text = 'Bước lưới & Bậc sai số';
        app.T4KpiDyVal.Text    = sprintf('%.8f', dy);
        app.T4KpiExactVal.Text = 'N/A (Dữ liệu rời rạc)';
        app.T4KpiErrVal.Text   = sprintf('h ≈ %.5g (%s)', info.h, info.orderLabel);
        app.T4FormulaArea.Value = {info.formulaStr, sprintf('Chế độ: %s | %s', info.mode, info.orderLabel)};

        app.T4Table = setTableSchema(app, app.T4Table, { ...
            info.methodLabel, info.orderLabel, sprintf('%.10f', dy), '—', info.formulaStr}, ...
            {'Phương pháp', 'Bậc sai số', 'Giá trị đạo hàm', 'Sai số', 'Công thức / Ghi chú'}, ...
            {152, 76, 114, 92, '1x'});

        ax = app.T4Axes;
        cla(ax, 'reset');
        hold(ax, 'on');
        [xs, perm] = sort(x); ys = y(perm);
        span = max(0.28 * (xs(end) - xs(1)), 0.3);
        xLoc = linspace(x0 - span, x0 + span, 80);
        if isLag
            xFine = linspace(min([xs(:); x0]), max([xs(:); x0]), 250);
            plot(ax, xFine, polyval(info.coeffs, xFine), '-', 'Color', [0.114 0.306 0.847], 'LineWidth', 2.0, 'DisplayName', 'Đa thức nội suy Lagrange P(x)');
            plot(ax, xs, ys, 'o', 'Color', [0.059 0.165 0.373], 'MarkerFaceColor', [0.961 0.620 0.043], 'MarkerSize', 7, 'DisplayName', 'Mốc dữ liệu (x, y)');
        else
            plot(ax, xs, ys, '-o', 'Color', [0.114 0.306 0.847], 'MarkerFaceColor', [0.961 0.620 0.043], 'LineWidth', 1.6, 'MarkerSize', 6, 'DisplayName', 'Dữ liệu (x, y)');
        end
        if isSecond
            [~, iNear] = min(abs(xs - x0));
            if iNear > 1 && iNear < numel(xs)
                slope1 = (ys(iNear + 1) - ys(iNear - 1)) / (xs(iNear + 1) - xs(iNear - 1));
            elseif iNear == 1
                slope1 = (ys(2) - ys(1)) / (xs(2) - xs(1));
            else
                slope1 = (ys(end) - ys(end - 1)) / (xs(end) - xs(end - 1));
            end
            yOsc = info.y0 + slope1 .* (xLoc - x0) + 0.5 * dy .* ((xLoc - x0) .^ 2);
            plot(ax, xLoc, yOsc, '--', 'Color', [0.863 0.149 0.149], 'LineWidth', 2.0, 'DisplayName', sprintf('Parabol mật tiếp (f''''=%.5g)', dy));
        else
            yTan = info.y0 + dy .* (xLoc - x0);
            plot(ax, xLoc, yTan, '--', 'Color', [0.863 0.149 0.149], 'LineWidth', 2.0, 'DisplayName', sprintf('Tiếp tuyến tại x₀ (f''=%.5g)', dy));
        end
        plot(ax, x0, info.y0, 'p', 'Color', [0.725 0.110 0.110], 'MarkerFaceColor', [0.863 0.149 0.149], 'MarkerSize', 10, 'DisplayName', sprintf('Điểm tính x₀ = %.4g', x0));
    end

    hold(ax, 'off');
    legend(ax, 'Location', 'best', 'FontName', 'Segoe UI', 'FontSize', 8.5, 'Interpreter', 'none');
    styleAxes(app, ax, sprintf('Đạo hàm số - %s (%s)', info.methodLabel, info.orderLabel), 'x', 'y');
    noteTxt = sprintf('Hoàn tất: %s(%.5g) ≈ %.8f (%s, %s).', derivSym, x0, dy, info.methodLabel, info.orderLabel);
    noteMode = 'ok';
    if isfield(info, 'note') && ~isempty(info.note)
        noteTxt = [noteTxt ' ' info.note];
    end
    if isfield(info, 'warningMsg') && ~isempty(info.warningMsg)
        noteTxt = [noteTxt ' ' info.warningMsg];
        noteMode = 'warn';
    end
    setNote(app, app.T4NoteLbl, noteTxt, noteMode);
    app.LastSummary.t4 = sprintf('[%s - %s] %s(%.5g) = %.10f (tham chiếu: %s, sai số: %s)', ...
        info.methodLabel, info.orderLabel, derivSym, x0, dy, app.T4KpiExactVal.Text, app.T4KpiErrVal.Text);
catch ME
    showErr(app, 'Lỗi tính đạo hàm', ME.message, app.T4NoteLbl);
end

%#CALLBACK:T4ComparePushed
try
    isFunc = strcmp(app.T4ModeDD.Value, 'Hàm số f(x)');
    x0 = app.T4X0Edit.Value;
    isSecond = startsWith(app.T4MethodDD.Value, 'Đạo hàm cấp 2');

    if isSecond
        app.T4KpiDyTitle.Text = 'Đạo hàm cấp 2 f''''(x₀)';
        derivSym = 'f''''';
        if isFunc
            fxStr = strtrim(app.T4FxEdit.Value);
            [fx, ~] = parseFunctionInput(fxStr);
            h = app.T4HEdit.Value;
            specs = { ...
                'Cấp 2 Tiến',      'O(h)',  @() DaoHamCap2(fxStr, x0, h, 'tien', 'Oh'); ...
                'Cấp 2 Tiến',      'O(h²)', @() DaoHamCap2(fxStr, x0, h, 'tien', 'Oh2'); ...
                'Cấp 2 Lùi',       'O(h)',  @() DaoHamCap2(fxStr, x0, h, 'lui', 'Oh'); ...
                'Cấp 2 Lùi',       'O(h²)', @() DaoHamCap2(fxStr, x0, h, 'lui', 'Oh2'); ...
                'Cấp 2 Trung tâm', 'O(h²)', @() DaoHamCap2(fxStr, x0, h, 'trungtam', 'Oh2'); ...
                'Cấp 2 Trung tâm', 'O(h⁴)', @() DaoHamCap2(fxStr, x0, h, 'trungtam', 'Oh4')};
        else
            x = parseNumericVector(joinText(app, app.T4XEdit.Value), 'x');
            y = parseNumericVector(joinText(app, app.T4YEdit.Value), 'y');
            fx = [];
            specs = { ...
                'Cấp 2 Tiến',      'O(h)',  @() DaoHamCap2(x, y, x0, 'tien', 'Oh'); ...
                'Cấp 2 Tiến',      'O(h²)', @() DaoHamCap2(x, y, x0, 'tien', 'Oh2'); ...
                'Cấp 2 Lùi',       'O(h)',  @() DaoHamCap2(x, y, x0, 'lui', 'Oh'); ...
                'Cấp 2 Lùi',       'O(h²)', @() DaoHamCap2(x, y, x0, 'lui', 'Oh2'); ...
                'Cấp 2 Trung tâm', 'O(h²)', @() DaoHamCap2(x, y, x0, 'trungtam', 'Oh2'); ...
                'Cấp 2 Trung tâm', 'O(h⁴)', @() DaoHamCap2(x, y, x0, 'trungtam', 'Oh4')};
        end
    else
        app.T4KpiDyTitle.Text = 'Đạo hàm gần đúng f''(x₀)';
        derivSym = 'f''';
        if isFunc
            fxStr = strtrim(app.T4FxEdit.Value);
            [fx, ~] = parseFunctionInput(fxStr);
            h = app.T4HEdit.Value;
            specs = { ...
                'Xấp xỉ tiến',          'O(h)',   @() DaoHamHamSo(fxStr, x0, h, 'tien', 'Oh'); ...
                'Xấp xỉ tiến',          'O(h²)',  @() DaoHamHamSo(fxStr, x0, h, 'tien', 'Oh2'); ...
                'Xấp xỉ lùi',           'O(h)',   @() DaoHamHamSo(fxStr, x0, h, 'lui', 'Oh'); ...
                'Xấp xỉ lùi',           'O(h²)',  @() DaoHamHamSo(fxStr, x0, h, 'lui', 'Oh2'); ...
                'Xấp xỉ trung tâm',     'O(h²)',  @() DaoHamHamSo(fxStr, x0, h, 'trungtam', 'Oh2'); ...
                'Ngoại suy Richardson', 'O(h^2k)', @() evalRichardson2Out(app, fxStr, x0, h)};
        else
            x = parseNumericVector(joinText(app, app.T4XEdit.Value), 'x');
            y = parseNumericVector(joinText(app, app.T4YEdit.Value), 'y');
            fx = [];
            specs = { ...
                'Xấp xỉ tiến',             'O(h)',    @() DaoHamDuLieu(x, y, x0, 'tien', 'Oh'); ...
                'Xấp xỉ tiến',             'O(h²)',   @() DaoHamDuLieu(x, y, x0, 'tien', 'Oh2'); ...
                'Xấp xỉ lùi',              'O(h)',    @() DaoHamDuLieu(x, y, x0, 'lui', 'Oh'); ...
                'Xấp xỉ lùi',              'O(h²)',   @() DaoHamDuLieu(x, y, x0, 'lui', 'Oh2'); ...
                'Xấp xỉ trung tâm',        'O(h²)',   @() DaoHamDuLieu(x, y, x0, 'trungtam', 'Oh2'); ...
                'Đạo hàm nội suy Lagrange', 'Đa thức', @() DaoHamNoiSuyLagrange(x, y, x0)};
        end
    end

    nS = size(specs, 1);
    tblCell = cell(nS, 5);
    bestInfo = [];
    bestDy = NaN;
    bestErr = inf;
    firstInfo = [];
    firstDy = NaN;

    for k = 1:nS
        tblCell{k, 1} = specs{k, 1};
        tblCell{k, 2} = specs{k, 2};
        try
            [dk, infK] = specs{k, 3}();
            tblCell{k, 2} = infK.orderLabel;
            tblCell{k, 3} = sprintf('%.10f', dk);
            tblCell{k, 4} = fmtFinite(app, infK.absErr, '%.2e', '—');
            if isfield(infK, 'note') && ~isempty(infK.note)
                tblCell{k, 5} = infK.note;
            else
                tblCell{k, 5} = infK.formulaStr;
            end
            if isempty(firstInfo)
                firstInfo = infK;
                firstDy = dk;
            end
            if isfinite(infK.absErr) && infK.absErr < bestErr
                bestErr = infK.absErr;
                bestInfo = infK;
                bestDy = dk;
            end
        catch MEk
            tblCell{k, 3} = 'Không áp dụng';
            tblCell{k, 4} = '—';
            tblCell{k, 5} = MEk.message;
        end
    end

    app.T4Table = setTableSchema(app, app.T4Table, tblCell, ...
        {'Phương pháp', 'Bậc sai số', 'Giá trị đạo hàm', 'Sai số', 'Ghi chú'}, ...
        {152, 76, 114, 92, '1x'});

    if isempty(bestInfo)
        bestInfo = firstInfo;
        bestDy = firstDy;
    end
    if isempty(bestInfo)
        error('PPT:NoValidDeriv', 'Không có công thức đạo hàm nào áp dụng được tại x₀ đã nhập.');
    end

    app.T4KpiDyVal.Text = sprintf('%.8f', bestDy);
    app.T4FormulaArea.Value = {['Chính xác nhất: ' bestInfo.methodLabel ' (' bestInfo.orderLabel ')'], bestInfo.formulaStr};
    if isFunc
        app.T4KpiErrTitle.Text = 'Sai số tuyệt đối & %';
        app.T4KpiExactVal.Text = fmtFinite(app, bestInfo.exactDy, '%.8f', 'N/A');
        app.T4KpiErrVal.Text   = fmtErrPair(app, bestInfo.absErr, bestInfo.relErrPct);
        setNote(app, app.T4NoteLbl, sprintf('So sánh hoàn tất: %s (%s) đạt sai số nhỏ nhất %.2e.', ...
            bestInfo.methodLabel, bestInfo.orderLabel, bestInfo.absErr), 'ok');

        ax = app.T4Axes;
        cla(ax, 'reset');
        hold(ax, 'on');
        span = max(8 * h, 1.0);
        xPlot = linspace(x0 - span, x0 + span, 300);
        yPlot = safePlotCurve(app, fx, xPlot);
        xLoc = linspace(x0 - 0.55 * span, x0 + 0.55 * span, 80);
        plot(ax, xPlot, yPlot, '-', 'Color', [0.114 0.306 0.847], 'LineWidth', 2.0, 'DisplayName', 'f(x)');
        if isSecond
            slope1 = (double(fx(x0 + h)) - double(fx(x0 - h))) / (2 * h);
            if ~isfinite(slope1) || ~isreal(slope1), slope1 = 0; end
            yOsc = bestInfo.y0 + slope1 .* (xLoc - x0) + 0.5 * bestDy .* ((xLoc - x0) .^ 2);
            plot(ax, xLoc, yOsc, '--', 'Color', [0.863 0.149 0.149], 'LineWidth', 1.9, 'DisplayName', sprintf('Parabol mật tiếp (%s)', bestInfo.orderLabel));
        else
            yTan = bestInfo.y0 + bestDy .* (xLoc - x0);
            plot(ax, xLoc, yTan, '--', 'Color', [0.863 0.149 0.149], 'LineWidth', 1.9, 'DisplayName', sprintf('Tiếp tuyến tối ưu (%s)', bestInfo.methodLabel));
        end
        plot(ax, x0, bestInfo.y0, 'o', 'Color', [0.725 0.110 0.110], 'MarkerFaceColor', [0.863 0.149 0.149], 'MarkerSize', 8, 'DisplayName', sprintf('x₀ = %.4g', x0));
        hold(ax, 'off');
        legend(ax, 'Location', 'best', 'FontName', 'Segoe UI', 'FontSize', 8.5, 'Interpreter', 'none');
        styleAxes(app, ax, sprintf('So sánh đạo hàm - Tối ưu: %s (%s)', bestInfo.methodLabel, bestInfo.orderLabel), 'x', 'y');
    else
        app.T4KpiErrTitle.Text = 'Bước lưới & Bậc sai số';
        app.T4KpiExactVal.Text = 'N/A (Dữ liệu rời rạc)';
        app.T4KpiErrVal.Text   = sprintf('h ≈ %.5g (%s)', bestInfo.h, bestInfo.orderLabel);
        setNote(app, app.T4NoteLbl, sprintf('Đã đối chiếu các công thức đạo hàm cho dữ liệu (x, y) tại x₀ = %.5g.', x0), 'ok');
    end
    app.LastSummary.t4 = sprintf('[So sánh đạo hàm] %s(%.5g) tối ưu = %.10f (%s, %s)', ...
        derivSym, x0, bestDy, bestInfo.methodLabel, bestInfo.orderLabel);
catch ME
    showErr(app, 'Lỗi so sánh đạo hàm', ME.message, app.T4NoteLbl);
end

%#CALLBACK:T4ImportPushed
if importXYFromFile(app, app.T4XEdit, app.T4YEdit, app.T4NoteLbl)
    app.T4ModeDD.Value = 'Dữ liệu (x, y)';
    if strcmp(app.T4MethodDD.Value, 'Ngoại suy Richardson')
        app.T4MethodDD.Value = 'Xấp xỉ trung tâm';
    end
    updateT4Controls(app);
end

%#CALLBACK:T4ClearPushed
app.T4KpiDyTitle.Text  = 'Đạo hàm gần đúng f''(x₀)';
app.T4KpiErrTitle.Text = 'Sai số tuyệt đối & %';
app.T4KpiDyVal.Text    = '—';
app.T4KpiExactVal.Text = '—';
app.T4KpiErrVal.Text   = '—';
app.T4FormulaArea.Value = {'Chưa tính đạo hàm.'};
app.T4Table.Data = {};
app.LastSummary.t4 = '';
cla(app.T4Axes, 'reset');
styleAxes(app, app.T4Axes, 'Đồ thị hàm số và tiếp tuyến / độ cong tại x₀', 'x', 'y');
setNote(app, app.T4NoteLbl, 'Đã xóa kết quả Tab 4.', 'normal');

%#CALLBACK:T4ExportHtmlPushed
if strcmp(app.T4ModeDD.Value, 'Hàm số f(x)')
    srcVal = char(app.T4FxEdit.Value);
else
    srcVal = ['x = ' joinText(app, app.T4XEdit.Value) '; y = ' joinText(app, app.T4YEdit.Value)];
end
meta = struct( ...
    'title', 'Báo cáo kết quả - Đạo hàm số cấp 1, cấp 2 & Richardson', ...
    'tabName', '4. Đạo hàm', ...
    'methodName', sprintf('%s (%s)', char(app.T4MethodDD.Value), char(app.T4OrderDD.Value)), ...
    'inputs', {{ ...
        'Chế độ nhập', char(app.T4ModeDD.Value); ...
        'Hàm số / Dữ liệu', srcVal; ...
        'Điểm tính x₀ & Bước h', sprintf('x₀ = %.8g, h = %.6g', app.T4X0Edit.Value, app.T4HEdit.Value); ...
        'Phương pháp chọn', char(app.T4MethodDD.Value)}}, ...
    'kpis', {{ ...
        char(app.T4KpiDyTitle.Text),    char(app.T4KpiDyVal.Text); ...
        char(app.T4KpiExactTitle.Text), char(app.T4KpiExactVal.Text); ...
        char(app.T4KpiErrTitle.Text),   char(app.T4KpiErrVal.Text)}});
exportTabHtml(app, app.T4Axes, app.T4Table, 'baocao_tab4_dao_ham.html', meta, app.T4NoteLbl);

%#CALLBACK:T4ExportPngPushed
exportAxesPng(app, app.T4Axes, 'tab4_dao_ham.png', app.T4NoteLbl);

%#CALLBACK:T4ExportCsvPushed
exportTableDataCsv(app, app.T4Table, 'tab4_dao_ham.csv', app.T4NoteLbl);

%#CALLBACK:T4CopyPushed
copySummaryText(app, 't4', app.T4NoteLbl);
