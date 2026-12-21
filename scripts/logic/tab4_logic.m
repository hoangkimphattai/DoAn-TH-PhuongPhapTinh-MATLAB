%#CALLBACK:T4ModeChanged
if strcmp(app.T4ModeDD.Value, 'Hàm số f(x)') && strcmp(app.T4MethodDD.Value, 'Đạo hàm nội suy Lagrange')
    app.T4MethodDD.Value = 'Xấp xỉ trung tâm';
    setNote(app, app.T4NoteLbl, 'Đã tự chuyển sang Xấp xỉ trung tâm (Đạo hàm nội suy Lagrange chỉ dùng cho dữ liệu (x, y)).', 'normal');
end
updateT4Controls(app);

%#CALLBACK:T4MethodChanged
if strcmp(app.T4MethodDD.Value, 'Đạo hàm nội suy Lagrange') && strcmp(app.T4ModeDD.Value, 'Hàm số f(x)')
    app.T4ModeDD.Value = 'Dữ liệu (x, y)';
    setNote(app, app.T4NoteLbl, 'Đã tự chuyển sang chế độ Dữ liệu (x, y) cho Đạo hàm nội suy Lagrange.', 'normal');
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
    else
        orderKey = 'Oh2';
    end

    switch methodUi
        case 'Xấp xỉ tiến'
            mKey = 'tien';
        case 'Xấp xỉ lùi'
            mKey = 'lui';
        case 'Xấp xỉ trung tâm'
            mKey = 'trungtam';
            orderKey = 'Oh2';
        case 'Đạo hàm nội suy Lagrange'
            mKey = 'lagrange';
    end

    if isFunc && ~strcmp(mKey, 'lagrange')
        fxStr = strtrim(app.T4FxEdit.Value);
        [fx, ~] = parseFunctionInput(fxStr);
        h = app.T4HEdit.Value;
        [dy, info] = DaoHamHamSo(fxStr, x0, h, mKey, orderKey);

        app.T4KpiErrTitle.Text = 'Sai số tuyệt đối & %';
        app.T4KpiDyVal.Text    = sprintf('%.8f', dy);
        app.T4KpiExactVal.Text = sprintf('%.8f', info.exactDy);
        app.T4KpiErrVal.Text   = fmtErrPair(app, info.absErr, info.relErrPct);
        app.T4FormulaArea.Value = {info.formulaStr, sprintf('Bậc: %s | h = %.5g | Nguồn tham chiếu: %s', info.orderLabel, info.h, info.exactSource)};

        ax = app.T4Axes;
        cla(ax, 'reset');
        hold(ax, 'on');
        span = max(8 * h, 1.0);
        xPlot = linspace(x0 - span, x0 + span, 300);
        yPlot = safePlotCurve(app, fx, xPlot);
        xTan = linspace(x0 - 0.55 * span, x0 + 0.55 * span, 80);
        yTan = info.y0 + dy .* (xTan - x0);

        plot(ax, xPlot, yPlot, '-', 'Color', [0.114 0.306 0.847], 'LineWidth', 2.0, 'DisplayName', 'f(x)');
        plot(ax, xTan, yTan, '--', 'Color', [0.863 0.149 0.149], 'LineWidth', 1.9, 'DisplayName', sprintf('Tiếp tuyến (f''=%.5g)', dy));
        plot(ax, x0, info.y0, 'o', 'Color', [0.725 0.110 0.110], 'MarkerFaceColor', [0.863 0.149 0.149], 'MarkerSize', 8, 'DisplayName', sprintf('(x₀, y₀) = (%.4g, %.4g)', x0, info.y0));
    else
        x = parseNumericVector(joinText(app, app.T4XEdit.Value), 'x');
        y = parseNumericVector(joinText(app, app.T4YEdit.Value), 'y');
        if strcmp(mKey, 'lagrange')
            [dy, info] = DaoHamNoiSuyLagrange(x, y, x0);
        else
            [dy, info] = DaoHamDuLieu(x, y, x0, mKey, orderKey);
        end
        app.T4HEdit.Value = info.h;
        app.T4KpiErrTitle.Text = 'Bước lưới & Bậc sai số';
        app.T4KpiDyVal.Text    = sprintf('%.8f', dy);
        app.T4KpiExactVal.Text = 'N/A (Dữ liệu rời rạc)';
        app.T4KpiErrVal.Text   = sprintf('h ≈ %.5g (%s)', info.h, info.orderLabel);
        app.T4FormulaArea.Value = {info.formulaStr, sprintf('Chế độ: %s | %s', info.mode, info.orderLabel)};

        ax = app.T4Axes;
        cla(ax, 'reset');
        hold(ax, 'on');
        [xs, perm] = sort(x); ys = y(perm);
        span = max(0.28 * (xs(end) - xs(1)), 0.3);
        xTan = linspace(x0 - span, x0 + span, 80);
        yTan = info.y0 + dy .* (xTan - x0);
        if strcmp(mKey, 'lagrange')
            xFine = linspace(min([xs(:); x0]), max([xs(:); x0]), 250);
            plot(ax, xFine, polyval(info.coeffs, xFine), '-', 'Color', [0.114 0.306 0.847], 'LineWidth', 2.0, 'DisplayName', 'Đa thức nội suy Lagrange P(x)');
            plot(ax, xs, ys, 'o', 'Color', [0.059 0.165 0.373], 'MarkerFaceColor', [0.961 0.620 0.043], 'MarkerSize', 7, 'DisplayName', 'Mốc dữ liệu (x, y)');
        else
            plot(ax, xs, ys, '-o', 'Color', [0.114 0.306 0.847], 'MarkerFaceColor', [0.961 0.620 0.043], 'LineWidth', 1.6, 'MarkerSize', 6, 'DisplayName', 'Dữ liệu (x, y)');
        end
        plot(ax, xTan, yTan, '--', 'Color', [0.863 0.149 0.149], 'LineWidth', 2.0, 'DisplayName', sprintf('Tiếp tuyến tại x₀ (f''=%.5g)', dy));
        plot(ax, x0, info.y0, 'p', 'Color', [0.725 0.110 0.110], 'MarkerFaceColor', [0.863 0.149 0.149], 'MarkerSize', 10, 'DisplayName', sprintf('Điểm tính x₀ = %.4g', x0));
    end

    hold(ax, 'off');
    legend(ax, 'Location', 'best', 'FontName', 'Segoe UI', 'FontSize', 9, 'Interpreter', 'none');
    styleAxes(app, ax, sprintf('Đạo hàm số - %s (%s)', info.methodLabel, info.orderLabel), 'x', 'y');
    noteTxt = sprintf('Hoàn tất: f''(%.5g) ≈ %.8f (%s, %s).', x0, dy, info.methodLabel, info.orderLabel);
    noteMode = 'ok';
    if ~isempty(info.note)
        noteTxt = [noteTxt ' ' info.note];
    end
    if isfield(info, 'warningMsg') && ~isempty(info.warningMsg)
        noteTxt = [noteTxt ' ' info.warningMsg];
        noteMode = 'warn';
    end
    setNote(app, app.T4NoteLbl, noteTxt, noteMode);
