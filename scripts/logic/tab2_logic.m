%#CALLBACK:T2PresetChanged
switch app.T2PresetDD.Value
    case 'Lab5: Bảng sin(x) (4 mốc)'
        app.T2XEdit.Value = {'0.1, 0.2, 0.3, 0.4'};
        app.T2YEdit.Value = {'0.09983, 0.19867, 0.29552, 0.38942'};
        app.T2XqEdit.Value = 0.14;
        app.T2MethodDD.Value = 'Nội suy Newton';
        msg = 'Lab5: bảng sin(x) tại x* = 0.14.';
    case 'Đa thức bậc 3 lưới không đều'
        app.T2XEdit.Value = {'-1, 0, 2, 3'};
        app.T2YEdit.Value = {'-11, -5, 1, 25'};
        app.T2XqEdit.Value = 1.5;
        app.T2MethodDD.Value = 'Nội suy Lagrange';
        msg = 'Đa thức chính xác 2x³ - 3x² + x - 5 trên lưới không đều tại x* = 1.5.';
    case 'Hàm mũ e^x (5 mốc)'
        app.T2XEdit.Value = {'0, 1, 2.5, 4, 5'};
        app.T2YEdit.Value = {'1.0, 2.718, 12.182, 54.598, 148.413'};
        app.T2XqEdit.Value = 3.0;
        app.T2MethodDD.Value = 'Nội suy Newton';
        msg = 'Dữ liệu e^x trên 5 mốc không đều tại x* = 3.0.';
    otherwise
        xr = linspace(-1, 1, 11);
        yr = 1 ./ (1 + 25 .* xr.^2);
        app.T2XEdit.Value = {fmtVectorText(app, xr)};
        app.T2YEdit.Value = {fmtVectorText(app, yr)};
        app.T2XqEdit.Value = 0.85;
        app.T2MethodDD.Value = 'Spline bậc 3 tự nhiên';
        msg = 'Hiện tượng Runge f(x) = 1/(1+25x²) trên 11 mốc [-1, 1] tại x* = 0.85 (hãy nhấn So sánh 3 PP!).';
end
setNote(app, app.T2NoteLbl, ['Đã nạp ví dụ: ' msg], 'normal');

