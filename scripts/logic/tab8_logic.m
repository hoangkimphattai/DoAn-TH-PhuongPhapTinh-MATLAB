%#CALLBACK:T8PresetChanged
switch app.T8PresetDD.Value
    case 'Mạch RC ĐTVT: y'' = (5 - y)/2'
        app.T8FuncEdit.Value  = '(5 - y)/2';
        app.T8ExactEdit.Value = '5*(1 - exp(-x/2))';
        app.T8X0Edit.Value    = 0;
        app.T8Y0Edit.Value    = 0;
        app.T8XEndEdit.Value  = 10;
        app.T8HEdit.Value     = 0.5;
        app.T8MethodDD.Value  = 'Runge-Kutta bậc 4 (6.50)';
        msg = 'Mạch nạp tụ RC nguồn 5 V (τ = 2 s) trên [0, 10], h = 0.5.';
    case 'Giáo trình Cauchy: y'' = y - x^2 + 1'
        app.T8FuncEdit.Value  = 'y - x^2 + 1';
        app.T8ExactEdit.Value = '(x + 1)^2 - 0.5*exp(x)';
        app.T8X0Edit.Value    = 0;
        app.T8Y0Edit.Value    = 0.5;
        app.T8XEndEdit.Value  = 2;
        app.T8HEdit.Value     = 0.2;
        app.T8MethodDD.Value  = 'Runge-Kutta bậc 4 (6.50)';
        msg = 'Bài toán Cauchy chuẩn giáo trình trên [0, 2], h = 0.2 (minh họa rõ bậc O(h), O(h²), O(h⁴)).';
    case 'Suy giảm Gauss: y'' = -2*x*y'
        app.T8FuncEdit.Value  = '-2*x*y';
        app.T8ExactEdit.Value = 'exp(-x^2)';
        app.T8X0Edit.Value    = 0;
        app.T8Y0Edit.Value    = 1;
        app.T8XEndEdit.Value  = 2;
        app.T8HEdit.Value     = 0.2;
        app.T8MethodDD.Value  = 'Heun / Euler cải tiến (6.43)';
        msg = 'Bài toán suy giảm Gauss y'' = -2xy trên [0, 2], nghiệm đúng y(x) = exp(-x²).';
    case 'BTVN Ch.11-12 (gần tiệm cận): y'' = y^2 + y/x'
        app.T8FuncEdit.Value  = 'y^2 + y/x';
        app.T8ExactEdit.Value = '2*x/(5 - x^2)';
        app.T8X0Edit.Value    = 2;
        app.T8Y0Edit.Value    = 4;
        app.T8XEndEdit.Value  = 2.2;
        app.T8HEdit.Value     = 0.02;
        app.T8MethodDD.Value  = 'Runge-Kutta bậc 4 (6.50)';
        msg = 'BTVN Ch.11-12 gần tiệm cận đứng x* = √5 ≈ 2.236: Euler lệch lớn (~11.38), Heun (~2.23), RK4 chỉ (~0.027).';
    otherwise
        app.T8FuncEdit.Value  = 'cos(x) - y';
        app.T8ExactEdit.Value = '0.5*(sin(x) + cos(x) - exp(-x))';
        app.T8X0Edit.Value    = 0;
        app.T8Y0Edit.Value    = 0;
        app.T8XEndEdit.Value  = 6;
        app.T8HEdit.Value     = 0.25;
        app.T8MethodDD.Value  = 'Runge-Kutta bậc 4 (6.50)';
        msg = 'Đáp ứng cưỡng bức mạch RC với nguồn cos(x) trên [0, 6], h = 0.25.';
end
setNote(app, app.T8NoteLbl, ['Đã nạp ví dụ: ' msg], 'normal');

%#CALLBACK:T8MethodChanged
switch app.T8MethodDD.Value
    case 'Euler hiện (6.38)'
        setNote(app, app.T8NoteLbl, 'Đã chọn Euler hiện (6.38): y_{n+1} = y_n + h·f(x_n, y_n), sai số toàn cục O(h).', 'normal');
    case 'Heun / Euler cải tiến (6.43)'
        setNote(app, app.T8NoteLbl, 'Đã chọn Heun / Euler cải tiến (6.43): dự báo - hiệu chỉnh hình thang, sai số O(h²).', 'normal');
    otherwise
        setNote(app, app.T8NoteLbl, 'Đã chọn Runge-Kutta bậc 4 (6.50): trung bình trọng số 4 hệ số dốc k₁..k₄, sai số O(h⁴).', 'normal');
