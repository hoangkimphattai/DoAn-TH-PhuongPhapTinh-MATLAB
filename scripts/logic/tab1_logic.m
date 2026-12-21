%#CALLBACK:T1PresetChanged
switch app.T1PresetDD.Value
    case 'Lab3 2a: x - sin(x) - 0.25'
        app.T1FxEdit.Value = 'x - sin(x) - 0.25';
        app.T1AEdit.Value = -1; app.T1BEdit.Value = 2; app.T1EpsEdit.Value = 5e-5;
        app.T1PhiEdit.Value = 'sin(x) + 0.25'; app.T1AutoPhiCB.Value = false;
        msg = 'Lab3 Bài 2a: x - sin(x) - 0.25 = 0 trên [-1, 2].';
    case 'Lab3 2c (Fourier): x^2 - sin(pi*x)'
        app.T1FxEdit.Value = 'x^2 - sin(pi*x)';
        app.T1AEdit.Value = -0.4; app.T1BEdit.Value = 0.5; app.T1EpsEdit.Value = 5e-5;
        app.T1PhiEdit.Value = ''; app.T1AutoPhiCB.Value = true;
        msg = 'Lab3 Bài 2c (thử thách Fourier): x² - sin(πx) = 0 trên [-0.4, 0.5].';
    case 'Siêu việt: e^x - 3*x'
        app.T1FxEdit.Value = 'e^x - 3*x';
        app.T1AEdit.Value = 0; app.T1BEdit.Value = 1; app.T1EpsEdit.Value = 1e-5;
        app.T1PhiEdit.Value = 'e^x / 3'; app.T1AutoPhiCB.Value = false;
        msg = 'Phương trình siêu việt e^x - 3x = 0 trên [0, 1].';
    case 'Thử thách Illinois: x^10 - 1'
        app.T1FxEdit.Value = 'x^10 - 1';
        app.T1AEdit.Value = 0; app.T1BEdit.Value = 1.5; app.T1EpsEdit.Value = 1e-6;
        app.T1PhiEdit.Value = ''; app.T1AutoPhiCB.Value = true;
        app.T1MethodDD.Value = 'Dây cung (Illinois)';
        msg = 'Thử thách kẹt đầu mút: x^10 - 1 = 0 trên [0, 1.5] (Illinois vượt xa Dây cung thường).';
    otherwise
        app.T1FxEdit.Value = 'x = cos(x)';
        app.T1AEdit.Value = 0; app.T1BEdit.Value = 1; app.T1EpsEdit.Value = 1e-6;
        app.T1PhiEdit.Value = 'cos(x)'; app.T1AutoPhiCB.Value = false;
        msg = 'Phương trình có dấu bằng x = cos(x) trên [0, 1] (tự chuyển thành x - cos(x) = 0).';
end
updateT1Controls(app);
setNote(app, app.T1NoteLbl, ['Đã nạp ví dụ: ' msg], 'normal');

%#CALLBACK:T1MethodChanged
updateT1Controls(app);

%#CALLBACK:T1AutoPhiChanged
updateT1Controls(app);

%#CALLBACK:T1PlotModeChanged
if ~isempty(app.LastT1) && isfield(app.LastT1, 'fx')
    renderT1Axes(app);
end