%#CALLBACK:T2CalcPushed
try
    x = parseNumericVector(joinText(app, app.T2XEdit.Value), 'x');
    y = parseNumericVector(joinText(app, app.T2YEdit.Value), 'y');
    xq = app.T2XqEdit.Value;
    method = app.T2MethodDD.Value;

    if strcmp(method, 'Spline bậc 3 tự nhiên')
        [yVal, sInfo] = SplineBacBa(x, y, xq);
        diffSN = NaN;
        try
            yN = NewtonInterpolation(x, y, xq);
            diffSN = abs(yVal - yN);
        catch
        end

        app.T2KpiValTitle.Text  = 'Giá trị Spline S(x*)';
        app.T2KpiDegTitle.Text  = 'Số đoạn Spline';
        app.T2KpiDiffTitle.Text = 'Chênh lệch vs Newton';
        app.T2KpiValVal.Text    = sprintf('%.8f', yVal);
        app.T2KpiDegVal.Text    = sprintf('%d đoạn (%d mốc)', sInfo.nSegments, numel(x));
        app.T2KpiDiffVal.Text   = fmtFinite(app, diffSN, '%.2e', '—');
        app.T2PolyArea.Value    = sInfo.segmentEqs;

        if sInfo.isExtrapolation
            setNote(app, app.T2NoteLbl, sInfo.warningMsg, 'warn');
        else
            setNote(app, app.T2NoteLbl, [sInfo.note sprintf(' S(%.5g) = %.8f.', xq, yVal)], 'ok');
        end

        nSeg = sInfo.nSegments;
        tblCell = cell(nSeg, 6);
        for i = 1:nSeg
            tblCell{i, 1} = sprintf('%d', i);
            tblCell{i, 2} = sprintf('[%.4g, %.4g]', sInfo.xNodes(i), sInfo.xNodes(i + 1));
            tblCell{i, 3} = sprintf('%.6g', sInfo.coeffs(i, 1));
            tblCell{i, 4} = sprintf('%.6g', sInfo.coeffs(i, 2));
            tblCell{i, 5} = sprintf('%.6g', sInfo.coeffs(i, 3));
            tblCell{i, 6} = sprintf('%.6g', sInfo.coeffs(i, 4));
        end
        app.T2Table = setTableSchema(app, app.T2Table, tblCell, ...
            {'Đoạn i', 'Khoảng x', 'a_i', 'b_i', 'c_i', 'd_i'}, ...
            {56, 128, '1x', '1x', '1x', '1x'});

        ax = app.T2Axes;
        cla(ax, 'reset');
        hold(ax, 'on');
        xLo = min([x(:); xq]);
        xHi = max([x(:); xq]);
        pad = max(0.06 * (xHi - xLo), 0.08);
        xFine = linspace(xLo - pad, xHi + pad, 350);
        yFine = sInfo.evalFcn(xFine);
        plot(ax, xFine, yFine, '-', 'Color', [0.863 0.149 0.149], 'LineWidth', 2.2, 'DisplayName', 'Spline bậc 3 tự nhiên S(x)');
        plot(ax, x, y, 'o', 'Color', [0.059 0.165 0.373], 'MarkerFaceColor', [0.961 0.620 0.043], 'MarkerSize', 7, 'DisplayName', 'Mốc dữ liệu (x_i, y_i)');
        plot(ax, xq, yVal, 'p', 'Color', [0.114 0.306 0.847], 'MarkerFaceColor', [0.114 0.306 0.847], 'MarkerSize', 11, 'DisplayName', sprintf('S(%.5g) = %.6g', xq, yVal));
        hold(ax, 'off');
        legend(ax, 'Location', 'best', 'FontName', 'Segoe UI', 'FontSize', 8.5, 'Interpreter', 'none');
        styleAxes(app, ax, sprintf('Spline bậc 3 tự nhiên (%d đoạn, trơn C²)', nSeg), 'x', 'y');
        app.LastSummary.t2 = sprintf('[Nội suy - Spline bậc 3] %d mốc (%d đoạn), x* = %.6g => S(x*) = %.10f (|S - P_N| = %s)', ...
            numel(x), nSeg, xq, yVal, fmtFinite(app, diffSN, '%.2e', 'N/A'));
        return;
    end

    [yN, ~, ddTbl] = NewtonInterpolation(x, y, xq);
    yL = Lagrange(x, y, xq);
    diffVal = abs(yN - yL);

    if strcmp(method, 'Nội suy Newton')
        [coeffs, polyStr, newtonStr] = NewtonPoly(x, y);
        yVal = yN;
        app.T2PolyArea.Value = {['Dạng rút gọn: ' polyStr], '', ['Dạng Newton: ' newtonStr]};
    else
        [coeffs, polyStr] = LagrangePoly(x, y);
        yVal = yL;
        app.T2PolyArea.Value = {['Dạng rút gọn: ' polyStr]};
    end

    app.T2KpiValTitle.Text  = 'Giá trị nội suy P(x*)';
    app.T2KpiDegTitle.Text  = 'Bậc đa thức n';
    app.T2KpiDiffTitle.Text = 'Chênh lệch |P_N - P_L|';
    app.T2KpiValVal.Text    = sprintf('%.8f', yVal);
    app.T2KpiDegVal.Text    = sprintf('Bậc %d (%d mốc)', numel(x) - 1, numel(x));
    app.T2KpiDiffVal.Text   = sprintf('%.2e', diffVal);

    if xq < min(x) || xq > max(x)
        setNote(app, app.T2NoteLbl, sprintf('Cảnh báo ngoại suy: x* = %.6g nằm ngoài [%.5g, %.5g], đa thức bậc cao có thể dao động mạnh.', xq, min(x), max(x)), 'warn');
    else
        setNote(app, app.T2NoteLbl, sprintf('%s thành công (thuần số, khớp đa thức với độ lệch %.2e).', method, diffVal), 'ok');
    end

    n = numel(x);
    colNames = cell(1, n + 1);
    colNames{1} = 'x_i';
    colNames{2} = 'f[x_i]';
    for c = 3:(n + 1)
        colNames{c} = sprintf('Tỷ hiệu bậc %d', c - 2);
    end
    tblCell = cell(n, n + 1);
    for r = 1:n
        tblCell{r, 1} = sprintf('%.5g', x(r));
        for c = 1:(n - r + 1)
            tblCell{r, c + 1} = sprintf('%.6g', ddTbl(r, c));
        end
        for c = (n - r + 2):n
            tblCell{r, c + 1} = '';
        end
    end
    app.T2Table = setTableSchema(app, app.T2Table, tblCell, colNames, repmat({'1x'}, 1, n + 1));

    ax = app.T2Axes;
    cla(ax, 'reset');
    hold(ax, 'on');
    xLo = min([x(:); xq]);
    xHi = max([x(:); xq]);
    pad = max(0.08 * (xHi - xLo), 0.1);
    xFine = linspace(xLo - pad, xHi + pad, 300);
    yFine = polyval(coeffs, xFine);
    plot(ax, xFine, yFine, '-', 'Color', [0.114 0.306 0.847], 'LineWidth', 2.0, 'DisplayName', ['Đa thức ' method]);
    plot(ax, x, y, 'o', 'Color', [0.059 0.165 0.373], 'MarkerFaceColor', [0.961 0.620 0.043], 'MarkerSize', 7, 'DisplayName', 'Mốc dữ liệu (x_i, y_i)');
    plot(ax, xq, yVal, 'p', 'Color', [0.725 0.110 0.110], 'MarkerFaceColor', [0.863 0.149 0.149], 'MarkerSize', 11, 'DisplayName', sprintf('P(%.5g) = %.6g', xq, yVal));
    hold(ax, 'off');
    legend(ax, 'Location', 'northwest', 'FontName', 'Segoe UI', 'FontSize', 8.5, 'Interpreter', 'none');
    styleAxes(app, ax, sprintf('Đường cong %s (bậc %d)', method, numel(x) - 1), 'x', 'y');
    app.LastSummary.t2 = sprintf('[%s] %d mốc (bậc %d), x* = %.6g => P(x*) = %.10f | %s', ...
        method, numel(x), numel(x) - 1, xq, yVal, polyStr);