end

%#CALLBACK:T8PlotModeChanged
if ~isempty(app.LastT8) && isfield(app.LastT8, 'xGrid')
    renderT8Axes(app);
end

%#CALLBACK:T8SolvePushed
try
    fxyStr = strtrim(char(app.T8FuncEdit.Value));
    exactStr = strtrim(char(app.T8ExactEdit.Value));
    x0 = app.T8X0Edit.Value;
    y0 = app.T8Y0Edit.Value;
    xEnd = app.T8XEndEdit.Value;
    h = app.T8HEdit.Value;
    method = app.T8MethodDD.Value;

    [fHandle, ~] = parseOdeInput(fxyStr);
    switch method
        case 'Euler hiện (6.38)'
            [xGrid, yNum, info] = OdeEuler(fHandle, x0, y0, xEnd, h);
        case 'Heun / Euler cải tiến (6.43)'
            [xGrid, yNum, info] = OdeHeun(fHandle, x0, y0, xEnd, h);
        otherwise
            [xGrid, yNum, info] = OdeRK4(fHandle, x0, y0, xEnd, h);
    end

    % Tinh nghiem tham chieu yRef tren cung luoi (y(x) hoac ode45 an toan)
    nPts = numel(xGrid);
    yRef = NaN(1, nPts);
    refTruncated = false;
    refStoppedAt = NaN;
    if ~isempty(exactStr)
        refSource = 'Nghiệm đúng y(x)';
        fEx = parseFunctionInput(exactStr);
        vals = double(fEx(xGrid));
        if isscalar(vals)
            vals = repmat(vals, size(xGrid));
        end
        vals = vals(:).';
        vals(~isfinite(vals) | ~isreal(vals) | abs(vals) > 1e12) = NaN;
        yRef = real(vals);
    else
        refSource = 'ode45 (tự động)';
        wState = warning('off', 'MATLAB:ode45:IntegrationTolNotMet');
        wClean = onCleanup(@() warning(wState)); %#ok<NASGU>
        lastwarn('');
        try
            opts = odeset('RelTol', 1e-10, 'AbsTol', 1e-12);
            [T, Y] = ode45(@(tx, ty) double(fHandle(tx, ty)), xGrid, double(y0), opts);
            [~, warnId] = lastwarn;
            if ~isempty(T)
                if nPts == 2
                    yRef(1) = double(Y(1));
                    if abs(T(end) - xGrid(2)) <= 1e-7 * max(1, abs(xGrid(2)))
                        yRef(2) = double(Y(end));
                    else
                        refTruncated = true; refStoppedAt = T(end);
                    end
                else
                    maxCheck = min(numel(T), nPts);
                    nMatched = 0;
                    for j = 1:maxCheck
                        if abs(T(j) - xGrid(j)) <= 1e-7 * max(1, abs(xGrid(j))) && isfinite(Y(j)) && abs(Y(j)) <= 1e12
                            yRef(j) = double(Y(j));
                            nMatched = j;
                        else
                            refTruncated = true; refStoppedAt = T(min(j, numel(T)));
                            break;
                        end
                    end
                    if nMatched < nPts || strcmp(warnId, 'MATLAB:ode45:IntegrationTolNotMet')
                        refTruncated = true;
                        if isnan(refStoppedAt)
                            refStoppedAt = T(end);
                        end
                    end
                end
            else
                refTruncated = true; refStoppedAt = xGrid(1);
            end
        catch
            refTruncated = true; refStoppedAt = xGrid(1);
        end
    end

    errVec = abs(yNum - yRef);
    errVec(~isfinite(yNum) | ~isfinite(yRef)) = NaN;
    validErr = errVec(isfinite(errVec));
    if ~isempty(validErr)
        maxErr = max(validErr);
    else
        maxErr = NaN;
    end

    if info.blewUp
        app.T8KpiYEndVal.Text = 'Bùng nổ (NaN)';
    else
        app.T8KpiYEndVal.Text = sprintf('%.8f', yNum(end));
    end
    app.T8KpiMaxErrVal.Text = fmtFinite(app, maxErr, '%.3e', 'N/A');
    if info.order == 1
        ordLbl = 'O(h)';
    elseif info.order == 2
        ordLbl = 'O(h²)';
    elseif info.order == 4
        ordLbl = 'O(h⁴)';
    else
        ordLbl = sprintf('O(h^%d)', info.order);
    end
    app.T8KpiStepsVal.Text  = sprintf('%d bước (%s)', info.nSteps, ordLbl);

    % Bang gia tri tung buoc (gioi han <= 400 dong hien thi de muot UI)
    if nPts > 400
        rowIdx = unique([1, round(linspace(2, nPts - 1, 398)), nPts]);
    else
        rowIdx = 1:nPts;
    end
    nR = numel(rowIdx);

    if strcmp(method, 'Euler hiện (6.38)')
        tblCell = cell(nR, 6);
        for r = 1:nR
            idx = rowIdx(r);
            tblCell{r, 1} = sprintf('%d', idx - 1);
            tblCell{r, 2} = sprintf('%.6g', xGrid(idx));
            tblCell{r, 3} = fmtFinite(app, yNum(idx), '%.8g', 'NaN');
            if idx <= numel(info.k1)
                tblCell{r, 4} = fmtFinite(app, info.k1(idx), '%.6g', 'NaN');
            else
                tblCell{r, 4} = '—';
            end
            tblCell{r, 5} = fmtFinite(app, yRef(idx), '%.8g', '—');
            tblCell{r, 6} = fmtFinite(app, errVec(idx), '%.2e', '—');
        end
        app.T8Table = setTableSchema(app, app.T8Table, tblCell, ...
            {'Bước n', 'x_n', 'y_n', 'f(x_n, y_n)', 'Tham chiếu', 'Sai số tuyệt đối'}, ...
            {56, 74, '1x', '1x', '1x', 96});
    elseif strcmp(method, 'Heun / Euler cải tiến (6.43)')
        tblCell = cell(nR, 7);
        for r = 1:nR
            idx = rowIdx(r);
            tblCell{r, 1} = sprintf('%d', idx - 1);
            tblCell{r, 2} = sprintf('%.6g', xGrid(idx));
            tblCell{r, 3} = fmtFinite(app, yNum(idx), '%.8g', 'NaN');
            if idx <= numel(info.k1)
                tblCell{r, 4} = fmtFinite(app, info.k1(idx), '%.5g', 'NaN');
                tblCell{r, 5} = fmtFinite(app, info.yPred(idx), '%.6g', 'NaN');
                tblCell{r, 6} = fmtFinite(app, info.k2(idx), '%.5g', 'NaN');
            else
                tblCell{r, 4} = '—'; tblCell{r, 5} = '—'; tblCell{r, 6} = '—';
            end
            tblCell{r, 7} = fmtFinite(app, errVec(idx), '%.2e', '—');
        end
        app.T8Table = setTableSchema(app, app.T8Table, tblCell, ...
            {'Bước n', 'x_n', 'y_n', 'k₁', 'y dự báo', 'k₂', 'Sai số tuyệt đối'}, ...
            {54, 68, '1x', 84, 88, 84, 92});
    else
        tblCell = cell(nR, 8);
        for r = 1:nR
            idx = rowIdx(r);
            tblCell{r, 1} = sprintf('%d', idx - 1);
            tblCell{r, 2} = sprintf('%.6g', xGrid(idx));
            tblCell{r, 3} = fmtFinite(app, yNum(idx), '%.8g', 'NaN');
            if idx <= numel(info.k1)
                tblCell{r, 4} = fmtFinite(app, info.k1(idx), '%.5g', 'NaN');
                tblCell{r, 5} = fmtFinite(app, info.k2(idx), '%.5g', 'NaN');
                tblCell{r, 6} = fmtFinite(app, info.k3(idx), '%.5g', 'NaN');
                tblCell{r, 7} = fmtFinite(app, info.k4(idx), '%.5g', 'NaN');
            else
                tblCell{r, 4} = '—'; tblCell{r, 5} = '—'; tblCell{r, 6} = '—'; tblCell{r, 7} = '—';
            end
            tblCell{r, 8} = fmtFinite(app, errVec(idx), '%.2e', '—');
        end
        app.T8Table = setTableSchema(app, app.T8Table, tblCell, ...
            {'Bước n', 'x_n', 'y_n', 'k₁', 'k₂', 'k₃', 'k₄', 'Sai số'}, ...
            {52, 66, 94, 78, 78, 78, 78, 84});
    end

    noteMode = 'ok';
    noteTxt = info.note;
    if info.blewUp
        noteMode = 'warn';
    elseif refTruncated
        noteMode = 'warn';
        noteTxt = [noteTxt sprintf(' Tham chiếu %s dừng sớm tại x ≈ %.5g.', refSource, refStoppedAt)];
    elseif isfinite(maxErr)
        noteTxt = [noteTxt sprintf(' max|e| = %.3e (so với %s).', maxErr, refSource)];
    end
    setNote(app, app.T8NoteLbl, noteTxt, noteMode);

    xRefPlot = xGrid;
    yRefPlot = yRef;
    if ~isempty(exactStr)
        xRefPlot = linspace(min(xGrid), max(xGrid), 300);
        yRefPlot = safePlotCurve(app, fEx, xRefPlot);
    end
    app.LastT8 = struct( ...
        'xGrid', xGrid, 'xRef', xRefPlot, 'yRef', yRefPlot, 'refSource', refSource, ...
        'label', method, ...
        'solCurves', {{struct('name', method, 'x', xGrid, 'y', yNum)}}, ...
        'errCurves', {{struct('name', method, 'x', xGrid, 'err', errVec)}});
    app.LastSummary.t8 = sprintf('[ODE - %s] y'' = %s, y(%.5g) = %.5g, x_cuối = %.5g, h = %.5g (%d bước) => y_cuối = %s, max|e| = %s', ...
        method, fxyStr, x0, y0, xEnd, h, info.nSteps, app.T8KpiYEndVal.Text, app.T8KpiMaxErrVal.Text);
    renderT8Axes(app);
