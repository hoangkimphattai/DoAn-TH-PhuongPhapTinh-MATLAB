%#CALLBACK:T2CalcPushed
try
    x = parseNumericVector(joinText(app, app.T2XEdit.Value), 'x');
    y = parseNumericVector(joinText(app, app.T2YEdit.Value), 'y');
    xq = app.T2XqEdit.Value;
    method = app.T2MethodDD.Value;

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

    app.T2KpiValVal.Text  = sprintf('%.8f', yVal);
    app.T2KpiDegVal.Text  = sprintf('Bậc %d (%d mốc)', numel(x) - 1, numel(x));
    app.T2KpiDiffVal.Text = sprintf('%.2e', diffVal);

    if xq < min(x) || xq > max(x)
        setNote(app, app.T2NoteLbl, sprintf('Cảnh báo ngoại suy: x* = %.6g nằm ngoài [%.5g, %.5g], đa thức bậc cao có thể dao động mạnh.', xq, min(x), max(x)), 'warn');
    else
        setNote(app, app.T2NoteLbl, sprintf('Nội suy %s thành công (thuần số, khớp đa thức với độ lệch %.2e).', method, diffVal), 'ok');
    end

    % Hien thi bang ty hieu Newton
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
    setTableSchema(app, app.T2Table, tblCell, colNames, repmat({'1x'}, 1, n + 1));

    % Ve do thi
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
    legend(ax, 'Location', 'best', 'FontName', 'Segoe UI', 'FontSize', 9, 'Interpreter', 'none');
    styleAxes(app, ax, sprintf('Đường cong %s (bậc %d)', method, numel(x) - 1), 'x', 'y');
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
    [cL, sL] = LagrangePoly(x, y);
    [cN, sN, nStr] = NewtonPoly(x, y);
    valDiff = abs(yN - yL);
    coefDiff = max(abs(cN - cL));

    app.T2KpiValVal.Text  = sprintf('%.8f', yN);
    app.T2KpiDegVal.Text  = sprintf('Bậc %d (%d mốc)', numel(x) - 1, numel(x));
    app.T2KpiDiffVal.Text = sprintf('%.2e', valDiff);
    app.T2PolyArea.Value  = {['Dạng rút gọn: ' sN], '', ['Dạng Newton: ' nStr]};

    setTableSchema(app, app.T2Table, { ...
        'Nội suy Newton',   sprintf('%.10f', yN), sprintf('%.2e', coefDiff), sN; ...
        'Nội suy Lagrange', sprintf('%.10f', yL), sprintf('%.2e', coefDiff), sL}, ...
        {'Phương pháp', 'Giá trị P(x*)', 'Sai lệch hệ số max', 'Đa thức rút gọn'}, ...
        {130, 115, 118, '1x'});

    setNote(app, app.T2NoteLbl, sprintf('Xác nhận tính duy nhất của đa thức nội suy: |P_Newton(x*) - P_Lagrange(x*)| = %.2e.', valDiff), 'ok');

    ax = app.T2Axes;
    cla(ax, 'reset');
    hold(ax, 'on');
    xFine = linspace(min([x(:); xq]), max([x(:); xq]), 300);
    plot(ax, xFine, polyval(cN, xFine), '-', 'Color', [0.114 0.306 0.847], 'LineWidth', 2.4, 'DisplayName', 'Đa thức Newton');
    plot(ax, xFine, polyval(cL, xFine), '--', 'Color', [0.020 0.588 0.412], 'LineWidth', 1.8, 'DisplayName', 'Đa thức Lagrange (trùng khớp)');
    plot(ax, x, y, 'o', 'Color', [0.059 0.165 0.373], 'MarkerFaceColor', [0.961 0.620 0.043], 'MarkerSize', 7, 'DisplayName', 'Mốc dữ liệu');
    plot(ax, xq, yN, 'p', 'Color', [0.725 0.110 0.110], 'MarkerFaceColor', [0.863 0.149 0.149], 'MarkerSize', 11, 'DisplayName', sprintf('P(%.5g) = %.6g', xq, yN));
    hold(ax, 'off');
    legend(ax, 'Location', 'best', 'FontName', 'Segoe UI', 'FontSize', 9, 'Interpreter', 'none');
    styleAxes(app, ax, 'So sánh đa thức nội suy Newton và Lagrange', 'x', 'y');
catch ME
    showErr(app, 'Lỗi so sánh nội suy', ME.message, app.T2NoteLbl);
end

%#CALLBACK:T2SamplePushed
samples = { ...
    '0.1, 0.2, 0.3, 0.4', '0.09983, 0.19867, 0.29552, 0.38942', 0.14, 'Lab5: bảng sin(x) tại x* = 0.14'; ...
    '-1, 0, 2, 3', '-11, -5, 1, 25', 1.5, 'Đa thức chính xác 2x³ - 3x² + x - 5 trên lưới không đều'; ...
    '0, 1, 2.5, 4, 5', '1.0, 2.718, 12.182, 54.598, 148.413', 3.0, 'Dữ liệu e^x trên 5 mốc không đều tại x* = 3.0'};
idx = mod(app.SampleIdx.t2, size(samples, 1)) + 1;
app.SampleIdx.t2 = idx;
app.T2XEdit.Value = {samples{idx, 1}};
app.T2YEdit.Value = {samples{idx, 2}};
app.T2XqEdit.Value = samples{idx, 3};
setNote(app, app.T2NoteLbl, ['Đã nạp ví dụ mẫu: ' samples{idx, 4}], 'normal');

%#CALLBACK:T2ClearPushed
app.T2KpiValVal.Text  = '—';
app.T2KpiDegVal.Text  = '—';
app.T2KpiDiffVal.Text = '—';
app.T2PolyArea.Value  = {'Chưa tính đa thức nội suy.'};
app.T2Table.Data = {};
cla(app.T2Axes, 'reset');
styleAxes(app, app.T2Axes, 'Đường cong nội suy P(x) và các mốc dữ liệu', 'x', 'y');
setNote(app, app.T2NoteLbl, 'Đã xóa kết quả Tab 2.', 'normal');
