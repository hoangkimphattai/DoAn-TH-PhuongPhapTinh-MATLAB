%#CALLBACK:T3CalcPushed
try
    x = parseNumericVector(joinText(app, app.T3XEdit.Value), 'x');
    y = parseNumericVector(joinText(app, app.T3YEdit.Value), 'y');
    xq = app.T3XqEdit.Value;
    modelName = app.T3MethodDD.Value;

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
    end

    yPred = info.predictFcn(xq);
    predOk = isfinite(yPred) && isreal(yPred);
    app.T3EqArea.Value = {info.eqStr, sprintf('R² gốc = %.6f | R² tuyến tính = %.6f', info.r2Original, info.r2Linear)};
    if predOk
        app.T3KpiPredVal.Text = sprintf('%.6f', yPred);
    else
        app.T3KpiPredVal.Text = 'Ngoài miền XĐ';
    end
    app.T3KpiR2Val.Text   = sprintf('%.5f / %.5f', info.r2Original, info.r2Linear);
    app.T3KpiRmseVal.Text = sprintf('%.5g', info.rmse);
    if isfield(info, 'hasPoleInRange') && info.hasPoleInRange
        setNote(app, app.T3NoteLbl, info.warningMsg, 'warn');
    elseif ~predOk
        setNote(app, app.T3NoteLbl, sprintf('Hồi quy %s xong, nhưng điểm dự đoán x = %.5g nằm ngoài miền xác định.', info.modelName, xq), 'warn');
    else
        setNote(app, app.T3NoteLbl, sprintf('Hồi quy %s thành công (RMSE = %.5g, dự đoán tại x = %.5g là %.6g).', info.modelName, info.rmse, xq, yPred), 'ok');
    end

    % Bang chi tiet tung diem du lieu vs du doan
    yFit = info.predictFcn(x);
    n = numel(x);
    tblCell = cell(n, 5);
    for k = 1:n
        tblCell{k, 1} = sprintf('%d', k);
        tblCell{k, 2} = sprintf('%.5g', x(k));
        tblCell{k, 3} = sprintf('%.5g', y(k));
        tblCell{k, 4} = sprintf('%.5g', yFit(k));
        tblCell{k, 5} = sprintf('%.3e', y(k) - yFit(k));
    end
    setTableSchema(app, app.T3Table, tblCell, ...
        {'STT', 'x_i', 'y_i thực tế', 'ŷ_i mô hình', 'Phần dư e_i'}, ...
        {48, '1x', '1x', '1x', '1x'});

    % Ve do thi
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
    legend(ax, 'Location', 'best', 'FontName', 'Segoe UI', 'FontSize', 9, 'Interpreter', 'none');
    styleAxes(app, ax, sprintf('Hồi quy %s (R² = %.5f)', info.modelName, info.r2Original), 'x', 'y');
catch ME
    showErr(app, 'Lỗi hồi quy', ME.message, app.T3NoteLbl);
end

