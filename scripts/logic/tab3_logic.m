%#CALLBACK:T3PresetChanged
switch app.T3PresetDD.Value
    case 'Lab6 Bài 2: Hàm mũ a·x^b'
        app.T3XEdit.Value = {'2.5, 3.5, 5, 6, 7.5, 10, 12.5, 15, 17.5, 20'};
        app.T3YEdit.Value = {'13, 11, 8.5, 8.2, 7, 6.2, 5.2, 4.8, 4.6, 4.3'};
        app.T3XqEdit.Value = 9;
        app.T3MethodDD.Value = 'Hàm mũ (y = a·x^b)';
        app.T3DegEdit.Value = 2;
        msg = 'Lab6 Bài 2: bộ dữ liệu hàm mũ a·x^b.';
    case 'Lab6 Bài 1: Hồi quy tuyến tính'
        app.T3XEdit.Value = {'1, 2, 3, 4, 5, 6, 7'};
        app.T3YEdit.Value = {'0.5, 2.5, 2.0, 4.0, 3.5, 6.0, 5.5'};
        app.T3XqEdit.Value = 4.5;
        app.T3MethodDD.Value = 'Tuyến tính (y = a₀ + a₁x)';
        app.T3DegEdit.Value = 2;
        msg = 'Lab6 Bài 1: hồi quy tuyến tính.';
    case 'Tăng trưởng: Hàm mũ e (a·e^(bx))'
        app.T3XEdit.Value = {'0, 1, 2, 3, 4, 5'};
        app.T3YEdit.Value = {'3.2, 5.02, 7.87, 12.34, 19.36, 30.36'};
        app.T3XqEdit.Value = 2.5;
        app.T3MethodDD.Value = 'Hàm mũ e (y = a·e^(bx))';
        app.T3DegEdit.Value = 2;
        msg = 'Dữ liệu tăng trưởng hàm mũ cơ số e.';
    case 'Bão hòa Michaelis-Menten'
        app.T3XEdit.Value = {'1, 2, 3, 5, 8, 12'};
        app.T3YEdit.Value = {'2.86, 4.44, 5.45, 6.67, 7.62, 8.28'};
        app.T3XqEdit.Value = 6;
        app.T3MethodDD.Value = 'Bão hòa (y = ax/(b+x))';
        app.T3DegEdit.Value = 2;
        msg = 'Mô hình bão hòa Michaelis-Menten y = ax/(b+x).';
    case 'Parabol bậc 2 (có x âm)'
        app.T3XEdit.Value = {'-3, -2, -1, 0, 1, 2, 3'};
        app.T3YEdit.Value = {'16.1, 6.9, 1.8, 0.9, 4.1, 10.8, 22.2'};
        app.T3XqEdit.Value = 1.5;
        app.T3MethodDD.Value = 'Đa thức bậc m';
        app.T3DegEdit.Value = 2;
        msg = 'Dữ liệu parabol có x âm (chỉ Tuyến tính & Đa thức bậc m khả dụng).';
    case 'Logarit: y = a + b·ln(x)'
        app.T3XEdit.Value = {'1, 2, 4, 8, 16, 32'};
        app.T3YEdit.Value = {'2.0, 4.08, 6.16, 8.24, 10.32, 12.40'};
        app.T3XqEdit.Value = 10;
        app.T3MethodDD.Value = 'Logarit (y = a + b·ln(x))';
        app.T3DegEdit.Value = 2;
        msg = 'Dữ liệu logarit y = 2 + 3·ln(x).';
    otherwise
        app.T3XEdit.Value = {'2020, 2021, 2022, 2023, 2024, 2025'};
        app.T3YEdit.Value = {'10.2, 13.5, 19.1, 27.4, 38.0, 51.3'};
        app.T3XqEdit.Value = 2026;
        app.T3MethodDD.Value = 'Đa thức bậc m';
        app.T3DegEdit.Value = 2;
        msg = 'Chuỗi năm 2020-2025: kiểm chứng hồi quy đa thức chuẩn hóa u=(x-μ)/σ + QR chống tràn số.';
end
setNote(app, app.T3NoteLbl, ['Đã nạp ví dụ: ' msg], 'normal');

