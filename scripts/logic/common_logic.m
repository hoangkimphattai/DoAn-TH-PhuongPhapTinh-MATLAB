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
app.SilentAlerts = false;
app.LastT1 = struct();
app.LastSummary = struct('t1', '', 't2', '', 't3', '', 't4', '', 't5', '');
updateT1Controls(app);
updateT4Controls(app);
updateT5Controls(app);
populateAboutTable(app);
%#STARTUP_END

%#EDITABLE_START
    properties (Access = private)
        SilentAlerts logical = false
        LastT1 struct
        LastSummary struct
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

        function txt = fmtVectorText(~, v)
            parts = arrayfun(@(z) sprintf('%.8g', z), double(v(:).'), 'UniformOutput', false);
            txt = strjoin(parts, ', ');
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

        function exportAxesPng(app, ax, defaultName, noteLbl)
            try
                [fName, pName] = uiputfile('*.png', 'Xuất ảnh đồ thị PNG (300 DPI)', defaultName);
                if isequal(fName, 0) || isequal(pName, 0)
                    return;
                end
                outPath = fullfile(pName, fName);
                exportgraphics(ax, outPath, 'Resolution', 300);
                setNote(app, noteLbl, sprintf('Đã xuất ảnh đồ thị 300 DPI: %s', fName), 'ok');
            catch ME
                showErr(app, 'Lỗi xuất ảnh PNG', ME.message, noteLbl);
            end
        end

        function exportTableDataCsv(app, tbl, defaultName, noteLbl)
            try
                if isempty(tbl.Data)
                    setNote(app, noteLbl, 'Bảng kết quả đang trống, hãy chạy tính toán trước khi xuất CSV.', 'warn');
                    return;
                end
                [fName, pName] = uiputfile('*.csv', 'Xuất bảng kết quả CSV (UTF-8 cho Excel)', defaultName);
                if isequal(fName, 0) || isequal(pName, 0)
                    return;
                end
                outPath = fullfile(pName, fName);
                exportTableCsv(outPath, tbl.ColumnName, tbl.Data);
                setNote(app, noteLbl, sprintf('Đã xuất tệp CSV (UTF-8 BOM): %s', fName), 'ok');
            catch ME
                showErr(app, 'Lỗi xuất CSV', ME.message, noteLbl);
            end
        end

        function copySummaryText(app, tabKey, noteLbl)
            txt = '';
            if isfield(app.LastSummary, tabKey)
                txt = app.LastSummary.(tabKey);
            end
            if isempty(strtrim(txt))
                setNote(app, noteLbl, 'Chưa có kết quả tính toán để sao chép.', 'warn');
                return;
            end
            try
                clipboard('copy', txt);
                setNote(app, noteLbl, 'Đã sao chép tóm tắt kết quả vào clipboard.', 'ok');
            catch
                setNote(app, noteLbl, 'Không thể truy cập clipboard trong phiên chạy hiện tại.', 'warn');
            end
        end

        function ok = importXYFromFile(app, xEdit, yEdit, noteLbl)
            ok = false;
            try
                [fName, pName] = uigetfile( ...
                    {'*.csv;*.txt;*.tsv;*.xlsx;*.xls', 'Tệp dữ liệu (*.csv, *.txt, *.tsv, *.xlsx, *.xls)'}, ...
                    'Chọn tệp bảng dữ liệu (x, y)');
                if isequal(fName, 0) || isequal(pName, 0)
                    return;
                end
                fullPath = fullfile(pName, fName);
                [xData, yData, fInfo] = parseTableFile(fullPath);
                xEdit.Value = {fmtVectorText(app, xData)};
                yEdit.Value = {fmtVectorText(app, yData)};
                setNote(app, noteLbl, sprintf('Tệp %s: %s', fName, fInfo.note), 'ok');
                ok = true;
            catch ME
                showErr(app, 'Lỗi nhập tệp dữ liệu', ME.message, noteLbl);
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

        function [dyOut, infoOut] = evalRichardson2Out(~, fxStrIn, x0In, hIn)
            [dyOut, ~, infoOut] = DaoHamRichardson(fxStrIn, x0In, hIn, 5, 1e-10);
        end

        function [iOut, infoOut] = evalRomberg2Out(~, fxStrIn, aIn, bIn)
            [iOut, ~, infoOut] = TichPhanRomberg(fxStrIn, aIn, bIn, 1e-10, 10);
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

        function tbl = setTableSchema(~, tbl, data, colNames, colWidths)
            prevDataCols = size(tbl.Data, 2);
            prevHdrCols = 0;
            if iscell(tbl.ColumnName)
                prevHdrCols = numel(tbl.ColumnName);
            end
            prevCols = max(prevDataCols, prevHdrCols);
            newCols = numel(colNames);

            if prevCols ~= newCols && isvalid(tbl) && ~isempty(tbl.Parent) && isvalid(tbl.Parent)
                parentGrid = tbl.Parent;
                rowIdx = tbl.Layout.Row;
                colIdx = tbl.Layout.Column;
                fName = tbl.FontName;
                fSize = tbl.FontSize;
                fgCol = tbl.ForegroundColor;
                bgCol = tbl.BackgroundColor;
                delete(tbl);
                tbl = uitable(parentGrid, ...
                    'Data', data, ...
                    'ColumnName', colNames, ...
                    'ColumnWidth', colWidths, ...
                    'RowName', {}, ...
                    'FontName', fName, ...
                    'FontSize', fSize, ...
                    'ForegroundColor', fgCol, ...
                    'BackgroundColor', bgCol);
                tbl.Layout.Row = rowIdx;
                tbl.Layout.Column = colIdx;
                drawnow;
            else
                tbl.Data = data;
                tbl.ColumnName = colNames;
                tbl.ColumnWidth = colWidths;
                drawnow;
            end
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
            mVal = app.T4MethodDD.Value;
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

            % Dieu khien bac sai so hop le theo tung phuong phap (khong bay khoa)
            if strcmp(mVal, 'Đạo hàm cấp 2 (Trung tâm)')
                cur = app.T4OrderDD.Value;
                app.T4OrderDD.Items = {'O(h²)', 'O(h⁴)'};
                if any(strcmp(cur, {'O(h²)', 'O(h⁴)'}))
                    app.T4OrderDD.Value = cur;
                else
                    app.T4OrderDD.Value = 'O(h²)';
                end
                app.T4OrderDD.Enable = 'on';
            elseif strcmp(mVal, 'Xấp xỉ trung tâm')
                app.T4OrderDD.Items = {'O(h)', 'O(h²)'};
                app.T4OrderDD.Value = 'O(h²)';
                app.T4OrderDD.Enable = 'off';
            elseif any(strcmp(mVal, {'Đạo hàm nội suy Lagrange', 'Ngoại suy Richardson'}))
                app.T4OrderDD.Enable = 'off';
            else
                cur = app.T4OrderDD.Value;
                app.T4OrderDD.Items = {'O(h)', 'O(h²)'};
                if any(strcmp(cur, {'O(h)', 'O(h²)'}))
                    app.T4OrderDD.Value = cur;
                else
                    app.T4OrderDD.Value = 'O(h²)';
                end
                app.T4OrderDD.Enable = 'on';
            end
        end

        function updateT5Controls(app)
            isFunc = strcmp(app.T5ModeDD.Value, 'Hàm số f(x)');
            mVal = app.T5MethodDD.Value;
            isRomberg = strcmp(mVal, 'Tích phân Romberg');
            isGauss = strcmp(mVal, 'Gauss-Legendre');

            if isFunc
                app.T5FxEdit.Enable = 'on';
                app.T5AEdit.Enable = 'on';
                app.T5BEdit.Enable = 'on';
                if isRomberg
                    app.T5NEdit.Enable = 'off';
                else
                    app.T5NEdit.Enable = 'on';
                end
                if isGauss
                    app.T5GaussPtsDD.Enable = 'on';
                else
                    app.T5GaussPtsDD.Enable = 'off';
                end
                app.T5XEdit.Enable = 'off';
                app.T5YEdit.Enable = 'off';
            else
                app.T5FxEdit.Enable = 'off';
                app.T5AEdit.Enable = 'off';
                app.T5BEdit.Enable = 'off';
                app.T5NEdit.Enable = 'off';
                app.T5GaussPtsDD.Enable = 'off';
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
                'Dây cung Illinois, Cát tuyến (Secant), so sánh 6 PP, đồ thị hội tụ log10|e_k|', 'functions/nghiem/'; ...
                '2. Nội suy',      'Nội suy Lagrange & Newton: giá trị và đa thức (#11-#14)', ...
                'Spline bậc 3 tự nhiên (Thomas O(n)), đối chiếu hiện tượng Runge, nhập CSV/Excel', 'functions/noisuy/'; ...
                '3. Hồi quy',      'Tuyến tính, Hàm mũ a·x^b, Mũ e a·e^(bx) (#15-#17)', ...
                'Logarit, Bão hòa, Đa thức bậc 2..6 (chuẩn hóa QR), xếp hạng 6 mô hình & R² hiệu chỉnh', 'functions/hoiquy/'; ...
                '4. Đạo hàm',      'Tiến/Lùi/Trung tâm bậc O(h) & O(h²) từ f(x) và (x,y) (#18-#20)', ...
                'Đạo hàm Lagrange, Ngoại suy Richardson, Đạo hàm cấp 2 O(h²)/O(h⁴), bảng so sánh', 'functions/daoham/'; ...
                '5. Tích phân',    'Hình thang (x,y) & f(x), Simpson 1/3, Simpson 3/8 (#21-#24)', ...
                'Simpson hỗn hợp (mọi N≥3), Romberg, Gauss-Legendre 2..5 điểm, so sánh 6 PP', 'functions/tichphan/'; ...
                '6. Tiện ích chung', 'Kiến trúc mô-đun scripts/ui & scripts/logic, quản trị GitHub (#6, #25)', ...
                '36 hàm thuần số (không cần Symbolic), 50 unit test + UI test, xuất PNG/CSV, Ctrl+Enter', 'functions/common/'};
        end

        function renderT1Axes(app)
            if isempty(app.LastT1) || ~isfield(app.LastT1, 'fx')
                return;
            end
            if strcmp(app.T1PlotModeDD.Value, 'Hội tụ log10|e_k|')
                plotConvergenceCurves(app, app.LastT1);
            else
                plotRootCurve(app, app.LastT1.fx, app.LastT1.a, app.LastT1.b, app.LastT1.rootVal, app.LastT1.label);
            end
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
            legend(ax, 'Location', 'best', 'FontName', 'Segoe UI', 'FontSize', 8.5, 'Interpreter', 'none');
            styleAxes(app, ax, sprintf('Đồ thị f(x) - %s', methodLabel), 'x', 'f(x)');
        end

        function plotConvergenceCurves(app, st)
            ax = app.T1Axes;
            cla(ax, 'reset');
            hold(ax, 'on');
            colors = [ ...
                0.114 0.306 0.847; ...
                0.020 0.588 0.412; ...
                0.863 0.149 0.149; ...
                0.851 0.467 0.024; ...
                0.486 0.227 0.929; ...
                0.031 0.569 0.698];
            markers = {'o', 's', '^', 'd', 'v', 'p'};
            maxK = 1;
            nPlotted = 0;
            for idx = 1:numel(st.curves)
                cv = st.curves{idx};
                if isempty(cv.k)
                    continue;
                end
                kVec = double(cv.k(:));
                eVec = log10(max(abs(double(cv.err(:))), 1e-16));
                cIdx = mod(idx - 1, size(colors, 1)) + 1;
                mIdx = mod(idx - 1, numel(markers)) + 1;
                plot(ax, kVec, eVec, ['-' markers{mIdx}], ...
                    'Color', colors(cIdx, :), 'MarkerFaceColor', colors(cIdx, :), ...
                    'LineWidth', 1.8, 'MarkerSize', 4.5, 'DisplayName', cv.name);
                maxK = max(maxK, max(kVec));
                nPlotted = nPlotted + 1;
            end
            if isfield(st, 'epsTol') && isfinite(st.epsTol) && st.epsTol > 0
                yTol = log10(st.epsTol);
                plot(ax, [0, max(maxK, 1)], [yTol, yTol], '--', 'Color', [0.39 0.45 0.55], ...
                    'LineWidth', 1.1, 'DisplayName', sprintf('Ngưỡng log10(ε) = %.2f', yTol));
            end
            hold(ax, 'off');
            if nPlotted > 0
                legend(ax, 'Location', 'best', 'FontName', 'Segoe UI', 'FontSize', 8.5, 'Interpreter', 'none');
            end
            styleAxes(app, ax, sprintf('Tốc độ hội tụ log10|e_k| - %s', st.label), 'Bước lặp k', 'log10(Sai số bước)');
        end

        function plotIntegralArea(app, fx, info, methodLabel)
            ax = app.T5Axes;
            cla(ax, 'reset');
            hold(ax, 'on');
            xNodes = info.xNodes(:).';
            yNodes = info.yNodes(:).';
            [xSorted, perm] = sort(xNodes);
            ySorted = yNodes(perm);
            aLo = min(info.a, info.b);
            bHi = max(info.a, info.b);

            if aLo == bHi
                hCurve = plot(ax, xSorted, ySorted, 'o', 'Color', [0.114 0.306 0.847], 'MarkerFaceColor', [0.114 0.306 0.847], 'MarkerSize', 7);
                hold(ax, 'off');
                legend(ax, hCurve, {'Cận trùng nhau (a = b, I = 0)'}, 'Location', 'best', 'FontName', 'Segoe UI', 'FontSize', 8.5, 'Interpreter', 'none');
                styleAxes(app, ax, sprintf('Tích phân xác định - %s (I = 0)', methodLabel), 'x', 'f(x)');
                return;
            end

            if ~isempty(fx)
                xFine = linspace(aLo, bHi, 350);
                yFine = safePlotCurve(app, fx, xFine, ySorted);
                validFill = isfinite(yFine);
                hFill = fill(ax, [xFine(validFill), fliplr(xFine(validFill))], [yFine(validFill), zeros(1, sum(validFill))], ...
                    [0.114 0.306 0.847], 'FaceAlpha', 0.18, 'EdgeColor', 'none');
                hCurve = plot(ax, xFine, yFine, '-', 'Color', [0.114 0.306 0.847], 'LineWidth', 2.0);
                legLabels = {'Miền diện tích tích phân', 'f(x)', sprintf('Nút đánh giá (%d điểm)', numel(xSorted))};
            else
                hFill = fill(ax, [xSorted, fliplr(xSorted)], [ySorted, zeros(size(ySorted))], [0.114 0.306 0.847], ...
                    'FaceAlpha', 0.18, 'EdgeColor', 'none');
                hCurve = plot(ax, xSorted, ySorted, '-', 'Color', [0.114 0.306 0.847], 'LineWidth', 1.8);
                legLabels = {'Miền hình thang (x, y)', 'Đường gấp khúc (x, y)', sprintf('Nút chia (N = %d)', info.N)};
            end
            plot(ax, [aLo bHi], [0 0], '-', 'Color', [0.58 0.64 0.72], 'LineWidth', 1.0, 'HandleVisibility', 'off');
            if numel(xSorted) <= 400
                xVert = [xSorted; xSorted; nan(size(xSorted))];
                yVert = [zeros(size(ySorted)); ySorted; nan(size(ySorted))];
                plot(ax, xVert(:), yVert(:), ':', 'Color', [0.39 0.45 0.55], 'LineWidth', 0.9, 'HandleVisibility', 'off');
            end
            hNodes = plot(ax, xSorted, ySorted, 'o', 'Color', [0.725 0.110 0.110], 'MarkerFaceColor', [0.863 0.149 0.149], 'MarkerSize', 5);
            hold(ax, 'off');
            axis(ax, 'tight');
            yl = ylim(ax);
            yLo = min(0, yl(1));
            yHi = max(0, yl(2));
            ySpan = max(yHi - yLo, 0.1);
            ylim(ax, [yLo - 0.08 * ySpan, yHi + 0.14 * ySpan]);
            legend(ax, [hFill, hCurve, hNodes], legLabels, 'Location', 'best', 'FontName', 'Segoe UI', 'FontSize', 8.5, 'Interpreter', 'none');
            styleAxes(app, ax, sprintf('Tích phân xác định - %s (I = %.6g)', methodLabel, info.IVal), 'x', 'f(x)');
        end
    end
%#EDITABLE_END

%#CALLBACK:UIFigureKeyPress
if isempty(event)
    return;
end
isCtrl = any(strcmpi(event.Modifier, 'control'));
isEnter = any(strcmpi(event.Key, {'return', 'enter'}));
if ~(isCtrl && isEnter)
    return;
end
sel = app.TabGroup.SelectedTab;
if isequal(sel, app.Tab1Nghiem)
    T1CalcPushed(app, event);
elseif isequal(sel, app.Tab2NoiSuy)
    T2CalcPushed(app, event);
elseif isequal(sel, app.Tab3HoiQuy)
    T3CalcPushed(app, event);
elseif isequal(sel, app.Tab4DaoHam)
    T4CalcPushed(app, event);
elseif isequal(sel, app.Tab5TichPhan)
    T5CalcPushed(app, event);
end