%#CALLBACK:T1CalcPushed
try
    fxStr = strtrim(app.T1FxEdit.Value);
    [fx, ~] = parseFunctionInput(fxStr);
    a = app.T1AEdit.Value;
    b = app.T1BEdit.Value;
    epsTol = app.T1EpsEdit.Value;
    method = app.T1MethodDD.Value;

    switch method
        case 'Chia đôi'
            [rootVal, nIter, histMat, info] = chiadoi(fxStr, a, b, epsTol);
            colNames = {'Bước k', 'a_k', 'b_k', 'c_k', 'f(c_k)', 'Sai số (b-a)'};
            colWidths = {56, '1x', '1x', '1x', '1x', '1x'};
        case 'Lặp đơn'
            if app.T1AutoPhiCB.Value
                fpArg = '';
            else
                fpArg = strtrim(app.T1PhiEdit.Value);
            end
            [rootVal, nIter, histMat, info] = lap(fxStr, fpArg, a, b, epsTol);
            if app.T1AutoPhiCB.Value && isfield(info, 'phiFormula') && ~isempty(info.phiFormula)
                app.T1PhiEdit.Value = info.phiFormula;
            end
            colNames = {'Bước k', 'x(k-1)', 'x_k', 'f(x_k)', 'Sai số Δx'};
            colWidths = {60, '1x', '1x', '1x', '1x'};
        case 'Tiếp tuyến (Newton)'
            [rootVal, nIter, histMat, info] = tieptuyen(fxStr, a, b, epsTol);
            colNames = {'Bước k', 'x(k-1)', 'x_k', 'f(x_k)', 'Sai số Δx'};
            colWidths = {60, '1x', '1x', '1x', '1x'};
        case 'Dây cung'
            [rootVal, nIter, histMat, info] = daycung(fxStr, a, b, epsTol, 500, 'standard');
            colNames = {'Bước k', 'a_k', 'b_k', 'c_k', 'f(c_k)', 'Sai số Δc'};
            colWidths = {56, '1x', '1x', '1x', '1x', '1x'};
        case 'Dây cung (Illinois)'
            [rootVal, nIter, histMat, info] = daycung(fxStr, a, b, epsTol, 500, 'illinois');
            colNames = {'Bước k', 'a_k', 'b_k', 'c_k', 'f(c_k)', 'Sai số Δc'};
            colWidths = {56, '1x', '1x', '1x', '1x', '1x'};
        case 'Cát tuyến (Secant)'
            [rootVal, nIter, histMat, info] = cattuyen(fxStr, a, b, epsTol);
            colNames = {'Bước k', 'x(k-1)', 'x_k', 'f(x_k)', 'Sai số Δx'};
            colWidths = {60, '1x', '1x', '1x', '1x'};
    end

    app.T1KpiRootVal.Text = sprintf('%.8f', rootVal);
    app.T1KpiIterVal.Text = sprintf('%d bước', nIter);
    app.T1KpiErrVal.Text  = sprintf('%.2e | %.2e', abs(info.fRoot), info.error);
    noteMode = 'ok';
    noteTxt = info.note;
    if isfield(info, 'converged') && ~info.converged
        noteMode = 'warn';
    elseif isfield(info, 'warningMsg') && ~isempty(info.warningMsg)
        noteMode = 'warn';
        noteTxt = [noteTxt ' ' info.warningMsg];
    end
    setNote(app, app.T1NoteLbl, noteTxt, noteMode);

    nRows = size(histMat, 1);
    nCols = size(histMat, 2);
    tblCell = cell(nRows, nCols);
    for r = 1:nRows
        tblCell{r, 1} = sprintf('%d', round(histMat(r, 1)));
        for c = 2:nCols
            tblCell{r, c} = sprintf('%.6g', histMat(r, c));
        end
    end
    app.T1Table = setTableSchema(app, app.T1Table, tblCell, colNames, colWidths);

    if isempty(histMat)
        kVec = 0; errVec = abs(info.error);
    else
        kVec = histMat(:, 1); errVec = histMat(:, end);
    end
    app.LastT1 = struct( ...
        'fx', fx, 'a', a, 'b', b, 'epsTol', epsTol, ...
        'rootVal', rootVal, 'label', info.method, ...
        'curves', {{struct('name', info.method, 'k', kVec, 'err', errVec)}});
    app.LastSummary.t1 = sprintf('[Tìm nghiệm - %s] f(x) = %s trên [%.6g, %.6g], ε = %.2e => x* = %.10f (%d bước, |f(x*)| = %.2e, sai số = %.2e)', ...
        info.method, fxStr, a, b, epsTol, rootVal, nIter, abs(info.fRoot), info.error);
    renderT1Axes(app);
