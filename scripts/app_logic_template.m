%#STARTUP_START
% Khoa Light Theme tren MATLAB R2025a+ de dong bo bang mau sang
if isprop(app.UIFigure, 'Theme')
    try
        app.UIFigure.Theme = 'light';
    catch
    end
end

% Tu dong them thu muc functions/ vao MATLAB path du mo App tu bat ky thu muc nao
appPath = fileparts(mfilename('fullpath'));
if isempty(appPath) || ~isfolder(fullfile(appPath, 'functions'))
    whichPath = fileparts(which('DoAnPPT'));
    if ~isempty(whichPath) && isfolder(fullfile(whichPath, 'functions'))
        appPath = whichPath;
    elseif isfolder(fullfile(pwd, 'functions'))
        appPath = pwd;
    end
end
funcDir = fullfile(appPath, 'functions');
if isfolder(funcDir)
    addpath(genpath(funcDir));
end

% Khoi tao trang thai giao dien ban dau
app.SampleIdx = struct('t1', 1, 't2', 1, 't3', 1, 't4', 1, 't5', 1);
app.SilentAlerts = false;
updateT1Controls(app);
updateT4Controls(app);
updateT5Controls(app);
populateAboutTable(app);
%#STARTUP_END

%#EDITABLE_START
    properties (Access = private)
        SampleIdx struct
        SilentAlerts logical = false
    end

    methods (Access = private)

        function txt = joinText(~, val)
            if iscell(val)
                txt = strtrim(strjoin(val, ' '));
            elseif isstring(val)
                txt = strtrim(char(strjoin(val, ' ')));
            else
                txt = strtrim(char(val));
            end
        end

        function showErr(app, titleStr, msgStr, noteLbl)
            if nargin >= 4 && ~isempty(noteLbl) && isvalid(noteLbl)
                noteLbl.Text = ['Lỗi: ' char(msgStr)];
                noteLbl.FontColor = [0.725 0.110 0.110];
            end
            if ~app.SilentAlerts && ~batchStartupOptionUsed
                uialert(app.UIFigure, char(msgStr), char(titleStr), 'Icon', 'error');
            end
        end

        function setNote(~, lbl, txt, mode)
            lbl.Text = char(txt);
            if nargin < 4 || strcmp(mode, 'normal')
                lbl.FontColor = [0.278 0.333 0.412];
            elseif strcmp(mode, 'ok')
                lbl.FontColor = [0.020 0.478 0.333];
            elseif strcmp(mode, 'warn')
                lbl.FontColor = [0.706 0.325 0.035];
            else
                lbl.FontColor = [0.725 0.110 0.110];
            end
        end

        function styleAxes(~, ax, ttl, xl, yl)
            title(ax, ttl, 'FontName', 'Segoe UI', 'FontSize', 11, 'FontWeight', 'bold', 'Color', [0.059 0.165 0.373], 'Interpreter', 'none');
            xlabel(ax, xl, 'FontName', 'Segoe UI', 'FontSize', 10, 'Color', [0.059 0.090 0.165], 'Interpreter', 'none');
            ylabel(ax, yl, 'FontName', 'Segoe UI', 'FontSize', 10, 'Color', [0.059 0.090 0.165], 'Interpreter', 'none');
            ax.FontName = 'Segoe UI';
            ax.FontSize = 9.5;
            ax.Color = [1 1 1];
            ax.XColor = [0.059 0.090 0.165];
            ax.YColor = [0.059 0.090 0.165];
            ax.GridColor = [0.580 0.639 0.722];
            ax.Box = 'on';
            grid(ax, 'on');
            ax.GridAlpha = 0.25;
        end

        function y = safePlotCurve(~, fcn, xVec, yRef)
            yRaw = double(fcn(xVec));
            y = real(yRaw);
            bad = ~isfinite(yRaw) | abs(imag(yRaw)) > 1e-12;
            y(bad) = NaN;

            if nargin >= 4 && ~isempty(yRef)
                yRefFin = real(yRef(isfinite(yRef) & abs(imag(yRef)) <= 1e-12));
                if ~isempty(yRefFin)
                    yMinR = min(yRefFin);
                    yMaxR = max(yRefFin);
                    ySpan = max([yMaxR - yMinR, max(abs(yRefFin)), 1]);
                    y(y < yMinR - 5 * ySpan | y > yMaxR + 5 * ySpan) = NaN;
                    jumpIdx = find(abs(diff(y)) > 6 * ySpan);
                    if ~isempty(jumpIdx)
                        y(jumpIdx) = NaN;
                    end
                end
            else
                yFin = y(isfinite(y));
                if numel(yFin) >= 5
                    ySort = sort(yFin);
                    nF = numel(ySort);
                    q25 = ySort(max(1, round(0.25 * nF)));
                    med = ySort(max(1, round(0.50 * nF)));
                    q75 = ySort(min(nF, round(0.75 * nF)));
                    iqrVal = max([q75 - q25, 0.1 * abs(med), 1]);
                    y(abs(y - med) > max(25 * iqrVal, 100)) = NaN;
                    jumpIdx = find(abs(diff(y)) > max(12 * iqrVal, 50));
                    if ~isempty(jumpIdx)
                        y(jumpIdx) = NaN;
                    end
                end
            end
        end

        function s = fmtErrPair(~, absErr, relPct)
            if ~isfinite(absErr)
                s = 'N/A (Dữ liệu rời rạc)';
            elseif isfinite(relPct)
                s = sprintf('%.2e (%.4g%%)', absErr, relPct);
            else
                s = sprintf('%.2e', absErr);
            end
        end

        function s = fmtFinite(~, val, fmtStr, fallback)
            if isfinite(val)
                s = sprintf(fmtStr, val);
            else
                s = fallback;
            end
        end

        function setTableSchema(~, tbl, data, colNames, colWidths)
            tbl.ColumnName = colNames;
            tbl.ColumnWidth = colWidths;
            tbl.Data = data;
            drawnow;
        end

        function updateT1Controls(app)
            isLap = strcmp(app.T1MethodDD.Value, 'Lặp đơn');
            if isLap
                app.T1AutoPhiCB.Enable = 'on';
                if app.T1AutoPhiCB.Value
                    app.T1PhiEdit.Enable = 'off';
                else
                    app.T1PhiEdit.Enable = 'on';
                end
            else
                app.T1AutoPhiCB.Enable = 'off';
                app.T1PhiEdit.Enable = 'off';
            end
        end

        function updateT4Controls(app)
            isLag = strcmp(app.T4MethodDD.Value, 'Đạo hàm nội suy Lagrange');
            isFunc = strcmp(app.T4ModeDD.Value, 'Hàm số f(x)');
            if isFunc
                app.T4FxEdit.Enable = 'on';
                app.T4HEdit.Enable = 'on';
                app.T4XEdit.Enable = 'off';
                app.T4YEdit.Enable = 'off';
            else
                app.T4FxEdit.Enable = 'off';
                app.T4HEdit.Enable = 'off';
                app.T4XEdit.Enable = 'on';
                app.T4YEdit.Enable = 'on';
                try
                    xv = sort(parseNumericVector(joinText(app, app.T4XEdit.Value), 'x'));
                    if numel(xv) >= 2
                        hEst = mean(diff(xv));
                        if isfinite(hEst) && hEst > 0
                            app.T4HEdit.Value = hEst;
                        end
                    end
                catch
                end
            end

            % Khoa O(h) khi chon Xap xi trung tam hoac Lagrange
            if strcmp(app.T4MethodDD.Value, 'Xấp xỉ trung tâm')
                app.T4OrderDD.Value = 'O(h²)';
                app.T4OrderDD.Enable = 'off';
            elseif isLag
                app.T4OrderDD.Enable = 'off';
            else
                app.T4OrderDD.Enable = 'on';
            end
        end

        function updateT5Controls(app)
            isFunc = strcmp(app.T5ModeDD.Value, 'Hàm số f(x)');
            if isFunc
                app.T5FxEdit.Enable = 'on';
                app.T5AEdit.Enable = 'on';
                app.T5BEdit.Enable = 'on';
                app.T5NEdit.Enable = 'on';
                app.T5XEdit.Enable = 'off';
                app.T5YEdit.Enable = 'off';
            else
                app.T5FxEdit.Enable = 'off';
                app.T5AEdit.Enable = 'off';
                app.T5BEdit.Enable = 'off';
                app.T5NEdit.Enable = 'off';
                app.T5XEdit.Enable = 'on';
                app.T5YEdit.Enable = 'on';
                try
                    xv = sort(parseNumericVector(joinText(app, app.T5XEdit.Value), 'x'));
                    if numel(xv) >= 2
                        app.T5AEdit.Value = xv(1);
                        app.T5BEdit.Value = xv(end);
                        app.T5NEdit.Value = numel(xv) - 1;
                    end
                catch
                end
            end
        end

        function populateAboutTable(app)
            app.T6FeatureTable.Data = { ...
                '1. Tìm nghiệm',   'Chia đôi, Lặp đơn, Tiếp tuyến (Newton), Dây cung (#7-#10)', ...
                'So sánh 4 PP, tự sinh φ(x)=x-λf(x), điều kiện Fourier, Dây cung Illinois', 'functions/nghiem/'; ...
                '2. Nội suy',      'Nội suy Lagrange & Newton: giá trị và đa thức (#11-#14)', ...
                'Thuần số 100% (conv), bảng tỷ hiệu, so sánh & cảnh báo ngoại suy', 'functions/noisuy/'; ...
                '3. Hồi quy',      'Tuyến tính, Hàm mũ a·x^b, Mũ e a·e^(bx) (#15-#17)', ...
                'Thêm Logarit & Bão hòa, so sánh & xếp hạng 5 mô hình theo R² gốc', 'functions/hoiquy/'; ...
                '4. Đạo hàm',      'Tiến/Lùi/Trung tâm bậc O(h) & O(h²) từ f(x) và (x,y) (#18-#20)', ...
                'Đạo hàm đa thức Lagrange (lưới bất kỳ), khóa UI chống lỗi, vẽ tiếp tuyến', 'functions/daoham/'; ...
                '5. Tích phân',    'Hình thang (x,y) & f(x), Simpson 1/3, Simpson 3/8 (#21-#24)', ...
                'Simpson hỗn hợp (1/3 + 3/8) cho mọi N≥3, so sánh sai số & tô diện tích', 'functions/tichphan/'; ...
                '6. Giới thiệu',   'Thông tin nhóm, quản trị kho GitHub, kiến trúc & kiểm thử (#6, #25)', ...
                'Parser an toàn (ln, e^x, 2x^2, Unicode), 28/28 unit test tự động, R2020b+', 'functions/common/'};
        end

        function plotRootCurve(app, fx, a, b, rootVal, methodLabel)
            ax = app.T1Axes;
            cla(ax, 'reset');
            hold(ax, 'on');
            pad = max(0.15 * abs(b - a), 0.25);
            xMin = min([a, b, rootVal]) - pad;
            xMax = max([a, b, rootVal]) + pad;
            xs = linspace(xMin, xMax, 400);
            ys = safePlotCurve(app, fx, xs);

            plot(ax, [xMin xMax], [0 0], '--', 'Color', [0.58 0.64 0.72], 'LineWidth', 1.0, 'DisplayName', 'y = 0');
            plot(ax, xs, ys, '-', 'Color', [0.114 0.306 0.847], 'LineWidth', 2.0, 'DisplayName', 'f(x)');
            ya = double(fx(a)); yb = double(fx(b)); yr = double(fx(rootVal));
            if isfinite(ya) && isreal(ya) && isfinite(yb) && isreal(yb)
                plot(ax, [a b], [ya, yb], 's', 'Color', [0.851 0.467 0.024], ...
                    'MarkerFaceColor', [0.961 0.620 0.043], 'MarkerSize', 6, 'DisplayName', 'Khoảng [a, b]');
            end
            if isfinite(yr) && isreal(yr)
                plot(ax, rootVal, yr, 'o', 'Color', [0.725 0.110 0.110], ...
                    'MarkerFaceColor', [0.863 0.149 0.149], 'MarkerSize', 8, 'DisplayName', sprintf('Nghiệm x* = %.6g', rootVal));
            end
            hold(ax, 'off');
            yl = ylim(ax);
            ySpan = max(yl(2) - yl(1), 0.1);
            ylim(ax, [yl(1) - 0.06 * ySpan, yl(2) + 0.12 * ySpan]);
            legend(ax, 'Location', 'best', 'FontName', 'Segoe UI', 'FontSize', 9, 'Interpreter', 'none');
            styleAxes(app, ax, sprintf('Đồ thị f(x) - %s', methodLabel), 'x', 'f(x)');
        end

        function plotIntegralArea(app, fx, info, methodLabel)
            ax = app.T5Axes;
            cla(ax, 'reset');
            hold(ax, 'on');
            xNodes = info.xNodes(:).';
            yNodes = info.yNodes(:).';
            if ~isempty(fx)
                xFine = linspace(info.a, info.b, 350);
                yFine = safePlotCurve(app, fx, xFine, yNodes);
                validFill = isfinite(yFine);
                hFill = fill(ax, [xFine(validFill), fliplr(xFine(validFill))], [yFine(validFill), zeros(1, sum(validFill))], ...
                    [0.114 0.306 0.847], 'FaceAlpha', 0.18, 'EdgeColor', 'none');
                hCurve = plot(ax, xFine, yFine, '-', 'Color', [0.114 0.306 0.847], 'LineWidth', 2.0);
                legLabels = {'Miền diện tích tích phân', 'f(x)', sprintf('Nút chia (N = %d)', info.N)};
            else
                hFill = fill(ax, [xNodes, fliplr(xNodes)], [yNodes, zeros(size(yNodes))], [0.114 0.306 0.847], ...
                    'FaceAlpha', 0.18, 'EdgeColor', 'none');
                hCurve = plot(ax, xNodes, yNodes, '-', 'Color', [0.114 0.306 0.847], 'LineWidth', 1.8);
                legLabels = {'Miền hình thang (x, y)', 'Đường gấp khúc (x, y)', sprintf('Nút chia (N = %d)', info.N)};
            end
            plot(ax, [min(xNodes) max(xNodes)], [0 0], '-', 'Color', [0.58 0.64 0.72], 'LineWidth', 1.0, 'HandleVisibility', 'off');
            if numel(xNodes) <= 400
                xVert = [xNodes; xNodes; nan(size(xNodes))];
                yVert = [zeros(size(yNodes)); yNodes; nan(size(yNodes))];
                plot(ax, xVert(:), yVert(:), ':', 'Color', [0.39 0.45 0.55], 'LineWidth', 0.9, 'HandleVisibility', 'off');
            end
            hNodes = plot(ax, xNodes, yNodes, 'o', 'Color', [0.725 0.110 0.110], 'MarkerFaceColor', [0.863 0.149 0.149], 'MarkerSize', 5);
            hold(ax, 'off');
            axis(ax, 'tight');
            yl = ylim(ax);
            yLo = min(0, yl(1));
            yHi = max(0, yl(2));
            ySpan = max(yHi - yLo, 0.1);
            ylim(ax, [yLo - 0.08 * ySpan, yHi + 0.14 * ySpan]);
            legend(ax, [hFill, hCurve, hNodes], legLabels, 'Location', 'best', 'FontName', 'Segoe UI', 'FontSize', 9, 'Interpreter', 'none');
            styleAxes(app, ax, sprintf('Tích phân xác định - %s (I = %.6g)', methodLabel, info.IVal), 'x', 'f(x)');
        end
    end
