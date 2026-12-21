%#CALLBACK:T5ModeChanged
updateT5Controls(app);

%#CALLBACK:T5XChanged
updateT5Controls(app);

%#CALLBACK:T5CalcPushed
try
    isFunc = strcmp(app.T5ModeDD.Value, 'Hàm số f(x)');
    method = app.T5MethodDD.Value;
    fxPlot = [];

    if isFunc
        fxStr = strtrim(app.T5FxEdit.Value);
        [fxPlot, ~] = parseFunctionInput(fxStr);
        a = app.T5AEdit.Value;
        b = app.T5BEdit.Value;
        N = round(app.T5NEdit.Value);
        switch method
            case 'Hình thang'
                [IVal, info] = TichPhanHinhThang(fxStr, a, b, N);
            case 'Simpson 1/3'
                [IVal, info] = TichPhanSimpson13(fxStr, a, b, N);
            case 'Simpson 3/8'
                [IVal, info] = TichPhanSimpson38(fxStr, a, b, N);
            case 'Simpson hỗn hợp (1/3 + 3/8)'
                [IVal, info] = TichPhanSimpsonHonHop(fxStr, a, b, N);
        end
    else
        x = parseNumericVector(joinText(app, app.T5XEdit.Value), 'x');
        y = parseNumericVector(joinText(app, app.T5YEdit.Value), 'y');
        switch method
            case 'Hình thang'
                [IVal, info] = TichPhanHinhThangXY(x, y);
            case 'Simpson 1/3'
                [IVal, info] = TichPhanSimpson13(x, y);
            case 'Simpson 3/8'
                [IVal, info] = TichPhanSimpson38(x, y);
            case 'Simpson hỗn hợp (1/3 + 3/8)'
                [IVal, info] = TichPhanSimpsonHonHop(x, y);
        end
        app.T5AEdit.Value = info.a;
        app.T5BEdit.Value = info.b;
        app.T5NEdit.Value = info.N;
    end

    info.IVal = IVal;
    app.T5KpiValVal.Text = sprintf('%.8f', IVal);
    if isfinite(info.exactI)
        app.T5KpiErrTitle.Text = 'Sai số tuyệt đối & %';
        app.T5KpiExactVal.Text = sprintf('%.8f', info.exactI);
        app.T5KpiErrVal.Text   = fmtErrPair(app, info.absErr, info.relErrPct);
    else
        app.T5KpiErrTitle.Text = 'Số đoạn N & Bước lưới h';
        app.T5KpiExactVal.Text = 'N/A (Dữ liệu rời rạc)';
        app.T5KpiErrVal.Text   = sprintf('N = %d | h ≈ %.4g', info.N, info.h);
    end
    setNote(app, app.T5NoteLbl, info.note, 'ok');

    app.T5Table.Data = { ...
        info.methodLabel, sprintf('%.8f', IVal), ...
        fmtFinite(app, info.absErr, '%.2e', '—'), ...
        fmtFinite(app, info.relErrPct, '%.4g%%', '—'), info.note};

    plotIntegralArea(app, fxPlot, info, info.methodLabel);
catch ME
    showErr(app, 'Lỗi tính tích phân', ME.message, app.T5NoteLbl);
end