catch ME
    showErr(app, 'Lỗi tìm nghiệm', ME.message, app.T1NoteLbl);
end

%#CALLBACK:T1ComparePushed
try
    fxStr = strtrim(app.T1FxEdit.Value);
    [fx, ~] = parseFunctionInput(fxStr);
    a = app.T1AEdit.Value;
    b = app.T1BEdit.Value;
    epsTol = app.T1EpsEdit.Value;
    if app.T1AutoPhiCB.Value
        fpArg = '';
    else
        fpArg = strtrim(app.T1PhiEdit.Value);
    end

    names = {'Chia đôi', 'Lặp đơn', 'Tiếp tuyến (Newton)', 'Dây cung', 'Dây cung (Illinois)', 'Cát tuyến (Secant)'};
    shortNames = {'Chia đôi', 'Lặp đơn', 'Newton', 'Dây cung', 'Illinois', 'Cát tuyến'};
    runners = { ...
        @() chiadoi(fxStr, a, b, epsTol), ...
        @() lap(fxStr, fpArg, a, b, epsTol), ...
        @() tieptuyen(fxStr, a, b, epsTol), ...
        @() daycung(fxStr, a, b, epsTol, 500, 'standard'), ...
        @() daycung(fxStr, a, b, epsTol, 500, 'illinois'), ...
        @() cattuyen(fxStr, a, b, epsTol)};

    nM = numel(names);
    tblCell = cell(nM, 5);
    curves = {};
    bestRoot = NaN;
    bestIter = inf;
    bestName = '';
    bestShort = '';
    bestF = NaN;
    bestErr = NaN;

    for k = 1:nM
        tblCell{k, 1} = names{k};
        try
            [rVal, nIt, hk, infK] = runners{k}();
            if k == 2 && app.T1AutoPhiCB.Value && isfield(infK, 'phiFormula') && ~isempty(infK.phiFormula)
                app.T1PhiEdit.Value = infK.phiFormula;
            end
            tblCell{k, 2} = sprintf('%.8f', rVal);
            tblCell{k, 3} = sprintf('%d', nIt);
            tblCell{k, 4} = sprintf('%.2e', abs(infK.fRoot));
            isConv = ~isfield(infK, 'converged') || infK.converged;
            if ~isConv
                tblCell{k, 5} = sprintf('Chưa đạt ε sau %d bước (sai số = %.2e)', nIt, infK.error);
            elseif k == 1
                tblCell{k, 5} = sprintf('Hội tụ (|b - a| = %.2e)', infK.error);
            elseif k == 2
                if infK.autoGenerated
                    tblCell{k, 5} = sprintf('Hội tụ từ x₀ = %.4g (tự sinh φ)', infK.x0);
                else
                    tblCell{k, 5} = sprintf('Hội tụ từ x₀ = %.4g (%s)', infK.x0, infK.phiDescription);
                end
            elseif k == 3
                tblCell{k, 5} = sprintf('Hội tụ từ x₀ = %.4g (Fourier, %s)', infK.x0, infK.derivMode);
            elseif k == 4
                tblCell{k, 5} = sprintf('Hội tụ (|Δc| = %.2e)', infK.error);
            elseif k == 5
                tblCell{k, 5} = sprintf('Hội tụ nhanh Illinois (|Δc| = %.2e)', infK.error);
            else
                tblCell{k, 5} = sprintf('Hội tụ siêu tuyến tính (|Δx| = %.2e)', infK.error);
            end
            if ~isempty(hk)
                curves{end+1} = struct('name', shortNames{k}, 'k', hk(:, 1), 'err', hk(:, end)); %#ok<AGROW>
            end
            if isConv && nIt < bestIter
                bestIter = nIt;
                bestRoot = rVal;
                bestName = names{k};
                bestShort = shortNames{k};
                bestF = abs(infK.fRoot);
                bestErr = infK.error;
            end
        catch MEk
            tblCell{k, 2} = 'Không hội tụ';
            tblCell{k, 3} = '—';
            tblCell{k, 4} = '—';
            tblCell{k, 5} = MEk.message;
        end
    end

    app.T1Table = setTableSchema(app, app.T1Table, tblCell, ...
        {'Phương pháp', 'Nghiệm x*', 'Bước', 'Độ lớn f(x*)', 'Trạng thái / Ghi chú'}, ...
        {152, 96, 54, 96, '1x'});

    if isfinite(bestRoot)
        app.T1KpiRootVal.Text = sprintf('%.8f', bestRoot);
        app.T1KpiIterVal.Text = sprintf('%d (%s)', bestIter, bestShort);
        app.T1KpiErrVal.Text  = sprintf('%.2e | %.2e', bestF, bestErr);
        setNote(app, app.T1NoteLbl, sprintf('So sánh 6 PP hoàn tất: %s hội tụ nhanh nhất (%d bước).', bestName, bestIter), 'ok');
        app.LastT1 = struct( ...
            'fx', fx, 'a', a, 'b', b, 'epsTol', epsTol, ...
            'rootVal', bestRoot, 'label', ['So sánh 6 PP - Nhanh nhất: ' bestShort], ...
            'curves', {curves});
        app.LastSummary.t1 = sprintf('[So sánh 6 PP tìm nghiệm] f(x) = %s trên [%.6g, %.6g], ε = %.2e => Nhanh nhất: %s (%d bước), x* = %.10f', ...
            fxStr, a, b, epsTol, bestName, bestIter, bestRoot);
        renderT1Axes(app);
    else
        showErr(app, 'So sánh thất bại', 'Không có phương pháp nào hội tụ trên khoảng [a, b] đã nhập.', app.T1NoteLbl);
    end