catch ME
    showErr(app, 'Lỗi giải phương trình vi phân', ME.message, app.T8NoteLbl);
end

%#CALLBACK:T8ComparePushed
try
    fxyStr = strtrim(char(app.T8FuncEdit.Value));
    exactStr = strtrim(char(app.T8ExactEdit.Value));
    x0 = app.T8X0Edit.Value;
    y0 = app.T8Y0Edit.Value;
    xEnd = app.T8XEndEdit.Value;
    h = app.T8HEdit.Value;

    [summaryTbl, details] = SoSanhODE(fxyStr, x0, y0, xEnd, h, exactStr);
    nM = height(summaryTbl);
    tblCell = cell(nM, 8);
    for k = 1:nM
        tblCell{k, 1} = summaryTbl.Method{k};
        ordTxt = strrep(strrep(summaryTbl.Order{k}, 'O(h^2)', 'O(h²)'), 'O(h^4)', 'O(h⁴)');
        tblCell{k, 2} = ordTxt;
        tblCell{k, 3} = summaryTbl.Status{k};
        tblCell{k, 4} = fmtFinite(app, summaryTbl.YEnd(k), '%.7f', 'Bùng nổ');
        tblCell{k, 5} = fmtFinite(app, summaryTbl.EndErr(k), '%.2e', '—');
        tblCell{k, 6} = fmtFinite(app, summaryTbl.MaxErr(k), '%.2e', '—');
        tblCell{k, 7} = sprintf('%d', summaryTbl.Steps(k));
        if ~strcmp(summaryTbl.Status{k}, 'Hoàn tất')
            tblCell{k, 8} = 'Bùng nổ / dừng sớm';
        elseif k == 1
            tblCell{k, 8} = 'Bậc 1 · ổn định';
        elseif k == 2
            tblCell{k, 8} = 'Bậc 2 · cải tiến';
        else
            tblCell{k, 8} = 'Bậc 4 · tối ưu';
        end
    end
    app.T8Table = setTableSchema(app, app.T8Table, tblCell, ...
        {'Phương pháp', 'Bậc', 'Trạng thái', 'y(x_cuối)', 'Sai số cuối', 'Sai số max', 'Bước', 'Ghi chú'}, ...
        {174, 48, 82, 84, 82, 80, 44, '1x'});

    app.T8KpiYEndVal.Text   = fmtFinite(app, details.yRK4(end), '%.8f', 'Bùng nổ (NaN)');
    app.T8KpiMaxErrVal.Text = fmtFinite(app, details.maxErr(3), '%.3e', 'N/A');
    app.T8KpiStepsVal.Text  = sprintf('%d bước (RK4 O(h⁴))', details.infoRK4.nSteps);

    noteMode = 'ok';
    if details.refTruncated || details.infoEuler.blewUp || details.infoHeun.blewUp || details.infoRK4.blewUp
        noteMode = 'warn';
    end
    setNote(app, app.T8NoteLbl, details.note, noteMode);

    xGrid = details.xGrid;
    xRefPlot = xGrid;
    yRefPlot = details.yRef;
    if ~isempty(exactStr)
        fEx = parseFunctionInput(exactStr);
        xRefPlot = linspace(min(xGrid), max(xGrid), 300);
        yRefPlot = safePlotCurve(app, fEx, xRefPlot);
    end
    app.LastT8 = struct( ...
        'xGrid', xGrid, 'xRef', xRefPlot, 'yRef', yRefPlot, 'refSource', details.refSource, ...
        'label', 'So sánh 3 PP ODE', ...
        'solCurves', {{ ...
            struct('name', 'Euler hiện (6.38)', 'x', xGrid, 'y', details.yEuler), ...
            struct('name', 'Heun (6.43)',       'x', xGrid, 'y', details.yHeun), ...
            struct('name', 'RK4 (6.50)',        'x', xGrid, 'y', details.yRK4)}}, ...
        'errCurves', {{ ...
            struct('name', 'Euler (O(h))',  'x', xGrid, 'err', details.errEuler), ...
            struct('name', 'Heun (O(h²))',  'x', xGrid, 'err', details.errHeun), ...
            struct('name', 'RK4 (O(h⁴))',   'x', xGrid, 'err', details.errRK4)}});
    app.LastSummary.t8 = sprintf('[So sánh 3 PP ODE] y'' = %s trên [%.5g, %.5g], h = %.5g (%s) => max|e|: Euler=%.3e, Heun=%.3e, RK4=%.3e', ...
        fxyStr, x0, xEnd, h, details.refSource, details.maxErr(1), details.maxErr(2), details.maxErr(3));
    renderT8Axes(app);
