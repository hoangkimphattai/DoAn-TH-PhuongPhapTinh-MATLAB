classdef DoAnPPT < matlab.apps.AppBase

    % Properties that correspond to app components
    properties (Access = public)
        UIFigure          matlab.ui.Figure
        MainGrid          matlab.ui.container.GridLayout
        HeaderPanel       matlab.ui.container.Panel
        HeaderGrid        matlab.ui.container.GridLayout
        HeaderTitleLabel  matlab.ui.control.Label
        HeaderMetaLabel   matlab.ui.control.Label
        BodyGrid          matlab.ui.container.GridLayout
        TabGroup          matlab.ui.container.TabGroup
        Tab1Nghiem        matlab.ui.container.Tab
        T1Grid            matlab.ui.container.GridLayout
        T1InputPanel      matlab.ui.container.Panel
        T1InputGrid       matlab.ui.container.GridLayout
        T1FxLbl           matlab.ui.control.Label
        T1FxEdit          matlab.ui.control.EditField
        T1ALbl            matlab.ui.control.Label
        T1AEdit           matlab.ui.control.NumericEditField
        T1BLbl            matlab.ui.control.Label
        T1BEdit           matlab.ui.control.NumericEditField
        T1EpsLbl          matlab.ui.control.Label
        T1EpsEdit         matlab.ui.control.NumericEditField
        T1MethodLbl       matlab.ui.control.Label
        T1MethodDD        matlab.ui.control.DropDown
        T1AutoPhiCB       matlab.ui.control.CheckBox
        T1PhiLbl          matlab.ui.control.Label
        T1PhiEdit         matlab.ui.control.EditField
        T1CalcBtn         matlab.ui.control.Button
        T1CompareBtn      matlab.ui.control.Button
        T1SampleBtn       matlab.ui.control.Button
        T1ClearBtn        matlab.ui.control.Button
        T1HintLbl         matlab.ui.control.Label
        T1RightGrid       matlab.ui.container.GridLayout
        T1KpiGrid         matlab.ui.container.GridLayout
        T1KpiRootPanel    matlab.ui.container.Panel
        T1KpiRootGrid     matlab.ui.container.GridLayout
        T1KpiRootTitle    matlab.ui.control.Label
        T1KpiRootVal      matlab.ui.control.Label
        T1KpiIterPanel    matlab.ui.container.Panel
        T1KpiIterGrid     matlab.ui.container.GridLayout
        T1KpiIterTitle    matlab.ui.control.Label
        T1KpiIterVal      matlab.ui.control.Label
        T1KpiErrPanel     matlab.ui.container.Panel
        T1KpiErrGrid      matlab.ui.container.GridLayout
        T1KpiErrTitle     matlab.ui.control.Label
        T1KpiErrVal       matlab.ui.control.Label
        T1NoteLbl         matlab.ui.control.Label
        T1AxesPanel       matlab.ui.container.Panel
        T1AxesGrid        matlab.ui.container.GridLayout
        T1Axes            matlab.ui.control.UIAxes
        T1Table           matlab.ui.control.Table
        Tab2NoiSuy        matlab.ui.container.Tab
        T2Grid            matlab.ui.container.GridLayout
        T2InputPanel      matlab.ui.container.Panel
        T2InputGrid       matlab.ui.container.GridLayout
        T2XLbl            matlab.ui.control.Label
        T2XEdit           matlab.ui.control.TextArea
        T2YLbl            matlab.ui.control.Label
        T2YEdit           matlab.ui.control.TextArea
        T2XqLbl           matlab.ui.control.Label
        T2XqEdit          matlab.ui.control.NumericEditField
        T2MethodLbl       matlab.ui.control.Label
        T2MethodDD        matlab.ui.control.DropDown
        T2CalcBtn         matlab.ui.control.Button
        T2CompareBtn      matlab.ui.control.Button
        T2SampleBtn       matlab.ui.control.Button
        T2ClearBtn        matlab.ui.control.Button
        T2PolyTitleLbl    matlab.ui.control.Label
        T2PolyArea        matlab.ui.control.TextArea
        T2RightGrid       matlab.ui.container.GridLayout
        T2KpiGrid         matlab.ui.container.GridLayout
        T2KpiValPanel     matlab.ui.container.Panel
        T2KpiValGrid      matlab.ui.container.GridLayout
        T2KpiValTitle     matlab.ui.control.Label
        T2KpiValVal       matlab.ui.control.Label
        T2KpiDegPanel     matlab.ui.container.Panel
        T2KpiDegGrid      matlab.ui.container.GridLayout
        T2KpiDegTitle     matlab.ui.control.Label
        T2KpiDegVal       matlab.ui.control.Label
        T2KpiDiffPanel    matlab.ui.container.Panel
        T2KpiDiffGrid     matlab.ui.container.GridLayout
        T2KpiDiffTitle    matlab.ui.control.Label
        T2KpiDiffVal      matlab.ui.control.Label
        T2NoteLbl         matlab.ui.control.Label
        T2AxesPanel       matlab.ui.container.Panel
        T2AxesGrid        matlab.ui.container.GridLayout
        T2Axes            matlab.ui.control.UIAxes
        T2Table           matlab.ui.control.Table
        Tab3HoiQuy        matlab.ui.container.Tab
        T3Grid            matlab.ui.container.GridLayout
        T3InputPanel      matlab.ui.container.Panel
        T3InputGrid       matlab.ui.container.GridLayout
        T3XLbl            matlab.ui.control.Label
        T3XEdit           matlab.ui.control.TextArea
        T3YLbl            matlab.ui.control.Label
        T3YEdit           matlab.ui.control.TextArea
        T3XqLbl           matlab.ui.control.Label
        T3XqEdit          matlab.ui.control.NumericEditField
        T3MethodLbl       matlab.ui.control.Label
        T3MethodDD        matlab.ui.control.DropDown
        T3CalcBtn         matlab.ui.control.Button
        T3CompareBtn      matlab.ui.control.Button
        T3SampleBtn       matlab.ui.control.Button
        T3ClearBtn        matlab.ui.control.Button
        T3EqTitleLbl      matlab.ui.control.Label
        T3EqArea          matlab.ui.control.TextArea
        T3HintLbl         matlab.ui.control.Label
        T3RightGrid       matlab.ui.container.GridLayout
        T3KpiGrid         matlab.ui.container.GridLayout
        T3KpiPredPanel    matlab.ui.container.Panel
        T3KpiPredGrid     matlab.ui.container.GridLayout
        T3KpiPredTitle    matlab.ui.control.Label
        T3KpiPredVal      matlab.ui.control.Label
        T3KpiR2Panel      matlab.ui.container.Panel
        T3KpiR2Grid       matlab.ui.container.GridLayout
        T3KpiR2Title      matlab.ui.control.Label
        T3KpiR2Val        matlab.ui.control.Label
        T3KpiRmsePanel    matlab.ui.container.Panel
        T3KpiRmseGrid     matlab.ui.container.GridLayout
        T3KpiRmseTitle    matlab.ui.control.Label
        T3KpiRmseVal      matlab.ui.control.Label
        T3NoteLbl         matlab.ui.control.Label
        T3AxesPanel       matlab.ui.container.Panel
        T3AxesGrid        matlab.ui.container.GridLayout
        T3Axes            matlab.ui.control.UIAxes
        T3Table           matlab.ui.control.Table
        Tab4DaoHam        matlab.ui.container.Tab
        T4Grid            matlab.ui.container.GridLayout
        T4InputPanel      matlab.ui.container.Panel
        T4InputGrid       matlab.ui.container.GridLayout
        T4ModeLbl         matlab.ui.control.Label
        T4ModeDD          matlab.ui.control.DropDown
        T4FxLbl           matlab.ui.control.Label
        T4FxEdit          matlab.ui.control.EditField
        T4XLbl            matlab.ui.control.Label
        T4XEdit           matlab.ui.control.TextArea
        T4YLbl            matlab.ui.control.Label
        T4YEdit           matlab.ui.control.TextArea
        T4X0Lbl           matlab.ui.control.Label
        T4X0Edit          matlab.ui.control.NumericEditField
        T4HLbl            matlab.ui.control.Label
        T4HEdit           matlab.ui.control.NumericEditField
        T4MethodLbl       matlab.ui.control.Label
        T4MethodDD        matlab.ui.control.DropDown
        T4OrderLbl        matlab.ui.control.Label
        T4OrderDD         matlab.ui.control.DropDown
        T4CalcBtn         matlab.ui.control.Button
        T4SampleBtn       matlab.ui.control.Button
        T4ClearBtn        matlab.ui.control.Button
        T4FormulaLbl      matlab.ui.control.Label
        T4FormulaArea     matlab.ui.control.TextArea
        T4RightGrid       matlab.ui.container.GridLayout
        T4KpiGrid         matlab.ui.container.GridLayout
        T4KpiDyPanel      matlab.ui.container.Panel
        T4KpiDyGrid       matlab.ui.container.GridLayout
        T4KpiDyTitle      matlab.ui.control.Label
        T4KpiDyVal        matlab.ui.control.Label
        T4KpiExactPanel   matlab.ui.container.Panel
        T4KpiExactGrid    matlab.ui.container.GridLayout
        T4KpiExactTitle   matlab.ui.control.Label
        T4KpiExactVal     matlab.ui.control.Label
        T4KpiErrPanel     matlab.ui.container.Panel
        T4KpiErrGrid      matlab.ui.container.GridLayout
        T4KpiErrTitle     matlab.ui.control.Label
        T4KpiErrVal       matlab.ui.control.Label
        T4NoteLbl         matlab.ui.control.Label
        T4AxesPanel       matlab.ui.container.Panel
        T4AxesGrid        matlab.ui.container.GridLayout
        T4Axes            matlab.ui.control.UIAxes
        Tab5TichPhan      matlab.ui.container.Tab
        T5Grid            matlab.ui.container.GridLayout
        T5InputPanel      matlab.ui.container.Panel
        T5InputGrid       matlab.ui.container.GridLayout
        T5ModeLbl         matlab.ui.control.Label
        T5ModeDD          matlab.ui.control.DropDown
        T5FxLbl           matlab.ui.control.Label
        T5FxEdit          matlab.ui.control.EditField
        T5XLbl            matlab.ui.control.Label
        T5XEdit           matlab.ui.control.TextArea
        T5YLbl            matlab.ui.control.Label
        T5YEdit           matlab.ui.control.TextArea
        T5ALbl            matlab.ui.control.Label
        T5AEdit           matlab.ui.control.NumericEditField
        T5BLbl            matlab.ui.control.Label
        T5BEdit           matlab.ui.control.NumericEditField
        T5NLbl            matlab.ui.control.Label
        T5NEdit           matlab.ui.control.NumericEditField
        T5MethodLbl       matlab.ui.control.Label
        T5MethodDD        matlab.ui.control.DropDown
        T5CalcBtn         matlab.ui.control.Button
        T5CompareBtn      matlab.ui.control.Button
        T5SampleBtn       matlab.ui.control.Button
        T5ClearBtn        matlab.ui.control.Button
        T5HintLbl         matlab.ui.control.Label
        T5RightGrid       matlab.ui.container.GridLayout
        T5KpiGrid         matlab.ui.container.GridLayout
        T5KpiValPanel     matlab.ui.container.Panel
        T5KpiValGrid      matlab.ui.container.GridLayout
        T5KpiValTitle     matlab.ui.control.Label
        T5KpiValVal       matlab.ui.control.Label
        T5KpiExactPanel   matlab.ui.container.Panel
        T5KpiExactGrid    matlab.ui.container.GridLayout
        T5KpiExactTitle   matlab.ui.control.Label
        T5KpiExactVal     matlab.ui.control.Label
        T5KpiErrPanel     matlab.ui.container.Panel
        T5KpiErrGrid      matlab.ui.container.GridLayout
        T5KpiErrTitle     matlab.ui.control.Label
        T5KpiErrVal       matlab.ui.control.Label
        T5NoteLbl         matlab.ui.control.Label
        T5AxesPanel       matlab.ui.container.Panel
        T5AxesGrid        matlab.ui.container.GridLayout
        T5Axes            matlab.ui.control.UIAxes
        T5Table           matlab.ui.control.Table
        Tab6GioiThieu     matlab.ui.container.Tab
        T6Grid            matlab.ui.container.GridLayout
        T6HeroPanel       matlab.ui.container.Panel
        T6HeroGrid        matlab.ui.container.GridLayout
        T6HeroTitle       matlab.ui.control.Label
        T6HeroSub         matlab.ui.control.Label
        T6HeroMeta        matlab.ui.control.Label
        T6GithubBtn       matlab.ui.control.Button
        T6MembersGrid     matlab.ui.container.GridLayout
        T6Mem1Panel       matlab.ui.container.Panel
        T6Mem1Grid        matlab.ui.container.GridLayout
        T6Mem1Name        matlab.ui.control.Label
        T6Mem1Role        matlab.ui.control.Label
        T6Mem1Gh          matlab.ui.control.Label
        T6Mem1Duty        matlab.ui.control.Label
        T6Mem2Panel       matlab.ui.container.Panel
        T6Mem2Grid        matlab.ui.container.GridLayout
        T6Mem2Name        matlab.ui.control.Label
        T6Mem2Role        matlab.ui.control.Label
        T6Mem2Gh          matlab.ui.control.Label
        T6Mem2Duty        matlab.ui.control.Label
        T6Mem3Panel       matlab.ui.container.Panel
        T6Mem3Grid        matlab.ui.container.GridLayout
        T6Mem3Name        matlab.ui.control.Label
        T6Mem3Role        matlab.ui.control.Label
        T6Mem3Gh          matlab.ui.control.Label
        T6Mem3Duty        matlab.ui.control.Label
        T6SummaryPanel    matlab.ui.container.Panel
        T6SummaryGrid     matlab.ui.container.GridLayout
        T6FeatureTable    matlab.ui.control.Table
    end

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

    % Callbacks that handle component events
    methods (Access = private)

        % Code that executes after component creation
        function startupFcn(app)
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
        end

        % Callback function: T1MethodChanged
        function T1MethodChanged(app, event)
            updateT1Controls(app);
        end

        % Callback function: T1AutoPhiChanged
        function T1AutoPhiChanged(app, event)
            updateT1Controls(app);
        end

        % Callback function: T1CalcPushed
        function T1CalcPushed(app, event)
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
        end

        % Callback function: T1ComparePushed
        function T1ComparePushed(app, event)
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
        end

        % Callback function: T1SamplePushed
        function T1SamplePushed(app, event)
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
        end

        % Callback function: T1ClearPushed
        function T1ClearPushed(app, event)
            app.T1KpiRootVal.Text = '—';
            app.T1KpiIterVal.Text = '—';
            app.T1KpiErrVal.Text  = '—';
            app.T1Table.Data = {};
            cla(app.T1Axes, 'reset');
            styleAxes(app, app.T1Axes, 'Đồ thị hàm số f(x) và vị trí nghiệm', 'x', 'f(x)');
            setNote(app, app.T1NoteLbl, 'Đã xóa kết quả Tab 1.', 'normal');
        end

        % Callback function: T2CalcPushed
        function T2CalcPushed(app, event)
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
        end

        % Callback function: T2ComparePushed
        function T2ComparePushed(app, event)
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
        end

        % Callback function: T2SamplePushed
        function T2SamplePushed(app, event)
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
        end

        % Callback function: T2ClearPushed
        function T2ClearPushed(app, event)
            app.T2KpiValVal.Text  = '—';
            app.T2KpiDegVal.Text  = '—';
            app.T2KpiDiffVal.Text = '—';
            app.T2PolyArea.Value  = {'Chưa tính đa thức nội suy.'};
            app.T2Table.Data = {};
            cla(app.T2Axes, 'reset');
            styleAxes(app, app.T2Axes, 'Đường cong nội suy P(x) và các mốc dữ liệu', 'x', 'y');
            setNote(app, app.T2NoteLbl, 'Đã xóa kết quả Tab 2.', 'normal');
        end

        % Callback function: T3CalcPushed
        function T3CalcPushed(app, event)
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
        end

        % Callback function: T3ComparePushed
        function T3ComparePushed(app, event)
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
        end

        % Callback function: T3SamplePushed
        function T3SamplePushed(app, event)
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
        end

        % Callback function: T3ClearPushed
        function T3ClearPushed(app, event)
            app.T3KpiPredVal.Text = '—';
            app.T3KpiR2Val.Text   = '—';
            app.T3KpiRmseVal.Text = '—';
            app.T3EqArea.Value    = {'Chưa chạy mô hình hồi quy.'};
            app.T3Table.Data = {};
            cla(app.T3Axes, 'reset');
            styleAxes(app, app.T3Axes, 'Đồ thị hồi quy thực nghiệm và điểm dự đoán', 'x', 'y');
            setNote(app, app.T3NoteLbl, 'Đã xóa kết quả Tab 3.', 'normal');
        end

        % Callback function: T4ModeChanged
        function T4ModeChanged(app, event)
            if strcmp(app.T4ModeDD.Value, 'Hàm số f(x)') && strcmp(app.T4MethodDD.Value, 'Đạo hàm nội suy Lagrange')
                app.T4MethodDD.Value = 'Xấp xỉ trung tâm';
                setNote(app, app.T4NoteLbl, 'Đã tự chuyển sang Xấp xỉ trung tâm (Đạo hàm nội suy Lagrange chỉ dùng cho dữ liệu (x, y)).', 'normal');
            end
            updateT4Controls(app);
        end

        % Callback function: T4MethodChanged
        function T4MethodChanged(app, event)
            if strcmp(app.T4MethodDD.Value, 'Đạo hàm nội suy Lagrange') && strcmp(app.T4ModeDD.Value, 'Hàm số f(x)')
                app.T4ModeDD.Value = 'Dữ liệu (x, y)';
                setNote(app, app.T4NoteLbl, 'Đã tự chuyển sang chế độ Dữ liệu (x, y) cho Đạo hàm nội suy Lagrange.', 'normal');
            end
            updateT4Controls(app);
        end

        % Callback function: T4XChanged
        function T4XChanged(app, event)
            updateT4Controls(app);
        end

        % Callback function: T4CalcPushed
        function T4CalcPushed(app, event)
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
        end

        % Callback function: T4SamplePushed
        function T4SamplePushed(app, event)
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
        end

        % Callback function: T4ClearPushed
        function T4ClearPushed(app, event)
            app.T4KpiErrTitle.Text = 'Sai số tuyệt đối & %';
            app.T4KpiDyVal.Text    = '—';
            app.T4KpiExactVal.Text = '—';
            app.T4KpiErrVal.Text   = '—';
            app.T4FormulaArea.Value = {'Chưa tính đạo hàm.'};
            cla(app.T4Axes, 'reset');
            styleAxes(app, app.T4Axes, 'Đồ thị hàm số và đường tiếp tuyến tại x₀', 'x', 'y');
            setNote(app, app.T4NoteLbl, 'Đã xóa kết quả Tab 4.', 'normal');
        end

        % Callback function: T5ModeChanged
        function T5ModeChanged(app, event)
            updateT5Controls(app);
        end

        % Callback function: T5XChanged
        function T5XChanged(app, event)
            updateT5Controls(app);
        end

        % Callback function: T5CalcPushed
        function T5CalcPushed(app, event)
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
        end

        % Callback function: T5ComparePushed
        function T5ComparePushed(app, event)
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
        end

        % Callback function: T5SamplePushed
        function T5SamplePushed(app, event)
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
        end

        % Callback function: T5ClearPushed
        function T5ClearPushed(app, event)
            app.T5KpiErrTitle.Text = 'Sai số tuyệt đối & %';
            app.T5KpiValVal.Text   = '—';
            app.T5KpiExactVal.Text = '—';
            app.T5KpiErrVal.Text   = '—';
            app.T5Table.Data = {};
            cla(app.T5Axes, 'reset');
            styleAxes(app, app.T5Axes, 'Miền diện tích tích phân xác định', 'x', 'f(x)');
            setNote(app, app.T5NoteLbl, 'Đã xóa kết quả Tab 5.', 'normal');
        end

        % Callback function: T6GithubPushed
        function T6GithubPushed(app, event)
            try
                web('https://github.com/hoangkimphattai/DoAn-TH-PhuongPhapTinh-MATLAB', '-browser');
            catch ME
                showErr(app, 'Không thể mở trình duyệt', ME.message);
            end
        end
    end

    % Component initialization
    methods (Access = private)

        % Create UIFigure and components
        function createComponents(app)

            % Create UIFigure
            app.UIFigure = uifigure('Visible', 'off');
            app.UIFigure.Color = [0.945 0.961 0.976];
            app.UIFigure.Position = [80 60 1120 680];
            app.UIFigure.Name = 'Phương pháp tính - Đồ án Thực hành (HCMUS - Khoa ĐTVT)';

            % Create MainGrid
            app.MainGrid = uigridlayout(app.UIFigure);
            app.MainGrid.ColumnWidth = {'1x'};
            app.MainGrid.RowHeight = {56, '1x'};
            app.MainGrid.ColumnSpacing = 0;
            app.MainGrid.RowSpacing = 0;
            app.MainGrid.Padding = [0 0 0 0];
            app.MainGrid.BackgroundColor = [0.945 0.961 0.976];

            % Create HeaderPanel
            app.HeaderPanel = uipanel(app.MainGrid);
            app.HeaderPanel.ForegroundColor = [0.059 0.165 0.373];
            app.HeaderPanel.BorderType = 'none';
            app.HeaderPanel.Title = '';
            app.HeaderPanel.BackgroundColor = [0.059 0.165 0.373];
            app.HeaderPanel.FontName = 'Segoe UI';
            app.HeaderPanel.FontWeight = 'bold';
            app.HeaderPanel.FontSize = 11;
            app.HeaderPanel.Layout.Row = 1;
            app.HeaderPanel.Layout.Column = 1;

            % Create HeaderGrid
            app.HeaderGrid = uigridlayout(app.HeaderPanel);
            app.HeaderGrid.ColumnWidth = {'1x', 340};
            app.HeaderGrid.RowHeight = {'1x'};
            app.HeaderGrid.ColumnSpacing = 12;
            app.HeaderGrid.RowSpacing = 0;
            app.HeaderGrid.Padding = [20 8 20 8];
            app.HeaderGrid.BackgroundColor = [0.059 0.165 0.373];

            % Create HeaderTitleLabel
            app.HeaderTitleLabel = uilabel(app.HeaderGrid);
            app.HeaderTitleLabel.HorizontalAlignment = 'left';
            app.HeaderTitleLabel.FontName = 'Segoe UI';
            app.HeaderTitleLabel.FontSize = 15;
            app.HeaderTitleLabel.FontWeight = 'bold';
            app.HeaderTitleLabel.FontColor = [1 1 1];
            app.HeaderTitleLabel.Layout.Row = 1;
            app.HeaderTitleLabel.Layout.Column = 1;
            app.HeaderTitleLabel.Text = 'PHƯƠNG PHÁP TÍNH   |   Đồ án Thực hành MATLAB';

            % Create HeaderMetaLabel
            app.HeaderMetaLabel = uilabel(app.HeaderGrid);
            app.HeaderMetaLabel.HorizontalAlignment = 'right';
            app.HeaderMetaLabel.FontName = 'Segoe UI';
            app.HeaderMetaLabel.FontSize = 11;
            app.HeaderMetaLabel.FontWeight = 'normal';
            app.HeaderMetaLabel.FontColor = [0.82 0.89 1];
            app.HeaderMetaLabel.Layout.Row = 1;
            app.HeaderMetaLabel.Layout.Column = 2;
            app.HeaderMetaLabel.Text = 'ĐH KHTN TP.HCM · Khoa ĐTVT · Lớp 24DTV_DKD1';

            % Create BodyGrid
            app.BodyGrid = uigridlayout(app.MainGrid);
            app.BodyGrid.ColumnWidth = {'1x'};
            app.BodyGrid.RowHeight = {'1x'};
            app.BodyGrid.ColumnSpacing = 0;
            app.BodyGrid.RowSpacing = 0;
            app.BodyGrid.Padding = [10 10 10 10];
            app.BodyGrid.BackgroundColor = [0.945 0.961 0.976];
            app.BodyGrid.Layout.Row = 2;
            app.BodyGrid.Layout.Column = 1;

            % Create TabGroup
            app.TabGroup = uitabgroup(app.BodyGrid);
            app.TabGroup.Layout.Row = 1;
            app.TabGroup.Layout.Column = 1;

            % Create Tab1Nghiem
            app.Tab1Nghiem = uitab(app.TabGroup);
            app.Tab1Nghiem.Title = '1. Tìm nghiệm';
            app.Tab1Nghiem.BackgroundColor = [0.945 0.961 0.976];

            % Create T1Grid
            app.T1Grid = uigridlayout(app.Tab1Nghiem);
            app.T1Grid.ColumnWidth = {355, '1x'};
            app.T1Grid.RowHeight = {'1x'};
            app.T1Grid.ColumnSpacing = 10;
            app.T1Grid.RowSpacing = 10;
            app.T1Grid.Padding = [10 10 10 10];
            app.T1Grid.BackgroundColor = [0.945 0.961 0.976];

            % Create T1InputPanel
            app.T1InputPanel = uipanel(app.T1Grid);
            app.T1InputPanel.ForegroundColor = [0.059 0.165 0.373];
            app.T1InputPanel.BorderType = 'line';
            app.T1InputPanel.Title = 'Thông số phương trình f(x) = 0';
            app.T1InputPanel.BackgroundColor = [1 1 1];
            app.T1InputPanel.FontName = 'Segoe UI';
            app.T1InputPanel.FontWeight = 'bold';
            app.T1InputPanel.FontSize = 11;
            app.T1InputPanel.Layout.Row = 1;
            app.T1InputPanel.Layout.Column = 1;

            % Create T1InputGrid
            app.T1InputGrid = uigridlayout(app.T1InputPanel);
            app.T1InputGrid.ColumnWidth = {112, '1x'};
            app.T1InputGrid.RowHeight = {28, 28, 28, 28, 28, 24, 28, 34, 34, 30, '1x'};
            app.T1InputGrid.ColumnSpacing = 8;
            app.T1InputGrid.RowSpacing = 7;
            app.T1InputGrid.Padding = [10 10 10 10];
            app.T1InputGrid.BackgroundColor = [1 1 1];

            % Create T1FxLbl
            app.T1FxLbl = uilabel(app.T1InputGrid);
            app.T1FxLbl.HorizontalAlignment = 'left';
            app.T1FxLbl.FontName = 'Segoe UI';
            app.T1FxLbl.FontSize = 11;
            app.T1FxLbl.FontWeight = 'bold';
            app.T1FxLbl.FontColor = [0.059 0.09 0.165];
            app.T1FxLbl.Layout.Row = 1;
            app.T1FxLbl.Layout.Column = 1;
            app.T1FxLbl.Text = 'Hàm số f(x):';

            % Create T1FxEdit
            app.T1FxEdit = uieditfield(app.T1InputGrid, 'text');
            app.T1FxEdit.FontName = 'Consolas';
            app.T1FxEdit.FontSize = 11;
            app.T1FxEdit.FontColor = [0.059 0.09 0.165];
            app.T1FxEdit.BackgroundColor = [1 1 1];
            app.T1FxEdit.Layout.Row = 1;
            app.T1FxEdit.Layout.Column = 2;
            app.T1FxEdit.Value = 'x - sin(x) - 0.25';

            % Create T1ALbl
            app.T1ALbl = uilabel(app.T1InputGrid);
            app.T1ALbl.HorizontalAlignment = 'left';
            app.T1ALbl.FontName = 'Segoe UI';
            app.T1ALbl.FontSize = 11;
            app.T1ALbl.FontWeight = 'bold';
            app.T1ALbl.FontColor = [0.059 0.09 0.165];
            app.T1ALbl.Layout.Row = 2;
            app.T1ALbl.Layout.Column = 1;
            app.T1ALbl.Text = 'Cận trái a:';

            % Create T1AEdit
            app.T1AEdit = uieditfield(app.T1InputGrid, 'numeric');
            app.T1AEdit.ValueDisplayFormat = '%.8g';
            app.T1AEdit.FontName = 'Consolas';
            app.T1AEdit.FontSize = 11;
            app.T1AEdit.FontColor = [0.059 0.09 0.165];
            app.T1AEdit.BackgroundColor = [1 1 1];
            app.T1AEdit.Layout.Row = 2;
            app.T1AEdit.Layout.Column = 2;
            app.T1AEdit.Value = -1;

            % Create T1BLbl
            app.T1BLbl = uilabel(app.T1InputGrid);
            app.T1BLbl.HorizontalAlignment = 'left';
            app.T1BLbl.FontName = 'Segoe UI';
            app.T1BLbl.FontSize = 11;
            app.T1BLbl.FontWeight = 'bold';
            app.T1BLbl.FontColor = [0.059 0.09 0.165];
            app.T1BLbl.Layout.Row = 3;
            app.T1BLbl.Layout.Column = 1;
            app.T1BLbl.Text = 'Cận phải b:';

            % Create T1BEdit
            app.T1BEdit = uieditfield(app.T1InputGrid, 'numeric');
            app.T1BEdit.ValueDisplayFormat = '%.8g';
            app.T1BEdit.FontName = 'Consolas';
            app.T1BEdit.FontSize = 11;
            app.T1BEdit.FontColor = [0.059 0.09 0.165];
            app.T1BEdit.BackgroundColor = [1 1 1];
            app.T1BEdit.Layout.Row = 3;
            app.T1BEdit.Layout.Column = 2;
            app.T1BEdit.Value = 2;

            % Create T1EpsLbl
            app.T1EpsLbl = uilabel(app.T1InputGrid);
            app.T1EpsLbl.HorizontalAlignment = 'left';
            app.T1EpsLbl.FontName = 'Segoe UI';
            app.T1EpsLbl.FontSize = 11;
            app.T1EpsLbl.FontWeight = 'bold';
            app.T1EpsLbl.FontColor = [0.059 0.09 0.165];
            app.T1EpsLbl.Layout.Row = 4;
            app.T1EpsLbl.Layout.Column = 1;
            app.T1EpsLbl.Text = 'Sai số ε:';

            % Create T1EpsEdit
            app.T1EpsEdit = uieditfield(app.T1InputGrid, 'numeric');
            app.T1EpsEdit.ValueDisplayFormat = '%.6g';
            app.T1EpsEdit.FontName = 'Consolas';
            app.T1EpsEdit.FontSize = 11;
            app.T1EpsEdit.FontColor = [0.059 0.09 0.165];
            app.T1EpsEdit.BackgroundColor = [1 1 1];
            app.T1EpsEdit.Layout.Row = 4;
            app.T1EpsEdit.Layout.Column = 2;
            app.T1EpsEdit.Value = 5e-05;
            app.T1EpsEdit.Limits = [1e-12 Inf];

            % Create T1MethodLbl
            app.T1MethodLbl = uilabel(app.T1InputGrid);
            app.T1MethodLbl.HorizontalAlignment = 'left';
            app.T1MethodLbl.FontName = 'Segoe UI';
            app.T1MethodLbl.FontSize = 11;
            app.T1MethodLbl.FontWeight = 'bold';
            app.T1MethodLbl.FontColor = [0.059 0.09 0.165];
            app.T1MethodLbl.Layout.Row = 5;
            app.T1MethodLbl.Layout.Column = 1;
            app.T1MethodLbl.Text = 'Phương pháp:';

            % Create T1MethodDD
            app.T1MethodDD = uidropdown(app.T1InputGrid);
            app.T1MethodDD.Items = {'Chia đôi', 'Lặp đơn', 'Tiếp tuyến (Newton)', 'Dây cung'};
            app.T1MethodDD.ValueChangedFcn = createCallbackFcn(app, @T1MethodChanged, true);
            app.T1MethodDD.FontName = 'Segoe UI';
            app.T1MethodDD.FontSize = 10.5;
            app.T1MethodDD.FontColor = [0.059 0.09 0.165];
            app.T1MethodDD.BackgroundColor = [1 1 1];
            app.T1MethodDD.Layout.Row = 5;
            app.T1MethodDD.Layout.Column = 2;
            app.T1MethodDD.Value = 'Chia đôi';

            % Create T1AutoPhiCB
            app.T1AutoPhiCB = uicheckbox(app.T1InputGrid);
            app.T1AutoPhiCB.ValueChangedFcn = createCallbackFcn(app, @T1AutoPhiChanged, true);
            app.T1AutoPhiCB.Text = 'Tự động tạo φ(x) = x - λ·f(x) (cho Lặp đơn)';
            app.T1AutoPhiCB.FontName = 'Segoe UI';
            app.T1AutoPhiCB.FontSize = 10;
            app.T1AutoPhiCB.FontColor = [0.059 0.09 0.165];
            app.T1AutoPhiCB.Layout.Row = 6;
            app.T1AutoPhiCB.Layout.Column = [1 2];
            app.T1AutoPhiCB.Value = true;

            % Create T1PhiLbl
            app.T1PhiLbl = uilabel(app.T1InputGrid);
            app.T1PhiLbl.HorizontalAlignment = 'left';
            app.T1PhiLbl.FontName = 'Segoe UI';
            app.T1PhiLbl.FontSize = 11;
            app.T1PhiLbl.FontWeight = 'bold';
            app.T1PhiLbl.FontColor = [0.059 0.09 0.165];
            app.T1PhiLbl.Layout.Row = 7;
            app.T1PhiLbl.Layout.Column = 1;
            app.T1PhiLbl.Text = 'Hàm lặp φ(x):';

            % Create T1PhiEdit
            app.T1PhiEdit = uieditfield(app.T1InputGrid, 'text');
            app.T1PhiEdit.FontName = 'Consolas';
            app.T1PhiEdit.FontSize = 11;
            app.T1PhiEdit.FontColor = [0.059 0.09 0.165];
            app.T1PhiEdit.BackgroundColor = [1 1 1];
            app.T1PhiEdit.Layout.Row = 7;
            app.T1PhiEdit.Layout.Column = 2;
            app.T1PhiEdit.Value = 'sin(x) + 0.25';

            % Create T1CalcBtn
            app.T1CalcBtn = uibutton(app.T1InputGrid, 'push');
            app.T1CalcBtn.ButtonPushedFcn = createCallbackFcn(app, @T1CalcPushed, true);
            app.T1CalcBtn.BackgroundColor = [0.114 0.306 0.847];
            app.T1CalcBtn.FontName = 'Segoe UI';
            app.T1CalcBtn.FontSize = 11;
            app.T1CalcBtn.FontWeight = 'bold';
            app.T1CalcBtn.FontColor = [1 1 1];
            app.T1CalcBtn.Layout.Row = 8;
            app.T1CalcBtn.Layout.Column = [1 2];
            app.T1CalcBtn.Text = 'Tìm nghiệm';

            % Create T1CompareBtn
            app.T1CompareBtn = uibutton(app.T1InputGrid, 'push');
            app.T1CompareBtn.ButtonPushedFcn = createCallbackFcn(app, @T1ComparePushed, true);
            app.T1CompareBtn.BackgroundColor = [0.878 0.906 1];
            app.T1CompareBtn.FontName = 'Segoe UI';
            app.T1CompareBtn.FontSize = 11;
            app.T1CompareBtn.FontWeight = 'bold';
            app.T1CompareBtn.FontColor = [0.118 0.227 0.541];
            app.T1CompareBtn.Layout.Row = 9;
            app.T1CompareBtn.Layout.Column = [1 2];
            app.T1CompareBtn.Text = 'So sánh cả 4 phương pháp';

            % Create T1SampleBtn
            app.T1SampleBtn = uibutton(app.T1InputGrid, 'push');
            app.T1SampleBtn.ButtonPushedFcn = createCallbackFcn(app, @T1SamplePushed, true);
            app.T1SampleBtn.BackgroundColor = [0.973 0.98 0.988];
            app.T1SampleBtn.FontName = 'Segoe UI';
            app.T1SampleBtn.FontSize = 11;
            app.T1SampleBtn.FontWeight = 'normal';
            app.T1SampleBtn.FontColor = [0.059 0.09 0.165];
            app.T1SampleBtn.Layout.Row = 10;
            app.T1SampleBtn.Layout.Column = 1;
            app.T1SampleBtn.Text = 'Ví dụ mẫu';

            % Create T1ClearBtn
            app.T1ClearBtn = uibutton(app.T1InputGrid, 'push');
            app.T1ClearBtn.ButtonPushedFcn = createCallbackFcn(app, @T1ClearPushed, true);
            app.T1ClearBtn.BackgroundColor = [0.973 0.98 0.988];
            app.T1ClearBtn.FontName = 'Segoe UI';
            app.T1ClearBtn.FontSize = 11;
            app.T1ClearBtn.FontWeight = 'normal';
            app.T1ClearBtn.FontColor = [0.059 0.09 0.165];
            app.T1ClearBtn.Layout.Row = 10;
            app.T1ClearBtn.Layout.Column = 2;
            app.T1ClearBtn.Text = 'Xóa kết quả';

            % Create T1HintLbl
            app.T1HintLbl = uilabel(app.T1InputGrid);
            app.T1HintLbl.VerticalAlignment = 'top';
            app.T1HintLbl.WordWrap = 'on';
            app.T1HintLbl.FontName = 'Segoe UI';
            app.T1HintLbl.FontSize = 9.5;
            app.T1HintLbl.FontColor = [0.278 0.333 0.412];
            app.T1HintLbl.Layout.Row = 11;
            app.T1HintLbl.Layout.Column = [1 2];
            app.T1HintLbl.Text = ['Gợi ý cú pháp: hỗ trợ sin, cos, tan, ln, lg, sqrt, e^x, pi, 2x^2, 3sin(x).' newline 'Tiếp tuyến tự kiểm tra điều kiện Fourier f(x₀)·f''''(x₀) > 0 và tự thu hẹp khoảng khi gặp điểm uốn.'];

            % Create T1RightGrid
            app.T1RightGrid = uigridlayout(app.T1Grid);
            app.T1RightGrid.ColumnWidth = {'1x'};
            app.T1RightGrid.RowHeight = {72, 38, '1.22x', '0.92x'};
            app.T1RightGrid.ColumnSpacing = 8;
            app.T1RightGrid.RowSpacing = 8;
            app.T1RightGrid.Padding = [0 0 0 0];
            app.T1RightGrid.BackgroundColor = [0.945 0.961 0.976];
            app.T1RightGrid.Layout.Row = 1;
            app.T1RightGrid.Layout.Column = 2;

            % Create T1KpiGrid
            app.T1KpiGrid = uigridlayout(app.T1RightGrid);
            app.T1KpiGrid.ColumnWidth = {'1.15x', '0.95x', '1.25x'};
            app.T1KpiGrid.RowHeight = {'1x'};
            app.T1KpiGrid.ColumnSpacing = 8;
            app.T1KpiGrid.RowSpacing = 0;
            app.T1KpiGrid.Padding = [0 0 0 0];
            app.T1KpiGrid.BackgroundColor = [0.945 0.961 0.976];
            app.T1KpiGrid.Layout.Row = 1;
            app.T1KpiGrid.Layout.Column = 1;

            % Create T1KpiRootPanel
            app.T1KpiRootPanel = uipanel(app.T1KpiGrid);
            app.T1KpiRootPanel.ForegroundColor = [0.796 0.835 0.882];
            app.T1KpiRootPanel.BorderType = 'line';
            app.T1KpiRootPanel.Title = '';
            app.T1KpiRootPanel.BackgroundColor = [0.937 0.965 1];
            app.T1KpiRootPanel.FontName = 'Segoe UI';
            app.T1KpiRootPanel.FontWeight = 'bold';
            app.T1KpiRootPanel.FontSize = 11;
            app.T1KpiRootPanel.Layout.Row = 1;
            app.T1KpiRootPanel.Layout.Column = 1;

            % Create T1KpiRootGrid
            app.T1KpiRootGrid = uigridlayout(app.T1KpiRootPanel);
            app.T1KpiRootGrid.ColumnWidth = {'1x'};
            app.T1KpiRootGrid.RowHeight = {20, '1x'};
            app.T1KpiRootGrid.ColumnSpacing = 0;
            app.T1KpiRootGrid.RowSpacing = 2;
            app.T1KpiRootGrid.Padding = [10 6 10 6];
            app.T1KpiRootGrid.BackgroundColor = [0.937 0.965 1];

            % Create T1KpiRootTitle
            app.T1KpiRootTitle = uilabel(app.T1KpiRootGrid);
            app.T1KpiRootTitle.HorizontalAlignment = 'left';
            app.T1KpiRootTitle.FontName = 'Segoe UI';
            app.T1KpiRootTitle.FontSize = 9.5;
            app.T1KpiRootTitle.FontWeight = 'bold';
            app.T1KpiRootTitle.FontColor = [0.278 0.333 0.412];
            app.T1KpiRootTitle.Layout.Row = 1;
            app.T1KpiRootTitle.Layout.Column = 1;
            app.T1KpiRootTitle.Text = 'Nghiệm gần đúng x*';

            % Create T1KpiRootVal
            app.T1KpiRootVal = uilabel(app.T1KpiRootGrid);
            app.T1KpiRootVal.FontName = 'Consolas';
            app.T1KpiRootVal.FontSize = 13.5;
            app.T1KpiRootVal.FontWeight = 'bold';
            app.T1KpiRootVal.FontColor = [0.059 0.165 0.373];
            app.T1KpiRootVal.Layout.Row = 2;
            app.T1KpiRootVal.Layout.Column = 1;
            app.T1KpiRootVal.Text = '—';

            % Create T1KpiIterPanel
            app.T1KpiIterPanel = uipanel(app.T1KpiGrid);
            app.T1KpiIterPanel.ForegroundColor = [0.796 0.835 0.882];
            app.T1KpiIterPanel.BorderType = 'line';
            app.T1KpiIterPanel.Title = '';
            app.T1KpiIterPanel.BackgroundColor = [0.937 0.965 1];
            app.T1KpiIterPanel.FontName = 'Segoe UI';
            app.T1KpiIterPanel.FontWeight = 'bold';
            app.T1KpiIterPanel.FontSize = 11;
            app.T1KpiIterPanel.Layout.Row = 1;
            app.T1KpiIterPanel.Layout.Column = 2;

            % Create T1KpiIterGrid
            app.T1KpiIterGrid = uigridlayout(app.T1KpiIterPanel);
            app.T1KpiIterGrid.ColumnWidth = {'1x'};
            app.T1KpiIterGrid.RowHeight = {20, '1x'};
            app.T1KpiIterGrid.ColumnSpacing = 0;
            app.T1KpiIterGrid.RowSpacing = 2;
            app.T1KpiIterGrid.Padding = [10 6 10 6];
            app.T1KpiIterGrid.BackgroundColor = [0.937 0.965 1];

            % Create T1KpiIterTitle
            app.T1KpiIterTitle = uilabel(app.T1KpiIterGrid);
            app.T1KpiIterTitle.HorizontalAlignment = 'left';
            app.T1KpiIterTitle.FontName = 'Segoe UI';
            app.T1KpiIterTitle.FontSize = 9.5;
            app.T1KpiIterTitle.FontWeight = 'bold';
            app.T1KpiIterTitle.FontColor = [0.278 0.333 0.412];
            app.T1KpiIterTitle.Layout.Row = 1;
            app.T1KpiIterTitle.Layout.Column = 1;
            app.T1KpiIterTitle.Text = 'Số bước lặp n';

            % Create T1KpiIterVal
            app.T1KpiIterVal = uilabel(app.T1KpiIterGrid);
            app.T1KpiIterVal.FontName = 'Consolas';
            app.T1KpiIterVal.FontSize = 13.5;
            app.T1KpiIterVal.FontWeight = 'bold';
            app.T1KpiIterVal.FontColor = [0.059 0.165 0.373];
            app.T1KpiIterVal.Layout.Row = 2;
            app.T1KpiIterVal.Layout.Column = 1;
            app.T1KpiIterVal.Text = '—';

            % Create T1KpiErrPanel
            app.T1KpiErrPanel = uipanel(app.T1KpiGrid);
            app.T1KpiErrPanel.ForegroundColor = [0.796 0.835 0.882];
            app.T1KpiErrPanel.BorderType = 'line';
            app.T1KpiErrPanel.Title = '';
            app.T1KpiErrPanel.BackgroundColor = [0.937 0.965 1];
            app.T1KpiErrPanel.FontName = 'Segoe UI';
            app.T1KpiErrPanel.FontWeight = 'bold';
            app.T1KpiErrPanel.FontSize = 11;
            app.T1KpiErrPanel.Layout.Row = 1;
            app.T1KpiErrPanel.Layout.Column = 3;

            % Create T1KpiErrGrid
            app.T1KpiErrGrid = uigridlayout(app.T1KpiErrPanel);
            app.T1KpiErrGrid.ColumnWidth = {'1x'};
            app.T1KpiErrGrid.RowHeight = {20, '1x'};
            app.T1KpiErrGrid.ColumnSpacing = 0;
            app.T1KpiErrGrid.RowSpacing = 2;
            app.T1KpiErrGrid.Padding = [10 6 10 6];
            app.T1KpiErrGrid.BackgroundColor = [0.937 0.965 1];

            % Create T1KpiErrTitle
            app.T1KpiErrTitle = uilabel(app.T1KpiErrGrid);
            app.T1KpiErrTitle.HorizontalAlignment = 'left';
            app.T1KpiErrTitle.FontName = 'Segoe UI';
            app.T1KpiErrTitle.FontSize = 9.5;
            app.T1KpiErrTitle.FontWeight = 'bold';
            app.T1KpiErrTitle.FontColor = [0.278 0.333 0.412];
            app.T1KpiErrTitle.Layout.Row = 1;
            app.T1KpiErrTitle.Layout.Column = 1;
            app.T1KpiErrTitle.Text = '|f(x*)|  &  Sai số bước cuối';

            % Create T1KpiErrVal
            app.T1KpiErrVal = uilabel(app.T1KpiErrGrid);
            app.T1KpiErrVal.FontName = 'Consolas';
            app.T1KpiErrVal.FontSize = 13.5;
            app.T1KpiErrVal.FontWeight = 'bold';
            app.T1KpiErrVal.FontColor = [0.059 0.165 0.373];
            app.T1KpiErrVal.Layout.Row = 2;
            app.T1KpiErrVal.Layout.Column = 1;
            app.T1KpiErrVal.Text = '—';

            % Create T1NoteLbl
            app.T1NoteLbl = uilabel(app.T1RightGrid);
            app.T1NoteLbl.VerticalAlignment = 'top';
            app.T1NoteLbl.WordWrap = 'on';
            app.T1NoteLbl.FontName = 'Segoe UI';
            app.T1NoteLbl.FontSize = 10;
            app.T1NoteLbl.FontColor = [0.278 0.333 0.412];
            app.T1NoteLbl.Layout.Row = 2;
            app.T1NoteLbl.Layout.Column = 1;
            app.T1NoteLbl.Text = 'Nhấn "Tìm nghiệm" hoặc "So sánh cả 4 phương pháp" để bắt đầu tính toán.';

            % Create T1AxesPanel
            app.T1AxesPanel = uipanel(app.T1RightGrid);
            app.T1AxesPanel.ForegroundColor = [0.796 0.835 0.882];
            app.T1AxesPanel.BorderType = 'line';
            app.T1AxesPanel.Title = '';
            app.T1AxesPanel.BackgroundColor = [1 1 1];
            app.T1AxesPanel.FontName = 'Segoe UI';
            app.T1AxesPanel.FontWeight = 'bold';
            app.T1AxesPanel.FontSize = 11;
            app.T1AxesPanel.Layout.Row = 3;
            app.T1AxesPanel.Layout.Column = 1;

            % Create T1AxesGrid
            app.T1AxesGrid = uigridlayout(app.T1AxesPanel);
            app.T1AxesGrid.ColumnWidth = {'1x'};
            app.T1AxesGrid.RowHeight = {'1x'};
            app.T1AxesGrid.ColumnSpacing = 0;
            app.T1AxesGrid.RowSpacing = 0;
            app.T1AxesGrid.Padding = [4 4 4 4];
            app.T1AxesGrid.BackgroundColor = [1 1 1];

            % Create T1Axes
            app.T1Axes = uiaxes(app.T1AxesGrid);
            title(app.T1Axes, 'Đồ thị hàm số f(x) và vị trí nghiệm')
            xlabel(app.T1Axes, 'x')
            ylabel(app.T1Axes, 'f(x)')
            app.T1Axes.FontName = 'Segoe UI';
            app.T1Axes.FontSize = 10;
            app.T1Axes.Color = [1 1 1];
            app.T1Axes.XColor = [0.059 0.09 0.165];
            app.T1Axes.YColor = [0.059 0.09 0.165];
            app.T1Axes.GridColor = [0.58 0.639 0.722];
            app.T1Axes.Box = 'on';
            app.T1Axes.XGrid = 'on';
            app.T1Axes.YGrid = 'on';
            app.T1Axes.GridAlpha = 0.25;
            app.T1Axes.Layout.Row = 1;
            app.T1Axes.Layout.Column = 1;

            % Create T1Table
            app.T1Table = uitable(app.T1RightGrid);
            app.T1Table.ColumnName = {'Bước k', 'a / x(k-1)', 'b / x_k', 'c / f(x_k)', 'Sai số'};
            app.T1Table.ColumnWidth = {64, '1x', '1x', '1x', '1x'};
            app.T1Table.RowName = {};
            app.T1Table.FontName = 'Segoe UI';
            app.T1Table.FontSize = 10;
            app.T1Table.ForegroundColor = [0.059 0.09 0.165];
            app.T1Table.BackgroundColor = [1 1 1; 0.973 0.98 0.988];
            app.T1Table.Layout.Row = 4;
            app.T1Table.Layout.Column = 1;

            % Create Tab2NoiSuy
            app.Tab2NoiSuy = uitab(app.TabGroup);
            app.Tab2NoiSuy.Title = '2. Nội suy';
            app.Tab2NoiSuy.BackgroundColor = [0.945 0.961 0.976];

            % Create T2Grid
            app.T2Grid = uigridlayout(app.Tab2NoiSuy);
            app.T2Grid.ColumnWidth = {355, '1x'};
            app.T2Grid.RowHeight = {'1x'};
            app.T2Grid.ColumnSpacing = 10;
            app.T2Grid.RowSpacing = 10;
            app.T2Grid.Padding = [10 10 10 10];
            app.T2Grid.BackgroundColor = [0.945 0.961 0.976];

            % Create T2InputPanel
            app.T2InputPanel = uipanel(app.T2Grid);
            app.T2InputPanel.ForegroundColor = [0.059 0.165 0.373];
            app.T2InputPanel.BorderType = 'line';
            app.T2InputPanel.Title = 'Dữ liệu mốc & Điểm cần nội suy';
            app.T2InputPanel.BackgroundColor = [1 1 1];
            app.T2InputPanel.FontName = 'Segoe UI';
            app.T2InputPanel.FontWeight = 'bold';
            app.T2InputPanel.FontSize = 11;
            app.T2InputPanel.Layout.Row = 1;
            app.T2InputPanel.Layout.Column = 1;

            % Create T2InputGrid
            app.T2InputGrid = uigridlayout(app.T2InputPanel);
            app.T2InputGrid.ColumnWidth = {106, '1x'};
            app.T2InputGrid.RowHeight = {48, 48, 28, 28, 34, 34, 30, 20, '1x'};
            app.T2InputGrid.ColumnSpacing = 8;
            app.T2InputGrid.RowSpacing = 7;
            app.T2InputGrid.Padding = [10 10 10 10];
            app.T2InputGrid.BackgroundColor = [1 1 1];

            % Create T2XLbl
            app.T2XLbl = uilabel(app.T2InputGrid);
            app.T2XLbl.HorizontalAlignment = 'left';
            app.T2XLbl.FontName = 'Segoe UI';
            app.T2XLbl.FontSize = 11;
            app.T2XLbl.FontWeight = 'bold';
            app.T2XLbl.FontColor = [0.059 0.09 0.165];
            app.T2XLbl.Layout.Row = 1;
            app.T2XLbl.Layout.Column = 1;
            app.T2XLbl.Text = 'Mảng x:';

            % Create T2XEdit
            app.T2XEdit = uitextarea(app.T2InputGrid);
            app.T2XEdit.Editable = 'on';
            app.T2XEdit.FontName = 'Consolas';
            app.T2XEdit.FontSize = 10.5;
            app.T2XEdit.FontColor = [0.059 0.09 0.165];
            app.T2XEdit.BackgroundColor = [1 1 1];
            app.T2XEdit.Layout.Row = 1;
            app.T2XEdit.Layout.Column = 2;
            app.T2XEdit.Value = {'0.1, 0.2, 0.3, 0.4'};

            % Create T2YLbl
            app.T2YLbl = uilabel(app.T2InputGrid);
            app.T2YLbl.HorizontalAlignment = 'left';
            app.T2YLbl.FontName = 'Segoe UI';
            app.T2YLbl.FontSize = 11;
            app.T2YLbl.FontWeight = 'bold';
            app.T2YLbl.FontColor = [0.059 0.09 0.165];
            app.T2YLbl.Layout.Row = 2;
            app.T2YLbl.Layout.Column = 1;
            app.T2YLbl.Text = 'Mảng y:';

            % Create T2YEdit
            app.T2YEdit = uitextarea(app.T2InputGrid);
            app.T2YEdit.Editable = 'on';
            app.T2YEdit.FontName = 'Consolas';
            app.T2YEdit.FontSize = 10.5;
            app.T2YEdit.FontColor = [0.059 0.09 0.165];
            app.T2YEdit.BackgroundColor = [1 1 1];
            app.T2YEdit.Layout.Row = 2;
            app.T2YEdit.Layout.Column = 2;
            app.T2YEdit.Value = {'0.09983, 0.19867, 0.29552, 0.38942'};

            % Create T2XqLbl
            app.T2XqLbl = uilabel(app.T2InputGrid);
            app.T2XqLbl.HorizontalAlignment = 'left';
            app.T2XqLbl.FontName = 'Segoe UI';
            app.T2XqLbl.FontSize = 11;
            app.T2XqLbl.FontWeight = 'bold';
            app.T2XqLbl.FontColor = [0.059 0.09 0.165];
            app.T2XqLbl.Layout.Row = 3;
            app.T2XqLbl.Layout.Column = 1;
            app.T2XqLbl.Text = 'Điểm tính x*:';

            % Create T2XqEdit
            app.T2XqEdit = uieditfield(app.T2InputGrid, 'numeric');
            app.T2XqEdit.ValueDisplayFormat = '%.8g';
            app.T2XqEdit.FontName = 'Consolas';
            app.T2XqEdit.FontSize = 11;
            app.T2XqEdit.FontColor = [0.059 0.09 0.165];
            app.T2XqEdit.BackgroundColor = [1 1 1];
            app.T2XqEdit.Layout.Row = 3;
            app.T2XqEdit.Layout.Column = 2;
            app.T2XqEdit.Value = 0.14;

            % Create T2MethodLbl
            app.T2MethodLbl = uilabel(app.T2InputGrid);
            app.T2MethodLbl.HorizontalAlignment = 'left';
            app.T2MethodLbl.FontName = 'Segoe UI';
            app.T2MethodLbl.FontSize = 11;
            app.T2MethodLbl.FontWeight = 'bold';
            app.T2MethodLbl.FontColor = [0.059 0.09 0.165];
            app.T2MethodLbl.Layout.Row = 4;
            app.T2MethodLbl.Layout.Column = 1;
            app.T2MethodLbl.Text = 'Phương pháp:';

            % Create T2MethodDD
            app.T2MethodDD = uidropdown(app.T2InputGrid);
            app.T2MethodDD.Items = {'Nội suy Newton', 'Nội suy Lagrange'};
            app.T2MethodDD.FontName = 'Segoe UI';
            app.T2MethodDD.FontSize = 10.5;
            app.T2MethodDD.FontColor = [0.059 0.09 0.165];
            app.T2MethodDD.BackgroundColor = [1 1 1];
            app.T2MethodDD.Layout.Row = 4;
            app.T2MethodDD.Layout.Column = 2;
            app.T2MethodDD.Value = 'Nội suy Newton';

            % Create T2CalcBtn
            app.T2CalcBtn = uibutton(app.T2InputGrid, 'push');
            app.T2CalcBtn.ButtonPushedFcn = createCallbackFcn(app, @T2CalcPushed, true);
            app.T2CalcBtn.BackgroundColor = [0.114 0.306 0.847];
            app.T2CalcBtn.FontName = 'Segoe UI';
            app.T2CalcBtn.FontSize = 11;
            app.T2CalcBtn.FontWeight = 'bold';
            app.T2CalcBtn.FontColor = [1 1 1];
            app.T2CalcBtn.Layout.Row = 5;
            app.T2CalcBtn.Layout.Column = [1 2];
            app.T2CalcBtn.Text = 'Tính nội suy & Đa thức';

            % Create T2CompareBtn
            app.T2CompareBtn = uibutton(app.T2InputGrid, 'push');
            app.T2CompareBtn.ButtonPushedFcn = createCallbackFcn(app, @T2ComparePushed, true);
            app.T2CompareBtn.BackgroundColor = [0.878 0.906 1];
            app.T2CompareBtn.FontName = 'Segoe UI';
            app.T2CompareBtn.FontSize = 11;
            app.T2CompareBtn.FontWeight = 'bold';
            app.T2CompareBtn.FontColor = [0.118 0.227 0.541];
            app.T2CompareBtn.Layout.Row = 6;
            app.T2CompareBtn.Layout.Column = [1 2];
            app.T2CompareBtn.Text = 'So sánh Newton & Lagrange';

            % Create T2SampleBtn
            app.T2SampleBtn = uibutton(app.T2InputGrid, 'push');
            app.T2SampleBtn.ButtonPushedFcn = createCallbackFcn(app, @T2SamplePushed, true);
            app.T2SampleBtn.BackgroundColor = [0.973 0.98 0.988];
            app.T2SampleBtn.FontName = 'Segoe UI';
            app.T2SampleBtn.FontSize = 11;
            app.T2SampleBtn.FontWeight = 'normal';
            app.T2SampleBtn.FontColor = [0.059 0.09 0.165];
            app.T2SampleBtn.Layout.Row = 7;
            app.T2SampleBtn.Layout.Column = 1;
            app.T2SampleBtn.Text = 'Ví dụ mẫu';

            % Create T2ClearBtn
            app.T2ClearBtn = uibutton(app.T2InputGrid, 'push');
            app.T2ClearBtn.ButtonPushedFcn = createCallbackFcn(app, @T2ClearPushed, true);
            app.T2ClearBtn.BackgroundColor = [0.973 0.98 0.988];
            app.T2ClearBtn.FontName = 'Segoe UI';
            app.T2ClearBtn.FontSize = 11;
            app.T2ClearBtn.FontWeight = 'normal';
            app.T2ClearBtn.FontColor = [0.059 0.09 0.165];
            app.T2ClearBtn.Layout.Row = 7;
            app.T2ClearBtn.Layout.Column = 2;
            app.T2ClearBtn.Text = 'Xóa kết quả';

            % Create T2PolyTitleLbl
            app.T2PolyTitleLbl = uilabel(app.T2InputGrid);
            app.T2PolyTitleLbl.HorizontalAlignment = 'left';
            app.T2PolyTitleLbl.FontName = 'Segoe UI';
            app.T2PolyTitleLbl.FontSize = 10.5;
            app.T2PolyTitleLbl.FontWeight = 'bold';
            app.T2PolyTitleLbl.FontColor = [0.059 0.165 0.373];
            app.T2PolyTitleLbl.Layout.Row = 8;
            app.T2PolyTitleLbl.Layout.Column = [1 2];
            app.T2PolyTitleLbl.Text = 'Đa thức nội suy P(x):';

            % Create T2PolyArea
            app.T2PolyArea = uitextarea(app.T2InputGrid);
            app.T2PolyArea.Editable = 'off';
            app.T2PolyArea.FontName = 'Consolas';
            app.T2PolyArea.FontSize = 10;
            app.T2PolyArea.FontColor = [0.059 0.09 0.165];
            app.T2PolyArea.BackgroundColor = [0.973 0.98 0.988];
            app.T2PolyArea.Layout.Row = 9;
            app.T2PolyArea.Layout.Column = [1 2];
            app.T2PolyArea.Value = {'Chưa tính đa thức nội suy.'};

            % Create T2RightGrid
            app.T2RightGrid = uigridlayout(app.T2Grid);
            app.T2RightGrid.ColumnWidth = {'1x'};
            app.T2RightGrid.RowHeight = {72, 38, '1.22x', '0.92x'};
            app.T2RightGrid.ColumnSpacing = 8;
            app.T2RightGrid.RowSpacing = 8;
            app.T2RightGrid.Padding = [0 0 0 0];
            app.T2RightGrid.BackgroundColor = [0.945 0.961 0.976];
            app.T2RightGrid.Layout.Row = 1;
            app.T2RightGrid.Layout.Column = 2;

            % Create T2KpiGrid
            app.T2KpiGrid = uigridlayout(app.T2RightGrid);
            app.T2KpiGrid.ColumnWidth = {'1.25x', '0.75x', '1.25x'};
            app.T2KpiGrid.RowHeight = {'1x'};
            app.T2KpiGrid.ColumnSpacing = 8;
            app.T2KpiGrid.RowSpacing = 0;
            app.T2KpiGrid.Padding = [0 0 0 0];
            app.T2KpiGrid.BackgroundColor = [0.945 0.961 0.976];
            app.T2KpiGrid.Layout.Row = 1;
            app.T2KpiGrid.Layout.Column = 1;

            % Create T2KpiValPanel
            app.T2KpiValPanel = uipanel(app.T2KpiGrid);
            app.T2KpiValPanel.ForegroundColor = [0.796 0.835 0.882];
            app.T2KpiValPanel.BorderType = 'line';
            app.T2KpiValPanel.Title = '';
            app.T2KpiValPanel.BackgroundColor = [0.937 0.965 1];
            app.T2KpiValPanel.FontName = 'Segoe UI';
            app.T2KpiValPanel.FontWeight = 'bold';
            app.T2KpiValPanel.FontSize = 11;
            app.T2KpiValPanel.Layout.Row = 1;
            app.T2KpiValPanel.Layout.Column = 1;

            % Create T2KpiValGrid
            app.T2KpiValGrid = uigridlayout(app.T2KpiValPanel);
            app.T2KpiValGrid.ColumnWidth = {'1x'};
            app.T2KpiValGrid.RowHeight = {20, '1x'};
            app.T2KpiValGrid.ColumnSpacing = 0;
            app.T2KpiValGrid.RowSpacing = 2;
            app.T2KpiValGrid.Padding = [10 6 10 6];
            app.T2KpiValGrid.BackgroundColor = [0.937 0.965 1];

            % Create T2KpiValTitle
            app.T2KpiValTitle = uilabel(app.T2KpiValGrid);
            app.T2KpiValTitle.HorizontalAlignment = 'left';
            app.T2KpiValTitle.FontName = 'Segoe UI';
            app.T2KpiValTitle.FontSize = 9.5;
            app.T2KpiValTitle.FontWeight = 'bold';
            app.T2KpiValTitle.FontColor = [0.278 0.333 0.412];
            app.T2KpiValTitle.Layout.Row = 1;
            app.T2KpiValTitle.Layout.Column = 1;
            app.T2KpiValTitle.Text = 'Giá trị nội suy P(x*)';

            % Create T2KpiValVal
            app.T2KpiValVal = uilabel(app.T2KpiValGrid);
            app.T2KpiValVal.FontName = 'Consolas';
            app.T2KpiValVal.FontSize = 13.5;
            app.T2KpiValVal.FontWeight = 'bold';
            app.T2KpiValVal.FontColor = [0.059 0.165 0.373];
            app.T2KpiValVal.Layout.Row = 2;
            app.T2KpiValVal.Layout.Column = 1;
            app.T2KpiValVal.Text = '—';

            % Create T2KpiDegPanel
            app.T2KpiDegPanel = uipanel(app.T2KpiGrid);
            app.T2KpiDegPanel.ForegroundColor = [0.796 0.835 0.882];
            app.T2KpiDegPanel.BorderType = 'line';
            app.T2KpiDegPanel.Title = '';
            app.T2KpiDegPanel.BackgroundColor = [0.937 0.965 1];
            app.T2KpiDegPanel.FontName = 'Segoe UI';
            app.T2KpiDegPanel.FontWeight = 'bold';
            app.T2KpiDegPanel.FontSize = 11;
            app.T2KpiDegPanel.Layout.Row = 1;
            app.T2KpiDegPanel.Layout.Column = 2;

            % Create T2KpiDegGrid
            app.T2KpiDegGrid = uigridlayout(app.T2KpiDegPanel);
            app.T2KpiDegGrid.ColumnWidth = {'1x'};
            app.T2KpiDegGrid.RowHeight = {20, '1x'};
            app.T2KpiDegGrid.ColumnSpacing = 0;
            app.T2KpiDegGrid.RowSpacing = 2;
            app.T2KpiDegGrid.Padding = [10 6 10 6];
            app.T2KpiDegGrid.BackgroundColor = [0.937 0.965 1];

            % Create T2KpiDegTitle
            app.T2KpiDegTitle = uilabel(app.T2KpiDegGrid);
            app.T2KpiDegTitle.HorizontalAlignment = 'left';
            app.T2KpiDegTitle.FontName = 'Segoe UI';
            app.T2KpiDegTitle.FontSize = 9.5;
            app.T2KpiDegTitle.FontWeight = 'bold';
            app.T2KpiDegTitle.FontColor = [0.278 0.333 0.412];
            app.T2KpiDegTitle.Layout.Row = 1;
            app.T2KpiDegTitle.Layout.Column = 1;
            app.T2KpiDegTitle.Text = 'Bậc đa thức n';

            % Create T2KpiDegVal
            app.T2KpiDegVal = uilabel(app.T2KpiDegGrid);
            app.T2KpiDegVal.FontName = 'Consolas';
            app.T2KpiDegVal.FontSize = 13.5;
            app.T2KpiDegVal.FontWeight = 'bold';
            app.T2KpiDegVal.FontColor = [0.059 0.165 0.373];
            app.T2KpiDegVal.Layout.Row = 2;
            app.T2KpiDegVal.Layout.Column = 1;
            app.T2KpiDegVal.Text = '—';

            % Create T2KpiDiffPanel
            app.T2KpiDiffPanel = uipanel(app.T2KpiGrid);
            app.T2KpiDiffPanel.ForegroundColor = [0.796 0.835 0.882];
            app.T2KpiDiffPanel.BorderType = 'line';
            app.T2KpiDiffPanel.Title = '';
            app.T2KpiDiffPanel.BackgroundColor = [0.937 0.965 1];
            app.T2KpiDiffPanel.FontName = 'Segoe UI';
            app.T2KpiDiffPanel.FontWeight = 'bold';
            app.T2KpiDiffPanel.FontSize = 11;
            app.T2KpiDiffPanel.Layout.Row = 1;
            app.T2KpiDiffPanel.Layout.Column = 3;

            % Create T2KpiDiffGrid
            app.T2KpiDiffGrid = uigridlayout(app.T2KpiDiffPanel);
            app.T2KpiDiffGrid.ColumnWidth = {'1x'};
            app.T2KpiDiffGrid.RowHeight = {20, '1x'};
            app.T2KpiDiffGrid.ColumnSpacing = 0;
            app.T2KpiDiffGrid.RowSpacing = 2;
            app.T2KpiDiffGrid.Padding = [10 6 10 6];
            app.T2KpiDiffGrid.BackgroundColor = [0.937 0.965 1];

            % Create T2KpiDiffTitle
            app.T2KpiDiffTitle = uilabel(app.T2KpiDiffGrid);
            app.T2KpiDiffTitle.HorizontalAlignment = 'left';
            app.T2KpiDiffTitle.FontName = 'Segoe UI';
            app.T2KpiDiffTitle.FontSize = 9.5;
            app.T2KpiDiffTitle.FontWeight = 'bold';
            app.T2KpiDiffTitle.FontColor = [0.278 0.333 0.412];
            app.T2KpiDiffTitle.Layout.Row = 1;
            app.T2KpiDiffTitle.Layout.Column = 1;
            app.T2KpiDiffTitle.Text = 'Chênh lệch |P_N - P_L|';

            % Create T2KpiDiffVal
            app.T2KpiDiffVal = uilabel(app.T2KpiDiffGrid);
            app.T2KpiDiffVal.FontName = 'Consolas';
            app.T2KpiDiffVal.FontSize = 13.5;
            app.T2KpiDiffVal.FontWeight = 'bold';
            app.T2KpiDiffVal.FontColor = [0.059 0.165 0.373];
            app.T2KpiDiffVal.Layout.Row = 2;
            app.T2KpiDiffVal.Layout.Column = 1;
            app.T2KpiDiffVal.Text = '—';

            % Create T2NoteLbl
            app.T2NoteLbl = uilabel(app.T2RightGrid);
            app.T2NoteLbl.VerticalAlignment = 'top';
            app.T2NoteLbl.WordWrap = 'on';
            app.T2NoteLbl.FontName = 'Segoe UI';
            app.T2NoteLbl.FontSize = 10;
            app.T2NoteLbl.FontColor = [0.278 0.333 0.412];
            app.T2NoteLbl.Layout.Row = 2;
            app.T2NoteLbl.Layout.Column = 1;
            app.T2NoteLbl.Text = 'Đa thức nội suy tính thuần số (không cần Symbolic Toolbox), hỗ trợ cả lưới không đều.';

            % Create T2AxesPanel
            app.T2AxesPanel = uipanel(app.T2RightGrid);
            app.T2AxesPanel.ForegroundColor = [0.796 0.835 0.882];
            app.T2AxesPanel.BorderType = 'line';
            app.T2AxesPanel.Title = '';
            app.T2AxesPanel.BackgroundColor = [1 1 1];
            app.T2AxesPanel.FontName = 'Segoe UI';
            app.T2AxesPanel.FontWeight = 'bold';
            app.T2AxesPanel.FontSize = 11;
            app.T2AxesPanel.Layout.Row = 3;
            app.T2AxesPanel.Layout.Column = 1;

            % Create T2AxesGrid
            app.T2AxesGrid = uigridlayout(app.T2AxesPanel);
            app.T2AxesGrid.ColumnWidth = {'1x'};
            app.T2AxesGrid.RowHeight = {'1x'};
            app.T2AxesGrid.ColumnSpacing = 0;
            app.T2AxesGrid.RowSpacing = 0;
            app.T2AxesGrid.Padding = [4 4 4 4];
            app.T2AxesGrid.BackgroundColor = [1 1 1];

            % Create T2Axes
            app.T2Axes = uiaxes(app.T2AxesGrid);
            title(app.T2Axes, 'Đường cong nội suy P(x) và các mốc dữ liệu')
            xlabel(app.T2Axes, 'x')
            ylabel(app.T2Axes, 'y')
            app.T2Axes.FontName = 'Segoe UI';
            app.T2Axes.FontSize = 10;
            app.T2Axes.Color = [1 1 1];
            app.T2Axes.XColor = [0.059 0.09 0.165];
            app.T2Axes.YColor = [0.059 0.09 0.165];
            app.T2Axes.GridColor = [0.58 0.639 0.722];
            app.T2Axes.Box = 'on';
            app.T2Axes.XGrid = 'on';
            app.T2Axes.YGrid = 'on';
            app.T2Axes.GridAlpha = 0.25;
            app.T2Axes.Layout.Row = 1;
            app.T2Axes.Layout.Column = 1;

            % Create T2Table
            app.T2Table = uitable(app.T2RightGrid);
            app.T2Table.ColumnName = {'x_i', 'f[x_i]', 'Tỷ hiệu bậc 1', 'Tỷ hiệu bậc 2', 'Tỷ hiệu bậc 3'};
            app.T2Table.ColumnWidth = {'1x', '1x', '1x', '1x', '1x'};
            app.T2Table.RowName = {};
            app.T2Table.FontName = 'Segoe UI';
            app.T2Table.FontSize = 10;
            app.T2Table.ForegroundColor = [0.059 0.09 0.165];
            app.T2Table.BackgroundColor = [1 1 1; 0.973 0.98 0.988];
            app.T2Table.Layout.Row = 4;
            app.T2Table.Layout.Column = 1;

            % Create Tab3HoiQuy
            app.Tab3HoiQuy = uitab(app.TabGroup);
            app.Tab3HoiQuy.Title = '3. Hồi quy';
            app.Tab3HoiQuy.BackgroundColor = [0.945 0.961 0.976];

            % Create T3Grid
            app.T3Grid = uigridlayout(app.Tab3HoiQuy);
            app.T3Grid.ColumnWidth = {355, '1x'};
            app.T3Grid.RowHeight = {'1x'};
            app.T3Grid.ColumnSpacing = 10;
            app.T3Grid.RowSpacing = 10;
            app.T3Grid.Padding = [10 10 10 10];
            app.T3Grid.BackgroundColor = [0.945 0.961 0.976];

            % Create T3InputPanel
            app.T3InputPanel = uipanel(app.T3Grid);
            app.T3InputPanel.ForegroundColor = [0.059 0.165 0.373];
            app.T3InputPanel.BorderType = 'line';
            app.T3InputPanel.Title = 'Dữ liệu thực nghiệm & Mô hình hồi quy';
            app.T3InputPanel.BackgroundColor = [1 1 1];
            app.T3InputPanel.FontName = 'Segoe UI';
            app.T3InputPanel.FontWeight = 'bold';
            app.T3InputPanel.FontSize = 11;
            app.T3InputPanel.Layout.Row = 1;
            app.T3InputPanel.Layout.Column = 1;

            % Create T3InputGrid
            app.T3InputGrid = uigridlayout(app.T3InputPanel);
            app.T3InputGrid.ColumnWidth = {106, '1x'};
            app.T3InputGrid.RowHeight = {50, 50, 28, 28, 34, 34, 30, 20, 74, '1x'};
            app.T3InputGrid.ColumnSpacing = 8;
            app.T3InputGrid.RowSpacing = 7;
            app.T3InputGrid.Padding = [10 10 10 10];
            app.T3InputGrid.BackgroundColor = [1 1 1];

            % Create T3XLbl
            app.T3XLbl = uilabel(app.T3InputGrid);
            app.T3XLbl.HorizontalAlignment = 'left';
            app.T3XLbl.FontName = 'Segoe UI';
            app.T3XLbl.FontSize = 11;
            app.T3XLbl.FontWeight = 'bold';
            app.T3XLbl.FontColor = [0.059 0.09 0.165];
            app.T3XLbl.Layout.Row = 1;
            app.T3XLbl.Layout.Column = 1;
            app.T3XLbl.Text = 'Mảng x:';

            % Create T3XEdit
            app.T3XEdit = uitextarea(app.T3InputGrid);
            app.T3XEdit.Editable = 'on';
            app.T3XEdit.FontName = 'Consolas';
            app.T3XEdit.FontSize = 10.5;
            app.T3XEdit.FontColor = [0.059 0.09 0.165];
            app.T3XEdit.BackgroundColor = [1 1 1];
            app.T3XEdit.Layout.Row = 1;
            app.T3XEdit.Layout.Column = 2;
            app.T3XEdit.Value = {'2.5, 3.5, 5, 6, 7.5, 10, 12.5, 15, 17.5, 20'};

            % Create T3YLbl
            app.T3YLbl = uilabel(app.T3InputGrid);
            app.T3YLbl.HorizontalAlignment = 'left';
            app.T3YLbl.FontName = 'Segoe UI';
            app.T3YLbl.FontSize = 11;
            app.T3YLbl.FontWeight = 'bold';
            app.T3YLbl.FontColor = [0.059 0.09 0.165];
            app.T3YLbl.Layout.Row = 2;
            app.T3YLbl.Layout.Column = 1;
            app.T3YLbl.Text = 'Mảng y:';

            % Create T3YEdit
            app.T3YEdit = uitextarea(app.T3InputGrid);
            app.T3YEdit.Editable = 'on';
            app.T3YEdit.FontName = 'Consolas';
            app.T3YEdit.FontSize = 10.5;
            app.T3YEdit.FontColor = [0.059 0.09 0.165];
            app.T3YEdit.BackgroundColor = [1 1 1];
            app.T3YEdit.Layout.Row = 2;
            app.T3YEdit.Layout.Column = 2;
            app.T3YEdit.Value = {'13, 11, 8.5, 8.2, 7, 6.2, 5.2, 4.8, 4.6, 4.3'};

            % Create T3XqLbl
            app.T3XqLbl = uilabel(app.T3InputGrid);
            app.T3XqLbl.HorizontalAlignment = 'left';
            app.T3XqLbl.FontName = 'Segoe UI';
            app.T3XqLbl.FontSize = 11;
            app.T3XqLbl.FontWeight = 'bold';
            app.T3XqLbl.FontColor = [0.059 0.09 0.165];
            app.T3XqLbl.Layout.Row = 3;
            app.T3XqLbl.Layout.Column = 1;
            app.T3XqLbl.Text = 'Dự đoán tại x:';

            % Create T3XqEdit
            app.T3XqEdit = uieditfield(app.T3InputGrid, 'numeric');
            app.T3XqEdit.ValueDisplayFormat = '%.8g';
            app.T3XqEdit.FontName = 'Consolas';
            app.T3XqEdit.FontSize = 11;
            app.T3XqEdit.FontColor = [0.059 0.09 0.165];
            app.T3XqEdit.BackgroundColor = [1 1 1];
            app.T3XqEdit.Layout.Row = 3;
            app.T3XqEdit.Layout.Column = 2;
            app.T3XqEdit.Value = 9;

            % Create T3MethodLbl
            app.T3MethodLbl = uilabel(app.T3InputGrid);
            app.T3MethodLbl.HorizontalAlignment = 'left';
            app.T3MethodLbl.FontName = 'Segoe UI';
            app.T3MethodLbl.FontSize = 11;
            app.T3MethodLbl.FontWeight = 'bold';
            app.T3MethodLbl.FontColor = [0.059 0.09 0.165];
            app.T3MethodLbl.Layout.Row = 4;
            app.T3MethodLbl.Layout.Column = 1;
            app.T3MethodLbl.Text = 'Mô hình:';

            % Create T3MethodDD
            app.T3MethodDD = uidropdown(app.T3InputGrid);
            app.T3MethodDD.Items = {'Tuyến tính (y = a₀ + a₁x)', 'Hàm mũ (y = a·x^b)', 'Hàm mũ e (y = a·e^(bx))', 'Logarit (y = a + b·ln(x))', 'Bão hòa (y = ax/(b+x))'};
            app.T3MethodDD.FontName = 'Segoe UI';
            app.T3MethodDD.FontSize = 10.5;
            app.T3MethodDD.FontColor = [0.059 0.09 0.165];
            app.T3MethodDD.BackgroundColor = [1 1 1];
            app.T3MethodDD.Layout.Row = 4;
            app.T3MethodDD.Layout.Column = 2;
            app.T3MethodDD.Value = 'Hàm mũ (y = a·x^b)';

            % Create T3CalcBtn
            app.T3CalcBtn = uibutton(app.T3InputGrid, 'push');
            app.T3CalcBtn.ButtonPushedFcn = createCallbackFcn(app, @T3CalcPushed, true);
            app.T3CalcBtn.BackgroundColor = [0.114 0.306 0.847];
            app.T3CalcBtn.FontName = 'Segoe UI';
            app.T3CalcBtn.FontSize = 11;
            app.T3CalcBtn.FontWeight = 'bold';
            app.T3CalcBtn.FontColor = [1 1 1];
            app.T3CalcBtn.Layout.Row = 5;
            app.T3CalcBtn.Layout.Column = [1 2];
            app.T3CalcBtn.Text = 'Hồi quy & Dự đoán';

            % Create T3CompareBtn
            app.T3CompareBtn = uibutton(app.T3InputGrid, 'push');
            app.T3CompareBtn.ButtonPushedFcn = createCallbackFcn(app, @T3ComparePushed, true);
            app.T3CompareBtn.BackgroundColor = [0.878 0.906 1];
            app.T3CompareBtn.FontName = 'Segoe UI';
            app.T3CompareBtn.FontSize = 11;
            app.T3CompareBtn.FontWeight = 'bold';
            app.T3CompareBtn.FontColor = [0.118 0.227 0.541];
            app.T3CompareBtn.Layout.Row = 6;
            app.T3CompareBtn.Layout.Column = [1 2];
            app.T3CompareBtn.Text = 'So sánh & Xếp hạng 5 mô hình';

            % Create T3SampleBtn
            app.T3SampleBtn = uibutton(app.T3InputGrid, 'push');
            app.T3SampleBtn.ButtonPushedFcn = createCallbackFcn(app, @T3SamplePushed, true);
            app.T3SampleBtn.BackgroundColor = [0.973 0.98 0.988];
            app.T3SampleBtn.FontName = 'Segoe UI';
            app.T3SampleBtn.FontSize = 11;
            app.T3SampleBtn.FontWeight = 'normal';
            app.T3SampleBtn.FontColor = [0.059 0.09 0.165];
            app.T3SampleBtn.Layout.Row = 7;
            app.T3SampleBtn.Layout.Column = 1;
            app.T3SampleBtn.Text = 'Ví dụ mẫu';

            % Create T3ClearBtn
            app.T3ClearBtn = uibutton(app.T3InputGrid, 'push');
            app.T3ClearBtn.ButtonPushedFcn = createCallbackFcn(app, @T3ClearPushed, true);
            app.T3ClearBtn.BackgroundColor = [0.973 0.98 0.988];
            app.T3ClearBtn.FontName = 'Segoe UI';
            app.T3ClearBtn.FontSize = 11;
            app.T3ClearBtn.FontWeight = 'normal';
            app.T3ClearBtn.FontColor = [0.059 0.09 0.165];
            app.T3ClearBtn.Layout.Row = 7;
            app.T3ClearBtn.Layout.Column = 2;
            app.T3ClearBtn.Text = 'Xóa kết quả';

            % Create T3EqTitleLbl
            app.T3EqTitleLbl = uilabel(app.T3InputGrid);
            app.T3EqTitleLbl.HorizontalAlignment = 'left';
            app.T3EqTitleLbl.FontName = 'Segoe UI';
            app.T3EqTitleLbl.FontSize = 10.5;
            app.T3EqTitleLbl.FontWeight = 'bold';
            app.T3EqTitleLbl.FontColor = [0.059 0.165 0.373];
            app.T3EqTitleLbl.Layout.Row = 8;
            app.T3EqTitleLbl.Layout.Column = [1 2];
            app.T3EqTitleLbl.Text = 'Phương trình hồi quy:';

            % Create T3EqArea
            app.T3EqArea = uitextarea(app.T3InputGrid);
            app.T3EqArea.Editable = 'off';
            app.T3EqArea.FontName = 'Consolas';
            app.T3EqArea.FontSize = 10.5;
            app.T3EqArea.FontColor = [0.059 0.09 0.165];
            app.T3EqArea.BackgroundColor = [0.973 0.98 0.988];
            app.T3EqArea.Layout.Row = 9;
            app.T3EqArea.Layout.Column = [1 2];
            app.T3EqArea.Value = {'Chưa chạy mô hình hồi quy.'};

            % Create T3HintLbl
            app.T3HintLbl = uilabel(app.T3InputGrid);
            app.T3HintLbl.VerticalAlignment = 'top';
            app.T3HintLbl.WordWrap = 'on';
            app.T3HintLbl.FontName = 'Segoe UI';
            app.T3HintLbl.FontSize = 9.5;
            app.T3HintLbl.FontColor = [0.278 0.333 0.412];
            app.T3HintLbl.Layout.Row = 10;
            app.T3HintLbl.Layout.Column = [1 2];
            app.T3HintLbl.Text = 'Lưu ý miền xác định: Hàm mũ (x>0, y>0); Mũ e (y>0); Logarit (x>0); Bão hòa (x≠0, y≠0). So sánh xếp hạng theo R² gốc.';

            % Create T3RightGrid
            app.T3RightGrid = uigridlayout(app.T3Grid);
            app.T3RightGrid.ColumnWidth = {'1x'};
            app.T3RightGrid.RowHeight = {72, 38, '1.22x', '0.92x'};
            app.T3RightGrid.ColumnSpacing = 8;
            app.T3RightGrid.RowSpacing = 8;
            app.T3RightGrid.Padding = [0 0 0 0];
            app.T3RightGrid.BackgroundColor = [0.945 0.961 0.976];
            app.T3RightGrid.Layout.Row = 1;
            app.T3RightGrid.Layout.Column = 2;

            % Create T3KpiGrid
            app.T3KpiGrid = uigridlayout(app.T3RightGrid);
            app.T3KpiGrid.ColumnWidth = {'1.15x', '1.30x', '0.95x'};
            app.T3KpiGrid.RowHeight = {'1x'};
            app.T3KpiGrid.ColumnSpacing = 8;
            app.T3KpiGrid.RowSpacing = 0;
            app.T3KpiGrid.Padding = [0 0 0 0];
            app.T3KpiGrid.BackgroundColor = [0.945 0.961 0.976];
            app.T3KpiGrid.Layout.Row = 1;
            app.T3KpiGrid.Layout.Column = 1;

            % Create T3KpiPredPanel
            app.T3KpiPredPanel = uipanel(app.T3KpiGrid);
            app.T3KpiPredPanel.ForegroundColor = [0.796 0.835 0.882];
            app.T3KpiPredPanel.BorderType = 'line';
            app.T3KpiPredPanel.Title = '';
            app.T3KpiPredPanel.BackgroundColor = [0.937 0.965 1];
            app.T3KpiPredPanel.FontName = 'Segoe UI';
            app.T3KpiPredPanel.FontWeight = 'bold';
            app.T3KpiPredPanel.FontSize = 11;
            app.T3KpiPredPanel.Layout.Row = 1;
            app.T3KpiPredPanel.Layout.Column = 1;

            % Create T3KpiPredGrid
            app.T3KpiPredGrid = uigridlayout(app.T3KpiPredPanel);
            app.T3KpiPredGrid.ColumnWidth = {'1x'};
            app.T3KpiPredGrid.RowHeight = {20, '1x'};
            app.T3KpiPredGrid.ColumnSpacing = 0;
            app.T3KpiPredGrid.RowSpacing = 2;
            app.T3KpiPredGrid.Padding = [10 6 10 6];
            app.T3KpiPredGrid.BackgroundColor = [0.937 0.965 1];

            % Create T3KpiPredTitle
            app.T3KpiPredTitle = uilabel(app.T3KpiPredGrid);
            app.T3KpiPredTitle.HorizontalAlignment = 'left';
            app.T3KpiPredTitle.FontName = 'Segoe UI';
            app.T3KpiPredTitle.FontSize = 9.5;
            app.T3KpiPredTitle.FontWeight = 'bold';
            app.T3KpiPredTitle.FontColor = [0.278 0.333 0.412];
            app.T3KpiPredTitle.Layout.Row = 1;
            app.T3KpiPredTitle.Layout.Column = 1;
            app.T3KpiPredTitle.Text = 'Giá trị dự đoán ŷ(x)';

            % Create T3KpiPredVal
            app.T3KpiPredVal = uilabel(app.T3KpiPredGrid);
            app.T3KpiPredVal.FontName = 'Consolas';
            app.T3KpiPredVal.FontSize = 13.5;
            app.T3KpiPredVal.FontWeight = 'bold';
            app.T3KpiPredVal.FontColor = [0.059 0.165 0.373];
            app.T3KpiPredVal.Layout.Row = 2;
            app.T3KpiPredVal.Layout.Column = 1;
            app.T3KpiPredVal.Text = '—';

            % Create T3KpiR2Panel
            app.T3KpiR2Panel = uipanel(app.T3KpiGrid);
            app.T3KpiR2Panel.ForegroundColor = [0.796 0.835 0.882];
            app.T3KpiR2Panel.BorderType = 'line';
            app.T3KpiR2Panel.Title = '';
            app.T3KpiR2Panel.BackgroundColor = [0.937 0.965 1];
            app.T3KpiR2Panel.FontName = 'Segoe UI';
            app.T3KpiR2Panel.FontWeight = 'bold';
            app.T3KpiR2Panel.FontSize = 11;
            app.T3KpiR2Panel.Layout.Row = 1;
            app.T3KpiR2Panel.Layout.Column = 2;

            % Create T3KpiR2Grid
            app.T3KpiR2Grid = uigridlayout(app.T3KpiR2Panel);
            app.T3KpiR2Grid.ColumnWidth = {'1x'};
            app.T3KpiR2Grid.RowHeight = {20, '1x'};
            app.T3KpiR2Grid.ColumnSpacing = 0;
            app.T3KpiR2Grid.RowSpacing = 2;
            app.T3KpiR2Grid.Padding = [10 6 10 6];
            app.T3KpiR2Grid.BackgroundColor = [0.937 0.965 1];

            % Create T3KpiR2Title
            app.T3KpiR2Title = uilabel(app.T3KpiR2Grid);
            app.T3KpiR2Title.HorizontalAlignment = 'left';
            app.T3KpiR2Title.FontName = 'Segoe UI';
            app.T3KpiR2Title.FontSize = 9.5;
            app.T3KpiR2Title.FontWeight = 'bold';
            app.T3KpiR2Title.FontColor = [0.278 0.333 0.412];
            app.T3KpiR2Title.Layout.Row = 1;
            app.T3KpiR2Title.Layout.Column = 1;
            app.T3KpiR2Title.Text = 'Hệ số R² (gốc / tuyến tính)';

            % Create T3KpiR2Val
            app.T3KpiR2Val = uilabel(app.T3KpiR2Grid);
            app.T3KpiR2Val.FontName = 'Consolas';
            app.T3KpiR2Val.FontSize = 13.5;
            app.T3KpiR2Val.FontWeight = 'bold';
            app.T3KpiR2Val.FontColor = [0.059 0.165 0.373];
            app.T3KpiR2Val.Layout.Row = 2;
            app.T3KpiR2Val.Layout.Column = 1;
            app.T3KpiR2Val.Text = '—';

            % Create T3KpiRmsePanel
            app.T3KpiRmsePanel = uipanel(app.T3KpiGrid);
            app.T3KpiRmsePanel.ForegroundColor = [0.796 0.835 0.882];
            app.T3KpiRmsePanel.BorderType = 'line';
            app.T3KpiRmsePanel.Title = '';
            app.T3KpiRmsePanel.BackgroundColor = [0.937 0.965 1];
            app.T3KpiRmsePanel.FontName = 'Segoe UI';
            app.T3KpiRmsePanel.FontWeight = 'bold';
            app.T3KpiRmsePanel.FontSize = 11;
            app.T3KpiRmsePanel.Layout.Row = 1;
            app.T3KpiRmsePanel.Layout.Column = 3;

            % Create T3KpiRmseGrid
            app.T3KpiRmseGrid = uigridlayout(app.T3KpiRmsePanel);
            app.T3KpiRmseGrid.ColumnWidth = {'1x'};
            app.T3KpiRmseGrid.RowHeight = {20, '1x'};
            app.T3KpiRmseGrid.ColumnSpacing = 0;
            app.T3KpiRmseGrid.RowSpacing = 2;
            app.T3KpiRmseGrid.Padding = [10 6 10 6];
            app.T3KpiRmseGrid.BackgroundColor = [0.937 0.965 1];

            % Create T3KpiRmseTitle
            app.T3KpiRmseTitle = uilabel(app.T3KpiRmseGrid);
            app.T3KpiRmseTitle.HorizontalAlignment = 'left';
            app.T3KpiRmseTitle.FontName = 'Segoe UI';
            app.T3KpiRmseTitle.FontSize = 9.5;
            app.T3KpiRmseTitle.FontWeight = 'bold';
            app.T3KpiRmseTitle.FontColor = [0.278 0.333 0.412];
            app.T3KpiRmseTitle.Layout.Row = 1;
            app.T3KpiRmseTitle.Layout.Column = 1;
            app.T3KpiRmseTitle.Text = 'Sai số RMSE';

            % Create T3KpiRmseVal
            app.T3KpiRmseVal = uilabel(app.T3KpiRmseGrid);
            app.T3KpiRmseVal.FontName = 'Consolas';
            app.T3KpiRmseVal.FontSize = 13.5;
            app.T3KpiRmseVal.FontWeight = 'bold';
            app.T3KpiRmseVal.FontColor = [0.059 0.165 0.373];
            app.T3KpiRmseVal.Layout.Row = 2;
            app.T3KpiRmseVal.Layout.Column = 1;
            app.T3KpiRmseVal.Text = '—';

            % Create T3NoteLbl
            app.T3NoteLbl = uilabel(app.T3RightGrid);
            app.T3NoteLbl.VerticalAlignment = 'top';
            app.T3NoteLbl.WordWrap = 'on';
            app.T3NoteLbl.FontName = 'Segoe UI';
            app.T3NoteLbl.FontSize = 10;
            app.T3NoteLbl.FontColor = [0.278 0.333 0.412];
            app.T3NoteLbl.Layout.Row = 2;
            app.T3NoteLbl.Layout.Column = 1;
            app.T3NoteLbl.Text = 'Nhấn "Hồi quy & Dự đoán" cho 1 mô hình hoặc "So sánh & Xếp hạng 5 mô hình".';

            % Create T3AxesPanel
            app.T3AxesPanel = uipanel(app.T3RightGrid);
            app.T3AxesPanel.ForegroundColor = [0.796 0.835 0.882];
            app.T3AxesPanel.BorderType = 'line';
            app.T3AxesPanel.Title = '';
            app.T3AxesPanel.BackgroundColor = [1 1 1];
            app.T3AxesPanel.FontName = 'Segoe UI';
            app.T3AxesPanel.FontWeight = 'bold';
            app.T3AxesPanel.FontSize = 11;
            app.T3AxesPanel.Layout.Row = 3;
            app.T3AxesPanel.Layout.Column = 1;

            % Create T3AxesGrid
            app.T3AxesGrid = uigridlayout(app.T3AxesPanel);
            app.T3AxesGrid.ColumnWidth = {'1x'};
            app.T3AxesGrid.RowHeight = {'1x'};
            app.T3AxesGrid.ColumnSpacing = 0;
            app.T3AxesGrid.RowSpacing = 0;
            app.T3AxesGrid.Padding = [4 4 4 4];
            app.T3AxesGrid.BackgroundColor = [1 1 1];

            % Create T3Axes
            app.T3Axes = uiaxes(app.T3AxesGrid);
            title(app.T3Axes, 'Đồ thị hồi quy thực nghiệm và điểm dự đoán')
            xlabel(app.T3Axes, 'x')
            ylabel(app.T3Axes, 'y')
            app.T3Axes.FontName = 'Segoe UI';
            app.T3Axes.FontSize = 10;
            app.T3Axes.Color = [1 1 1];
            app.T3Axes.XColor = [0.059 0.09 0.165];
            app.T3Axes.YColor = [0.059 0.09 0.165];
            app.T3Axes.GridColor = [0.58 0.639 0.722];
            app.T3Axes.Box = 'on';
            app.T3Axes.XGrid = 'on';
            app.T3Axes.YGrid = 'on';
            app.T3Axes.GridAlpha = 0.25;
            app.T3Axes.Layout.Row = 1;
            app.T3Axes.Layout.Column = 1;

            % Create T3Table
            app.T3Table = uitable(app.T3RightGrid);
            app.T3Table.ColumnName = {'Hạng', 'Mô hình', 'Phương trình', 'R² gốc', 'R² tuyến tính', 'RMSE'};
            app.T3Table.ColumnWidth = {44, 128, '1x', 68, 96, 68};
            app.T3Table.RowName = {};
            app.T3Table.FontName = 'Segoe UI';
            app.T3Table.FontSize = 10;
            app.T3Table.ForegroundColor = [0.059 0.09 0.165];
            app.T3Table.BackgroundColor = [1 1 1; 0.973 0.98 0.988];
            app.T3Table.Layout.Row = 4;
            app.T3Table.Layout.Column = 1;

            % Create Tab4DaoHam
            app.Tab4DaoHam = uitab(app.TabGroup);
            app.Tab4DaoHam.Title = '4. Đạo hàm';
            app.Tab4DaoHam.BackgroundColor = [0.945 0.961 0.976];

            % Create T4Grid
            app.T4Grid = uigridlayout(app.Tab4DaoHam);
            app.T4Grid.ColumnWidth = {355, '1x'};
            app.T4Grid.RowHeight = {'1x'};
            app.T4Grid.ColumnSpacing = 10;
            app.T4Grid.RowSpacing = 10;
            app.T4Grid.Padding = [10 10 10 10];
            app.T4Grid.BackgroundColor = [0.945 0.961 0.976];

            % Create T4InputPanel
            app.T4InputPanel = uipanel(app.T4Grid);
            app.T4InputPanel.ForegroundColor = [0.059 0.165 0.373];
            app.T4InputPanel.BorderType = 'line';
            app.T4InputPanel.Title = 'Thiết lập tính đạo hàm cấp 1';
            app.T4InputPanel.BackgroundColor = [1 1 1];
            app.T4InputPanel.FontName = 'Segoe UI';
            app.T4InputPanel.FontWeight = 'bold';
            app.T4InputPanel.FontSize = 11;
            app.T4InputPanel.Layout.Row = 1;
            app.T4InputPanel.Layout.Column = 1;

            % Create T4InputGrid
            app.T4InputGrid = uigridlayout(app.T4InputPanel);
            app.T4InputGrid.ColumnWidth = {112, '1x'};
            app.T4InputGrid.RowHeight = {28, 28, 44, 44, 28, 28, 28, 28, 34, 30, 18, '1x'};
            app.T4InputGrid.ColumnSpacing = 8;
            app.T4InputGrid.RowSpacing = 6;
            app.T4InputGrid.Padding = [10 10 10 10];
            app.T4InputGrid.BackgroundColor = [1 1 1];

            % Create T4ModeLbl
            app.T4ModeLbl = uilabel(app.T4InputGrid);
            app.T4ModeLbl.HorizontalAlignment = 'left';
            app.T4ModeLbl.FontName = 'Segoe UI';
            app.T4ModeLbl.FontSize = 11;
            app.T4ModeLbl.FontWeight = 'bold';
            app.T4ModeLbl.FontColor = [0.059 0.09 0.165];
            app.T4ModeLbl.Layout.Row = 1;
            app.T4ModeLbl.Layout.Column = 1;
            app.T4ModeLbl.Text = 'Chế độ nhập:';

            % Create T4ModeDD
            app.T4ModeDD = uidropdown(app.T4InputGrid);
            app.T4ModeDD.Items = {'Hàm số f(x)', 'Dữ liệu (x, y)'};
            app.T4ModeDD.ValueChangedFcn = createCallbackFcn(app, @T4ModeChanged, true);
            app.T4ModeDD.FontName = 'Segoe UI';
            app.T4ModeDD.FontSize = 10.5;
            app.T4ModeDD.FontColor = [0.059 0.09 0.165];
            app.T4ModeDD.BackgroundColor = [1 1 1];
            app.T4ModeDD.Layout.Row = 1;
            app.T4ModeDD.Layout.Column = 2;
            app.T4ModeDD.Value = 'Hàm số f(x)';

            % Create T4FxLbl
            app.T4FxLbl = uilabel(app.T4InputGrid);
            app.T4FxLbl.HorizontalAlignment = 'left';
            app.T4FxLbl.FontName = 'Segoe UI';
            app.T4FxLbl.FontSize = 11;
            app.T4FxLbl.FontWeight = 'bold';
            app.T4FxLbl.FontColor = [0.059 0.09 0.165];
            app.T4FxLbl.Layout.Row = 2;
            app.T4FxLbl.Layout.Column = 1;
            app.T4FxLbl.Text = 'Hàm số f(x):';

            % Create T4FxEdit
            app.T4FxEdit = uieditfield(app.T4InputGrid, 'text');
            app.T4FxEdit.FontName = 'Consolas';
            app.T4FxEdit.FontSize = 11;
            app.T4FxEdit.FontColor = [0.059 0.09 0.165];
            app.T4FxEdit.BackgroundColor = [1 1 1];
            app.T4FxEdit.Layout.Row = 2;
            app.T4FxEdit.Layout.Column = 2;
            app.T4FxEdit.Value = 'exp(x)';

            % Create T4XLbl
            app.T4XLbl = uilabel(app.T4InputGrid);
            app.T4XLbl.HorizontalAlignment = 'left';
            app.T4XLbl.FontName = 'Segoe UI';
            app.T4XLbl.FontSize = 11;
            app.T4XLbl.FontWeight = 'bold';
            app.T4XLbl.FontColor = [0.059 0.09 0.165];
            app.T4XLbl.Layout.Row = 3;
            app.T4XLbl.Layout.Column = 1;
            app.T4XLbl.Text = 'Mảng x:';

            % Create T4XEdit
            app.T4XEdit = uitextarea(app.T4InputGrid);
            app.T4XEdit.ValueChangedFcn = createCallbackFcn(app, @T4XChanged, true);
            app.T4XEdit.Editable = 'on';
            app.T4XEdit.FontName = 'Consolas';
            app.T4XEdit.FontSize = 10;
            app.T4XEdit.FontColor = [0.059 0.09 0.165];
            app.T4XEdit.BackgroundColor = [1 1 1];
            app.T4XEdit.Layout.Row = 3;
            app.T4XEdit.Layout.Column = 2;
            app.T4XEdit.Value = {'0, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7, 0.8, 0.9, 1.0'};

            % Create T4YLbl
            app.T4YLbl = uilabel(app.T4InputGrid);
            app.T4YLbl.HorizontalAlignment = 'left';
            app.T4YLbl.FontName = 'Segoe UI';
            app.T4YLbl.FontSize = 11;
            app.T4YLbl.FontWeight = 'bold';
            app.T4YLbl.FontColor = [0.059 0.09 0.165];
            app.T4YLbl.Layout.Row = 4;
            app.T4YLbl.Layout.Column = 1;
            app.T4YLbl.Text = 'Mảng y:';

            % Create T4YEdit
            app.T4YEdit = uitextarea(app.T4InputGrid);
            app.T4YEdit.Editable = 'on';
            app.T4YEdit.FontName = 'Consolas';
            app.T4YEdit.FontSize = 10;
            app.T4YEdit.FontColor = [0.059 0.09 0.165];
            app.T4YEdit.BackgroundColor = [1 1 1];
            app.T4YEdit.Layout.Row = 4;
            app.T4YEdit.Layout.Column = 2;
            app.T4YEdit.Value = {'0, 0.09983, 0.19867, 0.29552, 0.38942, 0.47943, 0.56464, 0.64422, 0.71736, 0.78333, 0.84147'};

            % Create T4X0Lbl
            app.T4X0Lbl = uilabel(app.T4InputGrid);
            app.T4X0Lbl.HorizontalAlignment = 'left';
            app.T4X0Lbl.FontName = 'Segoe UI';
            app.T4X0Lbl.FontSize = 11;
            app.T4X0Lbl.FontWeight = 'bold';
            app.T4X0Lbl.FontColor = [0.059 0.09 0.165];
            app.T4X0Lbl.Layout.Row = 5;
            app.T4X0Lbl.Layout.Column = 1;
            app.T4X0Lbl.Text = 'Điểm tính x₀:';

            % Create T4X0Edit
            app.T4X0Edit = uieditfield(app.T4InputGrid, 'numeric');
            app.T4X0Edit.ValueDisplayFormat = '%.8g';
            app.T4X0Edit.FontName = 'Consolas';
            app.T4X0Edit.FontSize = 11;
            app.T4X0Edit.FontColor = [0.059 0.09 0.165];
            app.T4X0Edit.BackgroundColor = [1 1 1];
            app.T4X0Edit.Layout.Row = 5;
            app.T4X0Edit.Layout.Column = 2;
            app.T4X0Edit.Value = 1;

            % Create T4HLbl
            app.T4HLbl = uilabel(app.T4InputGrid);
            app.T4HLbl.HorizontalAlignment = 'left';
            app.T4HLbl.FontName = 'Segoe UI';
            app.T4HLbl.FontSize = 11;
            app.T4HLbl.FontWeight = 'bold';
            app.T4HLbl.FontColor = [0.059 0.09 0.165];
            app.T4HLbl.Layout.Row = 6;
            app.T4HLbl.Layout.Column = 1;
            app.T4HLbl.Text = 'Bước tính h:';

            % Create T4HEdit
            app.T4HEdit = uieditfield(app.T4InputGrid, 'numeric');
            app.T4HEdit.ValueDisplayFormat = '%.8g';
            app.T4HEdit.FontName = 'Consolas';
            app.T4HEdit.FontSize = 11;
            app.T4HEdit.FontColor = [0.059 0.09 0.165];
            app.T4HEdit.BackgroundColor = [1 1 1];
            app.T4HEdit.Layout.Row = 6;
            app.T4HEdit.Layout.Column = 2;
            app.T4HEdit.Value = 0.05;
            app.T4HEdit.Limits = [1e-12 Inf];

            % Create T4MethodLbl
            app.T4MethodLbl = uilabel(app.T4InputGrid);
            app.T4MethodLbl.HorizontalAlignment = 'left';
            app.T4MethodLbl.FontName = 'Segoe UI';
            app.T4MethodLbl.FontSize = 11;
            app.T4MethodLbl.FontWeight = 'bold';
            app.T4MethodLbl.FontColor = [0.059 0.09 0.165];
            app.T4MethodLbl.Layout.Row = 7;
            app.T4MethodLbl.Layout.Column = 1;
            app.T4MethodLbl.Text = 'Phương pháp:';

            % Create T4MethodDD
            app.T4MethodDD = uidropdown(app.T4InputGrid);
            app.T4MethodDD.Items = {'Xấp xỉ tiến', 'Xấp xỉ lùi', 'Xấp xỉ trung tâm', 'Đạo hàm nội suy Lagrange'};
            app.T4MethodDD.ValueChangedFcn = createCallbackFcn(app, @T4MethodChanged, true);
            app.T4MethodDD.FontName = 'Segoe UI';
            app.T4MethodDD.FontSize = 10.5;
            app.T4MethodDD.FontColor = [0.059 0.09 0.165];
            app.T4MethodDD.BackgroundColor = [1 1 1];
            app.T4MethodDD.Layout.Row = 7;
            app.T4MethodDD.Layout.Column = 2;
            app.T4MethodDD.Value = 'Xấp xỉ trung tâm';

            % Create T4OrderLbl
            app.T4OrderLbl = uilabel(app.T4InputGrid);
            app.T4OrderLbl.HorizontalAlignment = 'left';
            app.T4OrderLbl.FontName = 'Segoe UI';
            app.T4OrderLbl.FontSize = 11;
            app.T4OrderLbl.FontWeight = 'bold';
            app.T4OrderLbl.FontColor = [0.059 0.09 0.165];
            app.T4OrderLbl.Layout.Row = 8;
            app.T4OrderLbl.Layout.Column = 1;
            app.T4OrderLbl.Text = 'Bậc sai số:';

            % Create T4OrderDD
            app.T4OrderDD = uidropdown(app.T4InputGrid);
            app.T4OrderDD.Items = {'O(h)', 'O(h²)'};
            app.T4OrderDD.FontName = 'Segoe UI';
            app.T4OrderDD.FontSize = 10.5;
            app.T4OrderDD.FontColor = [0.059 0.09 0.165];
            app.T4OrderDD.BackgroundColor = [1 1 1];
            app.T4OrderDD.Layout.Row = 8;
            app.T4OrderDD.Layout.Column = 2;
            app.T4OrderDD.Value = 'O(h²)';

            % Create T4CalcBtn
            app.T4CalcBtn = uibutton(app.T4InputGrid, 'push');
            app.T4CalcBtn.ButtonPushedFcn = createCallbackFcn(app, @T4CalcPushed, true);
            app.T4CalcBtn.BackgroundColor = [0.114 0.306 0.847];
            app.T4CalcBtn.FontName = 'Segoe UI';
            app.T4CalcBtn.FontSize = 11;
            app.T4CalcBtn.FontWeight = 'bold';
            app.T4CalcBtn.FontColor = [1 1 1];
            app.T4CalcBtn.Layout.Row = 9;
            app.T4CalcBtn.Layout.Column = [1 2];
            app.T4CalcBtn.Text = 'Tính đạo hàm f''(x₀)';

            % Create T4SampleBtn
            app.T4SampleBtn = uibutton(app.T4InputGrid, 'push');
            app.T4SampleBtn.ButtonPushedFcn = createCallbackFcn(app, @T4SamplePushed, true);
            app.T4SampleBtn.BackgroundColor = [0.973 0.98 0.988];
            app.T4SampleBtn.FontName = 'Segoe UI';
            app.T4SampleBtn.FontSize = 11;
            app.T4SampleBtn.FontWeight = 'normal';
            app.T4SampleBtn.FontColor = [0.059 0.09 0.165];
            app.T4SampleBtn.Layout.Row = 10;
            app.T4SampleBtn.Layout.Column = 1;
            app.T4SampleBtn.Text = 'Ví dụ mẫu';

            % Create T4ClearBtn
            app.T4ClearBtn = uibutton(app.T4InputGrid, 'push');
            app.T4ClearBtn.ButtonPushedFcn = createCallbackFcn(app, @T4ClearPushed, true);
            app.T4ClearBtn.BackgroundColor = [0.973 0.98 0.988];
            app.T4ClearBtn.FontName = 'Segoe UI';
            app.T4ClearBtn.FontSize = 11;
            app.T4ClearBtn.FontWeight = 'normal';
            app.T4ClearBtn.FontColor = [0.059 0.09 0.165];
            app.T4ClearBtn.Layout.Row = 10;
            app.T4ClearBtn.Layout.Column = 2;
            app.T4ClearBtn.Text = 'Xóa kết quả';

            % Create T4FormulaLbl
            app.T4FormulaLbl = uilabel(app.T4InputGrid);
            app.T4FormulaLbl.HorizontalAlignment = 'left';
            app.T4FormulaLbl.FontName = 'Segoe UI';
            app.T4FormulaLbl.FontSize = 10;
            app.T4FormulaLbl.FontWeight = 'bold';
            app.T4FormulaLbl.FontColor = [0.059 0.165 0.373];
            app.T4FormulaLbl.Layout.Row = 11;
            app.T4FormulaLbl.Layout.Column = [1 2];
            app.T4FormulaLbl.Text = 'Công thức áp dụng:';

            % Create T4FormulaArea
            app.T4FormulaArea = uitextarea(app.T4InputGrid);
            app.T4FormulaArea.Editable = 'off';
            app.T4FormulaArea.FontName = 'Consolas';
            app.T4FormulaArea.FontSize = 10;
            app.T4FormulaArea.FontColor = [0.059 0.09 0.165];
            app.T4FormulaArea.BackgroundColor = [0.973 0.98 0.988];
            app.T4FormulaArea.Layout.Row = 12;
            app.T4FormulaArea.Layout.Column = [1 2];
            app.T4FormulaArea.Value = {'f''(x₀) ≈ [f(x₀ + h) - f(x₀ - h)] / (2h)'};

            % Create T4RightGrid
            app.T4RightGrid = uigridlayout(app.T4Grid);
            app.T4RightGrid.ColumnWidth = {'1x'};
            app.T4RightGrid.RowHeight = {72, 38, '1x'};
            app.T4RightGrid.ColumnSpacing = 8;
            app.T4RightGrid.RowSpacing = 8;
            app.T4RightGrid.Padding = [0 0 0 0];
            app.T4RightGrid.BackgroundColor = [0.945 0.961 0.976];
            app.T4RightGrid.Layout.Row = 1;
            app.T4RightGrid.Layout.Column = 2;

            % Create T4KpiGrid
            app.T4KpiGrid = uigridlayout(app.T4RightGrid);
            app.T4KpiGrid.ColumnWidth = {'1.15x', '1.15x', '1.25x'};
            app.T4KpiGrid.RowHeight = {'1x'};
            app.T4KpiGrid.ColumnSpacing = 8;
            app.T4KpiGrid.RowSpacing = 0;
            app.T4KpiGrid.Padding = [0 0 0 0];
            app.T4KpiGrid.BackgroundColor = [0.945 0.961 0.976];
            app.T4KpiGrid.Layout.Row = 1;
            app.T4KpiGrid.Layout.Column = 1;

            % Create T4KpiDyPanel
            app.T4KpiDyPanel = uipanel(app.T4KpiGrid);
            app.T4KpiDyPanel.ForegroundColor = [0.796 0.835 0.882];
            app.T4KpiDyPanel.BorderType = 'line';
            app.T4KpiDyPanel.Title = '';
            app.T4KpiDyPanel.BackgroundColor = [0.937 0.965 1];
            app.T4KpiDyPanel.FontName = 'Segoe UI';
            app.T4KpiDyPanel.FontWeight = 'bold';
            app.T4KpiDyPanel.FontSize = 11;
            app.T4KpiDyPanel.Layout.Row = 1;
            app.T4KpiDyPanel.Layout.Column = 1;

            % Create T4KpiDyGrid
            app.T4KpiDyGrid = uigridlayout(app.T4KpiDyPanel);
            app.T4KpiDyGrid.ColumnWidth = {'1x'};
            app.T4KpiDyGrid.RowHeight = {20, '1x'};
            app.T4KpiDyGrid.ColumnSpacing = 0;
            app.T4KpiDyGrid.RowSpacing = 2;
            app.T4KpiDyGrid.Padding = [10 6 10 6];
            app.T4KpiDyGrid.BackgroundColor = [0.937 0.965 1];

            % Create T4KpiDyTitle
            app.T4KpiDyTitle = uilabel(app.T4KpiDyGrid);
            app.T4KpiDyTitle.HorizontalAlignment = 'left';
            app.T4KpiDyTitle.FontName = 'Segoe UI';
            app.T4KpiDyTitle.FontSize = 9.5;
            app.T4KpiDyTitle.FontWeight = 'bold';
            app.T4KpiDyTitle.FontColor = [0.278 0.333 0.412];
            app.T4KpiDyTitle.Layout.Row = 1;
            app.T4KpiDyTitle.Layout.Column = 1;
            app.T4KpiDyTitle.Text = 'Đạo hàm gần đúng f''(x₀)';

            % Create T4KpiDyVal
            app.T4KpiDyVal = uilabel(app.T4KpiDyGrid);
            app.T4KpiDyVal.FontName = 'Consolas';
            app.T4KpiDyVal.FontSize = 13.5;
            app.T4KpiDyVal.FontWeight = 'bold';
            app.T4KpiDyVal.FontColor = [0.059 0.165 0.373];
            app.T4KpiDyVal.Layout.Row = 2;
            app.T4KpiDyVal.Layout.Column = 1;
            app.T4KpiDyVal.Text = '—';

            % Create T4KpiExactPanel
            app.T4KpiExactPanel = uipanel(app.T4KpiGrid);
            app.T4KpiExactPanel.ForegroundColor = [0.796 0.835 0.882];
            app.T4KpiExactPanel.BorderType = 'line';
            app.T4KpiExactPanel.Title = '';
            app.T4KpiExactPanel.BackgroundColor = [0.937 0.965 1];
            app.T4KpiExactPanel.FontName = 'Segoe UI';
            app.T4KpiExactPanel.FontWeight = 'bold';
            app.T4KpiExactPanel.FontSize = 11;
            app.T4KpiExactPanel.Layout.Row = 1;
            app.T4KpiExactPanel.Layout.Column = 2;

            % Create T4KpiExactGrid
            app.T4KpiExactGrid = uigridlayout(app.T4KpiExactPanel);
            app.T4KpiExactGrid.ColumnWidth = {'1x'};
            app.T4KpiExactGrid.RowHeight = {20, '1x'};
            app.T4KpiExactGrid.ColumnSpacing = 0;
            app.T4KpiExactGrid.RowSpacing = 2;
            app.T4KpiExactGrid.Padding = [10 6 10 6];
            app.T4KpiExactGrid.BackgroundColor = [0.937 0.965 1];

            % Create T4KpiExactTitle
            app.T4KpiExactTitle = uilabel(app.T4KpiExactGrid);
            app.T4KpiExactTitle.HorizontalAlignment = 'left';
            app.T4KpiExactTitle.FontName = 'Segoe UI';
            app.T4KpiExactTitle.FontSize = 9.5;
            app.T4KpiExactTitle.FontWeight = 'bold';
            app.T4KpiExactTitle.FontColor = [0.278 0.333 0.412];
            app.T4KpiExactTitle.Layout.Row = 1;
            app.T4KpiExactTitle.Layout.Column = 1;
            app.T4KpiExactTitle.Text = 'Đạo hàm tham chiếu';

            % Create T4KpiExactVal
            app.T4KpiExactVal = uilabel(app.T4KpiExactGrid);
            app.T4KpiExactVal.FontName = 'Consolas';
            app.T4KpiExactVal.FontSize = 13.5;
            app.T4KpiExactVal.FontWeight = 'bold';
            app.T4KpiExactVal.FontColor = [0.059 0.165 0.373];
            app.T4KpiExactVal.Layout.Row = 2;
            app.T4KpiExactVal.Layout.Column = 1;
            app.T4KpiExactVal.Text = '—';

            % Create T4KpiErrPanel
            app.T4KpiErrPanel = uipanel(app.T4KpiGrid);
            app.T4KpiErrPanel.ForegroundColor = [0.796 0.835 0.882];
            app.T4KpiErrPanel.BorderType = 'line';
            app.T4KpiErrPanel.Title = '';
            app.T4KpiErrPanel.BackgroundColor = [0.937 0.965 1];
            app.T4KpiErrPanel.FontName = 'Segoe UI';
            app.T4KpiErrPanel.FontWeight = 'bold';
            app.T4KpiErrPanel.FontSize = 11;
            app.T4KpiErrPanel.Layout.Row = 1;
            app.T4KpiErrPanel.Layout.Column = 3;

            % Create T4KpiErrGrid
            app.T4KpiErrGrid = uigridlayout(app.T4KpiErrPanel);
            app.T4KpiErrGrid.ColumnWidth = {'1x'};
            app.T4KpiErrGrid.RowHeight = {20, '1x'};
            app.T4KpiErrGrid.ColumnSpacing = 0;
            app.T4KpiErrGrid.RowSpacing = 2;
            app.T4KpiErrGrid.Padding = [10 6 10 6];
            app.T4KpiErrGrid.BackgroundColor = [0.937 0.965 1];

            % Create T4KpiErrTitle
            app.T4KpiErrTitle = uilabel(app.T4KpiErrGrid);
            app.T4KpiErrTitle.HorizontalAlignment = 'left';
            app.T4KpiErrTitle.FontName = 'Segoe UI';
            app.T4KpiErrTitle.FontSize = 9.5;
            app.T4KpiErrTitle.FontWeight = 'bold';
            app.T4KpiErrTitle.FontColor = [0.278 0.333 0.412];
            app.T4KpiErrTitle.Layout.Row = 1;
            app.T4KpiErrTitle.Layout.Column = 1;
            app.T4KpiErrTitle.Text = 'Sai số tuyệt đối & %';

            % Create T4KpiErrVal
            app.T4KpiErrVal = uilabel(app.T4KpiErrGrid);
            app.T4KpiErrVal.FontName = 'Consolas';
            app.T4KpiErrVal.FontSize = 13.5;
            app.T4KpiErrVal.FontWeight = 'bold';
            app.T4KpiErrVal.FontColor = [0.059 0.165 0.373];
            app.T4KpiErrVal.Layout.Row = 2;
            app.T4KpiErrVal.Layout.Column = 1;
            app.T4KpiErrVal.Text = '—';

            % Create T4NoteLbl
            app.T4NoteLbl = uilabel(app.T4RightGrid);
            app.T4NoteLbl.VerticalAlignment = 'top';
            app.T4NoteLbl.WordWrap = 'on';
            app.T4NoteLbl.FontName = 'Segoe UI';
            app.T4NoteLbl.FontSize = 10;
            app.T4NoteLbl.FontColor = [0.278 0.333 0.412];
            app.T4NoteLbl.Layout.Row = 2;
            app.T4NoteLbl.Layout.Column = 1;
            app.T4NoteLbl.Text = 'Đồ thị hiển thị đường cong và tiếp tuyến tại (x₀, y₀) với hệ số góc f''(x₀).';

            % Create T4AxesPanel
            app.T4AxesPanel = uipanel(app.T4RightGrid);
            app.T4AxesPanel.ForegroundColor = [0.796 0.835 0.882];
            app.T4AxesPanel.BorderType = 'line';
            app.T4AxesPanel.Title = '';
            app.T4AxesPanel.BackgroundColor = [1 1 1];
            app.T4AxesPanel.FontName = 'Segoe UI';
            app.T4AxesPanel.FontWeight = 'bold';
            app.T4AxesPanel.FontSize = 11;
            app.T4AxesPanel.Layout.Row = 3;
            app.T4AxesPanel.Layout.Column = 1;

            % Create T4AxesGrid
            app.T4AxesGrid = uigridlayout(app.T4AxesPanel);
            app.T4AxesGrid.ColumnWidth = {'1x'};
            app.T4AxesGrid.RowHeight = {'1x'};
            app.T4AxesGrid.ColumnSpacing = 0;
            app.T4AxesGrid.RowSpacing = 0;
            app.T4AxesGrid.Padding = [4 4 4 4];
            app.T4AxesGrid.BackgroundColor = [1 1 1];

            % Create T4Axes
            app.T4Axes = uiaxes(app.T4AxesGrid);
            title(app.T4Axes, 'Đồ thị hàm số và đường tiếp tuyến tại x₀')
            xlabel(app.T4Axes, 'x')
            ylabel(app.T4Axes, 'y')
            app.T4Axes.FontName = 'Segoe UI';
            app.T4Axes.FontSize = 10;
            app.T4Axes.Color = [1 1 1];
            app.T4Axes.XColor = [0.059 0.09 0.165];
            app.T4Axes.YColor = [0.059 0.09 0.165];
            app.T4Axes.GridColor = [0.58 0.639 0.722];
            app.T4Axes.Box = 'on';
            app.T4Axes.XGrid = 'on';
            app.T4Axes.YGrid = 'on';
            app.T4Axes.GridAlpha = 0.25;
            app.T4Axes.Layout.Row = 1;
            app.T4Axes.Layout.Column = 1;

            % Create Tab5TichPhan
            app.Tab5TichPhan = uitab(app.TabGroup);
            app.Tab5TichPhan.Title = '5. Tích phân';
            app.Tab5TichPhan.BackgroundColor = [0.945 0.961 0.976];

            % Create T5Grid
            app.T5Grid = uigridlayout(app.Tab5TichPhan);
            app.T5Grid.ColumnWidth = {355, '1x'};
            app.T5Grid.RowHeight = {'1x'};
            app.T5Grid.ColumnSpacing = 10;
            app.T5Grid.RowSpacing = 10;
            app.T5Grid.Padding = [10 10 10 10];
            app.T5Grid.BackgroundColor = [0.945 0.961 0.976];

            % Create T5InputPanel
            app.T5InputPanel = uipanel(app.T5Grid);
            app.T5InputPanel.ForegroundColor = [0.059 0.165 0.373];
            app.T5InputPanel.BorderType = 'line';
            app.T5InputPanel.Title = 'Thiết lập tính tích phân xác định';
            app.T5InputPanel.BackgroundColor = [1 1 1];
            app.T5InputPanel.FontName = 'Segoe UI';
            app.T5InputPanel.FontWeight = 'bold';
            app.T5InputPanel.FontSize = 11;
            app.T5InputPanel.Layout.Row = 1;
            app.T5InputPanel.Layout.Column = 1;

            % Create T5InputGrid
            app.T5InputGrid = uigridlayout(app.T5InputPanel);
            app.T5InputGrid.ColumnWidth = {112, '1x'};
            app.T5InputGrid.RowHeight = {28, 28, 44, 44, 28, 28, 28, 28, 34, 34, 30, '1x'};
            app.T5InputGrid.ColumnSpacing = 8;
            app.T5InputGrid.RowSpacing = 6;
            app.T5InputGrid.Padding = [10 10 10 10];
            app.T5InputGrid.BackgroundColor = [1 1 1];

            % Create T5ModeLbl
            app.T5ModeLbl = uilabel(app.T5InputGrid);
            app.T5ModeLbl.HorizontalAlignment = 'left';
            app.T5ModeLbl.FontName = 'Segoe UI';
            app.T5ModeLbl.FontSize = 11;
            app.T5ModeLbl.FontWeight = 'bold';
            app.T5ModeLbl.FontColor = [0.059 0.09 0.165];
            app.T5ModeLbl.Layout.Row = 1;
            app.T5ModeLbl.Layout.Column = 1;
            app.T5ModeLbl.Text = 'Chế độ nhập:';

            % Create T5ModeDD
            app.T5ModeDD = uidropdown(app.T5InputGrid);
            app.T5ModeDD.Items = {'Hàm số f(x)', 'Dữ liệu (x, y)'};
            app.T5ModeDD.ValueChangedFcn = createCallbackFcn(app, @T5ModeChanged, true);
            app.T5ModeDD.FontName = 'Segoe UI';
            app.T5ModeDD.FontSize = 10.5;
            app.T5ModeDD.FontColor = [0.059 0.09 0.165];
            app.T5ModeDD.BackgroundColor = [1 1 1];
            app.T5ModeDD.Layout.Row = 1;
            app.T5ModeDD.Layout.Column = 2;
            app.T5ModeDD.Value = 'Hàm số f(x)';

            % Create T5FxLbl
            app.T5FxLbl = uilabel(app.T5InputGrid);
            app.T5FxLbl.HorizontalAlignment = 'left';
            app.T5FxLbl.FontName = 'Segoe UI';
            app.T5FxLbl.FontSize = 11;
            app.T5FxLbl.FontWeight = 'bold';
            app.T5FxLbl.FontColor = [0.059 0.09 0.165];
            app.T5FxLbl.Layout.Row = 2;
            app.T5FxLbl.Layout.Column = 1;
            app.T5FxLbl.Text = 'Hàm số f(x):';

            % Create T5FxEdit
            app.T5FxEdit = uieditfield(app.T5InputGrid, 'text');
            app.T5FxEdit.FontName = 'Consolas';
            app.T5FxEdit.FontSize = 11;
            app.T5FxEdit.FontColor = [0.059 0.09 0.165];
            app.T5FxEdit.BackgroundColor = [1 1 1];
            app.T5FxEdit.Layout.Row = 2;
            app.T5FxEdit.Layout.Column = 2;
            app.T5FxEdit.Value = 'x^3 * sin(x)';

            % Create T5XLbl
            app.T5XLbl = uilabel(app.T5InputGrid);
            app.T5XLbl.HorizontalAlignment = 'left';
            app.T5XLbl.FontName = 'Segoe UI';
            app.T5XLbl.FontSize = 11;
            app.T5XLbl.FontWeight = 'bold';
            app.T5XLbl.FontColor = [0.059 0.09 0.165];
            app.T5XLbl.Layout.Row = 3;
            app.T5XLbl.Layout.Column = 1;
            app.T5XLbl.Text = 'Mảng x:';

            % Create T5XEdit
            app.T5XEdit = uitextarea(app.T5InputGrid);
            app.T5XEdit.ValueChangedFcn = createCallbackFcn(app, @T5XChanged, true);
            app.T5XEdit.Editable = 'on';
            app.T5XEdit.FontName = 'Consolas';
            app.T5XEdit.FontSize = 10;
            app.T5XEdit.FontColor = [0.059 0.09 0.165];
            app.T5XEdit.BackgroundColor = [1 1 1];
            app.T5XEdit.Layout.Row = 3;
            app.T5XEdit.Layout.Column = 2;
            app.T5XEdit.Value = {'0, 0.25, 0.5, 0.75, 1.0, 1.25, 1.5'};

            % Create T5YLbl
            app.T5YLbl = uilabel(app.T5InputGrid);
            app.T5YLbl.HorizontalAlignment = 'left';
            app.T5YLbl.FontName = 'Segoe UI';
            app.T5YLbl.FontSize = 11;
            app.T5YLbl.FontWeight = 'bold';
            app.T5YLbl.FontColor = [0.059 0.09 0.165];
            app.T5YLbl.Layout.Row = 4;
            app.T5YLbl.Layout.Column = 1;
            app.T5YLbl.Text = 'Mảng y:';

            % Create T5YEdit
            app.T5YEdit = uitextarea(app.T5InputGrid);
            app.T5YEdit.Editable = 'on';
            app.T5YEdit.FontName = 'Consolas';
            app.T5YEdit.FontSize = 10;
            app.T5YEdit.FontColor = [0.059 0.09 0.165];
            app.T5YEdit.BackgroundColor = [1 1 1];
            app.T5YEdit.Layout.Row = 4;
            app.T5YEdit.Layout.Column = 2;
            app.T5YEdit.Value = {'0, 0.00386, 0.05993, 0.28759, 0.84147, 1.85348, 3.36654'};

            % Create T5ALbl
            app.T5ALbl = uilabel(app.T5InputGrid);
            app.T5ALbl.HorizontalAlignment = 'left';
            app.T5ALbl.FontName = 'Segoe UI';
            app.T5ALbl.FontSize = 11;
            app.T5ALbl.FontWeight = 'bold';
            app.T5ALbl.FontColor = [0.059 0.09 0.165];
            app.T5ALbl.Layout.Row = 5;
            app.T5ALbl.Layout.Column = 1;
            app.T5ALbl.Text = 'Cận dưới a:';

            % Create T5AEdit
            app.T5AEdit = uieditfield(app.T5InputGrid, 'numeric');
            app.T5AEdit.ValueDisplayFormat = '%.8g';
            app.T5AEdit.FontName = 'Consolas';
            app.T5AEdit.FontSize = 11;
            app.T5AEdit.FontColor = [0.059 0.09 0.165];
            app.T5AEdit.BackgroundColor = [1 1 1];
            app.T5AEdit.Layout.Row = 5;
            app.T5AEdit.Layout.Column = 2;
            app.T5AEdit.Value = 0;

            % Create T5BLbl
            app.T5BLbl = uilabel(app.T5InputGrid);
            app.T5BLbl.HorizontalAlignment = 'left';
            app.T5BLbl.FontName = 'Segoe UI';
            app.T5BLbl.FontSize = 11;
            app.T5BLbl.FontWeight = 'bold';
            app.T5BLbl.FontColor = [0.059 0.09 0.165];
            app.T5BLbl.Layout.Row = 6;
            app.T5BLbl.Layout.Column = 1;
            app.T5BLbl.Text = 'Cận trên b:';

            % Create T5BEdit
            app.T5BEdit = uieditfield(app.T5InputGrid, 'numeric');
            app.T5BEdit.ValueDisplayFormat = '%.8g';
            app.T5BEdit.FontName = 'Consolas';
            app.T5BEdit.FontSize = 11;
            app.T5BEdit.FontColor = [0.059 0.09 0.165];
            app.T5BEdit.BackgroundColor = [1 1 1];
            app.T5BEdit.Layout.Row = 6;
            app.T5BEdit.Layout.Column = 2;
            app.T5BEdit.Value = 1;

            % Create T5NLbl
            app.T5NLbl = uilabel(app.T5InputGrid);
            app.T5NLbl.HorizontalAlignment = 'left';
            app.T5NLbl.FontName = 'Segoe UI';
            app.T5NLbl.FontSize = 11;
            app.T5NLbl.FontWeight = 'bold';
            app.T5NLbl.FontColor = [0.059 0.09 0.165];
            app.T5NLbl.Layout.Row = 7;
            app.T5NLbl.Layout.Column = 1;
            app.T5NLbl.Text = 'Số đoạn chia N:';

            % Create T5NEdit
            app.T5NEdit = uieditfield(app.T5InputGrid, 'numeric');
            app.T5NEdit.ValueDisplayFormat = '%.0f';
            app.T5NEdit.FontName = 'Consolas';
            app.T5NEdit.FontSize = 11;
            app.T5NEdit.FontColor = [0.059 0.09 0.165];
            app.T5NEdit.BackgroundColor = [1 1 1];
            app.T5NEdit.Layout.Row = 7;
            app.T5NEdit.Layout.Column = 2;
            app.T5NEdit.Value = 12;
            app.T5NEdit.Limits = [1 1000000];
            app.T5NEdit.RoundFractionalValues = 'on';

            % Create T5MethodLbl
            app.T5MethodLbl = uilabel(app.T5InputGrid);
            app.T5MethodLbl.HorizontalAlignment = 'left';
            app.T5MethodLbl.FontName = 'Segoe UI';
            app.T5MethodLbl.FontSize = 11;
            app.T5MethodLbl.FontWeight = 'bold';
            app.T5MethodLbl.FontColor = [0.059 0.09 0.165];
            app.T5MethodLbl.Layout.Row = 8;
            app.T5MethodLbl.Layout.Column = 1;
            app.T5MethodLbl.Text = 'Phương pháp:';

            % Create T5MethodDD
            app.T5MethodDD = uidropdown(app.T5InputGrid);
            app.T5MethodDD.Items = {'Hình thang', 'Simpson 1/3', 'Simpson 3/8', 'Simpson hỗn hợp (1/3 + 3/8)'};
            app.T5MethodDD.FontName = 'Segoe UI';
            app.T5MethodDD.FontSize = 10.5;
            app.T5MethodDD.FontColor = [0.059 0.09 0.165];
            app.T5MethodDD.BackgroundColor = [1 1 1];
            app.T5MethodDD.Layout.Row = 8;
            app.T5MethodDD.Layout.Column = 2;
            app.T5MethodDD.Value = 'Simpson 1/3';

            % Create T5CalcBtn
            app.T5CalcBtn = uibutton(app.T5InputGrid, 'push');
            app.T5CalcBtn.ButtonPushedFcn = createCallbackFcn(app, @T5CalcPushed, true);
            app.T5CalcBtn.BackgroundColor = [0.114 0.306 0.847];
            app.T5CalcBtn.FontName = 'Segoe UI';
            app.T5CalcBtn.FontSize = 11;
            app.T5CalcBtn.FontWeight = 'bold';
            app.T5CalcBtn.FontColor = [1 1 1];
            app.T5CalcBtn.Layout.Row = 9;
            app.T5CalcBtn.Layout.Column = [1 2];
            app.T5CalcBtn.Text = 'Tính tích phân xác định I';

            % Create T5CompareBtn
            app.T5CompareBtn = uibutton(app.T5InputGrid, 'push');
            app.T5CompareBtn.ButtonPushedFcn = createCallbackFcn(app, @T5ComparePushed, true);
            app.T5CompareBtn.BackgroundColor = [0.878 0.906 1];
            app.T5CompareBtn.FontName = 'Segoe UI';
            app.T5CompareBtn.FontSize = 11;
            app.T5CompareBtn.FontWeight = 'bold';
            app.T5CompareBtn.FontColor = [0.118 0.227 0.541];
            app.T5CompareBtn.Layout.Row = 10;
            app.T5CompareBtn.Layout.Column = [1 2];
            app.T5CompareBtn.Text = 'So sánh tất cả các phương pháp';

            % Create T5SampleBtn
            app.T5SampleBtn = uibutton(app.T5InputGrid, 'push');
            app.T5SampleBtn.ButtonPushedFcn = createCallbackFcn(app, @T5SamplePushed, true);
            app.T5SampleBtn.BackgroundColor = [0.973 0.98 0.988];
            app.T5SampleBtn.FontName = 'Segoe UI';
            app.T5SampleBtn.FontSize = 11;
            app.T5SampleBtn.FontWeight = 'normal';
            app.T5SampleBtn.FontColor = [0.059 0.09 0.165];
            app.T5SampleBtn.Layout.Row = 11;
            app.T5SampleBtn.Layout.Column = 1;
            app.T5SampleBtn.Text = 'Ví dụ mẫu';

            % Create T5ClearBtn
            app.T5ClearBtn = uibutton(app.T5InputGrid, 'push');
            app.T5ClearBtn.ButtonPushedFcn = createCallbackFcn(app, @T5ClearPushed, true);
            app.T5ClearBtn.BackgroundColor = [0.973 0.98 0.988];
            app.T5ClearBtn.FontName = 'Segoe UI';
            app.T5ClearBtn.FontSize = 11;
            app.T5ClearBtn.FontWeight = 'normal';
            app.T5ClearBtn.FontColor = [0.059 0.09 0.165];
            app.T5ClearBtn.Layout.Row = 11;
            app.T5ClearBtn.Layout.Column = 2;
            app.T5ClearBtn.Text = 'Xóa kết quả';

            % Create T5HintLbl
            app.T5HintLbl = uilabel(app.T5InputGrid);
            app.T5HintLbl.VerticalAlignment = 'top';
            app.T5HintLbl.WordWrap = 'on';
            app.T5HintLbl.FontName = 'Segoe UI';
            app.T5HintLbl.FontSize = 9.5;
            app.T5HintLbl.FontColor = [0.278 0.333 0.412];
            app.T5HintLbl.Layout.Row = 12;
            app.T5HintLbl.Layout.Column = [1 2];
            app.T5HintLbl.Text = 'Quy tắc: Simpson 1/3 yêu cầu N chẵn · Simpson 3/8 yêu cầu N ⋮ 3 · Simpson hỗn hợp dùng cho mọi N ≥ 3.';

            % Create T5RightGrid
            app.T5RightGrid = uigridlayout(app.T5Grid);
            app.T5RightGrid.ColumnWidth = {'1x'};
            app.T5RightGrid.RowHeight = {72, 38, '1.22x', '0.92x'};
            app.T5RightGrid.ColumnSpacing = 8;
            app.T5RightGrid.RowSpacing = 8;
            app.T5RightGrid.Padding = [0 0 0 0];
            app.T5RightGrid.BackgroundColor = [0.945 0.961 0.976];
            app.T5RightGrid.Layout.Row = 1;
            app.T5RightGrid.Layout.Column = 2;

            % Create T5KpiGrid
            app.T5KpiGrid = uigridlayout(app.T5RightGrid);
            app.T5KpiGrid.ColumnWidth = {'1.15x', '1.15x', '1.25x'};
            app.T5KpiGrid.RowHeight = {'1x'};
            app.T5KpiGrid.ColumnSpacing = 8;
            app.T5KpiGrid.RowSpacing = 0;
            app.T5KpiGrid.Padding = [0 0 0 0];
            app.T5KpiGrid.BackgroundColor = [0.945 0.961 0.976];
            app.T5KpiGrid.Layout.Row = 1;
            app.T5KpiGrid.Layout.Column = 1;

            % Create T5KpiValPanel
            app.T5KpiValPanel = uipanel(app.T5KpiGrid);
            app.T5KpiValPanel.ForegroundColor = [0.796 0.835 0.882];
            app.T5KpiValPanel.BorderType = 'line';
            app.T5KpiValPanel.Title = '';
            app.T5KpiValPanel.BackgroundColor = [0.937 0.965 1];
            app.T5KpiValPanel.FontName = 'Segoe UI';
            app.T5KpiValPanel.FontWeight = 'bold';
            app.T5KpiValPanel.FontSize = 11;
            app.T5KpiValPanel.Layout.Row = 1;
            app.T5KpiValPanel.Layout.Column = 1;

            % Create T5KpiValGrid
            app.T5KpiValGrid = uigridlayout(app.T5KpiValPanel);
            app.T5KpiValGrid.ColumnWidth = {'1x'};
            app.T5KpiValGrid.RowHeight = {20, '1x'};
            app.T5KpiValGrid.ColumnSpacing = 0;
            app.T5KpiValGrid.RowSpacing = 2;
            app.T5KpiValGrid.Padding = [10 6 10 6];
            app.T5KpiValGrid.BackgroundColor = [0.937 0.965 1];

            % Create T5KpiValTitle
            app.T5KpiValTitle = uilabel(app.T5KpiValGrid);
            app.T5KpiValTitle.HorizontalAlignment = 'left';
            app.T5KpiValTitle.FontName = 'Segoe UI';
            app.T5KpiValTitle.FontSize = 9.5;
            app.T5KpiValTitle.FontWeight = 'bold';
            app.T5KpiValTitle.FontColor = [0.278 0.333 0.412];
            app.T5KpiValTitle.Layout.Row = 1;
            app.T5KpiValTitle.Layout.Column = 1;
            app.T5KpiValTitle.Text = 'Giá trị tích phân I';

            % Create T5KpiValVal
            app.T5KpiValVal = uilabel(app.T5KpiValGrid);
            app.T5KpiValVal.FontName = 'Consolas';
            app.T5KpiValVal.FontSize = 13.5;
            app.T5KpiValVal.FontWeight = 'bold';
            app.T5KpiValVal.FontColor = [0.059 0.165 0.373];
            app.T5KpiValVal.Layout.Row = 2;
            app.T5KpiValVal.Layout.Column = 1;
            app.T5KpiValVal.Text = '—';

            % Create T5KpiExactPanel
            app.T5KpiExactPanel = uipanel(app.T5KpiGrid);
            app.T5KpiExactPanel.ForegroundColor = [0.796 0.835 0.882];
            app.T5KpiExactPanel.BorderType = 'line';
            app.T5KpiExactPanel.Title = '';
            app.T5KpiExactPanel.BackgroundColor = [0.937 0.965 1];
            app.T5KpiExactPanel.FontName = 'Segoe UI';
            app.T5KpiExactPanel.FontWeight = 'bold';
            app.T5KpiExactPanel.FontSize = 11;
            app.T5KpiExactPanel.Layout.Row = 1;
            app.T5KpiExactPanel.Layout.Column = 2;

            % Create T5KpiExactGrid
            app.T5KpiExactGrid = uigridlayout(app.T5KpiExactPanel);
            app.T5KpiExactGrid.ColumnWidth = {'1x'};
            app.T5KpiExactGrid.RowHeight = {20, '1x'};
            app.T5KpiExactGrid.ColumnSpacing = 0;
            app.T5KpiExactGrid.RowSpacing = 2;
            app.T5KpiExactGrid.Padding = [10 6 10 6];
            app.T5KpiExactGrid.BackgroundColor = [0.937 0.965 1];

            % Create T5KpiExactTitle
            app.T5KpiExactTitle = uilabel(app.T5KpiExactGrid);
            app.T5KpiExactTitle.HorizontalAlignment = 'left';
            app.T5KpiExactTitle.FontName = 'Segoe UI';
            app.T5KpiExactTitle.FontSize = 9.5;
            app.T5KpiExactTitle.FontWeight = 'bold';
            app.T5KpiExactTitle.FontColor = [0.278 0.333 0.412];
            app.T5KpiExactTitle.Layout.Row = 1;
            app.T5KpiExactTitle.Layout.Column = 1;
            app.T5KpiExactTitle.Text = 'Tham chiếu integral()';

            % Create T5KpiExactVal
            app.T5KpiExactVal = uilabel(app.T5KpiExactGrid);
            app.T5KpiExactVal.FontName = 'Consolas';
            app.T5KpiExactVal.FontSize = 13.5;
            app.T5KpiExactVal.FontWeight = 'bold';
            app.T5KpiExactVal.FontColor = [0.059 0.165 0.373];
            app.T5KpiExactVal.Layout.Row = 2;
            app.T5KpiExactVal.Layout.Column = 1;
            app.T5KpiExactVal.Text = '—';

            % Create T5KpiErrPanel
            app.T5KpiErrPanel = uipanel(app.T5KpiGrid);
            app.T5KpiErrPanel.ForegroundColor = [0.796 0.835 0.882];
            app.T5KpiErrPanel.BorderType = 'line';
            app.T5KpiErrPanel.Title = '';
            app.T5KpiErrPanel.BackgroundColor = [0.937 0.965 1];
            app.T5KpiErrPanel.FontName = 'Segoe UI';
            app.T5KpiErrPanel.FontWeight = 'bold';
            app.T5KpiErrPanel.FontSize = 11;
            app.T5KpiErrPanel.Layout.Row = 1;
            app.T5KpiErrPanel.Layout.Column = 3;

            % Create T5KpiErrGrid
            app.T5KpiErrGrid = uigridlayout(app.T5KpiErrPanel);
            app.T5KpiErrGrid.ColumnWidth = {'1x'};
            app.T5KpiErrGrid.RowHeight = {20, '1x'};
            app.T5KpiErrGrid.ColumnSpacing = 0;
            app.T5KpiErrGrid.RowSpacing = 2;
            app.T5KpiErrGrid.Padding = [10 6 10 6];
            app.T5KpiErrGrid.BackgroundColor = [0.937 0.965 1];

            % Create T5KpiErrTitle
            app.T5KpiErrTitle = uilabel(app.T5KpiErrGrid);
            app.T5KpiErrTitle.HorizontalAlignment = 'left';
            app.T5KpiErrTitle.FontName = 'Segoe UI';
            app.T5KpiErrTitle.FontSize = 9.5;
            app.T5KpiErrTitle.FontWeight = 'bold';
            app.T5KpiErrTitle.FontColor = [0.278 0.333 0.412];
            app.T5KpiErrTitle.Layout.Row = 1;
            app.T5KpiErrTitle.Layout.Column = 1;
            app.T5KpiErrTitle.Text = 'Sai số tuyệt đối & %';

            % Create T5KpiErrVal
            app.T5KpiErrVal = uilabel(app.T5KpiErrGrid);
            app.T5KpiErrVal.FontName = 'Consolas';
            app.T5KpiErrVal.FontSize = 13.5;
            app.T5KpiErrVal.FontWeight = 'bold';
            app.T5KpiErrVal.FontColor = [0.059 0.165 0.373];
            app.T5KpiErrVal.Layout.Row = 2;
            app.T5KpiErrVal.Layout.Column = 1;
            app.T5KpiErrVal.Text = '—';

            % Create T5NoteLbl
            app.T5NoteLbl = uilabel(app.T5RightGrid);
            app.T5NoteLbl.VerticalAlignment = 'top';
            app.T5NoteLbl.WordWrap = 'on';
            app.T5NoteLbl.FontName = 'Segoe UI';
            app.T5NoteLbl.FontSize = 10;
            app.T5NoteLbl.FontColor = [0.278 0.333 0.412];
            app.T5NoteLbl.Layout.Row = 2;
            app.T5NoteLbl.Layout.Column = 1;
            app.T5NoteLbl.Text = 'Đồ thị tô bóng miền diện tích tích phân và hiển thị lưới chia N đoạn.';

            % Create T5AxesPanel
            app.T5AxesPanel = uipanel(app.T5RightGrid);
            app.T5AxesPanel.ForegroundColor = [0.796 0.835 0.882];
            app.T5AxesPanel.BorderType = 'line';
            app.T5AxesPanel.Title = '';
            app.T5AxesPanel.BackgroundColor = [1 1 1];
            app.T5AxesPanel.FontName = 'Segoe UI';
            app.T5AxesPanel.FontWeight = 'bold';
            app.T5AxesPanel.FontSize = 11;
            app.T5AxesPanel.Layout.Row = 3;
            app.T5AxesPanel.Layout.Column = 1;

            % Create T5AxesGrid
            app.T5AxesGrid = uigridlayout(app.T5AxesPanel);
            app.T5AxesGrid.ColumnWidth = {'1x'};
            app.T5AxesGrid.RowHeight = {'1x'};
            app.T5AxesGrid.ColumnSpacing = 0;
            app.T5AxesGrid.RowSpacing = 0;
            app.T5AxesGrid.Padding = [4 4 4 4];
            app.T5AxesGrid.BackgroundColor = [1 1 1];

            % Create T5Axes
            app.T5Axes = uiaxes(app.T5AxesGrid);
            title(app.T5Axes, 'Miền diện tích tích phân xác định')
            xlabel(app.T5Axes, 'x')
            ylabel(app.T5Axes, 'f(x)')
            app.T5Axes.FontName = 'Segoe UI';
            app.T5Axes.FontSize = 10;
            app.T5Axes.Color = [1 1 1];
            app.T5Axes.XColor = [0.059 0.09 0.165];
            app.T5Axes.YColor = [0.059 0.09 0.165];
            app.T5Axes.GridColor = [0.58 0.639 0.722];
            app.T5Axes.Box = 'on';
            app.T5Axes.XGrid = 'on';
            app.T5Axes.YGrid = 'on';
            app.T5Axes.GridAlpha = 0.25;
            app.T5Axes.Layout.Row = 1;
            app.T5Axes.Layout.Column = 1;

            % Create T5Table
            app.T5Table = uitable(app.T5RightGrid);
            app.T5Table.ColumnName = {'Phương pháp', 'Giá trị I', 'Sai số', 'Sai số (%)', 'Ghi chú'};
            app.T5Table.ColumnWidth = {145, 92, 82, 72, '1x'};
            app.T5Table.RowName = {};
            app.T5Table.FontName = 'Segoe UI';
            app.T5Table.FontSize = 10;
            app.T5Table.ForegroundColor = [0.059 0.09 0.165];
            app.T5Table.BackgroundColor = [1 1 1; 0.973 0.98 0.988];
            app.T5Table.Layout.Row = 4;
            app.T5Table.Layout.Column = 1;

            % Create Tab6GioiThieu
            app.Tab6GioiThieu = uitab(app.TabGroup);
            app.Tab6GioiThieu.Title = '6. Giới thiệu nhóm';
            app.Tab6GioiThieu.BackgroundColor = [0.945 0.961 0.976];

            % Create T6Grid
            app.T6Grid = uigridlayout(app.Tab6GioiThieu);
            app.T6Grid.ColumnWidth = {'1x'};
            app.T6Grid.RowHeight = {102, 184, '1x'};
            app.T6Grid.ColumnSpacing = 12;
            app.T6Grid.RowSpacing = 12;
            app.T6Grid.Padding = [14 12 14 12];
            app.T6Grid.BackgroundColor = [0.945 0.961 0.976];

            % Create T6HeroPanel
            app.T6HeroPanel = uipanel(app.T6Grid);
            app.T6HeroPanel.ForegroundColor = [0.114 0.306 0.847];
            app.T6HeroPanel.BorderType = 'line';
            app.T6HeroPanel.Title = '';
            app.T6HeroPanel.BackgroundColor = [0.937 0.965 1];
            app.T6HeroPanel.FontName = 'Segoe UI';
            app.T6HeroPanel.FontWeight = 'bold';
            app.T6HeroPanel.FontSize = 11;
            app.T6HeroPanel.Layout.Row = 1;
            app.T6HeroPanel.Layout.Column = 1;

            % Create T6HeroGrid
            app.T6HeroGrid = uigridlayout(app.T6HeroPanel);
            app.T6HeroGrid.ColumnWidth = {'1x', 155};
            app.T6HeroGrid.RowHeight = {28, 30, 22};
            app.T6HeroGrid.ColumnSpacing = 12;
            app.T6HeroGrid.RowSpacing = 2;
            app.T6HeroGrid.Padding = [16 8 16 8];
            app.T6HeroGrid.BackgroundColor = [0.937 0.965 1];

            % Create T6HeroTitle
            app.T6HeroTitle = uilabel(app.T6HeroGrid);
            app.T6HeroTitle.HorizontalAlignment = 'left';
            app.T6HeroTitle.FontName = 'Segoe UI';
            app.T6HeroTitle.FontSize = 14.5;
            app.T6HeroTitle.FontWeight = 'bold';
            app.T6HeroTitle.FontColor = [0.059 0.165 0.373];
            app.T6HeroTitle.Layout.Row = 1;
            app.T6HeroTitle.Layout.Column = 1;
            app.T6HeroTitle.Text = 'ĐỒ ÁN THỰC HÀNH PHƯƠNG PHÁP TÍNH - ỨNG DỤNG MATLAB APP DESIGNER';

            % Create T6HeroSub
            app.T6HeroSub = uilabel(app.T6HeroGrid);
            app.T6HeroSub.HorizontalAlignment = 'left';
            app.T6HeroSub.FontName = 'Segoe UI';
            app.T6HeroSub.FontSize = 11;
            app.T6HeroSub.FontWeight = 'bold';
            app.T6HeroSub.FontColor = [0.118 0.227 0.541];
            app.T6HeroSub.Layout.Row = 2;
            app.T6HeroSub.Layout.Column = 1;
            app.T6HeroSub.Text = 'Trường Đại học Khoa học Tự nhiên - ĐHQG TP.HCM   |   Khoa Điện tử - Viễn thông   |   Lớp: 24DTV_DKD1';

            % Create T6HeroMeta
            app.T6HeroMeta = uilabel(app.T6HeroGrid);
            app.T6HeroMeta.HorizontalAlignment = 'left';
            app.T6HeroMeta.FontName = 'Segoe UI';
            app.T6HeroMeta.FontSize = 10.5;
            app.T6HeroMeta.FontWeight = 'normal';
            app.T6HeroMeta.FontColor = [0.278 0.333 0.412];
            app.T6HeroMeta.Layout.Row = 3;
            app.T6HeroMeta.Layout.Column = 1;
            app.T6HeroMeta.Text = 'Giảng viên hướng dẫn: Huỳnh Quốc Thịnh   ·   Hạn nộp: 26/12/2026   ·   GitHub: github.com/hoangkimphattai/DoAn-TH-PhuongPhapTinh-MATLAB';

            % Create T6GithubBtn
            app.T6GithubBtn = uibutton(app.T6HeroGrid, 'push');
            app.T6GithubBtn.ButtonPushedFcn = createCallbackFcn(app, @T6GithubPushed, true);
            app.T6GithubBtn.BackgroundColor = [0.114 0.306 0.847];
            app.T6GithubBtn.FontName = 'Segoe UI';
            app.T6GithubBtn.FontSize = 11;
            app.T6GithubBtn.FontWeight = 'bold';
            app.T6GithubBtn.FontColor = [1 1 1];
            app.T6GithubBtn.Layout.Row = 2;
            app.T6GithubBtn.Layout.Column = 2;
            app.T6GithubBtn.Text = 'Mở kho GitHub';

            % Create T6MembersGrid
            app.T6MembersGrid = uigridlayout(app.T6Grid);
            app.T6MembersGrid.ColumnWidth = {'1x', '1x', '1x'};
            app.T6MembersGrid.RowHeight = {'1x'};
            app.T6MembersGrid.ColumnSpacing = 12;
            app.T6MembersGrid.RowSpacing = 0;
            app.T6MembersGrid.Padding = [0 0 0 0];
            app.T6MembersGrid.BackgroundColor = [0.945 0.961 0.976];
            app.T6MembersGrid.Layout.Row = 2;
            app.T6MembersGrid.Layout.Column = 1;

            % Create T6Mem1Panel
            app.T6Mem1Panel = uipanel(app.T6MembersGrid);
            app.T6Mem1Panel.ForegroundColor = [0.114 0.306 0.847];
            app.T6Mem1Panel.BorderType = 'line';
            app.T6Mem1Panel.Title = '';
            app.T6Mem1Panel.BackgroundColor = [1 1 1];
            app.T6Mem1Panel.FontName = 'Segoe UI';
            app.T6Mem1Panel.FontWeight = 'bold';
            app.T6Mem1Panel.FontSize = 11;
            app.T6Mem1Panel.Layout.Row = 1;
            app.T6Mem1Panel.Layout.Column = 1;

            % Create T6Mem1Grid
            app.T6Mem1Grid = uigridlayout(app.T6Mem1Panel);
            app.T6Mem1Grid.ColumnWidth = {'1x'};
            app.T6Mem1Grid.RowHeight = {26, 20, 20, '1x'};
            app.T6Mem1Grid.ColumnSpacing = 0;
            app.T6Mem1Grid.RowSpacing = 4;
            app.T6Mem1Grid.Padding = [12 10 12 10];
            app.T6Mem1Grid.BackgroundColor = [1 1 1];

            % Create T6Mem1Name
            app.T6Mem1Name = uilabel(app.T6Mem1Grid);
            app.T6Mem1Name.HorizontalAlignment = 'left';
            app.T6Mem1Name.FontName = 'Segoe UI';
            app.T6Mem1Name.FontSize = 12.5;
            app.T6Mem1Name.FontWeight = 'bold';
            app.T6Mem1Name.FontColor = [0.114 0.306 0.847];
            app.T6Mem1Name.Layout.Row = 1;
            app.T6Mem1Name.Layout.Column = 1;
            app.T6Mem1Name.Text = 'HOÀNG KIM PHÁT TÀI';

            % Create T6Mem1Role
            app.T6Mem1Role = uilabel(app.T6Mem1Grid);
            app.T6Mem1Role.HorizontalAlignment = 'left';
            app.T6Mem1Role.FontName = 'Segoe UI';
            app.T6Mem1Role.FontSize = 10.5;
            app.T6Mem1Role.FontWeight = 'bold';
            app.T6Mem1Role.FontColor = [0.059 0.09 0.165];
            app.T6Mem1Role.Layout.Row = 2;
            app.T6Mem1Role.Layout.Column = 1;
            app.T6Mem1Role.Text = 'MSSV: 24207039  ·  Nhóm trưởng';

            % Create T6Mem1Gh
            app.T6Mem1Gh = uilabel(app.T6Mem1Grid);
            app.T6Mem1Gh.HorizontalAlignment = 'left';
            app.T6Mem1Gh.FontName = 'Segoe UI';
            app.T6Mem1Gh.FontSize = 9.5;
            app.T6Mem1Gh.FontWeight = 'normal';
            app.T6Mem1Gh.FontColor = [0.118 0.227 0.541];
            app.T6Mem1Gh.Layout.Row = 3;
            app.T6Mem1Gh.Layout.Column = 1;
            app.T6Mem1Gh.Text = 'GitHub: @hoangkimphattai (Owner)';

            % Create T6Mem1Duty
            app.T6Mem1Duty = uilabel(app.T6Mem1Grid);
            app.T6Mem1Duty.VerticalAlignment = 'top';
            app.T6Mem1Duty.WordWrap = 'on';
            app.T6Mem1Duty.FontName = 'Segoe UI';
            app.T6Mem1Duty.FontSize = 10;
            app.T6Mem1Duty.FontColor = [0.278 0.333 0.412];
            app.T6Mem1Duty.Layout.Row = 4;
            app.T6Mem1Duty.Layout.Column = 1;
            app.T6Mem1Duty.Text = 'Kiến trúc tổng thể & hệ thống UI .mlapp, quản trị Git/GitHub, Tab 1 (Tìm nghiệm) & Tab 6, kiểm thử tích hợp & hoàn thiện báo cáo.';

            % Create T6Mem2Panel
            app.T6Mem2Panel = uipanel(app.T6MembersGrid);
            app.T6Mem2Panel.ForegroundColor = [0.059 0.165 0.373];
            app.T6Mem2Panel.BorderType = 'line';
            app.T6Mem2Panel.Title = '';
            app.T6Mem2Panel.BackgroundColor = [1 1 1];
            app.T6Mem2Panel.FontName = 'Segoe UI';
            app.T6Mem2Panel.FontWeight = 'bold';
            app.T6Mem2Panel.FontSize = 11;
            app.T6Mem2Panel.Layout.Row = 1;
            app.T6Mem2Panel.Layout.Column = 2;

            % Create T6Mem2Grid
            app.T6Mem2Grid = uigridlayout(app.T6Mem2Panel);
            app.T6Mem2Grid.ColumnWidth = {'1x'};
            app.T6Mem2Grid.RowHeight = {26, 20, 20, '1x'};
            app.T6Mem2Grid.ColumnSpacing = 0;
            app.T6Mem2Grid.RowSpacing = 4;
            app.T6Mem2Grid.Padding = [12 10 12 10];
            app.T6Mem2Grid.BackgroundColor = [1 1 1];

            % Create T6Mem2Name
            app.T6Mem2Name = uilabel(app.T6Mem2Grid);
            app.T6Mem2Name.HorizontalAlignment = 'left';
            app.T6Mem2Name.FontName = 'Segoe UI';
            app.T6Mem2Name.FontSize = 12.5;
            app.T6Mem2Name.FontWeight = 'bold';
            app.T6Mem2Name.FontColor = [0.059 0.165 0.373];
            app.T6Mem2Name.Layout.Row = 1;
            app.T6Mem2Name.Layout.Column = 1;
            app.T6Mem2Name.Text = 'VÕ MINH HUY';

            % Create T6Mem2Role
            app.T6Mem2Role = uilabel(app.T6Mem2Grid);
            app.T6Mem2Role.HorizontalAlignment = 'left';
            app.T6Mem2Role.FontName = 'Segoe UI';
            app.T6Mem2Role.FontSize = 10.5;
            app.T6Mem2Role.FontWeight = 'bold';
            app.T6Mem2Role.FontColor = [0.059 0.09 0.165];
            app.T6Mem2Role.Layout.Row = 2;
            app.T6Mem2Role.Layout.Column = 1;
            app.T6Mem2Role.Text = 'MSSV: 24207017  ·  Thành viên';

            % Create T6Mem2Gh
            app.T6Mem2Gh = uilabel(app.T6Mem2Grid);
            app.T6Mem2Gh.HorizontalAlignment = 'left';
            app.T6Mem2Gh.FontName = 'Segoe UI';
            app.T6Mem2Gh.FontSize = 9.5;
            app.T6Mem2Gh.FontWeight = 'normal';
            app.T6Mem2Gh.FontColor = [0.118 0.227 0.541];
            app.T6Mem2Gh.Layout.Row = 3;
            app.T6Mem2Gh.Layout.Column = 1;
            app.T6Mem2Gh.Text = 'GitHub: @vominhhuy3406-del (Collaborator)';

            % Create T6Mem2Duty
            app.T6Mem2Duty = uilabel(app.T6Mem2Grid);
            app.T6Mem2Duty.VerticalAlignment = 'top';
            app.T6Mem2Duty.WordWrap = 'on';
            app.T6Mem2Duty.FontName = 'Segoe UI';
            app.T6Mem2Duty.FontSize = 10;
            app.T6Mem2Duty.FontColor = [0.278 0.333 0.412];
            app.T6Mem2Duty.Layout.Row = 4;
            app.T6Mem2Duty.Layout.Column = 1;
            app.T6Mem2Duty.Text = 'Thuật toán, lưu đồ, bộ test case và nội dung báo cáo cho Tab 2 (Nội suy Newton/Lagrange) và Tab 3 (Hồi quy 5 mô hình).';

            % Create T6Mem3Panel
            app.T6Mem3Panel = uipanel(app.T6MembersGrid);
            app.T6Mem3Panel.ForegroundColor = [0.059 0.165 0.373];
            app.T6Mem3Panel.BorderType = 'line';
            app.T6Mem3Panel.Title = '';
            app.T6Mem3Panel.BackgroundColor = [1 1 1];
            app.T6Mem3Panel.FontName = 'Segoe UI';
            app.T6Mem3Panel.FontWeight = 'bold';
            app.T6Mem3Panel.FontSize = 11;
            app.T6Mem3Panel.Layout.Row = 1;
            app.T6Mem3Panel.Layout.Column = 3;

            % Create T6Mem3Grid
            app.T6Mem3Grid = uigridlayout(app.T6Mem3Panel);
            app.T6Mem3Grid.ColumnWidth = {'1x'};
            app.T6Mem3Grid.RowHeight = {26, 20, 20, '1x'};
            app.T6Mem3Grid.ColumnSpacing = 0;
            app.T6Mem3Grid.RowSpacing = 4;
            app.T6Mem3Grid.Padding = [12 10 12 10];
            app.T6Mem3Grid.BackgroundColor = [1 1 1];

            % Create T6Mem3Name
            app.T6Mem3Name = uilabel(app.T6Mem3Grid);
            app.T6Mem3Name.HorizontalAlignment = 'left';
            app.T6Mem3Name.FontName = 'Segoe UI';
            app.T6Mem3Name.FontSize = 12.5;
            app.T6Mem3Name.FontWeight = 'bold';
            app.T6Mem3Name.FontColor = [0.059 0.165 0.373];
            app.T6Mem3Name.Layout.Row = 1;
            app.T6Mem3Name.Layout.Column = 1;
            app.T6Mem3Name.Text = 'LÊ TRUNG HƯNG';

            % Create T6Mem3Role
            app.T6Mem3Role = uilabel(app.T6Mem3Grid);
            app.T6Mem3Role.HorizontalAlignment = 'left';
            app.T6Mem3Role.FontName = 'Segoe UI';
            app.T6Mem3Role.FontSize = 10.5;
            app.T6Mem3Role.FontWeight = 'bold';
            app.T6Mem3Role.FontColor = [0.059 0.09 0.165];
            app.T6Mem3Role.Layout.Row = 2;
            app.T6Mem3Role.Layout.Column = 1;
            app.T6Mem3Role.Text = 'MSSV: 24207053  ·  Thành viên';

            % Create T6Mem3Gh
            app.T6Mem3Gh = uilabel(app.T6Mem3Grid);
            app.T6Mem3Gh.HorizontalAlignment = 'left';
            app.T6Mem3Gh.FontName = 'Segoe UI';
            app.T6Mem3Gh.FontSize = 9.5;
            app.T6Mem3Gh.FontWeight = 'normal';
            app.T6Mem3Gh.FontColor = [0.118 0.227 0.541];
            app.T6Mem3Gh.Layout.Row = 3;
            app.T6Mem3Gh.Layout.Column = 1;
            app.T6Mem3Gh.Text = 'GitHub: @lehung19 (Collaborator)';

            % Create T6Mem3Duty
            app.T6Mem3Duty = uilabel(app.T6Mem3Grid);
            app.T6Mem3Duty.VerticalAlignment = 'top';
            app.T6Mem3Duty.WordWrap = 'on';
            app.T6Mem3Duty.FontName = 'Segoe UI';
            app.T6Mem3Duty.FontSize = 10;
            app.T6Mem3Duty.FontColor = [0.278 0.333 0.412];
            app.T6Mem3Duty.Layout.Row = 4;
            app.T6Mem3Duty.Layout.Column = 1;
            app.T6Mem3Duty.Text = 'Thuật toán, lưu đồ, bộ test case và nội dung báo cáo cho Tab 4 (Đạo hàm số) và Tab 5 (Tích phân số), phân tích hạn chế & đề xuất.';

            % Create T6SummaryPanel
            app.T6SummaryPanel = uipanel(app.T6Grid);
            app.T6SummaryPanel.ForegroundColor = [0.059 0.165 0.373];
            app.T6SummaryPanel.BorderType = 'line';
            app.T6SummaryPanel.Title = 'Tổng quan Kiến trúc Mô-đun & Đáp ứng 25 Tiêu chí Rubric + Điểm cộng';
            app.T6SummaryPanel.BackgroundColor = [1 1 1];
            app.T6SummaryPanel.FontName = 'Segoe UI';
            app.T6SummaryPanel.FontWeight = 'bold';
            app.T6SummaryPanel.FontSize = 11;
            app.T6SummaryPanel.Layout.Row = 3;
            app.T6SummaryPanel.Layout.Column = 1;

            % Create T6SummaryGrid
            app.T6SummaryGrid = uigridlayout(app.T6SummaryPanel);
            app.T6SummaryGrid.ColumnWidth = {'1x'};
            app.T6SummaryGrid.RowHeight = {'1x'};
            app.T6SummaryGrid.ColumnSpacing = 0;
            app.T6SummaryGrid.RowSpacing = 0;
            app.T6SummaryGrid.Padding = [8 8 8 8];
            app.T6SummaryGrid.BackgroundColor = [1 1 1];

            % Create T6FeatureTable
            app.T6FeatureTable = uitable(app.T6SummaryGrid);
            app.T6FeatureTable.ColumnName = {'Phân hệ', 'Phương pháp cốt lõi (Rubric)', 'Tính năng mở rộng (Điểm cộng)', 'Thư mục hàm độc lập'};
            app.T6FeatureTable.ColumnWidth = {130, '2x', '2x', 180};
            app.T6FeatureTable.RowName = {};
            app.T6FeatureTable.FontName = 'Segoe UI';
            app.T6FeatureTable.FontSize = 10;
            app.T6FeatureTable.ForegroundColor = [0.059 0.09 0.165];
            app.T6FeatureTable.BackgroundColor = [1 1 1; 0.973 0.98 0.988];
            app.T6FeatureTable.Layout.Row = 1;
            app.T6FeatureTable.Layout.Column = 1;

            % Show the figure after all components are created
            app.UIFigure.Visible = 'on';
        end
    end

    % App creation and deletion
    methods (Access = public)

        % Construct app
        function app = DoAnPPT

            % Create UIFigure and components
            createComponents(app)

            % Register the app with App Designer
            registerApp(app, app.UIFigure)

            % Execute the startup function
            runStartupFcn(app, @startupFcn)

            if nargout == 0
                clear app
            end
        end

        % Code that executes before app deletion
        function delete(app)

            % Delete UIFigure when app is deleted
            delete(app.UIFigure)
        end
    end
end