%#CALLBACK:T3ComparePushed
try
    x = parseNumericVector(joinText(app, app.T3XEdit.Value), 'x');
    y = parseNumericVector(joinText(app, app.T3YEdit.Value), 'y');
    xq = app.T3XqEdit.Value;

    [res, best] = SoSanhHoiQuy(x, y);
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
    app.T3KpiR2Val.Text   = sprintf('%.5f / %.5f', best.r2Original, best.r2Linear);
    app.T3KpiRmseVal.Text = sprintf('%.5g', best.rmse);
    if isfield(best, 'hasPoleInRange') && best.hasPoleInRange
        setNote(app, app.T3NoteLbl, [sprintf('Mô hình #1: %s (R² = %.5f). ', best.name, best.r2Original) best.warningMsg], 'warn');
    else
        setNote(app, app.T3NoteLbl, sprintf('Mô hình phù hợp nhất: %s (R² gốc = %.5f, RMSE = %.4g).', best.name, best.r2Original, best.rmse), 'ok');
    end

    nM = numel(res);
    tblCell = cell(nM, 6);
    for k = 1:nM
        if res(k).valid
            tblCell{k, 1} = sprintf('#%d', k);
            tblCell{k, 2} = res(k).name;
            tblCell{k, 3} = res(k).eqStr;
            tblCell{k, 4} = sprintf('%.5f', res(k).r2Original);
            tblCell{k, 5} = sprintf('%.5f', res(k).r2Linear);
            tblCell{k, 6} = sprintf('%.4g', res(k).rmse);
        else
            tblCell{k, 1} = '—';
            tblCell{k, 2} = res(k).name;
            tblCell{k, 3} = 'Không thỏa miền xác định';
            tblCell{k, 4} = '—';
            tblCell{k, 5} = '—';
            tblCell{k, 6} = '—';
        end
    end
    setTableSchema(app, app.T3Table, tblCell, ...
        {'Hạng', 'Mô hình', 'Phương trình', 'R² gốc', 'R² tuyến tính', 'RMSE'}, ...
        {44, 128, '1x', 68, 96, 68});

    ax = app.T3Axes;
    cla(ax, 'reset');
    hold(ax, 'on');
    plot(ax, x, y, 'o', 'Color', [0.059 0.165 0.373], 'MarkerFaceColor', [0.961 0.620 0.043], 'MarkerSize', 7, 'DisplayName', 'Dữ liệu thực nghiệm');
    colors = [0.114 0.306 0.847; 0.020 0.588 0.412; 0.851 0.467 0.024; 0.486 0.227 0.929; 0.031 0.569 0.698];
    xLo = min(x); xHi = max(x);
    xFine = linspace(xLo, xHi, 250);
    for k = 1:nM
        if res(k).valid
            yF = safePlotCurve(app, res(k).predictFcn, xFine, y);
            lw = 1.4;
            if k == 1
                lw = 2.5;
            end
            plot(ax, xFine, yF, '-', 'Color', colors(k, :), 'LineWidth', lw, ...
                'DisplayName', sprintf('#%d %s (R²=%.4f)', k, res(k).name, res(k).r2Original));
        end
    end
    hold(ax, 'off');
    legend(ax, 'Location', 'best', 'FontName', 'Segoe UI', 'FontSize', 8.5, 'Interpreter', 'none');
    styleAxes(app, ax, 'So sánh 5 mô hình hồi quy (xếp hạng theo R² gốc)', 'x', 'y');
catch ME
    showErr(app, 'Lỗi so sánh 5 mô hình', ME.message, app.T3NoteLbl);
end

%#CALLBACK:T3SamplePushed
samples = { ...
    '2.5, 3.5, 5, 6, 7.5, 10, 12.5, 15, 17.5, 20', '13, 11, 8.5, 8.2, 7, 6.2, 5.2, 4.8, 4.6, 4.3', 9, 'Hàm mũ (y = a·x^b)', 'Lab6 Bài 2: dữ liệu hàm mũ a·x^b'; ...
    '1, 2, 3, 4, 5, 6, 7', '0.5, 2.5, 2.0, 4.0, 3.5, 6.0, 5.5', 4.5, 'Tuyến tính (y = a₀ + a₁x)', 'Lab6 Bài 1: hồi quy tuyến tính'; ...
    '0, 1, 2, 3, 4, 5', '3.2, 5.02, 7.87, 12.34, 19.36, 30.36', 2.5, 'Hàm mũ e (y = a·e^(bx))', 'Hàm mũ cơ số e (tăng trưởng)'; ...
    '1, 2, 3, 5, 8, 12', '2.86, 4.44, 5.45, 6.67, 7.62, 8.28', 6, 'Bão hòa (y = ax/(b+x))', 'Mô hình bão hòa Michaelis-Menten'};
idx = mod(app.SampleIdx.t3, size(samples, 1)) + 1;
app.SampleIdx.t3 = idx;
app.T3XEdit.Value = {samples{idx, 1}};
app.T3YEdit.Value = {samples{idx, 2}};
app.T3XqEdit.Value = samples{idx, 3};
app.T3MethodDD.Value = samples{idx, 4};
setNote(app, app.T3NoteLbl, ['Đã nạp ví dụ mẫu: ' samples{idx, 5}], 'normal');

%#CALLBACK:T3ClearPushed
app.T3KpiPredVal.Text = '—';
app.T3KpiR2Val.Text   = '—';
app.T3KpiRmseVal.Text = '—';
app.T3EqArea.Value    = {'Chưa chạy mô hình hồi quy.'};
app.T3Table.Data = {};
cla(app.T3Axes, 'reset');
styleAxes(app, app.T3Axes, 'Đồ thị hồi quy thực nghiệm và điểm dự đoán', 'x', 'y');
setNote(app, app.T3NoteLbl, 'Đã xóa kết quả Tab 3.', 'normal');