catch ME
    showErr(app, 'Lỗi so sánh 3 phương pháp ODE', ME.message, app.T8NoteLbl);
end

%#CALLBACK:T8ClearPushed
app.T8KpiYEndVal.Text   = '—';
app.T8KpiMaxErrVal.Text = '—';
app.T8KpiStepsVal.Text  = '—';
app.T8Table.Data = {};
app.LastT8 = struct();
app.LastSummary.t8 = '';
cla(app.T8Axes, 'reset');
styleAxes(app, app.T8Axes, 'Đường cong nghiệm bài toán Cauchy y'' = f(x, y)', 'x', 'y(x)');
setNote(app, app.T8NoteLbl, 'Đã xóa kết quả Tab 8.', 'normal');

%#CALLBACK:T8ExportHtmlPushed
exShow = strtrim(char(app.T8ExactEdit.Value));
if isempty(exShow)
    exShow = 'Tự động (ode45)';
end
meta = struct( ...
    'title', 'Báo cáo kết quả - Phương trình vi phân thường (ODE Cauchy)', ...
    'tabName', '8. Vi phân (ODE)', ...
    'methodName', char(app.T8MethodDD.Value), ...
    'inputs', {{ ...
        'Phương trình y'' = f(x, y)', char(app.T8FuncEdit.Value); ...
        'Nghiệm tham chiếu y(x)', exShow; ...
        'Điều kiện đầu & Miền', sprintf('y(%.6g) = %.6g đến x_cuối = %.6g, h = %.6g', app.T8X0Edit.Value, app.T8Y0Edit.Value, app.T8XEndEdit.Value, app.T8HEdit.Value); ...
        'Phương pháp chọn', char(app.T8MethodDD.Value)}}, ...
    'kpis', {{ ...
        char(app.T8KpiYEndTitle.Text),   char(app.T8KpiYEndVal.Text); ...
        char(app.T8KpiMaxErrTitle.Text), char(app.T8KpiMaxErrVal.Text); ...
        char(app.T8KpiStepsTitle.Text),  char(app.T8KpiStepsVal.Text)}});
exportTabHtml(app, app.T8Axes, app.T8Table, 'baocao_tab8_ode.html', meta, app.T8NoteLbl);

%#CALLBACK:T8ExportPngPushed
exportAxesPng(app, app.T8Axes, 'tab8_ode.png', app.T8NoteLbl);

%#CALLBACK:T8ExportCsvPushed
exportTableDataCsv(app, app.T8Table, 'tab8_ode.csv', app.T8NoteLbl);

%#CALLBACK:T8CopyPushed
copySummaryText(app, 't8', app.T8NoteLbl);
