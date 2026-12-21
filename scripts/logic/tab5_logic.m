%#CALLBACK:T5PresetChanged
switch app.T5PresetDD.Value
    case 'Lab7: x^3*sin(x) trên [0, 1] (N=12)'
        app.T5ModeDD.Value = 'Hàm số f(x)';
        app.T5FxEdit.Value = 'x^3 * sin(x)';
        app.T5AEdit.Value = 0; app.T5BEdit.Value = 1; app.T5NEdit.Value = 12;
        app.T5MethodDD.Value = 'Simpson 1/3';
        app.T5GaussPtsDD.Value = '3 điểm';
        msg = 'Lab7: tích phân x³·sin(x) trên [0, 1] với N = 12 (chia hết cho cả 2 và 3).';
    case 'Đa thức bậc 3 (N=7 lẻ, Simpson hỗn hợp)'
        app.T5ModeDD.Value = 'Hàm số f(x)';
        app.T5FxEdit.Value = '4*x^3 - 2*x^2 + 3*x + 1';
        app.T5AEdit.Value = 0; app.T5BEdit.Value = 2; app.T5NEdit.Value = 7;
        app.T5MethodDD.Value = 'Simpson hỗn hợp (1/3 + 3/8)';
        msg = 'N = 7 lẻ: Simpson hỗn hợp (1/3 + 3/8) cho giá trị chính xác 56/3 ≈ 18.666667.';
    case 'Dữ liệu (x,y) lưới không đều'
        app.T5ModeDD.Value = 'Dữ liệu (x, y)';
        app.T5XEdit.Value = {'0, 0.5, 1.7, 3.1, 4.0'};
        app.T5YEdit.Value = {'1, 2, 4.4, 7.2, 9'};
        app.T5MethodDD.Value = 'Hình thang';
        msg = 'Dữ liệu (x, y) lưới không đều: Hình thang (tự khóa cận a, b, N).';
    case 'Hàm âm: sin(x) - 1.5 trên [0, pi]'
        app.T5ModeDD.Value = 'Hàm số f(x)';
        app.T5FxEdit.Value = 'sin(x) - 1.5';
        app.T5AEdit.Value = 0; app.T5BEdit.Value = pi; app.T5NEdit.Value = 12;
        app.T5MethodDD.Value = 'Tích phân Romberg';
        msg = 'Hàm nhận giá trị âm trên [0, π]: Romberg hội tụ nhanh tới 2 - 1.5π ≈ -2.712389.';
    otherwise
        app.T5ModeDD.Value = 'Hàm số f(x)';
        app.T5FxEdit.Value = 'x^9 - 3*x^5 + 2*x^2 + 1';
        app.T5AEdit.Value = -1; app.T5BEdit.Value = 1; app.T5NEdit.Value = 1;
        app.T5MethodDD.Value = 'Gauss-Legendre';
        app.T5GaussPtsDD.Value = '5 điểm';
        msg = 'Đa thức bậc 9 trên [-1, 1]: Gauss-Legendre 5 điểm (N=1) đạt chính xác tuyệt đối 10/3 ≈ 3.333333.';
end
updateT5Controls(app);
setNote(app, app.T5NoteLbl, ['Đã nạp ví dụ: ' msg], 'normal');

%#CALLBACK:T5ModeChanged
if strcmp(app.T5ModeDD.Value, 'Dữ liệu (x, y)') && any(strcmp(app.T5MethodDD.Value, {'Tích phân Romberg', 'Gauss-Legendre'}))
    app.T5MethodDD.Value = 'Hình thang';
    setNote(app, app.T5NoteLbl, 'Đã tự chuyển sang Hình thang (Romberg và Gauss-Legendre yêu cầu chế độ Hàm số f(x)).', 'normal');
end
updateT5Controls(app);

%#CALLBACK:T5XChanged
updateT5Controls(app);

%#CALLBACK:T5MethodChanged
if any(strcmp(app.T5MethodDD.Value, {'Tích phân Romberg', 'Gauss-Legendre'})) && strcmp(app.T5ModeDD.Value, 'Dữ liệu (x, y)')
    app.T5ModeDD.Value = 'Hàm số f(x)';
    setNote(app, app.T5NoteLbl, sprintf('Đã tự chuyển sang chế độ Hàm số f(x) cho %s.', app.T5MethodDD.Value), 'normal');
end
updateT5Controls(app);

