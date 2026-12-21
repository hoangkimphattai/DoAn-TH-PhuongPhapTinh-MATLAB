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