catch ME
    showErr(app, 'Lỗi tính đạo hàm', ME.message, app.T4NoteLbl);
end

%#CALLBACK:T4SamplePushed
idx = mod(app.SampleIdx.t4, 3) + 1;
app.SampleIdx.t4 = idx;
if idx == 1
    app.T4ModeDD.Value = 'Hàm số f(x)';
    app.T4FxEdit.Value = 'exp(x)';
    app.T4X0Edit.Value = 1.0;
    app.T4HEdit.Value = 0.05;
    app.T4MethodDD.Value = 'Xấp xỉ trung tâm';
    msg = 'Chế độ Hàm số: f(x) = e^x tại x₀ = 1, h = 0.05 (Trung tâm O(h²))';
elseif idx == 2
    app.T4ModeDD.Value = 'Dữ liệu (x, y)';
    app.T4XEdit.Value = {'0, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7, 0.8, 0.9, 1.0'};
    app.T4YEdit.Value = {'0, 0.09983, 0.19867, 0.29552, 0.38942, 0.47943, 0.56464, 0.64422, 0.71736, 0.78333, 0.84147'};
    app.T4X0Edit.Value = 0.5;
    app.T4MethodDD.Value = 'Xấp xỉ trung tâm';
    msg = 'Chế độ Dữ liệu (x, y): bảng sin(x) tại x₀ = 0.5 (tự suy h = 0.1)';
else
    app.T4ModeDD.Value = 'Dữ liệu (x, y)';
    app.T4XEdit.Value = {'0, 0.3, 1.1, 2.5'};
    app.T4YEdit.Value = {'-1, 0.401, 6.073, 45.875'};
    app.T4X0Edit.Value = 0.85;
    app.T4MethodDD.Value = 'Đạo hàm nội suy Lagrange';
    msg = 'Điểm cộng: Đạo hàm nội suy Lagrange trên lưới không đều tại x₀ = 0.85 (ngoài mốc)';
end
updateT4Controls(app);
setNote(app, app.T4NoteLbl, ['Đã nạp ví dụ mẫu: ' msg], 'normal');

%#CALLBACK:T4ClearPushed
app.T4KpiErrTitle.Text = 'Sai số tuyệt đối & %';
app.T4KpiDyVal.Text    = '—';
app.T4KpiExactVal.Text = '—';
app.T4KpiErrVal.Text   = '—';
app.T4FormulaArea.Value = {'Chưa tính đạo hàm.'};
cla(app.T4Axes, 'reset');
styleAxes(app, app.T4Axes, 'Đồ thị hàm số và đường tiếp tuyến tại x₀', 'x', 'y');
setNote(app, app.T4NoteLbl, 'Đã xóa kết quả Tab 4.', 'normal');