%#CALLBACK:T3CalcPushed
try
    x = parseNumericVector(joinText(app, app.T3XEdit.Value), 'x');
    y = parseNumericVector(joinText(app, app.T3YEdit.Value), 'y');
    xq = app.T3XqEdit.Value;
    modelName = app.T3MethodDD.Value;
    n = numel(x);
    nParams = 2;

    switch modelName
        case 'Tuyến tính (y = a₀ + a₁x)'
            [~, ~, ~, info] = HoiQuyTuyenTinh(x, y);
        case 'Hàm mũ (y = a·x^b)'
            [~, ~, ~, info] = HoiQuyHamMu(x, y);
        case 'Hàm mũ e (y = a·e^(bx))'
            [~, ~, ~, info] = HoiQuyMuE(x, y);
        case 'Logarit (y = a + b·ln(x))'
            [~, ~, ~, info] = HoiQuyLogarit(x, y);
        case 'Bão hòa (y = ax/(b+x))'
            [~, ~, ~, info] = HoiQuyBaoHoa(x, y);
        case 'Đa thức bậc m'
            polyDeg = round(app.T3DegEdit.Value);
            nParams = polyDeg + 1;
            [~, ~, ~, info] = HoiQuyDaThuc(x, y, polyDeg);
    end

    if isfield(info, 'r2Adj')
        r2AdjVal = info.r2Adj;
    elseif n > nParams && isfinite(info.r2Original)
        r2AdjVal = 1 - (1 - info.r2Original) * (n - 1) / (n - nParams);
    else
        r2AdjVal = NaN;
    end

    yPred = info.predictFcn(xq);
    predOk = isfinite(yPred) && isreal(yPred);
    app.T3EqArea.Value = {info.eqStr, ...
        sprintf('R² gốc = %.6f | R² hiệu chỉnh = %s | R² tuyến tính = %.6f', ...
        info.r2Original, fmtFinite(app, r2AdjVal, '%.6f', 'N/A'), info.r2Linear)};
    if predOk
        app.T3KpiPredVal.Text = sprintf('%.6f', yPred);
    else
        app.T3KpiPredVal.Text = 'Ngoài miền XĐ';
    end
    app.T3KpiR2Val.Text   = sprintf('%.5f / %s', info.r2Original, fmtFinite(app, r2AdjVal, '%.5f', 'N/A'));
    app.T3KpiRmseVal.Text = sprintf('%.5g', info.rmse);

    hasWarn = (isfield(info, 'hasPoleInRange') && info.hasPoleInRange) || ...
              (isfield(info, 'warningMsg') && ~isempty(info.warningMsg));
    if hasWarn
        setNote(app, app.T3NoteLbl, info.warningMsg, 'warn');
    elseif ~predOk
        setNote(app, app.T3NoteLbl, sprintf('Hồi quy %s xong, nhưng điểm dự đoán x = %.5g nằm ngoài miền xác định.', info.modelName, xq), 'warn');
    else
        setNote(app, app.T3NoteLbl, sprintf('Hồi quy %s thành công (R² = %.5f, RMSE = %.5g, ŷ(%.5g) = %.6g).', info.modelName, info.r2Original, info.rmse, xq, yPred), 'ok');
    end

    yFit = info.predictFcn(x);
    tblCell = cell(n, 5);
    for k = 1:n
        tblCell{k, 1} = sprintf('%d', k);
        tblCell{k, 2} = sprintf('%.5g', x(k));
        tblCell{k, 3} = sprintf('%.5g', y(k));
        tblCell{k, 4} = sprintf('%.5g', yFit(k));
        tblCell{k, 5} = sprintf('%.3e', y(k) - yFit(k));
    end
    app.T3Table = setTableSchema(app, app.T3Table, tblCell, ...
        {'STT', 'x_i', 'y_i thực tế', 'ŷ_i mô hình', 'Phần dư e_i'}, ...
        {48, '1x', '1x', '1x', '1x'});

    ax = app.T3Axes;
    cla(ax, 'reset');
    hold(ax, 'on');
    xLo = min([x(:); xq]);
    xHi = max([x(:); xq]);
    if any(strcmp(info.key, {'hammu', 'logarit'}))
        xLo = max(xLo, max(1e-3, 0.5 * min(x)));
    end
    xFine = linspace(xLo, xHi, 300);
    yFine = safePlotCurve(app, info.predictFcn, xFine, y);

    plot(ax, x, y, 'o', 'Color', [0.059 0.165 0.373], 'MarkerFaceColor', [0.961 0.620 0.043], 'MarkerSize', 7, 'DisplayName', 'Dữ liệu thực nghiệm');
    plot(ax, xFine, yFine, '-', 'Color', [0.114 0.306 0.847], 'LineWidth', 2.2, 'DisplayName', info.eqStr);
    if predOk
        plot(ax, xq, yPred, 'p', 'Color', [0.725 0.110 0.110], 'MarkerFaceColor', [0.863 0.149 0.149], 'MarkerSize', 11, ...
            'DisplayName', sprintf('Dự đoán ŷ(%.5g) = %.5g', xq, yPred));
    end
    hold(ax, 'off');
    legend(ax, 'Location', 'best', 'FontName', 'Segoe UI', 'FontSize', 8.5, 'Interpreter', 'none');
    styleAxes(app, ax, sprintf('Hồi quy %s (R² = %.5f)', info.modelName, info.r2Original), 'x', 'y');
    app.LastSummary.t3 = sprintf('[Hồi quy - %s] %s | R² gốc = %.6f, R²_adj = %s, RMSE = %.5g, ŷ(%.5g) = %s', ...
        info.modelName, info.eqStr, info.r2Original, fmtFinite(app, r2AdjVal, '%.6f', 'N/A'), info.rmse, xq, app.T3KpiPredVal.Text);