%#CALLBACK:T5CalcPushed
try
    isFunc = strcmp(app.T5ModeDD.Value, 'Hàm số f(x)');
    method = app.T5MethodDD.Value;
    fxPlot = [];
    Rtbl = [];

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
            case 'Tích phân Romberg'
                [IVal, Rtbl, info] = TichPhanRomberg(fxStr, a, b, 1e-10, 10);
            case 'Gauss-Legendre'
                nPts = sscanf(app.T5GaussPtsDD.Value, '%d');
                [IVal, info] = TichPhanGaussLegendre(fxStr, a, b, nPts, N);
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

    if strcmp(method, 'Tích phân Romberg') && ~isempty(Rtbl)
        nL = size(Rtbl, 1);
        rData = cell(nL, 5);
        for r = 1:nL
            rData{r, 1} = sprintf('Tầng %d', r);
            rData{r, 2} = sprintf('%d', 2 ^ (r - 1));
            rData{r, 3} = sprintf('%.10f', Rtbl(r, 1));
            rData{r, 4} = sprintf('%.10f', Rtbl(r, r));
            if r == 1
                rData{r, 5} = '—';
            else
                rData{r, 5} = sprintf('%.2e', abs(Rtbl(r, r) - Rtbl(r - 1, r - 1)));
            end
        end
        app.T5Table = setTableSchema(app, app.T5Table, rData, ...
            {'Tầng k', 'Số đoạn N', 'R(k,1) Hình thang', 'R(k,k) Romberg', 'Ước lượng sai số'}, ...
            {70, 78, '1x', '1x', 110});
    else
        app.T5Table = setTableSchema(app, app.T5Table, { ...
            info.methodLabel, sprintf('%.10f', IVal), ...
            fmtFinite(app, info.absErr, '%.2e', '—'), ...
            fmtFinite(app, info.relErrPct, '%.4g%%', '—'), info.note}, ...
            {'Phương pháp', 'Giá trị I', 'Sai số', 'Sai số (%)', 'Ghi chú'}, ...
            {142, 96, 76, 76, '1x'});
    end

    plotIntegralArea(app, fxPlot, info, info.methodLabel);
    app.LastSummary.t5 = sprintf('[Tích phân - %s] [%.5g, %.5g] => I = %.10f (tham chiếu: %s, sai số: %s)', ...
        info.methodLabel, info.a, info.b, IVal, app.T5KpiExactVal.Text, app.T5KpiErrVal.Text);
catch ME
    showErr(app, 'Lỗi tính tích phân', ME.message, app.T5NoteLbl);
end

%#CALLBACK:T5ComparePushed
try
    isFunc = strcmp(app.T5ModeDD.Value, 'Hàm số f(x)');
    fxPlot = [];

    if isFunc
        fxStr = strtrim(app.T5FxEdit.Value);
        [fxPlot, ~] = parseFunctionInput(fxStr);
        a = app.T5AEdit.Value;
        b = app.T5BEdit.Value;
        N = round(app.T5NEdit.Value);
        nPts = sscanf(app.T5GaussPtsDD.Value, '%d');
        methods = { ...
            'Hình thang', 'Simpson 1/3', 'Simpson 3/8', ...
            'Simpson hỗn hợp (1/3 + 3/8)', 'Tích phân Romberg', ...
            sprintf('Gauss-Legendre (%d điểm)', nPts)};
        runners = { ...
            @() TichPhanHinhThang(fxStr, a, b, N), ...
            @() TichPhanSimpson13(fxStr, a, b, N), ...
            @() TichPhanSimpson38(fxStr, a, b, N), ...
            @() TichPhanSimpsonHonHop(fxStr, a, b, N), ...
            @() evalRomberg2Out(app, fxStr, a, b), ...
            @() TichPhanGaussLegendre(fxStr, a, b, nPts, N)};
    else
        x = parseNumericVector(joinText(app, app.T5XEdit.Value), 'x');
        y = parseNumericVector(joinText(app, app.T5YEdit.Value), 'y');
        methods = {'Hình thang', 'Simpson 1/3', 'Simpson 3/8', 'Simpson hỗn hợp (1/3 + 3/8)'};
        runners = { ...
            @() TichPhanHinhThangXY(x, y), ...
            @() TichPhanSimpson13(x, y), ...
            @() TichPhanSimpson38(x, y), ...
            @() TichPhanSimpsonHonHop(x, y)};
    end

    nM = numel(methods);
    tblCell = cell(nM, 5);
    bestInfo = [];
    bestI = NaN;
    bestErr = inf;
    firstValidInfo = [];
    firstValidI = NaN;

    for k = 1:nM
        tblCell{k, 1} = methods{k};
        try
            [Ik, infK] = runners{k}();
            tblCell{k, 2} = sprintf('%.10f', Ik);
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

    app.T5Table = setTableSchema(app, app.T5Table, tblCell, ...
        {'Phương pháp', 'Giá trị I', 'Sai số', 'Sai số (%)', 'Ghi chú'}, ...
        {142, 96, 76, 76, '1x'});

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
        setNote(app, app.T5NoteLbl, sprintf('So sánh %d PP xong: %s cho sai số nhỏ nhất (%.2e).', nM, bestInfo.methodLabel, bestInfo.absErr), 'ok');
    else
        app.T5KpiErrTitle.Text = 'Số đoạn N & Bước lưới h';
        app.T5KpiExactVal.Text = 'N/A (Dữ liệu rời rạc)';
        app.T5KpiErrVal.Text   = sprintf('N = %d | h ≈ %.4g', bestInfo.N, bestInfo.h);
        setNote(app, app.T5NoteLbl, sprintf('So sánh xong %d phương pháp tích phân cho dữ liệu (x, y) (N = %d).', nM, bestInfo.N), 'ok');
    end
    plotIntegralArea(app, fxPlot, bestInfo, ['So sánh - ' bestInfo.methodLabel]);
    app.LastSummary.t5 = sprintf('[So sánh %d PP tích phân] [%.5g, %.5g] => Tốt nhất: %s, I = %.10f (sai số = %s)', ...
        nM, bestInfo.a, bestInfo.b, bestInfo.methodLabel, bestI, fmtFinite(app, bestInfo.absErr, '%.2e', 'N/A'));