catch ME
    showErr(app, 'Lỗi so sánh 6 phương pháp', ME.message, app.T1NoteLbl);
end

%#CALLBACK:T1ClearPushed
app.T1KpiRootVal.Text = '—';
app.T1KpiIterVal.Text = '—';
app.T1KpiErrVal.Text  = '—';
app.T1Table.Data = {};
app.LastT1 = struct();
app.LastSummary.t1 = '';
cla(app.T1Axes, 'reset');
styleAxes(app, app.T1Axes, 'Đồ thị hàm số f(x) và vị trí nghiệm', 'x', 'f(x)');
setNote(app, app.T1NoteLbl, 'Đã xóa kết quả Tab 1.', 'normal');

%#CALLBACK:T1ExportHtmlPushed
meta = struct( ...
    'title', 'Báo cáo kết quả - Tìm nghiệm phương trình f(x) = 0', ...
    'tabName', '1. Tìm nghiệm', ...
    'methodName', char(app.T1MethodDD.Value), ...
    'inputs', {{ ...
        'Hàm số f(x)', char(app.T1FxEdit.Value); ...
        'Khoảng phân ly [a, b]', sprintf('[%.6g, %.6g]', app.T1AEdit.Value, app.T1BEdit.Value); ...
        'Sai số ε', sprintf('%.6g', app.T1EpsEdit.Value); ...
        'Phương pháp chọn', char(app.T1MethodDD.Value)}}, ...
    'kpis', {{ ...
        char(app.T1KpiRootTitle.Text), char(app.T1KpiRootVal.Text); ...
        char(app.T1KpiIterTitle.Text), char(app.T1KpiIterVal.Text); ...
        char(app.T1KpiErrTitle.Text),  char(app.T1KpiErrVal.Text)}});
exportTabHtml(app, app.T1Axes, app.T1Table, 'baocao_tab1_tim_nghiem.html', meta, app.T1NoteLbl);

%#CALLBACK:T1ExportPngPushed
exportAxesPng(app, app.T1Axes, 'tab1_tim_nghiem.png', app.T1NoteLbl);

%#CALLBACK:T1ExportCsvPushed
exportTableDataCsv(app, app.T1Table, 'tab1_tim_nghiem.csv', app.T1NoteLbl);

%#CALLBACK:T1CopyPushed
copySummaryText(app, 't1', app.T1NoteLbl);