catch ME
    showErr(app, 'Lỗi hồi quy', ME.message, app.T3NoteLbl);
end

%#CALLBACK:T3ComparePushed
try
    x = parseNumericVector(joinText(app, app.T3XEdit.Value), 'x');
    y = parseNumericVector(joinText(app, app.T3YEdit.Value), 'y');
    xq = app.T3XqEdit.Value;
    polyDeg = round(app.T3DegEdit.Value);

    [res, best] = SoSanhHoiQuy(x, y, polyDeg);
    if isempty(best)
        error('PPT:NoValidRegression', 'Không có mô hình hồi quy nào khả dụng cho bộ dữ liệu này.');
    end

    yPredBest = best.predictFcn(xq);
    predOk = isfinite(yPredBest) && isreal(yPredBest);
    app.T3EqArea.Value = {['Tốt nhất (#1): ' best.name], best.eqStr};
    if predOk
        app.T3KpiPredVal.Text = sprintf('%.6f', yPredBest);
    else
        app.T3KpiPredVal.Text = 'Ngoài miền XĐ';
    end
    app.T3KpiR2Val.Text   = sprintf('%.5f / %s', best.r2Original, fmtFinite(app, best.r2Adj, '%.5f', 'N/A'));
    app.T3KpiRmseVal.Text = sprintf('%.5g', best.rmse);

    if (isfield(best, 'hasPoleInRange') && best.hasPoleInRange) || (isfield(best, 'warningMsg') && ~isempty(best.warningMsg))
        setNote(app, app.T3NoteLbl, [sprintf('Mô hình #1: %s (R² = %.5f). ', best.name, best.r2Original) best.warningMsg], 'warn');
    else
        setNote(app, app.T3NoteLbl, sprintf('Xếp hạng 6 mô hình: #1 %s (R² = %.5f, R²_adj = %s, RMSE = %.4g).', ...
            best.name, best.r2Original, fmtFinite(app, best.r2Adj, '%.5f', 'N/A'), best.rmse), 'ok');
    end

    nM = numel(res);
    tblCell = cell(nM, 7);
    for k = 1:nM
        if res(k).valid
            tblCell{k, 1} = sprintf('#%d', k);
            tblCell{k, 2} = res(k).name;
            tblCell{k, 3} = res(k).eqStr;
            tblCell{k, 4} = sprintf('%.5f', res(k).r2Original);
            tblCell{k, 5} = fmtFinite(app, res(k).r2Adj, '%.5f', 'N/A');
            tblCell{k, 6} = sprintf('%.5f', res(k).r2Linear);
            tblCell{k, 7} = sprintf('%.4g', res(k).rmse);
        else
            tblCell{k, 1} = '—';
            tblCell{k, 2} = res(k).name;
            tblCell{k, 3} = 'Không thỏa miền xác định';
            tblCell{k, 4} = '—';
            tblCell{k, 5} = '—';
            tblCell{k, 6} = '—';
            tblCell{k, 7} = '—';
        end
    end
    ax = app.T3Axes;
    cla(ax, 'reset');
    hold(ax, 'on');
    plot(ax, x, y, 'o', 'Color', [0.059 0.165 0.373], 'MarkerFaceColor', [0.961 0.620 0.043], 'MarkerSize', 7, 'DisplayName', 'Dữ liệu thực nghiệm');
    colors = [ ...
        0.114 0.306 0.847; ...
        0.020 0.588 0.412; ...
        0.851 0.467 0.024; ...
        0.486 0.227 0.929; ...
        0.031 0.569 0.698; ...
        0.863 0.149 0.149];
    xLo = min(x); xHi = max(x);
    xFine = linspace(xLo, xHi, 250);
    for k = 1:nM
        if res(k).valid
            yF = safePlotCurve(app, res(k).predictFcn, xFine, y);
            lw = 1.4;
            if k == 1
                lw = 2.5;
            end
            cIdx = mod(k - 1, size(colors, 1)) + 1;
            plot(ax, xFine, yF, '-', 'Color', colors(cIdx, :), 'LineWidth', lw, ...
                'DisplayName', sprintf('#%d %s (R²=%.4f)', k, res(k).name, res(k).r2Original));
        end
    end
    hold(ax, 'off');
    legend(ax, 'Location', 'best', 'FontName', 'Segoe UI', 'FontSize', 8.0, 'Interpreter', 'none');
    styleAxes(app, ax, sprintf('So sánh 6 mô hình hồi quy (gồm Đa thức bậc %d)', polyDeg), 'x', 'y');
    app.T3Table = setTableSchema(app, app.T3Table, tblCell, ...
        {'Hạng', 'Mô hình', 'Phương trình', 'R² gốc', 'R² h.chỉnh', 'R² t.tính', 'RMSE'}, ...
        {50, 124, '1x', 66, 78, 74, 62});
    app.LastSummary.t3 = sprintf('[So sánh 6 mô hình hồi quy] #1 %s | %s | R² gốc = %.6f, R²_adj = %s, RMSE = %.5g', ...
        best.name, best.eqStr, best.r2Original, fmtFinite(app, best.r2Adj, '%.6f', 'N/A'), best.rmse);