%#CALLBACK:T5ComparePushed
try
    isFunc = strcmp(app.T5ModeDD.Value, 'Hàm số f(x)');
    methods = {'Hình thang', 'Simpson 1/3', 'Simpson 3/8', 'Simpson hỗn hợp (1/3 + 3/8)'};
    fxPlot = [];

    if isFunc
        fxStr = strtrim(app.T5FxEdit.Value);
        [fxPlot, ~] = parseFunctionInput(fxStr);
        a = app.T5AEdit.Value;
        b = app.T5BEdit.Value;
        N = round(app.T5NEdit.Value);
        runners = { ...
            @() TichPhanHinhThang(fxStr, a, b, N), ...
            @() TichPhanSimpson13(fxStr, a, b, N), ...
            @() TichPhanSimpson38(fxStr, a, b, N), ...
            @() TichPhanSimpsonHonHop(fxStr, a, b, N)};
    else
        x = parseNumericVector(joinText(app, app.T5XEdit.Value), 'x');
        y = parseNumericVector(joinText(app, app.T5YEdit.Value), 'y');
        runners = { ...
            @() TichPhanHinhThangXY(x, y), ...
            @() TichPhanSimpson13(x, y), ...
            @() TichPhanSimpson38(x, y), ...
            @() TichPhanSimpsonHonHop(x, y)};
    end

    tblCell = cell(4, 5);
    bestInfo = [];
    bestI = NaN;
    bestErr = inf;
    firstValidInfo = [];
    firstValidI = NaN;

    for k = 1:4
        tblCell{k, 1} = methods{k};
        try
            [Ik, infK] = runners{k}();
            tblCell{k, 2} = sprintf('%.8f', Ik);
            if isfinite(infK.absErr)
                tblCell{k, 3} = sprintf('%.2e', infK.absErr);
                tblCell{k, 4} = sprintf('%.4g%%', infK.relErrPct);
            else
                tblCell{k, 3} = '—';
                tblCell{k, 4} = '—';
            end
            tblCell{k, 5} = infK.note;
            if isempty(firstValidInfo)
                firstValidInfo = infK;
                firstValidI = Ik;
            end
            if isfinite(infK.absErr) && infK.absErr < bestErr
                bestErr = infK.absErr;
                bestInfo = infK;
                bestI = Ik;
            end
        catch MEk
            tblCell{k, 2} = 'Không áp dụng';
            tblCell{k, 3} = '—';
            tblCell{k, 4} = '—';
            tblCell{k, 5} = MEk.message;
        end
    end

    app.T5Table.Data = tblCell;
    if isempty(bestInfo)
        bestInfo = firstValidInfo;
        bestI = firstValidI;
    end
    if isempty(bestInfo)
        error('PPT:NoValidIntegral', 'Không có phương pháp tích phân nào hợp lệ với dữ liệu đã nhập.');
    end

    bestInfo.IVal = bestI;
    if ~isFunc
        app.T5AEdit.Value = bestInfo.a;
        app.T5BEdit.Value = bestInfo.b;
        app.T5NEdit.Value = bestInfo.N;
    end
    app.T5KpiValVal.Text = sprintf('%.8f', bestI);
    if isfinite(bestInfo.exactI)
        app.T5KpiErrTitle.Text = 'Sai số tuyệt đối & %';
        app.T5KpiExactVal.Text = sprintf('%.8f', bestInfo.exactI);
        app.T5KpiErrVal.Text   = fmtErrPair(app, bestInfo.absErr, bestInfo.relErrPct);
        setNote(app, app.T5NoteLbl, sprintf('So sánh xong: %s cho sai số nhỏ nhất (%.2e).', bestInfo.methodLabel, bestInfo.absErr), 'ok');
    else
        app.T5KpiErrTitle.Text = 'Số đoạn N & Bước lưới h';
        app.T5KpiExactVal.Text = 'N/A (Dữ liệu rời rạc)';
        app.T5KpiErrVal.Text   = sprintf('N = %d | h ≈ %.4g', bestInfo.N, bestInfo.h);
        setNote(app, app.T5NoteLbl, sprintf('So sánh xong các phương pháp tích phân cho dữ liệu (x, y) (N = %d).', bestInfo.N), 'ok');
    end
    plotIntegralArea(app, fxPlot, bestInfo, ['So sánh - ' bestInfo.methodLabel]);
catch ME
    showErr(app, 'Lỗi so sánh tích phân', ME.message, app.T5NoteLbl);
end

%#CALLBACK:T5SamplePushed
idx = mod(app.SampleIdx.t5, 3) + 1;
app.SampleIdx.t5 = idx;
if idx == 1
    app.T5ModeDD.Value = 'Hàm số f(x)';
    app.T5FxEdit.Value = 'x^3 * sin(x)';
    app.T5AEdit.Value = 0;
    app.T5BEdit.Value = 1;
    app.T5NEdit.Value = 12;
    app.T5MethodDD.Value = 'Simpson 1/3';
    msg = 'Lab7: ∫₀¹ x³·sin(x) dx với N = 12 (chia hết cho cả 2 và 3 để so sánh 4 PP)';
elseif idx == 2
    app.T5ModeDD.Value = 'Hàm số f(x)';
    app.T5FxEdit.Value = '4*x^3 - 2*x^2 + 3*x + 1';
    app.T5AEdit.Value = 0;
    app.T5BEdit.Value = 2;
    app.T5NEdit.Value = 7;
    app.T5MethodDD.Value = 'Simpson hỗn hợp (1/3 + 3/8)';
    msg = 'Điểm cộng: N = 7 lẻ, Simpson hỗn hợp cho kết quả CHÍNH XÁC 56/3 ≈ 18.666667';
else
    app.T5ModeDD.Value = 'Dữ liệu (x, y)';
    app.T5XEdit.Value = {'0, 0.5, 1.7, 3.1, 4.0'};
    app.T5YEdit.Value = {'1, 2, 4.4, 7.2, 9'};
    app.T5MethodDD.Value = 'Hình thang';
    msg = 'Chế độ Dữ liệu (x, y) lưới không đều, Hình thang (tự khóa cận a, b, N)';
end
updateT5Controls(app);
setNote(app, app.T5NoteLbl, ['Đã nạp ví dụ mẫu: ' msg], 'normal');

%#CALLBACK:T5ClearPushed
app.T5KpiErrTitle.Text = 'Sai số tuyệt đối & %';
app.T5KpiValVal.Text   = '—';
app.T5KpiExactVal.Text = '—';
app.T5KpiErrVal.Text   = '—';
app.T5Table.Data = {};
cla(app.T5Axes, 'reset');
styleAxes(app, app.T5Axes, 'Miền diện tích tích phân xác định', 'x', 'f(x)');
setNote(app, app.T5NoteLbl, 'Đã xóa kết quả Tab 5.', 'normal');