catch ME
    showErr(app, 'Lỗi nội suy', ME.message, app.T2NoteLbl);
end

%#CALLBACK:T2ComparePushed
try
    x = parseNumericVector(joinText(app, app.T2XEdit.Value), 'x');
    y = parseNumericVector(joinText(app, app.T2YEdit.Value), 'y');
    xq = app.T2XqEdit.Value;

    yL = Lagrange(x, y, xq);
    yN = NewtonInterpolation(x, y, xq);
    [yS, sInfo] = SplineBacBa(x, y, xq);
    [cL, sL] = LagrangePoly(x, y);
    [cN, sN, nStr] = NewtonPoly(x, y);
    valDiffNL = abs(yN - yL);
    valDiffSN = abs(yS - yN);

    app.T2KpiValTitle.Text  = 'Giá trị Spline / Newton';
    app.T2KpiDegTitle.Text  = 'Bậc đa thức / Đoạn';
    app.T2KpiDiffTitle.Text = 'Độ lệch |S - P_N|';
    app.T2KpiValVal.Text    = sprintf('%.6f / %.6f', yS, yN);
    app.T2KpiDegVal.Text    = sprintf('Bậc %d / %d đoạn', numel(x) - 1, sInfo.nSegments);
    app.T2KpiDiffVal.Text   = sprintf('%.2e', valDiffSN);
    app.T2PolyArea.Value    = {['Đa thức rút gọn: ' sN], '', ['Dạng Newton: ' nStr], '', sInfo.note};

    app.T2Table = setTableSchema(app, app.T2Table, { ...
        'Nội suy Newton',        sprintf('%.10f', yN), '0',                    sN; ...
        'Nội suy Lagrange',      sprintf('%.10f', yL), sprintf('%.2e', valDiffNL), sL; ...
        'Spline bậc 3 tự nhiên', sprintf('%.10f', yS), sprintf('%.2e', valDiffSN), sInfo.note}, ...
        {'Phương pháp', 'Giá trị tại x*', 'Chênh lệch', 'Biểu diễn / Ghi chú'}, ...
        {148, 108, 96, '1x'});

    setNote(app, app.T2NoteLbl, sprintf('Đối chiếu 3 PP xong: |P_N - P_L| = %.2e; |S(x*) - P_N(x*)| = %.2e.', valDiffNL, valDiffSN), 'ok');

    ax = app.T2Axes;
    cla(ax, 'reset');
    hold(ax, 'on');
    xFine = linspace(min([x(:); xq]), max([x(:); xq]), 360);
    plot(ax, xFine, polyval(cN, xFine), '-', 'Color', [0.114 0.306 0.847], 'LineWidth', 2.2, 'DisplayName', 'Đa thức Newton');
    plot(ax, xFine, polyval(cL, xFine), '--', 'Color', [0.020 0.588 0.412], 'LineWidth', 1.7, 'DisplayName', 'Đa thức Lagrange');
    plot(ax, xFine, sInfo.evalFcn(xFine), '-', 'Color', [0.863 0.149 0.149], 'LineWidth', 2.2, 'DisplayName', 'Spline bậc 3 tự nhiên');
    plot(ax, x, y, 'o', 'Color', [0.059 0.165 0.373], 'MarkerFaceColor', [0.961 0.620 0.043], 'MarkerSize', 6.5, 'DisplayName', 'Mốc dữ liệu');
    plot(ax, xq, yS, 'p', 'Color', [0.725 0.110 0.110], 'MarkerFaceColor', [0.863 0.149 0.149], 'MarkerSize', 10, 'DisplayName', sprintf('S(%.5g) = %.5g', xq, yS));
    hold(ax, 'off');
    yl2 = ylim(ax);
    ySpan2 = max(yl2(2) - yl2(1), 0.2);
    ylim(ax, [yl2(1), yl2(2) + 0.24 * ySpan2]);
    legend(ax, 'Location', 'north', 'NumColumns', 2, 'FontName', 'Segoe UI', 'FontSize', 8.0, 'Interpreter', 'none');
    styleAxes(app, ax, 'So sánh đa thức Newton, Lagrange và Spline bậc 3 tự nhiên', 'x', 'y');
    app.LastSummary.t2 = sprintf('[So sánh 3 PP nội suy] %d mốc, x* = %.6g => Newton = %.8f, Lagrange = %.8f, Spline = %.8f', ...
        numel(x), xq, yN, yL, yS);