catch ME
    showErr(app, 'Lỗi so sánh 6 mô hình', ME.message, app.T3NoteLbl);
end

%#CALLBACK:T3ImportPushed
importXYFromFile(app, app.T3XEdit, app.T3YEdit, app.T3NoteLbl);

%#CALLBACK:T3ClearPushed
app.T3KpiPredVal.Text = '—';
app.T3KpiR2Val.Text   = '—';
app.T3KpiRmseVal.Text = '—';
app.T3EqArea.Value    = {'Chưa chạy mô hình hồi quy.'};
app.T3Table.Data = {};
app.LastSummary.t3 = '';
cla(app.T3Axes, 'reset');
styleAxes(app, app.T3Axes, 'Đồ thị hồi quy thực nghiệm và điểm dự đoán', 'x', 'y');
setNote(app, app.T3NoteLbl, 'Đã xóa kết quả Tab 3.', 'normal');

%#CALLBACK:T3ExportHtmlPushed
meta = struct( ...
    'title', 'Báo cáo kết quả - Hồi quy thực nghiệm', ...
    'tabName', '3. Hồi quy', ...
    'methodName', char(app.T3MethodDD.Value), ...
    'inputs', {{ ...
        'Mảng x', joinText(app, app.T3XEdit.Value); ...
        'Mảng y', joinText(app, app.T3YEdit.Value); ...
        'Điểm dự đoán x', sprintf('%.8g', app.T3XqEdit.Value); ...
        'Mô hình / Bậc đa thức', sprintf('%s (m = %d)', char(app.T3MethodDD.Value), round(app.T3DegEdit.Value))}}, ...
    'kpis', {{ ...
        char(app.T3KpiPredTitle.Text), char(app.T3KpiPredVal.Text); ...
        char(app.T3KpiR2Title.Text),   char(app.T3KpiR2Val.Text); ...
        char(app.T3KpiRmseTitle.Text), char(app.T3KpiRmseVal.Text)}});
exportTabHtml(app, app.T3Axes, app.T3Table, 'baocao_tab3_hoi_quy.html', meta, app.T3NoteLbl);

%#CALLBACK:T3ExportPngPushed
exportAxesPng(app, app.T3Axes, 'tab3_hoi_quy.png', app.T3NoteLbl);

%#CALLBACK:T3ExportCsvPushed
exportTableDataCsv(app, app.T3Table, 'tab3_hoi_quy.csv', app.T3NoteLbl);

%#CALLBACK:T3CopyPushed
copySummaryText(app, 't3', app.T3NoteLbl);