catch ME
    showErr(app, 'Lỗi so sánh tích phân', ME.message, app.T5NoteLbl);
end

%#CALLBACK:T5ImportPushed
if importXYFromFile(app, app.T5XEdit, app.T5YEdit, app.T5NoteLbl)
    app.T5ModeDD.Value = 'Dữ liệu (x, y)';
    if any(strcmp(app.T5MethodDD.Value, {'Tích phân Romberg', 'Gauss-Legendre'}))
        app.T5MethodDD.Value = 'Hình thang';
    end
    updateT5Controls(app);
end

%#CALLBACK:T5ClearPushed
app.T5KpiErrTitle.Text = 'Sai số tuyệt đối & %';
app.T5KpiValVal.Text   = '—';
app.T5KpiExactVal.Text = '—';
app.T5KpiErrVal.Text   = '—';
app.T5Table.Data = {};
app.LastSummary.t5 = '';
cla(app.T5Axes, 'reset');
styleAxes(app, app.T5Axes, 'Miền diện tích tích phân xác định', 'x', 'f(x)');
setNote(app, app.T5NoteLbl, 'Đã xóa kết quả Tab 5.', 'normal');

%#CALLBACK:T5ExportHtmlPushed
if strcmp(app.T5ModeDD.Value, 'Hàm số f(x)')
    srcVal = char(app.T5FxEdit.Value);
else
    srcVal = ['x = ' joinText(app, app.T5XEdit.Value) '; y = ' joinText(app, app.T5YEdit.Value)];
end
meta = struct( ...
    'title', 'Báo cáo kết quả - Tích phân số, Romberg & Gauss-Legendre', ...
    'tabName', '5. Tích phân', ...
    'methodName', char(app.T5MethodDD.Value), ...
    'inputs', {{ ...
        'Chế độ nhập', char(app.T5ModeDD.Value); ...
        'Hàm số / Dữ liệu', srcVal; ...
        'Cận [a, b] & Số đoạn N', sprintf('[%.6g, %.6g], N = %d', app.T5AEdit.Value, app.T5BEdit.Value, round(app.T5NEdit.Value)); ...
        'Phương pháp chọn', char(app.T5MethodDD.Value)}}, ...
    'kpis', {{ ...
        char(app.T5KpiValTitle.Text),   char(app.T5KpiValVal.Text); ...
        char(app.T5KpiExactTitle.Text), char(app.T5KpiExactVal.Text); ...
        char(app.T5KpiErrTitle.Text),   char(app.T5KpiErrVal.Text)}});
exportTabHtml(app, app.T5Axes, app.T5Table, 'baocao_tab5_tich_phan.html', meta, app.T5NoteLbl);

%#CALLBACK:T5ExportPngPushed
exportAxesPng(app, app.T5Axes, 'tab5_tich_phan.png', app.T5NoteLbl);

%#CALLBACK:T5ExportCsvPushed
exportTableDataCsv(app, app.T5Table, 'tab5_tich_phan.csv', app.T5NoteLbl);

%#CALLBACK:T5CopyPushed
copySummaryText(app, 't5', app.T5NoteLbl);