catch ME
    showErr(app, 'Lỗi so sánh nội suy', ME.message, app.T2NoteLbl);
end

%#CALLBACK:T2ImportPushed
importXYFromFile(app, app.T2XEdit, app.T2YEdit, app.T2NoteLbl);

%#CALLBACK:T2ClearPushed
app.T2KpiValTitle.Text  = 'Giá trị nội suy P(x*)';
app.T2KpiDegTitle.Text  = 'Bậc đa thức n';
app.T2KpiDiffTitle.Text = 'Chênh lệch |P_N - P_L|';
app.T2KpiValVal.Text    = '—';
app.T2KpiDegVal.Text    = '—';
app.T2KpiDiffVal.Text   = '—';
app.T2PolyArea.Value    = {'Chưa tính nội suy.'};
app.T2Table.Data = {};
app.LastSummary.t2 = '';
cla(app.T2Axes, 'reset');
styleAxes(app, app.T2Axes, 'Đường cong nội suy P(x) và các mốc dữ liệu', 'x', 'y');
setNote(app, app.T2NoteLbl, 'Đã xóa kết quả Tab 2.', 'normal');

%#CALLBACK:T2ExportHtmlPushed
meta = struct( ...
    'title', 'Báo cáo kết quả - Nội suy đa thức & Spline bậc 3', ...
    'tabName', '2. Nội suy', ...
    'methodName', char(app.T2MethodDD.Value), ...
    'inputs', {{ ...
        'Mảng mốc x', joinText(app, app.T2XEdit.Value); ...
        'Mảng giá trị y', joinText(app, app.T2YEdit.Value); ...
        'Điểm tính x*', sprintf('%.8g', app.T2XqEdit.Value); ...
        'Phương pháp chọn', char(app.T2MethodDD.Value)}}, ...
    'kpis', {{ ...
        char(app.T2KpiValTitle.Text),  char(app.T2KpiValVal.Text); ...
        char(app.T2KpiDegTitle.Text),  char(app.T2KpiDegVal.Text); ...
        char(app.T2KpiDiffTitle.Text), char(app.T2KpiDiffVal.Text)}});
exportTabHtml(app, app.T2Axes, app.T2Table, 'baocao_tab2_noi_suy.html', meta, app.T2NoteLbl);

%#CALLBACK:T2ExportPngPushed
exportAxesPng(app, app.T2Axes, 'tab2_noi_suy.png', app.T2NoteLbl);

%#CALLBACK:T2ExportCsvPushed
exportTableDataCsv(app, app.T2Table, 'tab2_noi_suy.csv', app.T2NoteLbl);

%#CALLBACK:T2CopyPushed
copySummaryText(app, 't2', app.T2NoteLbl);