%#EDITABLE_END

%#CALLBACK:T1MethodChanged
updateT1Controls(app);

%#CALLBACK:T1AutoPhiChanged
updateT1Controls(app);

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
            colNames = {'Bước k', 'x(k-1)', 'x_k', 'f(x_k)', 'Sai số Δx'};
            colWidths = {60, '1x', '1x', '1x', '1x'};
        case 'Tiếp tuyến (Newton)'
            [rootVal, nIter, histMat, info] = tieptuyen(fxStr, a, b, epsTol);
            colNames = {'Bước k', 'x(k-1)', 'x_k', 'f(x_k)', 'Sai số Δx'};
            colWidths = {60, '1x', '1x', '1x', '1x'};
        case 'Dây cung'
            [rootVal, nIter, histMat, info] = daycung(fxStr, a, b, epsTol);
            colNames = {'Bước k', 'a_k', 'b_k', 'c_k', 'f(c_k)', 'Sai số Δc'};
            colWidths = {56, '1x', '1x', '1x', '1x', '1x'};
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

    % Dinh dang bang lich su lap (gan Data truoc, sau do ColumnName & ColumnWidth)
    nRows = size(histMat, 1);
    nCols = size(histMat, 2);
    tblCell = cell(nRows, nCols);
    for r = 1:nRows
        tblCell{r, 1} = sprintf('%d', round(histMat(r, 1)));
        for c = 2:nCols
            tblCell{r, c} = sprintf('%.6g', histMat(r, c));
        end
    end
    setTableSchema(app, app.T1Table, tblCell, colNames, colWidths);
    plotRootCurve(app, fx, a, b, rootVal, info.method);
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

    names = {'Chia đôi', 'Lặp đơn', 'Tiếp tuyến (Newton)', 'Dây cung'};
    shortNames = {'Chia đôi', 'Lặp đơn', 'Newton', 'Dây cung'};
    runners = { ...
        @() chiadoi(fxStr, a, b, epsTol), ...
        @() lap(fxStr, fpArg, a, b, epsTol), ...
        @() tieptuyen(fxStr, a, b, epsTol), ...
        @() daycung(fxStr, a, b, epsTol)};

    tblCell = cell(4, 5);
    bestRoot = NaN;
    bestIter = inf;
    bestName = '';
    bestShort = '';
    bestF = NaN;
    bestErr = NaN;

    for k = 1:4
        tblCell{k, 1} = names{k};
        try
            [rVal, nIt, ~, infK] = runners{k}();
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
                    tblCell{k, 5} = sprintf('Hội tụ từ x₀ = %.4g (tự sinh φ(x))', infK.x0);
                else
                    tblCell{k, 5} = sprintf('Hội tụ từ x₀ = %.4g (%s)', infK.x0, infK.phiDescription);
                end
            elseif k == 3
                tblCell{k, 5} = sprintf('Hội tụ từ x₀ = %.4g (Fourier, %s)', infK.x0, infK.derivMode);
            else
                tblCell{k, 5} = sprintf('Hội tụ (|Δc| = %.2e)', infK.error);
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

    setTableSchema(app, app.T1Table, tblCell, ...
        {'Phương pháp', 'Nghiệm x*', 'Bước', 'Độ lớn f(x*)', 'Trạng thái / Ghi chú'}, ...
        {135, 92, 52, 82, '1x'});

    if isfinite(bestRoot)
        app.T1KpiRootVal.Text = sprintf('%.8f', bestRoot);
        app.T1KpiIterVal.Text = sprintf('%d (%s)', bestIter, bestShort);
        app.T1KpiErrVal.Text  = sprintf('%.2e | %.2e', bestF, bestErr);
        setNote(app, app.T1NoteLbl, sprintf('So sánh hoàn tất: %s hội tụ nhanh nhất (%d bước).', bestName, bestIter), 'ok');
        plotRootCurve(app, fx, a, b, bestRoot, ['So sánh 4 PP - Nhanh nhất: ' bestShort]);
    else
        showErr(app, 'So sánh thất bại', 'Không có phương pháp nào hội tụ trên khoảng [a, b] đã nhập.', app.T1NoteLbl);
    end
catch ME
    showErr(app, 'Lỗi so sánh 4 phương pháp', ME.message, app.T1NoteLbl);
end

%#CALLBACK:T1SamplePushed
samples = { ...
    'x - sin(x) - 0.25', -1, 2, 5e-5, 'sin(x) + 0.25', 'Lab3 Bài 2a: x - sin(x) - 0.25 = 0 trên [-1, 2]'; ...
    'x^2 - sin(pi*x)', -0.4, 0.5, 5e-5, '', 'Lab3 Bài 2c (thử thách Fourier): x² - sin(πx) = 0 trên [-0.4, 0.5]'; ...
    'e^x - 3*x', 0, 1, 1e-5, 'e^x / 3', 'Ví dụ siêu việt: e^x - 3x = 0 trên [0, 1]'};
idx = mod(app.SampleIdx.t1, size(samples, 1)) + 1;
app.SampleIdx.t1 = idx;
app.T1FxEdit.Value = samples{idx, 1};
app.T1AEdit.Value = samples{idx, 2};
app.T1BEdit.Value = samples{idx, 3};
app.T1EpsEdit.Value = samples{idx, 4};
app.T1PhiEdit.Value = samples{idx, 5};
app.T1AutoPhiCB.Value = isempty(samples{idx, 5});
updateT1Controls(app);
setNote(app, app.T1NoteLbl, ['Đã nạp ví dụ mẫu: ' samples{idx, 6}], 'normal');

%#CALLBACK:T1ClearPushed
app.T1KpiRootVal.Text = '—';
app.T1KpiIterVal.Text = '—';
app.T1KpiErrVal.Text  = '—';
app.T1Table.Data = {};
cla(app.T1Axes, 'reset');
styleAxes(app, app.T1Axes, 'Đồ thị hàm số f(x) và vị trí nghiệm', 'x', 'f(x)');
setNote(app, app.T1NoteLbl, 'Đã xóa kết quả Tab 1.', 'normal');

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

%#CALLBACK:T6GithubPushed
try
    web('https://github.com/hoangkimphattai/DoAn-TH-PhuongPhapTinh-MATLAB', '-browser');
catch ME
    showErr(app, 'Không thể mở trình duyệt', ME.message);
end
%#END
