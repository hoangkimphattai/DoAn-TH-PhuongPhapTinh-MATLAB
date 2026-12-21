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
        T1PresetLbl       matlab.ui.control.Label
        T1PresetDD        matlab.ui.control.DropDown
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
        T1PlotModeLbl     matlab.ui.control.Label
        T1PlotModeDD      matlab.ui.control.DropDown
        T1CalcBtn         matlab.ui.control.Button
        T1CompareBtn      matlab.ui.control.Button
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
        T1StatusGrid      matlab.ui.container.GridLayout
        T1NoteLbl         matlab.ui.control.Label
        T1ExportPngBtn    matlab.ui.control.Button
        T1ExportCsvBtn    matlab.ui.control.Button
        T1CopyBtn         matlab.ui.control.Button
        T1AxesPanel       matlab.ui.container.Panel
        T1AxesGrid        matlab.ui.container.GridLayout
        T1Axes            matlab.ui.control.UIAxes
        T1Table           matlab.ui.control.Table
        Tab2NoiSuy        matlab.ui.container.Tab
        T2Grid            matlab.ui.container.GridLayout
        T2InputPanel      matlab.ui.container.Panel
        T2InputGrid       matlab.ui.container.GridLayout
        T2PresetLbl       matlab.ui.control.Label
        T2PresetDD        matlab.ui.control.DropDown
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
        T2ToolGrid        matlab.ui.container.GridLayout
        T2ImportBtn       matlab.ui.control.Button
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
        T2StatusGrid      matlab.ui.container.GridLayout
        T2NoteLbl         matlab.ui.control.Label
        T2ExportPngBtn    matlab.ui.control.Button
        T2ExportCsvBtn    matlab.ui.control.Button
        T2CopyBtn         matlab.ui.control.Button
        T2AxesPanel       matlab.ui.container.Panel
        T2AxesGrid        matlab.ui.container.GridLayout
        T2Axes            matlab.ui.control.UIAxes
        T2Table           matlab.ui.control.Table
        Tab3HoiQuy        matlab.ui.container.Tab
        T3Grid            matlab.ui.container.GridLayout
        T3InputPanel      matlab.ui.container.Panel
        T3InputGrid       matlab.ui.container.GridLayout
        T3PresetLbl       matlab.ui.control.Label
        T3PresetDD        matlab.ui.control.DropDown
        T3XLbl            matlab.ui.control.Label
        T3XEdit           matlab.ui.control.TextArea
        T3YLbl            matlab.ui.control.Label
        T3YEdit           matlab.ui.control.TextArea
        T3XqLbl           matlab.ui.control.Label
        T3XqEdit          matlab.ui.control.NumericEditField
        T3MethodLbl       matlab.ui.control.Label
        T3MethodDD        matlab.ui.control.DropDown
        T3DegLbl          matlab.ui.control.Label
        T3DegEdit         matlab.ui.control.NumericEditField
        T3CalcBtn         matlab.ui.control.Button
        T3CompareBtn      matlab.ui.control.Button
        T3ToolGrid        matlab.ui.container.GridLayout
        T3ImportBtn       matlab.ui.control.Button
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
        T3StatusGrid      matlab.ui.container.GridLayout
        T3NoteLbl         matlab.ui.control.Label
        T3ExportPngBtn    matlab.ui.control.Button
        T3ExportCsvBtn    matlab.ui.control.Button
        T3CopyBtn         matlab.ui.control.Button
        T3AxesPanel       matlab.ui.container.Panel
        T3AxesGrid        matlab.ui.container.GridLayout
        T3Axes            matlab.ui.control.UIAxes
        T3Table           matlab.ui.control.Table
        Tab4DaoHam        matlab.ui.container.Tab
        T4Grid            matlab.ui.container.GridLayout
        T4InputPanel      matlab.ui.container.Panel
        T4InputGrid       matlab.ui.container.GridLayout
        T4PresetLbl       matlab.ui.control.Label
        T4PresetDD        matlab.ui.control.DropDown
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
        T4CompareBtn      matlab.ui.control.Button
        T4ToolGrid        matlab.ui.container.GridLayout
        T4ImportBtn       matlab.ui.control.Button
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
        T4StatusGrid      matlab.ui.container.GridLayout
        T4NoteLbl         matlab.ui.control.Label
        T4ExportPngBtn    matlab.ui.control.Button
        T4ExportCsvBtn    matlab.ui.control.Button
        T4CopyBtn         matlab.ui.control.Button
        T4AxesPanel       matlab.ui.container.Panel
        T4AxesGrid        matlab.ui.container.GridLayout
        T4Axes            matlab.ui.control.UIAxes
        T4Table           matlab.ui.control.Table
        Tab5TichPhan      matlab.ui.container.Tab
        T5Grid            matlab.ui.container.GridLayout
        T5InputPanel      matlab.ui.container.Panel
        T5InputGrid       matlab.ui.container.GridLayout
        T5PresetLbl       matlab.ui.control.Label
        T5PresetDD        matlab.ui.control.DropDown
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
        T5GaussLbl        matlab.ui.control.Label
        T5GaussPtsDD      matlab.ui.control.DropDown
        T5CalcBtn         matlab.ui.control.Button
        T5CompareBtn      matlab.ui.control.Button
        T5ToolGrid        matlab.ui.container.GridLayout
        T5ImportBtn       matlab.ui.control.Button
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
        T5StatusGrid      matlab.ui.container.GridLayout
        T5NoteLbl         matlab.ui.control.Label
        T5ExportPngBtn    matlab.ui.control.Button
        T5ExportCsvBtn    matlab.ui.control.Button
        T5CopyBtn         matlab.ui.control.Button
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
            app.SilentAlerts = false;
            app.LastT1 = struct();
            app.LastSummary = struct('t1', '', 't2', '', 't3', '', 't4', '', 't5', '');
            updateT1Controls(app);
            updateT4Controls(app);
            updateT5Controls(app);
            populateAboutTable(app);
        end

        % Callback function: UIFigureKeyPress
        function UIFigureKeyPress(app, event)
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
        end

        % Callback function: T1PresetChanged
        function T1PresetChanged(app, event)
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
        end

        % Callback function: T1MethodChanged
        function T1MethodChanged(app, event)
            updateT1Controls(app);
        end

        % Callback function: T1AutoPhiChanged
        function T1AutoPhiChanged(app, event)
            updateT1Controls(app);
        end

        % Callback function: T1PlotModeChanged
        function T1PlotModeChanged(app, event)
            if ~isempty(app.LastT1) && isfield(app.LastT1, 'fx')
                renderT1Axes(app);
            end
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
        end

        % Callback function: T1ClearPushed
        function T1ClearPushed(app, event)
            app.T1KpiRootVal.Text = '—';
            app.T1KpiIterVal.Text = '—';
            app.T1KpiErrVal.Text  = '—';
            app.T1Table.Data = {};
            app.LastT1 = struct();
            app.LastSummary.t1 = '';
            cla(app.T1Axes, 'reset');
            styleAxes(app, app.T1Axes, 'Đồ thị hàm số f(x) và vị trí nghiệm', 'x', 'f(x)');
            setNote(app, app.T1NoteLbl, 'Đã xóa kết quả Tab 1.', 'normal');
        end

        % Callback function: T1ExportPngPushed
        function T1ExportPngPushed(app, event)
            exportAxesPng(app, app.T1Axes, 'tab1_tim_nghiem.png', app.T1NoteLbl);
        end

        % Callback function: T1ExportCsvPushed
        function T1ExportCsvPushed(app, event)
            exportTableDataCsv(app, app.T1Table, 'tab1_tim_nghiem.csv', app.T1NoteLbl);
        end

        % Callback function: T1CopyPushed
        function T1CopyPushed(app, event)
            copySummaryText(app, 't1', app.T1NoteLbl);
        end

        % Callback function: T2PresetChanged
        function T2PresetChanged(app, event)
            switch app.T2PresetDD.Value
                case 'Lab5: Bảng sin(x) (4 mốc)'
                    app.T2XEdit.Value = {'0.1, 0.2, 0.3, 0.4'};
                    app.T2YEdit.Value = {'0.09983, 0.19867, 0.29552, 0.38942'};
                    app.T2XqEdit.Value = 0.14;
                    app.T2MethodDD.Value = 'Nội suy Newton';
                    msg = 'Lab5: bảng sin(x) tại x* = 0.14.';
                case 'Đa thức bậc 3 lưới không đều'
                    app.T2XEdit.Value = {'-1, 0, 2, 3'};
                    app.T2YEdit.Value = {'-11, -5, 1, 25'};
                    app.T2XqEdit.Value = 1.5;
                    app.T2MethodDD.Value = 'Nội suy Lagrange';
                    msg = 'Đa thức chính xác 2x³ - 3x² + x - 5 trên lưới không đều tại x* = 1.5.';
                case 'Hàm mũ e^x (5 mốc)'
                    app.T2XEdit.Value = {'0, 1, 2.5, 4, 5'};
                    app.T2YEdit.Value = {'1.0, 2.718, 12.182, 54.598, 148.413'};
                    app.T2XqEdit.Value = 3.0;
                    app.T2MethodDD.Value = 'Nội suy Newton';
                    msg = 'Dữ liệu e^x trên 5 mốc không đều tại x* = 3.0.';
                otherwise
                    xr = linspace(-1, 1, 11);
                    yr = 1 ./ (1 + 25 .* xr.^2);
                    app.T2XEdit.Value = {fmtVectorText(app, xr)};
                    app.T2YEdit.Value = {fmtVectorText(app, yr)};
                    app.T2XqEdit.Value = 0.85;
                    app.T2MethodDD.Value = 'Spline bậc 3 tự nhiên';
                    msg = 'Hiện tượng Runge f(x) = 1/(1+25x²) trên 11 mốc [-1, 1] tại x* = 0.85 (hãy nhấn So sánh 3 PP!).';
            end
            setNote(app, app.T2NoteLbl, ['Đã nạp ví dụ: ' msg], 'normal');
        end

        % Callback function: T2CalcPushed
        function T2CalcPushed(app, event)
            try
                x = parseNumericVector(joinText(app, app.T2XEdit.Value), 'x');
                y = parseNumericVector(joinText(app, app.T2YEdit.Value), 'y');
                xq = app.T2XqEdit.Value;
                method = app.T2MethodDD.Value;

                if strcmp(method, 'Spline bậc 3 tự nhiên')
                    [yVal, sInfo] = SplineBacBa(x, y, xq);
                    diffSN = NaN;
                    try
                        yN = NewtonInterpolation(x, y, xq);
                        diffSN = abs(yVal - yN);
                    catch
                    end

                    app.T2KpiValTitle.Text  = 'Giá trị Spline S(x*)';
                    app.T2KpiDegTitle.Text  = 'Số đoạn Spline';
                    app.T2KpiDiffTitle.Text = 'Chênh lệch vs Newton';
                    app.T2KpiValVal.Text    = sprintf('%.8f', yVal);
                    app.T2KpiDegVal.Text    = sprintf('%d đoạn (%d mốc)', sInfo.nSegments, numel(x));
                    app.T2KpiDiffVal.Text   = fmtFinite(app, diffSN, '%.2e', '—');
                    app.T2PolyArea.Value    = sInfo.segmentEqs;

                    if sInfo.isExtrapolation
                        setNote(app, app.T2NoteLbl, sInfo.warningMsg, 'warn');
                    else
                        setNote(app, app.T2NoteLbl, [sInfo.note sprintf(' S(%.5g) = %.8f.', xq, yVal)], 'ok');
                    end

                    nSeg = sInfo.nSegments;
                    tblCell = cell(nSeg, 6);
                    for i = 1:nSeg
                        tblCell{i, 1} = sprintf('%d', i);
                        tblCell{i, 2} = sprintf('[%.4g, %.4g]', sInfo.xNodes(i), sInfo.xNodes(i + 1));
                        tblCell{i, 3} = sprintf('%.6g', sInfo.coeffs(i, 1));
                        tblCell{i, 4} = sprintf('%.6g', sInfo.coeffs(i, 2));
                        tblCell{i, 5} = sprintf('%.6g', sInfo.coeffs(i, 3));
                        tblCell{i, 6} = sprintf('%.6g', sInfo.coeffs(i, 4));
                    end
                    app.T2Table = setTableSchema(app, app.T2Table, tblCell, ...
                        {'Đoạn i', 'Khoảng x', 'a_i', 'b_i', 'c_i', 'd_i'}, ...
                        {56, 128, '1x', '1x', '1x', '1x'});

                    ax = app.T2Axes;
                    cla(ax, 'reset');
                    hold(ax, 'on');
                    xLo = min([x(:); xq]);
                    xHi = max([x(:); xq]);
                    pad = max(0.06 * (xHi - xLo), 0.08);
                    xFine = linspace(xLo - pad, xHi + pad, 350);
                    yFine = sInfo.evalFcn(xFine);
                    plot(ax, xFine, yFine, '-', 'Color', [0.863 0.149 0.149], 'LineWidth', 2.2, 'DisplayName', 'Spline bậc 3 tự nhiên S(x)');
                    plot(ax, x, y, 'o', 'Color', [0.059 0.165 0.373], 'MarkerFaceColor', [0.961 0.620 0.043], 'MarkerSize', 7, 'DisplayName', 'Mốc dữ liệu (x_i, y_i)');
                    plot(ax, xq, yVal, 'p', 'Color', [0.114 0.306 0.847], 'MarkerFaceColor', [0.114 0.306 0.847], 'MarkerSize', 11, 'DisplayName', sprintf('S(%.5g) = %.6g', xq, yVal));
                    hold(ax, 'off');
                    legend(ax, 'Location', 'best', 'FontName', 'Segoe UI', 'FontSize', 8.5, 'Interpreter', 'none');
                    styleAxes(app, ax, sprintf('Spline bậc 3 tự nhiên (%d đoạn, trơn C²)', nSeg), 'x', 'y');
                    app.LastSummary.t2 = sprintf('[Nội suy - Spline bậc 3] %d mốc (%d đoạn), x* = %.6g => S(x*) = %.10f (|S - P_N| = %s)', ...
                        numel(x), nSeg, xq, yVal, fmtFinite(app, diffSN, '%.2e', 'N/A'));
                    return;
                end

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

                app.T2KpiValTitle.Text  = 'Giá trị nội suy P(x*)';
                app.T2KpiDegTitle.Text  = 'Bậc đa thức n';
                app.T2KpiDiffTitle.Text = 'Chênh lệch |P_N - P_L|';
                app.T2KpiValVal.Text    = sprintf('%.8f', yVal);
                app.T2KpiDegVal.Text    = sprintf('Bậc %d (%d mốc)', numel(x) - 1, numel(x));
                app.T2KpiDiffVal.Text   = sprintf('%.2e', diffVal);

                if xq < min(x) || xq > max(x)
                    setNote(app, app.T2NoteLbl, sprintf('Cảnh báo ngoại suy: x* = %.6g nằm ngoài [%.5g, %.5g], đa thức bậc cao có thể dao động mạnh.', xq, min(x), max(x)), 'warn');
                else
                    setNote(app, app.T2NoteLbl, sprintf('Nội suy %s thành công (thuần số, khớp đa thức với độ lệch %.2e).', method, diffVal), 'ok');
                end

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
                app.T2Table = setTableSchema(app, app.T2Table, tblCell, colNames, repmat({'1x'}, 1, n + 1));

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
                legend(ax, 'Location', 'best', 'FontName', 'Segoe UI', 'FontSize', 8.5, 'Interpreter', 'none');
                styleAxes(app, ax, sprintf('Đường cong %s (bậc %d)', method, numel(x) - 1), 'x', 'y');
                app.LastSummary.t2 = sprintf('[%s] %d mốc (bậc %d), x* = %.6g => P(x*) = %.10f | %s', ...
                    method, numel(x), numel(x) - 1, xq, yVal, polyStr);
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
                [yS, sInfo] = SplineBacBa(x, y, xq);
                [cL, sL] = LagrangePoly(x, y);
                [cN, sN, nStr] = NewtonPoly(x, y);
                valDiffNL = abs(yN - yL);
                valDiffSN = abs(yS - yN);

                app.T2KpiValTitle.Text  = 'Giá trị Spline / Newton';
                app.T2KpiDegTitle.Text  = 'Bậc đa thức / Đoạn';
                app.T2KpiDiffTitle.Text = 'Độ lệch |S - P_N|';
                app.T2KpiValVal.Text    = sprintf('%.6f / %.6f', yS, yN);
                app.T2KpiDegVal.Text    = sprintf('Bậc %d / %d đoạn', numel(x) - 1, sInfo.nSegments);
                app.T2KpiDiffVal.Text   = sprintf('%.2e', valDiffSN);
                app.T2PolyArea.Value    = {['Đa thức rút gọn: ' sN], '', ['Dạng Newton: ' nStr], '', sInfo.note};

                app.T2Table = setTableSchema(app, app.T2Table, { ...
                    'Nội suy Newton',        sprintf('%.10f', yN), '0',                    sN; ...
                    'Nội suy Lagrange',      sprintf('%.10f', yL), sprintf('%.2e', valDiffNL), sL; ...
                    'Spline bậc 3 tự nhiên', sprintf('%.10f', yS), sprintf('%.2e', valDiffSN), sInfo.note}, ...
                    {'Phương pháp', 'Giá trị tại x*', 'Chênh lệch', 'Biểu diễn / Ghi chú'}, ...
                    {148, 108, 96, '1x'});

                setNote(app, app.T2NoteLbl, sprintf('Đối chiếu 3 PP xong: |P_N - P_L| = %.2e; |S(x*) - P_N(x*)| = %.2e.', valDiffNL, valDiffSN), 'ok');

                ax = app.T2Axes;
                cla(ax, 'reset');
                hold(ax, 'on');
                xFine = linspace(min([x(:); xq]), max([x(:); xq]), 360);
                plot(ax, xFine, polyval(cN, xFine), '-', 'Color', [0.114 0.306 0.847], 'LineWidth', 2.2, 'DisplayName', 'Đa thức Newton');
                plot(ax, xFine, polyval(cL, xFine), '--', 'Color', [0.020 0.588 0.412], 'LineWidth', 1.7, 'DisplayName', 'Đa thức Lagrange');
                plot(ax, xFine, sInfo.evalFcn(xFine), '-', 'Color', [0.863 0.149 0.149], 'LineWidth', 2.2, 'DisplayName', 'Spline bậc 3 tự nhiên');
                plot(ax, x, y, 'o', 'Color', [0.059 0.165 0.373], 'MarkerFaceColor', [0.961 0.620 0.043], 'MarkerSize', 6.5, 'DisplayName', 'Mốc dữ liệu');
                plot(ax, xq, yS, 'p', 'Color', [0.725 0.110 0.110], 'MarkerFaceColor', [0.863 0.149 0.149], 'MarkerSize', 10, 'DisplayName', sprintf('S(%.5g) = %.5g', xq, yS));
                hold(ax, 'off');
                legend(ax, 'Location', 'best', 'FontName', 'Segoe UI', 'FontSize', 8.5, 'Interpreter', 'none');
                styleAxes(app, ax, 'So sánh đa thức Newton, Lagrange và Spline bậc 3 tự nhiên', 'x', 'y');
                app.LastSummary.t2 = sprintf('[So sánh 3 PP nội suy] %d mốc, x* = %.6g => Newton = %.8f, Lagrange = %.8f, Spline = %.8f', ...
                    numel(x), xq, yN, yL, yS);
            catch ME
                showErr(app, 'Lỗi so sánh nội suy', ME.message, app.T2NoteLbl);
            end
        end

        % Callback function: T2ImportPushed
        function T2ImportPushed(app, event)
            importXYFromFile(app, app.T2XEdit, app.T2YEdit, app.T2NoteLbl);
        end

        % Callback function: T2ClearPushed
        function T2ClearPushed(app, event)
            app.T2KpiValTitle.Text  = 'Giá trị nội suy P(x*)';
            app.T2KpiDegTitle.Text  = 'Bậc đa thức n';
            app.T2KpiDiffTitle.Text = 'Chênh lệch |P_N - P_L|';
            app.T2KpiValVal.Text    = '—';
            app.T2KpiDegVal.Text    = '—';
            app.T2KpiDiffVal.Text   = '—';
            app.T2PolyArea.Value    = {'Chưa tính nội suy.'};
            app.T2Table.Data = {};
            app.LastSummary.t2 = '';
            cla(app.T2Axes, 'reset');
            styleAxes(app, app.T2Axes, 'Đường cong nội suy P(x) và các mốc dữ liệu', 'x', 'y');
            setNote(app, app.T2NoteLbl, 'Đã xóa kết quả Tab 2.', 'normal');
        end

        % Callback function: T2ExportPngPushed
        function T2ExportPngPushed(app, event)
            exportAxesPng(app, app.T2Axes, 'tab2_noi_suy.png', app.T2NoteLbl);
        end

        % Callback function: T2ExportCsvPushed
        function T2ExportCsvPushed(app, event)
            exportTableDataCsv(app, app.T2Table, 'tab2_noi_suy.csv', app.T2NoteLbl);
        end

        % Callback function: T2CopyPushed
        function T2CopyPushed(app, event)
            copySummaryText(app, 't2', app.T2NoteLbl);
        end

        % Callback function: T3PresetChanged
        function T3PresetChanged(app, event)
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
        end

        % Callback function: T3CalcPushed
        function T3CalcPushed(app, event)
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
        end

        % Callback function: T3ComparePushed
        function T3ComparePushed(app, event)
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
        end

        % Callback function: T3ImportPushed
        function T3ImportPushed(app, event)
            importXYFromFile(app, app.T3XEdit, app.T3YEdit, app.T3NoteLbl);
        end

        % Callback function: T3ClearPushed
        function T3ClearPushed(app, event)
            app.T3KpiPredVal.Text = '—';
            app.T3KpiR2Val.Text   = '—';
            app.T3KpiRmseVal.Text = '—';
            app.T3EqArea.Value    = {'Chưa chạy mô hình hồi quy.'};
            app.T3Table.Data = {};
            app.LastSummary.t3 = '';
            cla(app.T3Axes, 'reset');
            styleAxes(app, app.T3Axes, 'Đồ thị hồi quy thực nghiệm và điểm dự đoán', 'x', 'y');
            setNote(app, app.T3NoteLbl, 'Đã xóa kết quả Tab 3.', 'normal');
        end

        % Callback function: T3ExportPngPushed
        function T3ExportPngPushed(app, event)
            exportAxesPng(app, app.T3Axes, 'tab3_hoi_quy.png', app.T3NoteLbl);
        end

        % Callback function: T3ExportCsvPushed
        function T3ExportCsvPushed(app, event)
            exportTableDataCsv(app, app.T3Table, 'tab3_hoi_quy.csv', app.T3NoteLbl);
        end

        % Callback function: T3CopyPushed
        function T3CopyPushed(app, event)
            copySummaryText(app, 't3', app.T3NoteLbl);
        end

        % Callback function: T4PresetChanged
        function T4PresetChanged(app, event)
            switch app.T4PresetDD.Value
                case 'Hàm số: e^x tại x₀ = 1'
                    app.T4ModeDD.Value = 'Hàm số f(x)';
                    app.T4FxEdit.Value = 'exp(x)';
                    app.T4X0Edit.Value = 1.0;
                    app.T4HEdit.Value = 0.05;
                    app.T4MethodDD.Value = 'Xấp xỉ trung tâm';
                    msg = 'Hàm số f(x) = e^x tại x₀ = 1, h = 0.05 (Trung tâm O(h²)).';
                case 'Dữ liệu (x,y): sin(x) tại x₀ = 0.5'
                    app.T4ModeDD.Value = 'Dữ liệu (x, y)';
                    app.T4XEdit.Value = {'0, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7, 0.8, 0.9, 1.0'};
                    app.T4YEdit.Value = {'0, 0.09983, 0.19867, 0.29552, 0.38942, 0.47943, 0.56464, 0.64422, 0.71736, 0.78333, 0.84147'};
                    app.T4X0Edit.Value = 0.5;
                    app.T4MethodDD.Value = 'Xấp xỉ trung tâm';
                    msg = 'Dữ liệu (x, y): bảng sin(x) tại x₀ = 0.5 (tự suy bước h = 0.1).';
                case 'Lagrange lưới không đều (x₀ = 0.85)'
                    app.T4ModeDD.Value = 'Dữ liệu (x, y)';
                    app.T4XEdit.Value = {'0, 0.3, 1.1, 2.5'};
                    app.T4YEdit.Value = {'-1, 0.401, 6.073, 45.875'};
                    app.T4X0Edit.Value = 0.85;
                    app.T4MethodDD.Value = 'Đạo hàm nội suy Lagrange';
                    msg = 'Đạo hàm nội suy Lagrange trên lưới không đều tại điểm ngoài mốc x₀ = 0.85.';
                case 'Ngoại suy Richardson: sin(x)*e^(0.3x)'
                    app.T4ModeDD.Value = 'Hàm số f(x)';
                    app.T4FxEdit.Value = 'sin(x) * exp(0.3*x)';
                    app.T4X0Edit.Value = 1.2;
                    app.T4HEdit.Value = 0.2;
                    app.T4MethodDD.Value = 'Ngoại suy Richardson';
                    msg = 'Ngoại suy Richardson khử sai số từ bước thô h = 0.2 xuống độ chính xác ~1e-12.';
                otherwise
                    app.T4ModeDD.Value = 'Hàm số f(x)';
                    app.T4FxEdit.Value = 'x^4 - 2*x^2';
                    app.T4X0Edit.Value = 1.0;
                    app.T4HEdit.Value = 0.05;
                    app.T4MethodDD.Value = 'Đạo hàm cấp 2 (Trung tâm)';
                    updateT4Controls(app);
                    app.T4OrderDD.Value = 'O(h⁴)';
                    msg = 'Đạo hàm cấp 2 của x⁴ - 2x² tại x₀ = 1 (giá trị đúng f''''(1) = 8, bậc O(h⁴) đạt chính xác tuyệt đối).';
            end
            updateT4Controls(app);
            setNote(app, app.T4NoteLbl, ['Đã nạp ví dụ: ' msg], 'normal');
        end

        % Callback function: T4ModeChanged
        function T4ModeChanged(app, event)
            if strcmp(app.T4ModeDD.Value, 'Hàm số f(x)') && strcmp(app.T4MethodDD.Value, 'Đạo hàm nội suy Lagrange')
                app.T4MethodDD.Value = 'Xấp xỉ trung tâm';
                setNote(app, app.T4NoteLbl, 'Đã tự chuyển sang Xấp xỉ trung tâm (Đạo hàm nội suy Lagrange chỉ dùng cho dữ liệu (x, y)).', 'normal');
            elseif strcmp(app.T4ModeDD.Value, 'Dữ liệu (x, y)') && strcmp(app.T4MethodDD.Value, 'Ngoại suy Richardson')
                app.T4MethodDD.Value = 'Xấp xỉ trung tâm';
                setNote(app, app.T4NoteLbl, 'Đã tự chuyển sang Xấp xỉ trung tâm (Ngoại suy Richardson yêu cầu chế độ Hàm số f(x)).', 'normal');
            end
            updateT4Controls(app);
        end

        % Callback function: T4MethodChanged
        function T4MethodChanged(app, event)
            if strcmp(app.T4MethodDD.Value, 'Đạo hàm nội suy Lagrange') && strcmp(app.T4ModeDD.Value, 'Hàm số f(x)')
                app.T4ModeDD.Value = 'Dữ liệu (x, y)';
                setNote(app, app.T4NoteLbl, 'Đã tự chuyển sang chế độ Dữ liệu (x, y) cho Đạo hàm nội suy Lagrange.', 'normal');
            elseif strcmp(app.T4MethodDD.Value, 'Ngoại suy Richardson') && strcmp(app.T4ModeDD.Value, 'Dữ liệu (x, y)')
                app.T4ModeDD.Value = 'Hàm số f(x)';
                setNote(app, app.T4NoteLbl, 'Đã tự chuyển sang chế độ Hàm số f(x) cho Ngoại suy Richardson.', 'normal');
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
                elseif strcmp(orderUi, 'O(h⁴)')
                    orderKey = 'Oh4';
                else
                    orderKey = 'Oh2';
                end

                isSecond = startsWith(methodUi, 'Đạo hàm cấp 2');
                isRich = strcmp(methodUi, 'Ngoại suy Richardson');
                isLag = strcmp(methodUi, 'Đạo hàm nội suy Lagrange');

                switch methodUi
                    case {'Xấp xỉ tiến', 'Đạo hàm cấp 2 (Tiến)'}
                        mKey = 'tien';
                    case {'Xấp xỉ lùi', 'Đạo hàm cấp 2 (Lùi)'}
                        mKey = 'lui';
                    case {'Xấp xỉ trung tâm', 'Đạo hàm cấp 2 (Trung tâm)'}
                        mKey = 'trungtam';
                        if ~isSecond
                            orderKey = 'Oh2';
                        end
                    case 'Đạo hàm nội suy Lagrange'
                        mKey = 'lagrange';
                    otherwise
                        mKey = 'richardson';
                end

                if isSecond
                    app.T4KpiDyTitle.Text = 'Đạo hàm cấp 2 f''''(x₀)';
                    derivSym = 'f''''';
                else
                    app.T4KpiDyTitle.Text = 'Đạo hàm gần đúng f''(x₀)';
                    derivSym = 'f''';
                end

                Rtbl = [];
                if isFunc && ~isLag
                    fxStr = strtrim(app.T4FxEdit.Value);
                    [fx, ~] = parseFunctionInput(fxStr);
                    h = app.T4HEdit.Value;

                    if isRich
                        [dy, Rtbl, info] = DaoHamRichardson(fxStr, x0, h, 5, 1e-10);
                    elseif isSecond
                        [dy, info] = DaoHamCap2(fxStr, x0, h, mKey, orderKey);
                    else
                        [dy, info] = DaoHamHamSo(fxStr, x0, h, mKey, orderKey);
                    end

                    app.T4KpiErrTitle.Text = 'Sai số tuyệt đối & %';
                    app.T4KpiDyVal.Text    = sprintf('%.8f', dy);
                    app.T4KpiExactVal.Text = fmtFinite(app, info.exactDy, '%.8f', 'N/A');
                    app.T4KpiErrVal.Text   = fmtErrPair(app, info.absErr, info.relErrPct);
                    app.T4FormulaArea.Value = {info.formulaStr, sprintf('Bậc: %s | h = %.5g | Tham chiếu: %s', info.orderLabel, info.h, info.exactSource)};

                    if isRich && ~isempty(Rtbl)
                        nL = size(Rtbl, 1);
                        rCols = cell(1, nL + 2);
                        rCols{1} = 'Tầng k';
                        rCols{2} = 'Bước h_k';
                        for j = 1:nL
                            rCols{j + 2} = sprintf('D(k,%d) O(h^%d)', j, 2 * j);
                        end
                        rData = cell(nL, nL + 2);
                        for r = 1:nL
                            rData{r, 1} = sprintf('%d', r);
                            rData{r, 2} = sprintf('%.5g', h / (2 ^ (r - 1)));
                            for j = 1:nL
                                if isfinite(Rtbl(r, j))
                                    rData{r, j + 2} = sprintf('%.10f', Rtbl(r, j));
                                else
                                    rData{r, j + 2} = '';
                                end
                            end
                        end
                        app.T4Table = setTableSchema(app, app.T4Table, rData, rCols, [{54, 78}, repmat({'1x'}, 1, nL)]);
                    else
                        app.T4Table = setTableSchema(app, app.T4Table, { ...
                            info.methodLabel, info.orderLabel, sprintf('%.10f', dy), ...
                            fmtFinite(app, info.absErr, '%.2e', '—'), info.formulaStr}, ...
                            {'Phương pháp', 'Bậc sai số', 'Giá trị đạo hàm', 'Sai số', 'Công thức / Ghi chú'}, ...
                            {152, 76, 114, 92, '1x'});
                    end

                    ax = app.T4Axes;
                    cla(ax, 'reset');
                    hold(ax, 'on');
                    span = max(8 * h, 1.0);
                    xPlot = linspace(x0 - span, x0 + span, 300);
                    yPlot = safePlotCurve(app, fx, xPlot);
                    xLoc = linspace(x0 - 0.55 * span, x0 + 0.55 * span, 80);
                    plot(ax, xPlot, yPlot, '-', 'Color', [0.114 0.306 0.847], 'LineWidth', 2.0, 'DisplayName', 'f(x)');
                    if isSecond
                        slope1 = (double(fx(x0 + h)) - double(fx(x0 - h))) / (2 * h);
                        if ~isfinite(slope1) || ~isreal(slope1), slope1 = 0; end
                        yOsc = info.y0 + slope1 .* (xLoc - x0) + 0.5 * dy .* ((xLoc - x0) .^ 2);
                        plot(ax, xLoc, yOsc, '--', 'Color', [0.863 0.149 0.149], 'LineWidth', 1.9, 'DisplayName', sprintf('Parabol mật tiếp (f''''=%.5g)', dy));
                    else
                        yTan = info.y0 + dy .* (xLoc - x0);
                        plot(ax, xLoc, yTan, '--', 'Color', [0.863 0.149 0.149], 'LineWidth', 1.9, 'DisplayName', sprintf('Tiếp tuyến (f''=%.5g)', dy));
                    end
                    plot(ax, x0, info.y0, 'o', 'Color', [0.725 0.110 0.110], 'MarkerFaceColor', [0.863 0.149 0.149], 'MarkerSize', 8, 'DisplayName', sprintf('(x₀, y₀) = (%.4g, %.4g)', x0, info.y0));
                else
                    x = parseNumericVector(joinText(app, app.T4XEdit.Value), 'x');
                    y = parseNumericVector(joinText(app, app.T4YEdit.Value), 'y');
                    if isLag
                        [dy, info] = DaoHamNoiSuyLagrange(x, y, x0);
                    elseif isSecond
                        [dy, info] = DaoHamCap2(x, y, x0, mKey, orderKey);
                    else
                        [dy, info] = DaoHamDuLieu(x, y, x0, mKey, orderKey);
                    end
                    app.T4HEdit.Value = info.h;
                    app.T4KpiErrTitle.Text = 'Bước lưới & Bậc sai số';
                    app.T4KpiDyVal.Text    = sprintf('%.8f', dy);
                    app.T4KpiExactVal.Text = 'N/A (Dữ liệu rời rạc)';
                    app.T4KpiErrVal.Text   = sprintf('h ≈ %.5g (%s)', info.h, info.orderLabel);
                    app.T4FormulaArea.Value = {info.formulaStr, sprintf('Chế độ: %s | %s', info.mode, info.orderLabel)};

                    app.T4Table = setTableSchema(app, app.T4Table, { ...
                        info.methodLabel, info.orderLabel, sprintf('%.10f', dy), '—', info.formulaStr}, ...
                        {'Phương pháp', 'Bậc sai số', 'Giá trị đạo hàm', 'Sai số', 'Công thức / Ghi chú'}, ...
                        {152, 76, 114, 92, '1x'});

                    ax = app.T4Axes;
                    cla(ax, 'reset');
                    hold(ax, 'on');
                    [xs, perm] = sort(x); ys = y(perm);
                    span = max(0.28 * (xs(end) - xs(1)), 0.3);
                    xLoc = linspace(x0 - span, x0 + span, 80);
                    if isLag
                        xFine = linspace(min([xs(:); x0]), max([xs(:); x0]), 250);
                        plot(ax, xFine, polyval(info.coeffs, xFine), '-', 'Color', [0.114 0.306 0.847], 'LineWidth', 2.0, 'DisplayName', 'Đa thức nội suy Lagrange P(x)');
                        plot(ax, xs, ys, 'o', 'Color', [0.059 0.165 0.373], 'MarkerFaceColor', [0.961 0.620 0.043], 'MarkerSize', 7, 'DisplayName', 'Mốc dữ liệu (x, y)');
                    else
                        plot(ax, xs, ys, '-o', 'Color', [0.114 0.306 0.847], 'MarkerFaceColor', [0.961 0.620 0.043], 'LineWidth', 1.6, 'MarkerSize', 6, 'DisplayName', 'Dữ liệu (x, y)');
                    end
                    if isSecond
                        [~, iNear] = min(abs(xs - x0));
                        if iNear > 1 && iNear < numel(xs)
                            slope1 = (ys(iNear + 1) - ys(iNear - 1)) / (xs(iNear + 1) - xs(iNear - 1));
                        elseif iNear == 1
                            slope1 = (ys(2) - ys(1)) / (xs(2) - xs(1));
                        else
                            slope1 = (ys(end) - ys(end - 1)) / (xs(end) - xs(end - 1));
                        end
                        yOsc = info.y0 + slope1 .* (xLoc - x0) + 0.5 * dy .* ((xLoc - x0) .^ 2);
                        plot(ax, xLoc, yOsc, '--', 'Color', [0.863 0.149 0.149], 'LineWidth', 2.0, 'DisplayName', sprintf('Parabol mật tiếp (f''''=%.5g)', dy));
                    else
                        yTan = info.y0 + dy .* (xLoc - x0);
                        plot(ax, xLoc, yTan, '--', 'Color', [0.863 0.149 0.149], 'LineWidth', 2.0, 'DisplayName', sprintf('Tiếp tuyến tại x₀ (f''=%.5g)', dy));
                    end
                    plot(ax, x0, info.y0, 'p', 'Color', [0.725 0.110 0.110], 'MarkerFaceColor', [0.863 0.149 0.149], 'MarkerSize', 10, 'DisplayName', sprintf('Điểm tính x₀ = %.4g', x0));
                end

                hold(ax, 'off');
                legend(ax, 'Location', 'best', 'FontName', 'Segoe UI', 'FontSize', 8.5, 'Interpreter', 'none');
                styleAxes(app, ax, sprintf('Đạo hàm số - %s (%s)', info.methodLabel, info.orderLabel), 'x', 'y');
                noteTxt = sprintf('Hoàn tất: %s(%.5g) ≈ %.8f (%s, %s).', derivSym, x0, dy, info.methodLabel, info.orderLabel);
                noteMode = 'ok';
                if isfield(info, 'note') && ~isempty(info.note)
                    noteTxt = [noteTxt ' ' info.note];
                end
                if isfield(info, 'warningMsg') && ~isempty(info.warningMsg)
                    noteTxt = [noteTxt ' ' info.warningMsg];
                    noteMode = 'warn';
                end
                setNote(app, app.T4NoteLbl, noteTxt, noteMode);
                app.LastSummary.t4 = sprintf('[%s - %s] %s(%.5g) = %.10f (tham chiếu: %s, sai số: %s)', ...
                    info.methodLabel, info.orderLabel, derivSym, x0, dy, app.T4KpiExactVal.Text, app.T4KpiErrVal.Text);
            catch ME
                showErr(app, 'Lỗi tính đạo hàm', ME.message, app.T4NoteLbl);
            end
        end

        % Callback function: T4ComparePushed
        function T4ComparePushed(app, event)
            try
                isFunc = strcmp(app.T4ModeDD.Value, 'Hàm số f(x)');
                x0 = app.T4X0Edit.Value;
                isSecond = startsWith(app.T4MethodDD.Value, 'Đạo hàm cấp 2');

                if isSecond
                    app.T4KpiDyTitle.Text = 'Đạo hàm cấp 2 f''''(x₀)';
                    derivSym = 'f''''';
                    if isFunc
                        fxStr = strtrim(app.T4FxEdit.Value);
                        [fx, ~] = parseFunctionInput(fxStr);
                        h = app.T4HEdit.Value;
                        specs = { ...
                            'Cấp 2 Tiến',      'O(h)',  @() DaoHamCap2(fxStr, x0, h, 'tien', 'Oh'); ...
                            'Cấp 2 Tiến',      'O(h²)', @() DaoHamCap2(fxStr, x0, h, 'tien', 'Oh2'); ...
                            'Cấp 2 Lùi',       'O(h)',  @() DaoHamCap2(fxStr, x0, h, 'lui', 'Oh'); ...
                            'Cấp 2 Lùi',       'O(h²)', @() DaoHamCap2(fxStr, x0, h, 'lui', 'Oh2'); ...
                            'Cấp 2 Trung tâm', 'O(h²)', @() DaoHamCap2(fxStr, x0, h, 'trungtam', 'Oh2'); ...
                            'Cấp 2 Trung tâm', 'O(h⁴)', @() DaoHamCap2(fxStr, x0, h, 'trungtam', 'Oh4')};
                    else
                        x = parseNumericVector(joinText(app, app.T4XEdit.Value), 'x');
                        y = parseNumericVector(joinText(app, app.T4YEdit.Value), 'y');
                        fx = [];
                        specs = { ...
                            'Cấp 2 Tiến',      'O(h)',  @() DaoHamCap2(x, y, x0, 'tien', 'Oh'); ...
                            'Cấp 2 Tiến',      'O(h²)', @() DaoHamCap2(x, y, x0, 'tien', 'Oh2'); ...
                            'Cấp 2 Lùi',       'O(h)',  @() DaoHamCap2(x, y, x0, 'lui', 'Oh'); ...
                            'Cấp 2 Lùi',       'O(h²)', @() DaoHamCap2(x, y, x0, 'lui', 'Oh2'); ...
                            'Cấp 2 Trung tâm', 'O(h²)', @() DaoHamCap2(x, y, x0, 'trungtam', 'Oh2'); ...
                            'Cấp 2 Trung tâm', 'O(h⁴)', @() DaoHamCap2(x, y, x0, 'trungtam', 'Oh4')};
                    end
                else
                    app.T4KpiDyTitle.Text = 'Đạo hàm gần đúng f''(x₀)';
                    derivSym = 'f''';
                    if isFunc
                        fxStr = strtrim(app.T4FxEdit.Value);
                        [fx, ~] = parseFunctionInput(fxStr);
                        h = app.T4HEdit.Value;
                        specs = { ...
                            'Xấp xỉ tiến',          'O(h)',   @() DaoHamHamSo(fxStr, x0, h, 'tien', 'Oh'); ...
                            'Xấp xỉ tiến',          'O(h²)',  @() DaoHamHamSo(fxStr, x0, h, 'tien', 'Oh2'); ...
                            'Xấp xỉ lùi',           'O(h)',   @() DaoHamHamSo(fxStr, x0, h, 'lui', 'Oh'); ...
                            'Xấp xỉ lùi',           'O(h²)',  @() DaoHamHamSo(fxStr, x0, h, 'lui', 'Oh2'); ...
                            'Xấp xỉ trung tâm',     'O(h²)',  @() DaoHamHamSo(fxStr, x0, h, 'trungtam', 'Oh2'); ...
                            'Ngoại suy Richardson', 'O(h^2k)', @() evalRichardson2Out(app, fxStr, x0, h)};
                    else
                        x = parseNumericVector(joinText(app, app.T4XEdit.Value), 'x');
                        y = parseNumericVector(joinText(app, app.T4YEdit.Value), 'y');
                        fx = [];
                        specs = { ...
                            'Xấp xỉ tiến',             'O(h)',    @() DaoHamDuLieu(x, y, x0, 'tien', 'Oh'); ...
                            'Xấp xỉ tiến',             'O(h²)',   @() DaoHamDuLieu(x, y, x0, 'tien', 'Oh2'); ...
                            'Xấp xỉ lùi',              'O(h)',    @() DaoHamDuLieu(x, y, x0, 'lui', 'Oh'); ...
                            'Xấp xỉ lùi',              'O(h²)',   @() DaoHamDuLieu(x, y, x0, 'lui', 'Oh2'); ...
                            'Xấp xỉ trung tâm',        'O(h²)',   @() DaoHamDuLieu(x, y, x0, 'trungtam', 'Oh2'); ...
                            'Đạo hàm nội suy Lagrange', 'Đa thức', @() DaoHamNoiSuyLagrange(x, y, x0)};
                    end
                end

                nS = size(specs, 1);
                tblCell = cell(nS, 5);
                bestInfo = [];
                bestDy = NaN;
                bestErr = inf;
                firstInfo = [];
                firstDy = NaN;

                for k = 1:nS
                    tblCell{k, 1} = specs{k, 1};
                    tblCell{k, 2} = specs{k, 2};
                    try
                        [dk, infK] = specs{k, 3}();
                        tblCell{k, 2} = infK.orderLabel;
                        tblCell{k, 3} = sprintf('%.10f', dk);
                        tblCell{k, 4} = fmtFinite(app, infK.absErr, '%.2e', '—');
                        if isfield(infK, 'note') && ~isempty(infK.note)
                            tblCell{k, 5} = infK.note;
                        else
                            tblCell{k, 5} = infK.formulaStr;
                        end
                        if isempty(firstInfo)
                            firstInfo = infK;
                            firstDy = dk;
                        end
                        if isfinite(infK.absErr) && infK.absErr < bestErr
                            bestErr = infK.absErr;
                            bestInfo = infK;
                            bestDy = dk;
                        end
                    catch MEk
                        tblCell{k, 3} = 'Không áp dụng';
                        tblCell{k, 4} = '—';
                        tblCell{k, 5} = MEk.message;
                    end
                end

                app.T4Table = setTableSchema(app, app.T4Table, tblCell, ...
                    {'Phương pháp', 'Bậc sai số', 'Giá trị đạo hàm', 'Sai số', 'Ghi chú'}, ...
                    {152, 76, 114, 92, '1x'});

                if isempty(bestInfo)
                    bestInfo = firstInfo;
                    bestDy = firstDy;
                end
                if isempty(bestInfo)
                    error('PPT:NoValidDeriv', 'Không có công thức đạo hàm nào áp dụng được tại x₀ đã nhập.');
                end

                app.T4KpiDyVal.Text = sprintf('%.8f', bestDy);
                app.T4FormulaArea.Value = {['Chính xác nhất: ' bestInfo.methodLabel ' (' bestInfo.orderLabel ')'], bestInfo.formulaStr};
                if isFunc
                    app.T4KpiErrTitle.Text = 'Sai số tuyệt đối & %';
                    app.T4KpiExactVal.Text = fmtFinite(app, bestInfo.exactDy, '%.8f', 'N/A');
                    app.T4KpiErrVal.Text   = fmtErrPair(app, bestInfo.absErr, bestInfo.relErrPct);
                    setNote(app, app.T4NoteLbl, sprintf('So sánh hoàn tất: %s (%s) đạt sai số nhỏ nhất %.2e.', ...
                        bestInfo.methodLabel, bestInfo.orderLabel, bestInfo.absErr), 'ok');

                    ax = app.T4Axes;
                    cla(ax, 'reset');
                    hold(ax, 'on');
                    span = max(8 * h, 1.0);
                    xPlot = linspace(x0 - span, x0 + span, 300);
                    yPlot = safePlotCurve(app, fx, xPlot);
                    xLoc = linspace(x0 - 0.55 * span, x0 + 0.55 * span, 80);
                    plot(ax, xPlot, yPlot, '-', 'Color', [0.114 0.306 0.847], 'LineWidth', 2.0, 'DisplayName', 'f(x)');
                    if isSecond
                        slope1 = (double(fx(x0 + h)) - double(fx(x0 - h))) / (2 * h);
                        if ~isfinite(slope1) || ~isreal(slope1), slope1 = 0; end
                        yOsc = bestInfo.y0 + slope1 .* (xLoc - x0) + 0.5 * bestDy .* ((xLoc - x0) .^ 2);
                        plot(ax, xLoc, yOsc, '--', 'Color', [0.863 0.149 0.149], 'LineWidth', 1.9, 'DisplayName', sprintf('Parabol mật tiếp (%s)', bestInfo.orderLabel));
                    else
                        yTan = bestInfo.y0 + bestDy .* (xLoc - x0);
                        plot(ax, xLoc, yTan, '--', 'Color', [0.863 0.149 0.149], 'LineWidth', 1.9, 'DisplayName', sprintf('Tiếp tuyến tối ưu (%s)', bestInfo.methodLabel));
                    end
                    plot(ax, x0, bestInfo.y0, 'o', 'Color', [0.725 0.110 0.110], 'MarkerFaceColor', [0.863 0.149 0.149], 'MarkerSize', 8, 'DisplayName', sprintf('x₀ = %.4g', x0));
                    hold(ax, 'off');
                    legend(ax, 'Location', 'best', 'FontName', 'Segoe UI', 'FontSize', 8.5, 'Interpreter', 'none');
                    styleAxes(app, ax, sprintf('So sánh đạo hàm - Tối ưu: %s (%s)', bestInfo.methodLabel, bestInfo.orderLabel), 'x', 'y');
                else
                    app.T4KpiErrTitle.Text = 'Bước lưới & Bậc sai số';
                    app.T4KpiExactVal.Text = 'N/A (Dữ liệu rời rạc)';
                    app.T4KpiErrVal.Text   = sprintf('h ≈ %.5g (%s)', bestInfo.h, bestInfo.orderLabel);
                    setNote(app, app.T4NoteLbl, sprintf('Đã đối chiếu các công thức đạo hàm cho dữ liệu (x, y) tại x₀ = %.5g.', x0), 'ok');
                end
                app.LastSummary.t4 = sprintf('[So sánh đạo hàm] %s(%.5g) tối ưu = %.10f (%s, %s)', ...
                    derivSym, x0, bestDy, bestInfo.methodLabel, bestInfo.orderLabel);
            catch ME
                showErr(app, 'Lỗi so sánh đạo hàm', ME.message, app.T4NoteLbl);
            end
        end

        % Callback function: T4ImportPushed
        function T4ImportPushed(app, event)
            if importXYFromFile(app, app.T4XEdit, app.T4YEdit, app.T4NoteLbl)
                app.T4ModeDD.Value = 'Dữ liệu (x, y)';
                if strcmp(app.T4MethodDD.Value, 'Ngoại suy Richardson')
                    app.T4MethodDD.Value = 'Xấp xỉ trung tâm';
                end
                updateT4Controls(app);
            end
        end

        % Callback function: T4ClearPushed
        function T4ClearPushed(app, event)
            app.T4KpiDyTitle.Text  = 'Đạo hàm gần đúng f''(x₀)';
            app.T4KpiErrTitle.Text = 'Sai số tuyệt đối & %';
            app.T4KpiDyVal.Text    = '—';
            app.T4KpiExactVal.Text = '—';
            app.T4KpiErrVal.Text   = '—';
            app.T4FormulaArea.Value = {'Chưa tính đạo hàm.'};
            app.T4Table.Data = {};
            app.LastSummary.t4 = '';
            cla(app.T4Axes, 'reset');
            styleAxes(app, app.T4Axes, 'Đồ thị hàm số và tiếp tuyến / độ cong tại x₀', 'x', 'y');
            setNote(app, app.T4NoteLbl, 'Đã xóa kết quả Tab 4.', 'normal');
        end

        % Callback function: T4ExportPngPushed
        function T4ExportPngPushed(app, event)
            exportAxesPng(app, app.T4Axes, 'tab4_dao_ham.png', app.T4NoteLbl);
        end

        % Callback function: T4ExportCsvPushed
        function T4ExportCsvPushed(app, event)
            exportTableDataCsv(app, app.T4Table, 'tab4_dao_ham.csv', app.T4NoteLbl);
        end

        % Callback function: T4CopyPushed
        function T4CopyPushed(app, event)
            copySummaryText(app, 't4', app.T4NoteLbl);
        end

        % Callback function: T5PresetChanged
        function T5PresetChanged(app, event)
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
        end

        % Callback function: T5ModeChanged
        function T5ModeChanged(app, event)
            if strcmp(app.T5ModeDD.Value, 'Dữ liệu (x, y)') && any(strcmp(app.T5MethodDD.Value, {'Tích phân Romberg', 'Gauss-Legendre'}))
                app.T5MethodDD.Value = 'Hình thang';
                setNote(app, app.T5NoteLbl, 'Đã tự chuyển sang Hình thang (Romberg và Gauss-Legendre yêu cầu chế độ Hàm số f(x)).', 'normal');
            end
            updateT5Controls(app);
        end

        % Callback function: T5XChanged
        function T5XChanged(app, event)
            updateT5Controls(app);
        end

        % Callback function: T5MethodChanged
        function T5MethodChanged(app, event)
            if any(strcmp(app.T5MethodDD.Value, {'Tích phân Romberg', 'Gauss-Legendre'})) && strcmp(app.T5ModeDD.Value, 'Dữ liệu (x, y)')
                app.T5ModeDD.Value = 'Hàm số f(x)';
                setNote(app, app.T5NoteLbl, sprintf('Đã tự chuyển sang chế độ Hàm số f(x) cho %s.', app.T5MethodDD.Value), 'normal');
            end
            updateT5Controls(app);
        end

        % Callback function: T5CalcPushed
        function T5CalcPushed(app, event)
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
        end

        % Callback function: T5ComparePushed
        function T5ComparePushed(app, event)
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
        end

        % Callback function: T5ImportPushed
        function T5ImportPushed(app, event)
            if importXYFromFile(app, app.T5XEdit, app.T5YEdit, app.T5NoteLbl)
                app.T5ModeDD.Value = 'Dữ liệu (x, y)';
                if any(strcmp(app.T5MethodDD.Value, {'Tích phân Romberg', 'Gauss-Legendre'}))
                    app.T5MethodDD.Value = 'Hình thang';
                end
                updateT5Controls(app);
            end
        end

        % Callback function: T5ClearPushed
        function T5ClearPushed(app, event)
            app.T5KpiErrTitle.Text = 'Sai số tuyệt đối & %';
            app.T5KpiValVal.Text   = '—';
            app.T5KpiExactVal.Text = '—';
            app.T5KpiErrVal.Text   = '—';
            app.T5Table.Data = {};
            app.LastSummary.t5 = '';
            cla(app.T5Axes, 'reset');
            styleAxes(app, app.T5Axes, 'Miền diện tích tích phân xác định', 'x', 'f(x)');
            setNote(app, app.T5NoteLbl, 'Đã xóa kết quả Tab 5.', 'normal');
        end

        % Callback function: T5ExportPngPushed
        function T5ExportPngPushed(app, event)
            exportAxesPng(app, app.T5Axes, 'tab5_tich_phan.png', app.T5NoteLbl);
        end

        % Callback function: T5ExportCsvPushed
        function T5ExportCsvPushed(app, event)
            exportTableDataCsv(app, app.T5Table, 'tab5_tich_phan.csv', app.T5NoteLbl);
        end

        % Callback function: T5CopyPushed
        function T5CopyPushed(app, event)
            copySummaryText(app, 't5', app.T5NoteLbl);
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
            app.UIFigure.Position = [70 50 1180 710];
            app.UIFigure.Name = 'Phương pháp tính - Đồ án Thực hành (HCMUS - Khoa ĐTVT)';
            app.UIFigure.WindowKeyPressFcn = createCallbackFcn(app, @UIFigureKeyPress, true);

            % Create MainGrid
            app.MainGrid = uigridlayout(app.UIFigure);
            app.MainGrid.ColumnWidth = {'1x'};
            app.MainGrid.RowHeight = {54, '1x'};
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
            app.HeaderGrid.ColumnWidth = {'1x', 380};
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
            app.T1Grid.ColumnWidth = {365, '1x'};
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
            app.T1InputGrid.RowHeight = {26, 26, 26, 26, 26, 26, 22, 26, 26, 32, 30, 28, '1x'};
            app.T1InputGrid.ColumnSpacing = 8;
            app.T1InputGrid.RowSpacing = 6;
            app.T1InputGrid.Padding = [10 8 10 8];
            app.T1InputGrid.BackgroundColor = [1 1 1];

            % Create T1PresetLbl
            app.T1PresetLbl = uilabel(app.T1InputGrid);
            app.T1PresetLbl.HorizontalAlignment = 'left';
            app.T1PresetLbl.FontName = 'Segoe UI';
            app.T1PresetLbl.FontSize = 10.5;
            app.T1PresetLbl.FontWeight = 'bold';
            app.T1PresetLbl.FontColor = [0.059 0.09 0.165];
            app.T1PresetLbl.Layout.Row = 1;
            app.T1PresetLbl.Layout.Column = 1;
            app.T1PresetLbl.Text = 'Ví dụ mẫu:';

            % Create T1PresetDD
            app.T1PresetDD = uidropdown(app.T1InputGrid);
            app.T1PresetDD.Items = {'Lab3 2a: x - sin(x) - 0.25', 'Lab3 2c (Fourier): x^2 - sin(pi*x)', 'Siêu việt: e^x - 3*x', 'Thử thách Illinois: x^10 - 1', 'Dạng phương trình: x = cos(x)'};
            app.T1PresetDD.ValueChangedFcn = createCallbackFcn(app, @T1PresetChanged, true);
            app.T1PresetDD.FontName = 'Segoe UI';
            app.T1PresetDD.FontSize = 10.5;
            app.T1PresetDD.FontColor = [0.059 0.09 0.165];
            app.T1PresetDD.BackgroundColor = [1 1 1];
            app.T1PresetDD.Layout.Row = 1;
            app.T1PresetDD.Layout.Column = 2;
            app.T1PresetDD.Value = 'Lab3 2a: x - sin(x) - 0.25';
            app.T1PresetDD.Tooltip = {'Chọn nhanh bài toán mẫu để nạp hàm f(x), khoảng [a, b] và sai số'};

            % Create T1FxLbl
            app.T1FxLbl = uilabel(app.T1InputGrid);
            app.T1FxLbl.HorizontalAlignment = 'left';
            app.T1FxLbl.FontName = 'Segoe UI';
            app.T1FxLbl.FontSize = 10.5;
            app.T1FxLbl.FontWeight = 'bold';
            app.T1FxLbl.FontColor = [0.059 0.09 0.165];
            app.T1FxLbl.Layout.Row = 2;
            app.T1FxLbl.Layout.Column = 1;
            app.T1FxLbl.Text = 'Hàm số f(x):';

            % Create T1FxEdit
            app.T1FxEdit = uieditfield(app.T1InputGrid, 'text');
            app.T1FxEdit.FontName = 'Consolas';
            app.T1FxEdit.FontSize = 10.5;
            app.T1FxEdit.FontColor = [0.059 0.09 0.165];
            app.T1FxEdit.BackgroundColor = [1 1 1];
            app.T1FxEdit.Layout.Row = 2;
            app.T1FxEdit.Layout.Column = 2;
            app.T1FxEdit.Value = 'x - sin(x) - 0.25';
            app.T1FxEdit.Tooltip = {'Hỗ trợ sin, cos, tan, ln, lg, sqrt, e^x, pi, nhân ẩn (2x^2) và dạng LHS = RHS'};

            % Create T1ALbl
            app.T1ALbl = uilabel(app.T1InputGrid);
            app.T1ALbl.HorizontalAlignment = 'left';
            app.T1ALbl.FontName = 'Segoe UI';
            app.T1ALbl.FontSize = 10.5;
            app.T1ALbl.FontWeight = 'bold';
            app.T1ALbl.FontColor = [0.059 0.09 0.165];
            app.T1ALbl.Layout.Row = 3;
            app.T1ALbl.Layout.Column = 1;
            app.T1ALbl.Text = 'Cận trái a:';

            % Create T1AEdit
            app.T1AEdit = uieditfield(app.T1InputGrid, 'numeric');
            app.T1AEdit.ValueDisplayFormat = '%.8g';
            app.T1AEdit.FontName = 'Consolas';
            app.T1AEdit.FontSize = 11;
            app.T1AEdit.FontColor = [0.059 0.09 0.165];
            app.T1AEdit.BackgroundColor = [1 1 1];
            app.T1AEdit.Layout.Row = 3;
            app.T1AEdit.Layout.Column = 2;
            app.T1AEdit.Value = -1;

            % Create T1BLbl
            app.T1BLbl = uilabel(app.T1InputGrid);
            app.T1BLbl.HorizontalAlignment = 'left';
            app.T1BLbl.FontName = 'Segoe UI';
            app.T1BLbl.FontSize = 10.5;
            app.T1BLbl.FontWeight = 'bold';
            app.T1BLbl.FontColor = [0.059 0.09 0.165];
            app.T1BLbl.Layout.Row = 4;
            app.T1BLbl.Layout.Column = 1;
            app.T1BLbl.Text = 'Cận phải b:';

            % Create T1BEdit
            app.T1BEdit = uieditfield(app.T1InputGrid, 'numeric');
            app.T1BEdit.ValueDisplayFormat = '%.8g';
            app.T1BEdit.FontName = 'Consolas';
            app.T1BEdit.FontSize = 11;
            app.T1BEdit.FontColor = [0.059 0.09 0.165];
            app.T1BEdit.BackgroundColor = [1 1 1];
            app.T1BEdit.Layout.Row = 4;
            app.T1BEdit.Layout.Column = 2;
            app.T1BEdit.Value = 2;

            % Create T1EpsLbl
            app.T1EpsLbl = uilabel(app.T1InputGrid);
            app.T1EpsLbl.HorizontalAlignment = 'left';
            app.T1EpsLbl.FontName = 'Segoe UI';
            app.T1EpsLbl.FontSize = 10.5;
            app.T1EpsLbl.FontWeight = 'bold';
            app.T1EpsLbl.FontColor = [0.059 0.09 0.165];
            app.T1EpsLbl.Layout.Row = 5;
            app.T1EpsLbl.Layout.Column = 1;
            app.T1EpsLbl.Text = 'Sai số ε:';

            % Create T1EpsEdit
            app.T1EpsEdit = uieditfield(app.T1InputGrid, 'numeric');
            app.T1EpsEdit.ValueDisplayFormat = '%.6g';
            app.T1EpsEdit.FontName = 'Consolas';
            app.T1EpsEdit.FontSize = 11;
            app.T1EpsEdit.FontColor = [0.059 0.09 0.165];
            app.T1EpsEdit.BackgroundColor = [1 1 1];
            app.T1EpsEdit.Layout.Row = 5;
            app.T1EpsEdit.Layout.Column = 2;
            app.T1EpsEdit.Value = 5e-05;
            app.T1EpsEdit.Limits = [1e-12 Inf];
            app.T1EpsEdit.Tooltip = {'Ngưỡng dừng hội tụ (tối thiểu 1e-12)'};

            % Create T1MethodLbl
            app.T1MethodLbl = uilabel(app.T1InputGrid);
            app.T1MethodLbl.HorizontalAlignment = 'left';
            app.T1MethodLbl.FontName = 'Segoe UI';
            app.T1MethodLbl.FontSize = 10.5;
            app.T1MethodLbl.FontWeight = 'bold';
            app.T1MethodLbl.FontColor = [0.059 0.09 0.165];
            app.T1MethodLbl.Layout.Row = 6;
            app.T1MethodLbl.Layout.Column = 1;
            app.T1MethodLbl.Text = 'Phương pháp:';

            % Create T1MethodDD
            app.T1MethodDD = uidropdown(app.T1InputGrid);
            app.T1MethodDD.Items = {'Chia đôi', 'Lặp đơn', 'Tiếp tuyến (Newton)', 'Dây cung', 'Dây cung (Illinois)', 'Cát tuyến (Secant)'};
            app.T1MethodDD.ValueChangedFcn = createCallbackFcn(app, @T1MethodChanged, true);
            app.T1MethodDD.FontName = 'Segoe UI';
            app.T1MethodDD.FontSize = 10.5;
            app.T1MethodDD.FontColor = [0.059 0.09 0.165];
            app.T1MethodDD.BackgroundColor = [1 1 1];
            app.T1MethodDD.Layout.Row = 6;
            app.T1MethodDD.Layout.Column = 2;
            app.T1MethodDD.Value = 'Chia đôi';
            app.T1MethodDD.Tooltip = {'Gồm 4 phương pháp cốt lõi và 2 phương pháp tăng tốc (Illinois, Cát tuyến)'};

            % Create T1AutoPhiCB
            app.T1AutoPhiCB = uicheckbox(app.T1InputGrid);
            app.T1AutoPhiCB.ValueChangedFcn = createCallbackFcn(app, @T1AutoPhiChanged, true);
            app.T1AutoPhiCB.Text = 'Tự động tạo φ(x) = x - λ·f(x) (cho Lặp đơn)';
            app.T1AutoPhiCB.FontName = 'Segoe UI';
            app.T1AutoPhiCB.FontSize = 10;
            app.T1AutoPhiCB.FontColor = [0.059 0.09 0.165];
            app.T1AutoPhiCB.Layout.Row = 7;
            app.T1AutoPhiCB.Layout.Column = [1 2];
            app.T1AutoPhiCB.Value = true;
            app.T1AutoPhiCB.Tooltip = {'Tự chọn hệ số λ tối ưu theo đạo hàm trên [a, b] để thỏa điều kiện co |φ''(x)| < 1'};

            % Create T1PhiLbl
            app.T1PhiLbl = uilabel(app.T1InputGrid);
            app.T1PhiLbl.HorizontalAlignment = 'left';
            app.T1PhiLbl.FontName = 'Segoe UI';
            app.T1PhiLbl.FontSize = 10.5;
            app.T1PhiLbl.FontWeight = 'bold';
            app.T1PhiLbl.FontColor = [0.059 0.09 0.165];
            app.T1PhiLbl.Layout.Row = 8;
            app.T1PhiLbl.Layout.Column = 1;
            app.T1PhiLbl.Text = 'Hàm lặp φ(x):';

            % Create T1PhiEdit
            app.T1PhiEdit = uieditfield(app.T1InputGrid, 'text');
            app.T1PhiEdit.FontName = 'Consolas';
            app.T1PhiEdit.FontSize = 10.5;
            app.T1PhiEdit.FontColor = [0.059 0.09 0.165];
            app.T1PhiEdit.BackgroundColor = [1 1 1];
            app.T1PhiEdit.Layout.Row = 8;
            app.T1PhiEdit.Layout.Column = 2;
            app.T1PhiEdit.Value = 'sin(x) + 0.25';
            app.T1PhiEdit.Tooltip = {'Khi bật Tự động, ô này hiển thị công thức φ(x) thực tế vừa được sinh'};

            % Create T1PlotModeLbl
            app.T1PlotModeLbl = uilabel(app.T1InputGrid);
            app.T1PlotModeLbl.HorizontalAlignment = 'left';
            app.T1PlotModeLbl.FontName = 'Segoe UI';
            app.T1PlotModeLbl.FontSize = 10.5;
            app.T1PlotModeLbl.FontWeight = 'bold';
            app.T1PlotModeLbl.FontColor = [0.059 0.09 0.165];
            app.T1PlotModeLbl.Layout.Row = 9;
            app.T1PlotModeLbl.Layout.Column = 1;
            app.T1PlotModeLbl.Text = 'Kiểu đồ thị:';

            % Create T1PlotModeDD
            app.T1PlotModeDD = uidropdown(app.T1InputGrid);
            app.T1PlotModeDD.Items = {'Đồ thị f(x)', 'Hội tụ log10|e_k|'};
            app.T1PlotModeDD.ValueChangedFcn = createCallbackFcn(app, @T1PlotModeChanged, true);
            app.T1PlotModeDD.FontName = 'Segoe UI';
            app.T1PlotModeDD.FontSize = 10.5;
            app.T1PlotModeDD.FontColor = [0.059 0.09 0.165];
            app.T1PlotModeDD.BackgroundColor = [1 1 1];
            app.T1PlotModeDD.Layout.Row = 9;
            app.T1PlotModeDD.Layout.Column = 2;
            app.T1PlotModeDD.Value = 'Đồ thị f(x)';
            app.T1PlotModeDD.Tooltip = {'Chuyển đổi tức thì giữa đồ thị hàm số f(x) và đường cong hội tụ sai số log10|e_k|'};

            % Create T1CalcBtn
            app.T1CalcBtn = uibutton(app.T1InputGrid, 'push');
            app.T1CalcBtn.ButtonPushedFcn = createCallbackFcn(app, @T1CalcPushed, true);
            app.T1CalcBtn.BackgroundColor = [0.114 0.306 0.847];
            app.T1CalcBtn.FontName = 'Segoe UI';
            app.T1CalcBtn.FontSize = 11;
            app.T1CalcBtn.FontWeight = 'bold';
            app.T1CalcBtn.FontColor = [1 1 1];
            app.T1CalcBtn.Layout.Row = 10;
            app.T1CalcBtn.Layout.Column = [1 2];
            app.T1CalcBtn.Text = 'Tìm nghiệm (Ctrl+Enter)';
            app.T1CalcBtn.Tooltip = {'Chạy phương pháp tìm nghiệm đang chọn (phím tắt Ctrl+Enter)'};

            % Create T1CompareBtn
            app.T1CompareBtn = uibutton(app.T1InputGrid, 'push');
            app.T1CompareBtn.ButtonPushedFcn = createCallbackFcn(app, @T1ComparePushed, true);
            app.T1CompareBtn.BackgroundColor = [0.878 0.906 1];
            app.T1CompareBtn.FontName = 'Segoe UI';
            app.T1CompareBtn.FontSize = 11;
            app.T1CompareBtn.FontWeight = 'bold';
            app.T1CompareBtn.FontColor = [0.118 0.227 0.541];
            app.T1CompareBtn.Layout.Row = 11;
            app.T1CompareBtn.Layout.Column = [1 2];
            app.T1CompareBtn.Text = 'So sánh cả 6 phương pháp';
            app.T1CompareBtn.Tooltip = {'Chạy song song cả 6 phương pháp và so sánh tốc độ hội tụ trên cùng [a, b]'};

            % Create T1ClearBtn
            app.T1ClearBtn = uibutton(app.T1InputGrid, 'push');
            app.T1ClearBtn.ButtonPushedFcn = createCallbackFcn(app, @T1ClearPushed, true);
            app.T1ClearBtn.BackgroundColor = [0.973 0.98 0.988];
            app.T1ClearBtn.FontName = 'Segoe UI';
            app.T1ClearBtn.FontSize = 11;
            app.T1ClearBtn.FontWeight = 'normal';
            app.T1ClearBtn.FontColor = [0.059 0.09 0.165];
            app.T1ClearBtn.Layout.Row = 12;
            app.T1ClearBtn.Layout.Column = [1 2];
            app.T1ClearBtn.Text = 'Xóa kết quả';

            % Create T1HintLbl
            app.T1HintLbl = uilabel(app.T1InputGrid);
            app.T1HintLbl.VerticalAlignment = 'top';
            app.T1HintLbl.WordWrap = 'on';
            app.T1HintLbl.FontName = 'Segoe UI';
            app.T1HintLbl.FontSize = 9.2;
            app.T1HintLbl.FontColor = [0.278 0.333 0.412];
            app.T1HintLbl.Layout.Row = 13;
            app.T1HintLbl.Layout.Column = [1 2];
            app.T1HintLbl.Text = ['Cú pháp: sin, cos, tan, ln, lg, sqrt, e^x, pi, 2x^2, 3sin(x), hoặc LHS = RHS.' newline 'Mẹo: dùng "So sánh cả 6 phương pháp" rồi chuyển sang "Hội tụ log10|e_k|" để quan sát tốc độ hội tụ bậc 1 / 1.62 / 2.'];

            % Create T1RightGrid
            app.T1RightGrid = uigridlayout(app.T1Grid);
            app.T1RightGrid.ColumnWidth = {'1x'};
            app.T1RightGrid.RowHeight = {68, 38, '1.22x', '0.90x'};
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

            % Create T1StatusGrid
            app.T1StatusGrid = uigridlayout(app.T1RightGrid);
            app.T1StatusGrid.ColumnWidth = {'1x', 76, 76, 78};
            app.T1StatusGrid.RowHeight = {'1x'};
            app.T1StatusGrid.ColumnSpacing = 6;
            app.T1StatusGrid.RowSpacing = 0;
            app.T1StatusGrid.Padding = [0 0 0 0];
            app.T1StatusGrid.BackgroundColor = [0.945 0.961 0.976];
            app.T1StatusGrid.Layout.Row = 2;
            app.T1StatusGrid.Layout.Column = 1;

            % Create T1NoteLbl
            app.T1NoteLbl = uilabel(app.T1StatusGrid);
            app.T1NoteLbl.VerticalAlignment = 'top';
            app.T1NoteLbl.WordWrap = 'on';
            app.T1NoteLbl.FontName = 'Segoe UI';
            app.T1NoteLbl.FontSize = 9.5;
            app.T1NoteLbl.FontColor = [0.278 0.333 0.412];
            app.T1NoteLbl.Layout.Row = 1;
            app.T1NoteLbl.Layout.Column = 1;
            app.T1NoteLbl.Text = 'Nhấn "Tìm nghiệm" (Ctrl+Enter) hoặc "So sánh cả 6 phương pháp" để bắt đầu.';

            % Create T1ExportPngBtn
            app.T1ExportPngBtn = uibutton(app.T1StatusGrid, 'push');
            app.T1ExportPngBtn.ButtonPushedFcn = createCallbackFcn(app, @T1ExportPngPushed, true);
            app.T1ExportPngBtn.BackgroundColor = [1 1 1];
            app.T1ExportPngBtn.FontName = 'Segoe UI';
            app.T1ExportPngBtn.FontSize = 9.5;
            app.T1ExportPngBtn.FontWeight = 'bold';
            app.T1ExportPngBtn.FontColor = [0.059 0.165 0.373];
            app.T1ExportPngBtn.Layout.Row = 1;
            app.T1ExportPngBtn.Layout.Column = 2;
            app.T1ExportPngBtn.Text = 'Xuất PNG';
            app.T1ExportPngBtn.Tooltip = {'Xuất đồ thị hiện tại ra tệp ảnh PNG độ phân giải 300 DPI'};

            % Create T1ExportCsvBtn
            app.T1ExportCsvBtn = uibutton(app.T1StatusGrid, 'push');
            app.T1ExportCsvBtn.ButtonPushedFcn = createCallbackFcn(app, @T1ExportCsvPushed, true);
            app.T1ExportCsvBtn.BackgroundColor = [1 1 1];
            app.T1ExportCsvBtn.FontName = 'Segoe UI';
            app.T1ExportCsvBtn.FontSize = 9.5;
            app.T1ExportCsvBtn.FontWeight = 'bold';
            app.T1ExportCsvBtn.FontColor = [0.059 0.165 0.373];
            app.T1ExportCsvBtn.Layout.Row = 1;
            app.T1ExportCsvBtn.Layout.Column = 3;
            app.T1ExportCsvBtn.Text = 'Xuất CSV';
            app.T1ExportCsvBtn.Tooltip = {'Xuất bảng kết quả hiện tại ra tệp CSV (UTF-8 BOM cho Excel)'};

            % Create T1CopyBtn
            app.T1CopyBtn = uibutton(app.T1StatusGrid, 'push');
            app.T1CopyBtn.ButtonPushedFcn = createCallbackFcn(app, @T1CopyPushed, true);
            app.T1CopyBtn.BackgroundColor = [1 1 1];
            app.T1CopyBtn.FontName = 'Segoe UI';
            app.T1CopyBtn.FontSize = 9.5;
            app.T1CopyBtn.FontWeight = 'bold';
            app.T1CopyBtn.FontColor = [0.059 0.165 0.373];
            app.T1CopyBtn.Layout.Row = 1;
            app.T1CopyBtn.Layout.Column = 4;
            app.T1CopyBtn.Text = 'Sao chép';
            app.T1CopyBtn.Tooltip = {'Sao chép nhanh tóm tắt kết quả tính vào clipboard'};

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
            app.T2Grid.ColumnWidth = {365, '1x'};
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
            app.T2InputGrid.ColumnWidth = {108, '1x'};
            app.T2InputGrid.RowHeight = {26, 46, 46, 26, 26, 32, 30, 28, 18, '1x'};
            app.T2InputGrid.ColumnSpacing = 8;
            app.T2InputGrid.RowSpacing = 6;
            app.T2InputGrid.Padding = [10 8 10 8];
            app.T2InputGrid.BackgroundColor = [1 1 1];

            % Create T2PresetLbl
            app.T2PresetLbl = uilabel(app.T2InputGrid);
            app.T2PresetLbl.HorizontalAlignment = 'left';
            app.T2PresetLbl.FontName = 'Segoe UI';
            app.T2PresetLbl.FontSize = 10.5;
            app.T2PresetLbl.FontWeight = 'bold';
            app.T2PresetLbl.FontColor = [0.059 0.09 0.165];
            app.T2PresetLbl.Layout.Row = 1;
            app.T2PresetLbl.Layout.Column = 1;
            app.T2PresetLbl.Text = 'Ví dụ mẫu:';

            % Create T2PresetDD
            app.T2PresetDD = uidropdown(app.T2InputGrid);
            app.T2PresetDD.Items = {'Lab5: Bảng sin(x) (4 mốc)', 'Đa thức bậc 3 lưới không đều', 'Hàm mũ e^x (5 mốc)', 'Hiện tượng Runge: 1/(1+25x^2) (11 mốc)'};
            app.T2PresetDD.ValueChangedFcn = createCallbackFcn(app, @T2PresetChanged, true);
            app.T2PresetDD.FontName = 'Segoe UI';
            app.T2PresetDD.FontSize = 10.5;
            app.T2PresetDD.FontColor = [0.059 0.09 0.165];
            app.T2PresetDD.BackgroundColor = [1 1 1];
            app.T2PresetDD.Layout.Row = 1;
            app.T2PresetDD.Layout.Column = 2;
            app.T2PresetDD.Value = 'Lab5: Bảng sin(x) (4 mốc)';
            app.T2PresetDD.Tooltip = {'Chọn bộ mốc mẫu; chọn Hiện tượng Runge để thấy ưu thế của Spline bậc 3'};

            % Create T2XLbl
            app.T2XLbl = uilabel(app.T2InputGrid);
            app.T2XLbl.HorizontalAlignment = 'left';
            app.T2XLbl.FontName = 'Segoe UI';
            app.T2XLbl.FontSize = 10.5;
            app.T2XLbl.FontWeight = 'bold';
            app.T2XLbl.FontColor = [0.059 0.09 0.165];
            app.T2XLbl.Layout.Row = 2;
            app.T2XLbl.Layout.Column = 1;
            app.T2XLbl.Text = 'Mảng x:';

            % Create T2XEdit
            app.T2XEdit = uitextarea(app.T2InputGrid);
            app.T2XEdit.Editable = 'on';
            app.T2XEdit.FontName = 'Consolas';
            app.T2XEdit.FontSize = 10;
            app.T2XEdit.FontColor = [0.059 0.09 0.165];
            app.T2XEdit.BackgroundColor = [1 1 1];
            app.T2XEdit.Layout.Row = 2;
            app.T2XEdit.Layout.Column = 2;
            app.T2XEdit.Value = {'0.1, 0.2, 0.3, 0.4'};

            % Create T2YLbl
            app.T2YLbl = uilabel(app.T2InputGrid);
            app.T2YLbl.HorizontalAlignment = 'left';
            app.T2YLbl.FontName = 'Segoe UI';
            app.T2YLbl.FontSize = 10.5;
            app.T2YLbl.FontWeight = 'bold';
            app.T2YLbl.FontColor = [0.059 0.09 0.165];
            app.T2YLbl.Layout.Row = 3;
            app.T2YLbl.Layout.Column = 1;
            app.T2YLbl.Text = 'Mảng y:';

            % Create T2YEdit
            app.T2YEdit = uitextarea(app.T2InputGrid);
            app.T2YEdit.Editable = 'on';
            app.T2YEdit.FontName = 'Consolas';
            app.T2YEdit.FontSize = 10;
            app.T2YEdit.FontColor = [0.059 0.09 0.165];
            app.T2YEdit.BackgroundColor = [1 1 1];
            app.T2YEdit.Layout.Row = 3;
            app.T2YEdit.Layout.Column = 2;
            app.T2YEdit.Value = {'0.09983, 0.19867, 0.29552, 0.38942'};

            % Create T2XqLbl
            app.T2XqLbl = uilabel(app.T2InputGrid);
            app.T2XqLbl.HorizontalAlignment = 'left';
            app.T2XqLbl.FontName = 'Segoe UI';
            app.T2XqLbl.FontSize = 10.5;
            app.T2XqLbl.FontWeight = 'bold';
            app.T2XqLbl.FontColor = [0.059 0.09 0.165];
            app.T2XqLbl.Layout.Row = 4;
            app.T2XqLbl.Layout.Column = 1;
            app.T2XqLbl.Text = 'Điểm tính x*:';

            % Create T2XqEdit
            app.T2XqEdit = uieditfield(app.T2InputGrid, 'numeric');
            app.T2XqEdit.ValueDisplayFormat = '%.8g';
            app.T2XqEdit.FontName = 'Consolas';
            app.T2XqEdit.FontSize = 11;
            app.T2XqEdit.FontColor = [0.059 0.09 0.165];
            app.T2XqEdit.BackgroundColor = [1 1 1];
            app.T2XqEdit.Layout.Row = 4;
            app.T2XqEdit.Layout.Column = 2;
            app.T2XqEdit.Value = 0.14;

            % Create T2MethodLbl
            app.T2MethodLbl = uilabel(app.T2InputGrid);
            app.T2MethodLbl.HorizontalAlignment = 'left';
            app.T2MethodLbl.FontName = 'Segoe UI';
            app.T2MethodLbl.FontSize = 10.5;
            app.T2MethodLbl.FontWeight = 'bold';
            app.T2MethodLbl.FontColor = [0.059 0.09 0.165];
            app.T2MethodLbl.Layout.Row = 5;
            app.T2MethodLbl.Layout.Column = 1;
            app.T2MethodLbl.Text = 'Phương pháp:';

            % Create T2MethodDD
            app.T2MethodDD = uidropdown(app.T2InputGrid);
            app.T2MethodDD.Items = {'Nội suy Newton', 'Nội suy Lagrange', 'Spline bậc 3 tự nhiên'};
            app.T2MethodDD.FontName = 'Segoe UI';
            app.T2MethodDD.FontSize = 10.5;
            app.T2MethodDD.FontColor = [0.059 0.09 0.165];
            app.T2MethodDD.BackgroundColor = [1 1 1];
            app.T2MethodDD.Layout.Row = 5;
            app.T2MethodDD.Layout.Column = 2;
            app.T2MethodDD.Value = 'Nội suy Newton';
            app.T2MethodDD.Tooltip = {'Newton & Lagrange cho đa thức toàn cục; Spline bậc 3 trơn C² chống dao động biên'};

            % Create T2CalcBtn
            app.T2CalcBtn = uibutton(app.T2InputGrid, 'push');
            app.T2CalcBtn.ButtonPushedFcn = createCallbackFcn(app, @T2CalcPushed, true);
            app.T2CalcBtn.BackgroundColor = [0.114 0.306 0.847];
            app.T2CalcBtn.FontName = 'Segoe UI';
            app.T2CalcBtn.FontSize = 11;
            app.T2CalcBtn.FontWeight = 'bold';
            app.T2CalcBtn.FontColor = [1 1 1];
            app.T2CalcBtn.Layout.Row = 6;
            app.T2CalcBtn.Layout.Column = [1 2];
            app.T2CalcBtn.Text = 'Tính nội suy & Biểu thức (Ctrl+Enter)';
            app.T2CalcBtn.Tooltip = {'Tính giá trị tại x*, hiển thị đa thức hoặc các đoạn Spline bậc 3'};

            % Create T2CompareBtn
            app.T2CompareBtn = uibutton(app.T2InputGrid, 'push');
            app.T2CompareBtn.ButtonPushedFcn = createCallbackFcn(app, @T2ComparePushed, true);
            app.T2CompareBtn.BackgroundColor = [0.878 0.906 1];
            app.T2CompareBtn.FontName = 'Segoe UI';
            app.T2CompareBtn.FontSize = 11;
            app.T2CompareBtn.FontWeight = 'bold';
            app.T2CompareBtn.FontColor = [0.118 0.227 0.541];
            app.T2CompareBtn.Layout.Row = 7;
            app.T2CompareBtn.Layout.Column = [1 2];
            app.T2CompareBtn.Text = 'So sánh Newton, Lagrange & Spline';
            app.T2CompareBtn.Tooltip = {'Vẽ chồng cả 3 đường cong nội suy để đối chiếu trực quan'};

            % Create T2ToolGrid
            app.T2ToolGrid = uigridlayout(app.T2InputGrid);
            app.T2ToolGrid.ColumnWidth = {'1x', '1x'};
            app.T2ToolGrid.RowHeight = {'1x'};
            app.T2ToolGrid.ColumnSpacing = 8;
            app.T2ToolGrid.RowSpacing = 0;
            app.T2ToolGrid.Padding = [0 0 0 0];
            app.T2ToolGrid.BackgroundColor = [1 1 1];
            app.T2ToolGrid.Layout.Row = 8;
            app.T2ToolGrid.Layout.Column = [1 2];

            % Create T2ImportBtn
            app.T2ImportBtn = uibutton(app.T2ToolGrid, 'push');
            app.T2ImportBtn.ButtonPushedFcn = createCallbackFcn(app, @T2ImportPushed, true);
            app.T2ImportBtn.BackgroundColor = [0.973 0.98 0.988];
            app.T2ImportBtn.FontName = 'Segoe UI';
            app.T2ImportBtn.FontSize = 11;
            app.T2ImportBtn.FontWeight = 'normal';
            app.T2ImportBtn.FontColor = [0.059 0.09 0.165];
            app.T2ImportBtn.Layout.Row = 1;
            app.T2ImportBtn.Layout.Column = 1;
            app.T2ImportBtn.Text = 'Nhập CSV/Excel';
            app.T2ImportBtn.Tooltip = {'Đọc cặp mảng (x, y) từ tệp .csv, .txt, .tsv, .xlsx hoặc .xls'};

            % Create T2ClearBtn
            app.T2ClearBtn = uibutton(app.T2ToolGrid, 'push');
            app.T2ClearBtn.ButtonPushedFcn = createCallbackFcn(app, @T2ClearPushed, true);
            app.T2ClearBtn.BackgroundColor = [0.973 0.98 0.988];
            app.T2ClearBtn.FontName = 'Segoe UI';
            app.T2ClearBtn.FontSize = 11;
            app.T2ClearBtn.FontWeight = 'normal';
            app.T2ClearBtn.FontColor = [0.059 0.09 0.165];
            app.T2ClearBtn.Layout.Row = 1;
            app.T2ClearBtn.Layout.Column = 2;
            app.T2ClearBtn.Text = 'Xóa kết quả';

            % Create T2PolyTitleLbl
            app.T2PolyTitleLbl = uilabel(app.T2InputGrid);
            app.T2PolyTitleLbl.HorizontalAlignment = 'left';
            app.T2PolyTitleLbl.FontName = 'Segoe UI';
            app.T2PolyTitleLbl.FontSize = 10;
            app.T2PolyTitleLbl.FontWeight = 'bold';
            app.T2PolyTitleLbl.FontColor = [0.059 0.165 0.373];
            app.T2PolyTitleLbl.Layout.Row = 9;
            app.T2PolyTitleLbl.Layout.Column = [1 2];
            app.T2PolyTitleLbl.Text = 'Đa thức nội suy P(x) / Các đoạn Spline:';

            % Create T2PolyArea
            app.T2PolyArea = uitextarea(app.T2InputGrid);
            app.T2PolyArea.Editable = 'off';
            app.T2PolyArea.FontName = 'Consolas';
            app.T2PolyArea.FontSize = 9.5;
            app.T2PolyArea.FontColor = [0.059 0.09 0.165];
            app.T2PolyArea.BackgroundColor = [0.973 0.98 0.988];
            app.T2PolyArea.Layout.Row = 10;
            app.T2PolyArea.Layout.Column = [1 2];
            app.T2PolyArea.Value = {'Chưa tính nội suy.'};

            % Create T2RightGrid
            app.T2RightGrid = uigridlayout(app.T2Grid);
            app.T2RightGrid.ColumnWidth = {'1x'};
            app.T2RightGrid.RowHeight = {68, 38, '1.22x', '0.90x'};
            app.T2RightGrid.ColumnSpacing = 8;
            app.T2RightGrid.RowSpacing = 8;
            app.T2RightGrid.Padding = [0 0 0 0];
            app.T2RightGrid.BackgroundColor = [0.945 0.961 0.976];
            app.T2RightGrid.Layout.Row = 1;
            app.T2RightGrid.Layout.Column = 2;

            % Create T2KpiGrid
            app.T2KpiGrid = uigridlayout(app.T2RightGrid);
            app.T2KpiGrid.ColumnWidth = {'1.25x', '0.85x', '1.15x'};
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

            % Create T2StatusGrid
            app.T2StatusGrid = uigridlayout(app.T2RightGrid);
            app.T2StatusGrid.ColumnWidth = {'1x', 76, 76, 78};
            app.T2StatusGrid.RowHeight = {'1x'};
            app.T2StatusGrid.ColumnSpacing = 6;
            app.T2StatusGrid.RowSpacing = 0;
            app.T2StatusGrid.Padding = [0 0 0 0];
            app.T2StatusGrid.BackgroundColor = [0.945 0.961 0.976];
            app.T2StatusGrid.Layout.Row = 2;
            app.T2StatusGrid.Layout.Column = 1;

            % Create T2NoteLbl
            app.T2NoteLbl = uilabel(app.T2StatusGrid);
            app.T2NoteLbl.VerticalAlignment = 'top';
            app.T2NoteLbl.WordWrap = 'on';
            app.T2NoteLbl.FontName = 'Segoe UI';
            app.T2NoteLbl.FontSize = 9.5;
            app.T2NoteLbl.FontColor = [0.278 0.333 0.412];
            app.T2NoteLbl.Layout.Row = 1;
            app.T2NoteLbl.Layout.Column = 1;
            app.T2NoteLbl.Text = 'Hỗ trợ Newton, Lagrange (thuần số không cần Symbolic) và Spline bậc 3 tự nhiên.';

            % Create T2ExportPngBtn
            app.T2ExportPngBtn = uibutton(app.T2StatusGrid, 'push');
            app.T2ExportPngBtn.ButtonPushedFcn = createCallbackFcn(app, @T2ExportPngPushed, true);
            app.T2ExportPngBtn.BackgroundColor = [1 1 1];
            app.T2ExportPngBtn.FontName = 'Segoe UI';
            app.T2ExportPngBtn.FontSize = 9.5;
            app.T2ExportPngBtn.FontWeight = 'bold';
            app.T2ExportPngBtn.FontColor = [0.059 0.165 0.373];
            app.T2ExportPngBtn.Layout.Row = 1;
            app.T2ExportPngBtn.Layout.Column = 2;
            app.T2ExportPngBtn.Text = 'Xuất PNG';
            app.T2ExportPngBtn.Tooltip = {'Xuất đồ thị hiện tại ra tệp ảnh PNG độ phân giải 300 DPI'};

            % Create T2ExportCsvBtn
            app.T2ExportCsvBtn = uibutton(app.T2StatusGrid, 'push');
            app.T2ExportCsvBtn.ButtonPushedFcn = createCallbackFcn(app, @T2ExportCsvPushed, true);
            app.T2ExportCsvBtn.BackgroundColor = [1 1 1];
            app.T2ExportCsvBtn.FontName = 'Segoe UI';
            app.T2ExportCsvBtn.FontSize = 9.5;
            app.T2ExportCsvBtn.FontWeight = 'bold';
            app.T2ExportCsvBtn.FontColor = [0.059 0.165 0.373];
            app.T2ExportCsvBtn.Layout.Row = 1;
            app.T2ExportCsvBtn.Layout.Column = 3;
            app.T2ExportCsvBtn.Text = 'Xuất CSV';
            app.T2ExportCsvBtn.Tooltip = {'Xuất bảng kết quả hiện tại ra tệp CSV (UTF-8 BOM cho Excel)'};

            % Create T2CopyBtn
            app.T2CopyBtn = uibutton(app.T2StatusGrid, 'push');
            app.T2CopyBtn.ButtonPushedFcn = createCallbackFcn(app, @T2CopyPushed, true);
            app.T2CopyBtn.BackgroundColor = [1 1 1];
            app.T2CopyBtn.FontName = 'Segoe UI';
            app.T2CopyBtn.FontSize = 9.5;
            app.T2CopyBtn.FontWeight = 'bold';
            app.T2CopyBtn.FontColor = [0.059 0.165 0.373];
            app.T2CopyBtn.Layout.Row = 1;
            app.T2CopyBtn.Layout.Column = 4;
            app.T2CopyBtn.Text = 'Sao chép';
            app.T2CopyBtn.Tooltip = {'Sao chép nhanh tóm tắt kết quả tính vào clipboard'};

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
            app.T3Grid.ColumnWidth = {365, '1x'};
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
            app.T3InputGrid.ColumnWidth = {108, '1x'};
            app.T3InputGrid.RowHeight = {26, 44, 44, 26, 26, 26, 32, 30, 28, 18, 66, '1x'};
            app.T3InputGrid.ColumnSpacing = 8;
            app.T3InputGrid.RowSpacing = 5;
            app.T3InputGrid.Padding = [10 8 10 8];
            app.T3InputGrid.BackgroundColor = [1 1 1];

            % Create T3PresetLbl
            app.T3PresetLbl = uilabel(app.T3InputGrid);
            app.T3PresetLbl.HorizontalAlignment = 'left';
            app.T3PresetLbl.FontName = 'Segoe UI';
            app.T3PresetLbl.FontSize = 10.5;
            app.T3PresetLbl.FontWeight = 'bold';
            app.T3PresetLbl.FontColor = [0.059 0.09 0.165];
            app.T3PresetLbl.Layout.Row = 1;
            app.T3PresetLbl.Layout.Column = 1;
            app.T3PresetLbl.Text = 'Ví dụ mẫu:';

            % Create T3PresetDD
            app.T3PresetDD = uidropdown(app.T3InputGrid);
            app.T3PresetDD.Items = {'Lab6 Bài 2: Hàm mũ a·x^b', 'Lab6 Bài 1: Hồi quy tuyến tính', 'Tăng trưởng: Hàm mũ e (a·e^(bx))', 'Bão hòa Michaelis-Menten', 'Parabol bậc 2 (có x âm)', 'Logarit: y = a + b·ln(x)', 'Chuỗi năm 2020-2025 (đa thức QR)'};
            app.T3PresetDD.ValueChangedFcn = createCallbackFcn(app, @T3PresetChanged, true);
            app.T3PresetDD.FontName = 'Segoe UI';
            app.T3PresetDD.FontSize = 10.5;
            app.T3PresetDD.FontColor = [0.059 0.09 0.165];
            app.T3PresetDD.BackgroundColor = [1 1 1];
            app.T3PresetDD.Layout.Row = 1;
            app.T3PresetDD.Layout.Column = 2;
            app.T3PresetDD.Value = 'Lab6 Bài 2: Hàm mũ a·x^b';
            app.T3PresetDD.Tooltip = {'Chọn bộ dữ liệu thực nghiệm mẫu để kiểm chứng từng mô hình'};

            % Create T3XLbl
            app.T3XLbl = uilabel(app.T3InputGrid);
            app.T3XLbl.HorizontalAlignment = 'left';
            app.T3XLbl.FontName = 'Segoe UI';
            app.T3XLbl.FontSize = 10.5;
            app.T3XLbl.FontWeight = 'bold';
            app.T3XLbl.FontColor = [0.059 0.09 0.165];
            app.T3XLbl.Layout.Row = 2;
            app.T3XLbl.Layout.Column = 1;
            app.T3XLbl.Text = 'Mảng x:';

            % Create T3XEdit
            app.T3XEdit = uitextarea(app.T3InputGrid);
            app.T3XEdit.Editable = 'on';
            app.T3XEdit.FontName = 'Consolas';
            app.T3XEdit.FontSize = 10;
            app.T3XEdit.FontColor = [0.059 0.09 0.165];
            app.T3XEdit.BackgroundColor = [1 1 1];
            app.T3XEdit.Layout.Row = 2;
            app.T3XEdit.Layout.Column = 2;
            app.T3XEdit.Value = {'2.5, 3.5, 5, 6, 7.5, 10, 12.5, 15, 17.5, 20'};

            % Create T3YLbl
            app.T3YLbl = uilabel(app.T3InputGrid);
            app.T3YLbl.HorizontalAlignment = 'left';
            app.T3YLbl.FontName = 'Segoe UI';
            app.T3YLbl.FontSize = 10.5;
            app.T3YLbl.FontWeight = 'bold';
            app.T3YLbl.FontColor = [0.059 0.09 0.165];
            app.T3YLbl.Layout.Row = 3;
            app.T3YLbl.Layout.Column = 1;
            app.T3YLbl.Text = 'Mảng y:';

            % Create T3YEdit
            app.T3YEdit = uitextarea(app.T3InputGrid);
            app.T3YEdit.Editable = 'on';
            app.T3YEdit.FontName = 'Consolas';
            app.T3YEdit.FontSize = 10;
            app.T3YEdit.FontColor = [0.059 0.09 0.165];
            app.T3YEdit.BackgroundColor = [1 1 1];
            app.T3YEdit.Layout.Row = 3;
            app.T3YEdit.Layout.Column = 2;
            app.T3YEdit.Value = {'13, 11, 8.5, 8.2, 7, 6.2, 5.2, 4.8, 4.6, 4.3'};

            % Create T3XqLbl
            app.T3XqLbl = uilabel(app.T3InputGrid);
            app.T3XqLbl.HorizontalAlignment = 'left';
            app.T3XqLbl.FontName = 'Segoe UI';
            app.T3XqLbl.FontSize = 10.5;
            app.T3XqLbl.FontWeight = 'bold';
            app.T3XqLbl.FontColor = [0.059 0.09 0.165];
            app.T3XqLbl.Layout.Row = 4;
            app.T3XqLbl.Layout.Column = 1;
            app.T3XqLbl.Text = 'Dự đoán tại x:';

            % Create T3XqEdit
            app.T3XqEdit = uieditfield(app.T3InputGrid, 'numeric');
            app.T3XqEdit.ValueDisplayFormat = '%.8g';
            app.T3XqEdit.FontName = 'Consolas';
            app.T3XqEdit.FontSize = 11;
            app.T3XqEdit.FontColor = [0.059 0.09 0.165];
            app.T3XqEdit.BackgroundColor = [1 1 1];
            app.T3XqEdit.Layout.Row = 4;
            app.T3XqEdit.Layout.Column = 2;
            app.T3XqEdit.Value = 9;

            % Create T3MethodLbl
            app.T3MethodLbl = uilabel(app.T3InputGrid);
            app.T3MethodLbl.HorizontalAlignment = 'left';
            app.T3MethodLbl.FontName = 'Segoe UI';
            app.T3MethodLbl.FontSize = 10.5;
            app.T3MethodLbl.FontWeight = 'bold';
            app.T3MethodLbl.FontColor = [0.059 0.09 0.165];
            app.T3MethodLbl.Layout.Row = 5;
            app.T3MethodLbl.Layout.Column = 1;
            app.T3MethodLbl.Text = 'Mô hình:';

            % Create T3MethodDD
            app.T3MethodDD = uidropdown(app.T3InputGrid);
            app.T3MethodDD.Items = {'Tuyến tính (y = a₀ + a₁x)', 'Hàm mũ (y = a·x^b)', 'Hàm mũ e (y = a·e^(bx))', 'Logarit (y = a + b·ln(x))', 'Bão hòa (y = ax/(b+x))', 'Đa thức bậc m'};
            app.T3MethodDD.FontName = 'Segoe UI';
            app.T3MethodDD.FontSize = 10.5;
            app.T3MethodDD.FontColor = [0.059 0.09 0.165];
            app.T3MethodDD.BackgroundColor = [1 1 1];
            app.T3MethodDD.Layout.Row = 5;
            app.T3MethodDD.Layout.Column = 2;
            app.T3MethodDD.Value = 'Hàm mũ (y = a·x^b)';
            app.T3MethodDD.Tooltip = {'Chọn mô hình hồi quy cần khớp; hỗ trợ đa thức bậc 2..6 chuẩn hóa QR'};

            % Create T3DegLbl
            app.T3DegLbl = uilabel(app.T3InputGrid);
            app.T3DegLbl.HorizontalAlignment = 'left';
            app.T3DegLbl.FontName = 'Segoe UI';
            app.T3DegLbl.FontSize = 10.5;
            app.T3DegLbl.FontWeight = 'bold';
            app.T3DegLbl.FontColor = [0.059 0.09 0.165];
            app.T3DegLbl.Layout.Row = 6;
            app.T3DegLbl.Layout.Column = 1;
            app.T3DegLbl.Text = 'Bậc đa thức m:';

            % Create T3DegEdit
            app.T3DegEdit = uieditfield(app.T3InputGrid, 'numeric');
            app.T3DegEdit.ValueDisplayFormat = '%.0f';
            app.T3DegEdit.FontName = 'Consolas';
            app.T3DegEdit.FontSize = 11;
            app.T3DegEdit.FontColor = [0.059 0.09 0.165];
            app.T3DegEdit.BackgroundColor = [1 1 1];
            app.T3DegEdit.Layout.Row = 6;
            app.T3DegEdit.Layout.Column = 2;
            app.T3DegEdit.Value = 2;
            app.T3DegEdit.Limits = [2 6];
            app.T3DegEdit.RoundFractionalValues = 'on';
            app.T3DegEdit.Tooltip = {'Bậc đa thức m (từ 2 đến 6) dùng cho mô hình Đa thức bậc m và bảng So sánh 6 mô hình'};

            % Create T3CalcBtn
            app.T3CalcBtn = uibutton(app.T3InputGrid, 'push');
            app.T3CalcBtn.ButtonPushedFcn = createCallbackFcn(app, @T3CalcPushed, true);
            app.T3CalcBtn.BackgroundColor = [0.114 0.306 0.847];
            app.T3CalcBtn.FontName = 'Segoe UI';
            app.T3CalcBtn.FontSize = 11;
            app.T3CalcBtn.FontWeight = 'bold';
            app.T3CalcBtn.FontColor = [1 1 1];
            app.T3CalcBtn.Layout.Row = 7;
            app.T3CalcBtn.Layout.Column = [1 2];
            app.T3CalcBtn.Text = 'Hồi quy & Dự đoán (Ctrl+Enter)';
            app.T3CalcBtn.Tooltip = {'Khớp mô hình đang chọn và dự đoán giá trị tại x'};

            % Create T3CompareBtn
            app.T3CompareBtn = uibutton(app.T3InputGrid, 'push');
            app.T3CompareBtn.ButtonPushedFcn = createCallbackFcn(app, @T3ComparePushed, true);
            app.T3CompareBtn.BackgroundColor = [0.878 0.906 1];
            app.T3CompareBtn.FontName = 'Segoe UI';
            app.T3CompareBtn.FontSize = 11;
            app.T3CompareBtn.FontWeight = 'bold';
            app.T3CompareBtn.FontColor = [0.118 0.227 0.541];
            app.T3CompareBtn.Layout.Row = 8;
            app.T3CompareBtn.Layout.Column = [1 2];
            app.T3CompareBtn.Text = 'So sánh & Xếp hạng 6 mô hình';
            app.T3CompareBtn.Tooltip = {'Chạy tất cả 6 mô hình (gồm Đa thức bậc m), hiển thị R² gốc và R² hiệu chỉnh'};

            % Create T3ToolGrid
            app.T3ToolGrid = uigridlayout(app.T3InputGrid);
            app.T3ToolGrid.ColumnWidth = {'1x', '1x'};
            app.T3ToolGrid.RowHeight = {'1x'};
            app.T3ToolGrid.ColumnSpacing = 8;
            app.T3ToolGrid.RowSpacing = 0;
            app.T3ToolGrid.Padding = [0 0 0 0];
            app.T3ToolGrid.BackgroundColor = [1 1 1];
            app.T3ToolGrid.Layout.Row = 9;
            app.T3ToolGrid.Layout.Column = [1 2];

            % Create T3ImportBtn
            app.T3ImportBtn = uibutton(app.T3ToolGrid, 'push');
            app.T3ImportBtn.ButtonPushedFcn = createCallbackFcn(app, @T3ImportPushed, true);
            app.T3ImportBtn.BackgroundColor = [0.973 0.98 0.988];
            app.T3ImportBtn.FontName = 'Segoe UI';
            app.T3ImportBtn.FontSize = 11;
            app.T3ImportBtn.FontWeight = 'normal';
            app.T3ImportBtn.FontColor = [0.059 0.09 0.165];
            app.T3ImportBtn.Layout.Row = 1;
            app.T3ImportBtn.Layout.Column = 1;
            app.T3ImportBtn.Text = 'Nhập CSV/Excel';
            app.T3ImportBtn.Tooltip = {'Đọc cặp dữ liệu (x, y) từ tệp .csv, .txt, .tsv, .xlsx hoặc .xls'};

            % Create T3ClearBtn
            app.T3ClearBtn = uibutton(app.T3ToolGrid, 'push');
            app.T3ClearBtn.ButtonPushedFcn = createCallbackFcn(app, @T3ClearPushed, true);
            app.T3ClearBtn.BackgroundColor = [0.973 0.98 0.988];
            app.T3ClearBtn.FontName = 'Segoe UI';
            app.T3ClearBtn.FontSize = 11;
            app.T3ClearBtn.FontWeight = 'normal';
            app.T3ClearBtn.FontColor = [0.059 0.09 0.165];
            app.T3ClearBtn.Layout.Row = 1;
            app.T3ClearBtn.Layout.Column = 2;
            app.T3ClearBtn.Text = 'Xóa kết quả';

            % Create T3EqTitleLbl
            app.T3EqTitleLbl = uilabel(app.T3InputGrid);
            app.T3EqTitleLbl.HorizontalAlignment = 'left';
            app.T3EqTitleLbl.FontName = 'Segoe UI';
            app.T3EqTitleLbl.FontSize = 10;
            app.T3EqTitleLbl.FontWeight = 'bold';
            app.T3EqTitleLbl.FontColor = [0.059 0.165 0.373];
            app.T3EqTitleLbl.Layout.Row = 10;
            app.T3EqTitleLbl.Layout.Column = [1 2];
            app.T3EqTitleLbl.Text = 'Phương trình hồi quy:';

            % Create T3EqArea
            app.T3EqArea = uitextarea(app.T3InputGrid);
            app.T3EqArea.Editable = 'off';
            app.T3EqArea.FontName = 'Consolas';
            app.T3EqArea.FontSize = 9.5;
            app.T3EqArea.FontColor = [0.059 0.09 0.165];
            app.T3EqArea.BackgroundColor = [0.973 0.98 0.988];
            app.T3EqArea.Layout.Row = 11;
            app.T3EqArea.Layout.Column = [1 2];
            app.T3EqArea.Value = {'Chưa chạy mô hình hồi quy.'};

            % Create T3HintLbl
            app.T3HintLbl = uilabel(app.T3InputGrid);
            app.T3HintLbl.VerticalAlignment = 'top';
            app.T3HintLbl.WordWrap = 'on';
            app.T3HintLbl.FontName = 'Segoe UI';
            app.T3HintLbl.FontSize = 9;
            app.T3HintLbl.FontColor = [0.278 0.333 0.412];
            app.T3HintLbl.Layout.Row = 12;
            app.T3HintLbl.Layout.Column = [1 2];
            app.T3HintLbl.Text = 'Miền XĐ: Mũ (x>0, y>0); Mũ e (y>0); Log (x>0); Bão hòa (x≠0, y≠0); Đa thức nhận mọi x thực và báo R² hiệu chỉnh để tránh quá khớp.';

            % Create T3RightGrid
            app.T3RightGrid = uigridlayout(app.T3Grid);
            app.T3RightGrid.ColumnWidth = {'1x'};
            app.T3RightGrid.RowHeight = {68, 38, '1.22x', '0.90x'};
            app.T3RightGrid.ColumnSpacing = 8;
            app.T3RightGrid.RowSpacing = 8;
            app.T3RightGrid.Padding = [0 0 0 0];
            app.T3RightGrid.BackgroundColor = [0.945 0.961 0.976];
            app.T3RightGrid.Layout.Row = 1;
            app.T3RightGrid.Layout.Column = 2;

            % Create T3KpiGrid
            app.T3KpiGrid = uigridlayout(app.T3RightGrid);
            app.T3KpiGrid.ColumnWidth = {'1.10x', '1.35x', '0.95x'};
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
            app.T3KpiR2Title.Text = 'R² gốc / R² hiệu chỉnh';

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

            % Create T3StatusGrid
            app.T3StatusGrid = uigridlayout(app.T3RightGrid);
            app.T3StatusGrid.ColumnWidth = {'1x', 76, 76, 78};
            app.T3StatusGrid.RowHeight = {'1x'};
            app.T3StatusGrid.ColumnSpacing = 6;
            app.T3StatusGrid.RowSpacing = 0;
            app.T3StatusGrid.Padding = [0 0 0 0];
            app.T3StatusGrid.BackgroundColor = [0.945 0.961 0.976];
            app.T3StatusGrid.Layout.Row = 2;
            app.T3StatusGrid.Layout.Column = 1;

            % Create T3NoteLbl
            app.T3NoteLbl = uilabel(app.T3StatusGrid);
            app.T3NoteLbl.VerticalAlignment = 'top';
            app.T3NoteLbl.WordWrap = 'on';
            app.T3NoteLbl.FontName = 'Segoe UI';
            app.T3NoteLbl.FontSize = 9.5;
            app.T3NoteLbl.FontColor = [0.278 0.333 0.412];
            app.T3NoteLbl.Layout.Row = 1;
            app.T3NoteLbl.Layout.Column = 1;
            app.T3NoteLbl.Text = 'Nhấn "Hồi quy & Dự đoán" (Ctrl+Enter) hoặc "So sánh & Xếp hạng 6 mô hình".';

            % Create T3ExportPngBtn
            app.T3ExportPngBtn = uibutton(app.T3StatusGrid, 'push');
            app.T3ExportPngBtn.ButtonPushedFcn = createCallbackFcn(app, @T3ExportPngPushed, true);
            app.T3ExportPngBtn.BackgroundColor = [1 1 1];
            app.T3ExportPngBtn.FontName = 'Segoe UI';
            app.T3ExportPngBtn.FontSize = 9.5;
            app.T3ExportPngBtn.FontWeight = 'bold';
            app.T3ExportPngBtn.FontColor = [0.059 0.165 0.373];
            app.T3ExportPngBtn.Layout.Row = 1;
            app.T3ExportPngBtn.Layout.Column = 2;
            app.T3ExportPngBtn.Text = 'Xuất PNG';
            app.T3ExportPngBtn.Tooltip = {'Xuất đồ thị hiện tại ra tệp ảnh PNG độ phân giải 300 DPI'};

            % Create T3ExportCsvBtn
            app.T3ExportCsvBtn = uibutton(app.T3StatusGrid, 'push');
            app.T3ExportCsvBtn.ButtonPushedFcn = createCallbackFcn(app, @T3ExportCsvPushed, true);
            app.T3ExportCsvBtn.BackgroundColor = [1 1 1];
            app.T3ExportCsvBtn.FontName = 'Segoe UI';
            app.T3ExportCsvBtn.FontSize = 9.5;
            app.T3ExportCsvBtn.FontWeight = 'bold';
            app.T3ExportCsvBtn.FontColor = [0.059 0.165 0.373];
            app.T3ExportCsvBtn.Layout.Row = 1;
            app.T3ExportCsvBtn.Layout.Column = 3;
            app.T3ExportCsvBtn.Text = 'Xuất CSV';
            app.T3ExportCsvBtn.Tooltip = {'Xuất bảng kết quả hiện tại ra tệp CSV (UTF-8 BOM cho Excel)'};

            % Create T3CopyBtn
            app.T3CopyBtn = uibutton(app.T3StatusGrid, 'push');
            app.T3CopyBtn.ButtonPushedFcn = createCallbackFcn(app, @T3CopyPushed, true);
            app.T3CopyBtn.BackgroundColor = [1 1 1];
            app.T3CopyBtn.FontName = 'Segoe UI';
            app.T3CopyBtn.FontSize = 9.5;
            app.T3CopyBtn.FontWeight = 'bold';
            app.T3CopyBtn.FontColor = [0.059 0.165 0.373];
            app.T3CopyBtn.Layout.Row = 1;
            app.T3CopyBtn.Layout.Column = 4;
            app.T3CopyBtn.Text = 'Sao chép';
            app.T3CopyBtn.Tooltip = {'Sao chép nhanh tóm tắt kết quả tính vào clipboard'};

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
            app.T3Table.ColumnName = {'Hạng', 'Mô hình', 'Phương trình', 'R² gốc', 'R² h.chỉnh', 'R² t.tính', 'RMSE'};
            app.T3Table.ColumnWidth = {50, 124, '1x', 66, 78, 74, 62};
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
            app.T4Grid.ColumnWidth = {365, '1x'};
            app.T4Grid.RowHeight = {'1x'};
            app.T4Grid.ColumnSpacing = 10;
            app.T4Grid.RowSpacing = 10;
            app.T4Grid.Padding = [10 10 10 10];
            app.T4Grid.BackgroundColor = [0.945 0.961 0.976];

            % Create T4InputPanel
            app.T4InputPanel = uipanel(app.T4Grid);
            app.T4InputPanel.ForegroundColor = [0.059 0.165 0.373];
            app.T4InputPanel.BorderType = 'line';
            app.T4InputPanel.Title = 'Thiết lập tính đạo hàm cấp 1 & cấp 2';
            app.T4InputPanel.BackgroundColor = [1 1 1];
            app.T4InputPanel.FontName = 'Segoe UI';
            app.T4InputPanel.FontWeight = 'bold';
            app.T4InputPanel.FontSize = 11;
            app.T4InputPanel.Layout.Row = 1;
            app.T4InputPanel.Layout.Column = 1;

            % Create T4InputGrid
            app.T4InputGrid = uigridlayout(app.T4InputPanel);
            app.T4InputGrid.ColumnWidth = {108, '1x'};
            app.T4InputGrid.RowHeight = {25, 25, 25, 38, 38, 25, 25, 25, 25, 30, 28, 26, 18, '1x'};
            app.T4InputGrid.ColumnSpacing = 8;
            app.T4InputGrid.RowSpacing = 5;
            app.T4InputGrid.Padding = [10 8 10 8];
            app.T4InputGrid.BackgroundColor = [1 1 1];

            % Create T4PresetLbl
            app.T4PresetLbl = uilabel(app.T4InputGrid);
            app.T4PresetLbl.HorizontalAlignment = 'left';
            app.T4PresetLbl.FontName = 'Segoe UI';
            app.T4PresetLbl.FontSize = 10.5;
            app.T4PresetLbl.FontWeight = 'bold';
            app.T4PresetLbl.FontColor = [0.059 0.09 0.165];
            app.T4PresetLbl.Layout.Row = 1;
            app.T4PresetLbl.Layout.Column = 1;
            app.T4PresetLbl.Text = 'Ví dụ mẫu:';

            % Create T4PresetDD
            app.T4PresetDD = uidropdown(app.T4InputGrid);
            app.T4PresetDD.Items = {'Hàm số: e^x tại x₀ = 1', 'Dữ liệu (x,y): sin(x) tại x₀ = 0.5', 'Lagrange lưới không đều (x₀ = 0.85)', 'Ngoại suy Richardson: sin(x)*e^(0.3x)', 'Đạo hàm cấp 2: x^4 - 2x^2 tại x₀ = 1'};
            app.T4PresetDD.ValueChangedFcn = createCallbackFcn(app, @T4PresetChanged, true);
            app.T4PresetDD.FontName = 'Segoe UI';
            app.T4PresetDD.FontSize = 10.5;
            app.T4PresetDD.FontColor = [0.059 0.09 0.165];
            app.T4PresetDD.BackgroundColor = [1 1 1];
            app.T4PresetDD.Layout.Row = 1;
            app.T4PresetDD.Layout.Column = 2;
            app.T4PresetDD.Value = 'Hàm số: e^x tại x₀ = 1';
            app.T4PresetDD.Tooltip = {'Chọn nhanh bài toán đạo hàm cấp 1, cấp 2, Richardson hoặc Lagrange'};

            % Create T4ModeLbl
            app.T4ModeLbl = uilabel(app.T4InputGrid);
            app.T4ModeLbl.HorizontalAlignment = 'left';
            app.T4ModeLbl.FontName = 'Segoe UI';
            app.T4ModeLbl.FontSize = 10.5;
            app.T4ModeLbl.FontWeight = 'bold';
            app.T4ModeLbl.FontColor = [0.059 0.09 0.165];
            app.T4ModeLbl.Layout.Row = 2;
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
            app.T4ModeDD.Layout.Row = 2;
            app.T4ModeDD.Layout.Column = 2;
            app.T4ModeDD.Value = 'Hàm số f(x)';

            % Create T4FxLbl
            app.T4FxLbl = uilabel(app.T4InputGrid);
            app.T4FxLbl.HorizontalAlignment = 'left';
            app.T4FxLbl.FontName = 'Segoe UI';
            app.T4FxLbl.FontSize = 10.5;
            app.T4FxLbl.FontWeight = 'bold';
            app.T4FxLbl.FontColor = [0.059 0.09 0.165];
            app.T4FxLbl.Layout.Row = 3;
            app.T4FxLbl.Layout.Column = 1;
            app.T4FxLbl.Text = 'Hàm số f(x):';

            % Create T4FxEdit
            app.T4FxEdit = uieditfield(app.T4InputGrid, 'text');
            app.T4FxEdit.FontName = 'Consolas';
            app.T4FxEdit.FontSize = 10.5;
            app.T4FxEdit.FontColor = [0.059 0.09 0.165];
            app.T4FxEdit.BackgroundColor = [1 1 1];
            app.T4FxEdit.Layout.Row = 3;
            app.T4FxEdit.Layout.Column = 2;
            app.T4FxEdit.Value = 'exp(x)';

            % Create T4XLbl
            app.T4XLbl = uilabel(app.T4InputGrid);
            app.T4XLbl.HorizontalAlignment = 'left';
            app.T4XLbl.FontName = 'Segoe UI';
            app.T4XLbl.FontSize = 10.5;
            app.T4XLbl.FontWeight = 'bold';
            app.T4XLbl.FontColor = [0.059 0.09 0.165];
            app.T4XLbl.Layout.Row = 4;
            app.T4XLbl.Layout.Column = 1;
            app.T4XLbl.Text = 'Mảng x:';

            % Create T4XEdit
            app.T4XEdit = uitextarea(app.T4InputGrid);
            app.T4XEdit.ValueChangedFcn = createCallbackFcn(app, @T4XChanged, true);
            app.T4XEdit.Editable = 'on';
            app.T4XEdit.FontName = 'Consolas';
            app.T4XEdit.FontSize = 9.5;
            app.T4XEdit.FontColor = [0.059 0.09 0.165];
            app.T4XEdit.BackgroundColor = [1 1 1];
            app.T4XEdit.Layout.Row = 4;
            app.T4XEdit.Layout.Column = 2;
            app.T4XEdit.Value = {'0, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7, 0.8, 0.9, 1.0'};

            % Create T4YLbl
            app.T4YLbl = uilabel(app.T4InputGrid);
            app.T4YLbl.HorizontalAlignment = 'left';
            app.T4YLbl.FontName = 'Segoe UI';
            app.T4YLbl.FontSize = 10.5;
            app.T4YLbl.FontWeight = 'bold';
            app.T4YLbl.FontColor = [0.059 0.09 0.165];
            app.T4YLbl.Layout.Row = 5;
            app.T4YLbl.Layout.Column = 1;
            app.T4YLbl.Text = 'Mảng y:';

            % Create T4YEdit
            app.T4YEdit = uitextarea(app.T4InputGrid);
            app.T4YEdit.Editable = 'on';
            app.T4YEdit.FontName = 'Consolas';
            app.T4YEdit.FontSize = 9.5;
            app.T4YEdit.FontColor = [0.059 0.09 0.165];
            app.T4YEdit.BackgroundColor = [1 1 1];
            app.T4YEdit.Layout.Row = 5;
            app.T4YEdit.Layout.Column = 2;
            app.T4YEdit.Value = {'0, 0.09983, 0.19867, 0.29552, 0.38942, 0.47943, 0.56464, 0.64422, 0.71736, 0.78333, 0.84147'};

            % Create T4X0Lbl
            app.T4X0Lbl = uilabel(app.T4InputGrid);
            app.T4X0Lbl.HorizontalAlignment = 'left';
            app.T4X0Lbl.FontName = 'Segoe UI';
            app.T4X0Lbl.FontSize = 10.5;
            app.T4X0Lbl.FontWeight = 'bold';
            app.T4X0Lbl.FontColor = [0.059 0.09 0.165];
            app.T4X0Lbl.Layout.Row = 6;
            app.T4X0Lbl.Layout.Column = 1;
            app.T4X0Lbl.Text = 'Điểm tính x₀:';

            % Create T4X0Edit
            app.T4X0Edit = uieditfield(app.T4InputGrid, 'numeric');
            app.T4X0Edit.ValueDisplayFormat = '%.8g';
            app.T4X0Edit.FontName = 'Consolas';
            app.T4X0Edit.FontSize = 11;
            app.T4X0Edit.FontColor = [0.059 0.09 0.165];
            app.T4X0Edit.BackgroundColor = [1 1 1];
            app.T4X0Edit.Layout.Row = 6;
            app.T4X0Edit.Layout.Column = 2;
            app.T4X0Edit.Value = 1;

            % Create T4HLbl
            app.T4HLbl = uilabel(app.T4InputGrid);
            app.T4HLbl.HorizontalAlignment = 'left';
            app.T4HLbl.FontName = 'Segoe UI';
            app.T4HLbl.FontSize = 10.5;
            app.T4HLbl.FontWeight = 'bold';
            app.T4HLbl.FontColor = [0.059 0.09 0.165];
            app.T4HLbl.Layout.Row = 7;
            app.T4HLbl.Layout.Column = 1;
            app.T4HLbl.Text = 'Bước tính h:';

            % Create T4HEdit
            app.T4HEdit = uieditfield(app.T4InputGrid, 'numeric');
            app.T4HEdit.ValueDisplayFormat = '%.8g';
            app.T4HEdit.FontName = 'Consolas';
            app.T4HEdit.FontSize = 11;
            app.T4HEdit.FontColor = [0.059 0.09 0.165];
            app.T4HEdit.BackgroundColor = [1 1 1];
            app.T4HEdit.Layout.Row = 7;
            app.T4HEdit.Layout.Column = 2;
            app.T4HEdit.Value = 0.05;
            app.T4HEdit.Limits = [1e-12 Inf];

            % Create T4MethodLbl
            app.T4MethodLbl = uilabel(app.T4InputGrid);
            app.T4MethodLbl.HorizontalAlignment = 'left';
            app.T4MethodLbl.FontName = 'Segoe UI';
            app.T4MethodLbl.FontSize = 10.5;
            app.T4MethodLbl.FontWeight = 'bold';
            app.T4MethodLbl.FontColor = [0.059 0.09 0.165];
            app.T4MethodLbl.Layout.Row = 8;
            app.T4MethodLbl.Layout.Column = 1;
            app.T4MethodLbl.Text = 'Phương pháp:';

            % Create T4MethodDD
            app.T4MethodDD = uidropdown(app.T4InputGrid);
            app.T4MethodDD.Items = {'Xấp xỉ tiến', 'Xấp xỉ lùi', 'Xấp xỉ trung tâm', 'Đạo hàm nội suy Lagrange', 'Ngoại suy Richardson', 'Đạo hàm cấp 2 (Tiến)', 'Đạo hàm cấp 2 (Lùi)', 'Đạo hàm cấp 2 (Trung tâm)'};
            app.T4MethodDD.ValueChangedFcn = createCallbackFcn(app, @T4MethodChanged, true);
            app.T4MethodDD.FontName = 'Segoe UI';
            app.T4MethodDD.FontSize = 10.5;
            app.T4MethodDD.FontColor = [0.059 0.09 0.165];
            app.T4MethodDD.BackgroundColor = [1 1 1];
            app.T4MethodDD.Layout.Row = 8;
            app.T4MethodDD.Layout.Column = 2;
            app.T4MethodDD.Value = 'Xấp xỉ trung tâm';
            app.T4MethodDD.Tooltip = {'Hỗ trợ đạo hàm cấp 1 (sai phân, Lagrange, Richardson) và đạo hàm cấp 2'};

            % Create T4OrderLbl
            app.T4OrderLbl = uilabel(app.T4InputGrid);
            app.T4OrderLbl.HorizontalAlignment = 'left';
            app.T4OrderLbl.FontName = 'Segoe UI';
            app.T4OrderLbl.FontSize = 10.5;
            app.T4OrderLbl.FontWeight = 'bold';
            app.T4OrderLbl.FontColor = [0.059 0.09 0.165];
            app.T4OrderLbl.Layout.Row = 9;
            app.T4OrderLbl.Layout.Column = 1;
            app.T4OrderLbl.Text = 'Bậc sai số:';

            % Create T4OrderDD
            app.T4OrderDD = uidropdown(app.T4InputGrid);
            app.T4OrderDD.Items = {'O(h)', 'O(h²)', 'O(h⁴)'};
            app.T4OrderDD.FontName = 'Segoe UI';
            app.T4OrderDD.FontSize = 10.5;
            app.T4OrderDD.FontColor = [0.059 0.09 0.165];
            app.T4OrderDD.BackgroundColor = [1 1 1];
            app.T4OrderDD.Layout.Row = 9;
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
            app.T4CalcBtn.Layout.Row = 10;
            app.T4CalcBtn.Layout.Column = [1 2];
            app.T4CalcBtn.Text = 'Tính đạo hàm (Ctrl+Enter)';
            app.T4CalcBtn.Tooltip = {'Tính đạo hàm cấp 1 hoặc cấp 2 tại x₀ và vẽ tiếp tuyến / parabol mật tiếp'};

            % Create T4CompareBtn
            app.T4CompareBtn = uibutton(app.T4InputGrid, 'push');
            app.T4CompareBtn.ButtonPushedFcn = createCallbackFcn(app, @T4ComparePushed, true);
            app.T4CompareBtn.BackgroundColor = [0.878 0.906 1];
            app.T4CompareBtn.FontName = 'Segoe UI';
            app.T4CompareBtn.FontSize = 11;
            app.T4CompareBtn.FontWeight = 'bold';
            app.T4CompareBtn.FontColor = [0.118 0.227 0.541];
            app.T4CompareBtn.Layout.Row = 11;
            app.T4CompareBtn.Layout.Column = [1 2];
            app.T4CompareBtn.Text = 'So sánh các phương pháp';
            app.T4CompareBtn.Tooltip = {'Đối chiếu sai số giữa tất cả các công thức cùng cấp đạo hàm'};

            % Create T4ToolGrid
            app.T4ToolGrid = uigridlayout(app.T4InputGrid);
            app.T4ToolGrid.ColumnWidth = {'1x', '1x'};
            app.T4ToolGrid.RowHeight = {'1x'};
            app.T4ToolGrid.ColumnSpacing = 8;
            app.T4ToolGrid.RowSpacing = 0;
            app.T4ToolGrid.Padding = [0 0 0 0];
            app.T4ToolGrid.BackgroundColor = [1 1 1];
            app.T4ToolGrid.Layout.Row = 12;
            app.T4ToolGrid.Layout.Column = [1 2];

            % Create T4ImportBtn
            app.T4ImportBtn = uibutton(app.T4ToolGrid, 'push');
            app.T4ImportBtn.ButtonPushedFcn = createCallbackFcn(app, @T4ImportPushed, true);
            app.T4ImportBtn.BackgroundColor = [0.973 0.98 0.988];
            app.T4ImportBtn.FontName = 'Segoe UI';
            app.T4ImportBtn.FontSize = 11;
            app.T4ImportBtn.FontWeight = 'normal';
            app.T4ImportBtn.FontColor = [0.059 0.09 0.165];
            app.T4ImportBtn.Layout.Row = 1;
            app.T4ImportBtn.Layout.Column = 1;
            app.T4ImportBtn.Text = 'Nhập CSV/Excel';
            app.T4ImportBtn.Tooltip = {'Nhập bảng (x, y) từ tệp ngoài và tự chuyển sang chế độ Dữ liệu (x, y)'};

            % Create T4ClearBtn
            app.T4ClearBtn = uibutton(app.T4ToolGrid, 'push');
            app.T4ClearBtn.ButtonPushedFcn = createCallbackFcn(app, @T4ClearPushed, true);
            app.T4ClearBtn.BackgroundColor = [0.973 0.98 0.988];
            app.T4ClearBtn.FontName = 'Segoe UI';
            app.T4ClearBtn.FontSize = 11;
            app.T4ClearBtn.FontWeight = 'normal';
            app.T4ClearBtn.FontColor = [0.059 0.09 0.165];
            app.T4ClearBtn.Layout.Row = 1;
            app.T4ClearBtn.Layout.Column = 2;
            app.T4ClearBtn.Text = 'Xóa kết quả';

            % Create T4FormulaLbl
            app.T4FormulaLbl = uilabel(app.T4InputGrid);
            app.T4FormulaLbl.HorizontalAlignment = 'left';
            app.T4FormulaLbl.FontName = 'Segoe UI';
            app.T4FormulaLbl.FontSize = 10;
            app.T4FormulaLbl.FontWeight = 'bold';
            app.T4FormulaLbl.FontColor = [0.059 0.165 0.373];
            app.T4FormulaLbl.Layout.Row = 13;
            app.T4FormulaLbl.Layout.Column = [1 2];
            app.T4FormulaLbl.Text = 'Công thức áp dụng:';

            % Create T4FormulaArea
            app.T4FormulaArea = uitextarea(app.T4InputGrid);
            app.T4FormulaArea.Editable = 'off';
            app.T4FormulaArea.FontName = 'Consolas';
            app.T4FormulaArea.FontSize = 9.5;
            app.T4FormulaArea.FontColor = [0.059 0.09 0.165];
            app.T4FormulaArea.BackgroundColor = [0.973 0.98 0.988];
            app.T4FormulaArea.Layout.Row = 14;
            app.T4FormulaArea.Layout.Column = [1 2];
            app.T4FormulaArea.Value = {'f''(x₀) ≈ [f(x₀ + h) - f(x₀ - h)] / (2h)'};

            % Create T4RightGrid
            app.T4RightGrid = uigridlayout(app.T4Grid);
            app.T4RightGrid.ColumnWidth = {'1x'};
            app.T4RightGrid.RowHeight = {68, 38, '1.22x', '0.90x'};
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

            % Create T4StatusGrid
            app.T4StatusGrid = uigridlayout(app.T4RightGrid);
            app.T4StatusGrid.ColumnWidth = {'1x', 76, 76, 78};
            app.T4StatusGrid.RowHeight = {'1x'};
            app.T4StatusGrid.ColumnSpacing = 6;
            app.T4StatusGrid.RowSpacing = 0;
            app.T4StatusGrid.Padding = [0 0 0 0];
            app.T4StatusGrid.BackgroundColor = [0.945 0.961 0.976];
            app.T4StatusGrid.Layout.Row = 2;
            app.T4StatusGrid.Layout.Column = 1;

            % Create T4NoteLbl
            app.T4NoteLbl = uilabel(app.T4StatusGrid);
            app.T4NoteLbl.VerticalAlignment = 'top';
            app.T4NoteLbl.WordWrap = 'on';
            app.T4NoteLbl.FontName = 'Segoe UI';
            app.T4NoteLbl.FontSize = 9.5;
            app.T4NoteLbl.FontColor = [0.278 0.333 0.412];
            app.T4NoteLbl.Layout.Row = 1;
            app.T4NoteLbl.Layout.Column = 1;
            app.T4NoteLbl.Text = 'Đồ thị hiển thị tiếp tuyến (cấp 1) hoặc parabol mật tiếp (cấp 2); bảng bên dưới hiển thị Richardson / so sánh.';

            % Create T4ExportPngBtn
            app.T4ExportPngBtn = uibutton(app.T4StatusGrid, 'push');
            app.T4ExportPngBtn.ButtonPushedFcn = createCallbackFcn(app, @T4ExportPngPushed, true);
            app.T4ExportPngBtn.BackgroundColor = [1 1 1];
            app.T4ExportPngBtn.FontName = 'Segoe UI';
            app.T4ExportPngBtn.FontSize = 9.5;
            app.T4ExportPngBtn.FontWeight = 'bold';
            app.T4ExportPngBtn.FontColor = [0.059 0.165 0.373];
            app.T4ExportPngBtn.Layout.Row = 1;
            app.T4ExportPngBtn.Layout.Column = 2;
            app.T4ExportPngBtn.Text = 'Xuất PNG';
            app.T4ExportPngBtn.Tooltip = {'Xuất đồ thị hiện tại ra tệp ảnh PNG độ phân giải 300 DPI'};

            % Create T4ExportCsvBtn
            app.T4ExportCsvBtn = uibutton(app.T4StatusGrid, 'push');
            app.T4ExportCsvBtn.ButtonPushedFcn = createCallbackFcn(app, @T4ExportCsvPushed, true);
            app.T4ExportCsvBtn.BackgroundColor = [1 1 1];
            app.T4ExportCsvBtn.FontName = 'Segoe UI';
            app.T4ExportCsvBtn.FontSize = 9.5;
            app.T4ExportCsvBtn.FontWeight = 'bold';
            app.T4ExportCsvBtn.FontColor = [0.059 0.165 0.373];
            app.T4ExportCsvBtn.Layout.Row = 1;
            app.T4ExportCsvBtn.Layout.Column = 3;
            app.T4ExportCsvBtn.Text = 'Xuất CSV';
            app.T4ExportCsvBtn.Tooltip = {'Xuất bảng kết quả hiện tại ra tệp CSV (UTF-8 BOM cho Excel)'};

            % Create T4CopyBtn
            app.T4CopyBtn = uibutton(app.T4StatusGrid, 'push');
            app.T4CopyBtn.ButtonPushedFcn = createCallbackFcn(app, @T4CopyPushed, true);
            app.T4CopyBtn.BackgroundColor = [1 1 1];
            app.T4CopyBtn.FontName = 'Segoe UI';
            app.T4CopyBtn.FontSize = 9.5;
            app.T4CopyBtn.FontWeight = 'bold';
            app.T4CopyBtn.FontColor = [0.059 0.165 0.373];
            app.T4CopyBtn.Layout.Row = 1;
            app.T4CopyBtn.Layout.Column = 4;
            app.T4CopyBtn.Text = 'Sao chép';
            app.T4CopyBtn.Tooltip = {'Sao chép nhanh tóm tắt kết quả tính vào clipboard'};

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
            title(app.T4Axes, 'Đồ thị hàm số và tiếp tuyến / độ cong tại x₀')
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

            % Create T4Table
            app.T4Table = uitable(app.T4RightGrid);
            app.T4Table.ColumnName = {'Phương pháp', 'Bậc sai số', 'Giá trị đạo hàm', 'Sai số', 'Ghi chú'};
            app.T4Table.ColumnWidth = {152, 76, 114, 92, '1x'};
            app.T4Table.RowName = {};
            app.T4Table.FontName = 'Segoe UI';
            app.T4Table.FontSize = 10;
            app.T4Table.ForegroundColor = [0.059 0.09 0.165];
            app.T4Table.BackgroundColor = [1 1 1; 0.973 0.98 0.988];
            app.T4Table.Layout.Row = 4;
            app.T4Table.Layout.Column = 1;

            % Create Tab5TichPhan
            app.Tab5TichPhan = uitab(app.TabGroup);
            app.Tab5TichPhan.Title = '5. Tích phân';
            app.Tab5TichPhan.BackgroundColor = [0.945 0.961 0.976];

            % Create T5Grid
            app.T5Grid = uigridlayout(app.Tab5TichPhan);
            app.T5Grid.ColumnWidth = {365, '1x'};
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
            app.T5InputGrid.ColumnWidth = {108, '1x'};
            app.T5InputGrid.RowHeight = {25, 25, 25, 38, 38, 25, 25, 25, 25, 25, 30, 28, 26, '1x'};
            app.T5InputGrid.ColumnSpacing = 8;
            app.T5InputGrid.RowSpacing = 5;
            app.T5InputGrid.Padding = [10 8 10 8];
            app.T5InputGrid.BackgroundColor = [1 1 1];

            % Create T5PresetLbl
            app.T5PresetLbl = uilabel(app.T5InputGrid);
            app.T5PresetLbl.HorizontalAlignment = 'left';
            app.T5PresetLbl.FontName = 'Segoe UI';
            app.T5PresetLbl.FontSize = 10.5;
            app.T5PresetLbl.FontWeight = 'bold';
            app.T5PresetLbl.FontColor = [0.059 0.09 0.165];
            app.T5PresetLbl.Layout.Row = 1;
            app.T5PresetLbl.Layout.Column = 1;
            app.T5PresetLbl.Text = 'Ví dụ mẫu:';

            % Create T5PresetDD
            app.T5PresetDD = uidropdown(app.T5InputGrid);
            app.T5PresetDD.Items = {'Lab7: x^3*sin(x) trên [0, 1] (N=12)', 'Đa thức bậc 3 (N=7 lẻ, Simpson hỗn hợp)', 'Dữ liệu (x,y) lưới không đều', 'Hàm âm: sin(x) - 1.5 trên [0, pi]', 'Đa thức bậc 9 (Gauss-Legendre 5 điểm)'};
            app.T5PresetDD.ValueChangedFcn = createCallbackFcn(app, @T5PresetChanged, true);
            app.T5PresetDD.FontName = 'Segoe UI';
            app.T5PresetDD.FontSize = 10.5;
            app.T5PresetDD.FontColor = [0.059 0.09 0.165];
            app.T5PresetDD.BackgroundColor = [1 1 1];
            app.T5PresetDD.Layout.Row = 1;
            app.T5PresetDD.Layout.Column = 2;
            app.T5PresetDD.Value = 'Lab7: x^3*sin(x) trên [0, 1] (N=12)';
            app.T5PresetDD.Tooltip = {'Chọn nhanh bài toán tích phân mẫu gồm cả hàm âm, Romberg và Gauss-Legendre'};

            % Create T5ModeLbl
            app.T5ModeLbl = uilabel(app.T5InputGrid);
            app.T5ModeLbl.HorizontalAlignment = 'left';
            app.T5ModeLbl.FontName = 'Segoe UI';
            app.T5ModeLbl.FontSize = 10.5;
            app.T5ModeLbl.FontWeight = 'bold';
            app.T5ModeLbl.FontColor = [0.059 0.09 0.165];
            app.T5ModeLbl.Layout.Row = 2;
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
            app.T5ModeDD.Layout.Row = 2;
            app.T5ModeDD.Layout.Column = 2;
            app.T5ModeDD.Value = 'Hàm số f(x)';

            % Create T5FxLbl
            app.T5FxLbl = uilabel(app.T5InputGrid);
            app.T5FxLbl.HorizontalAlignment = 'left';
            app.T5FxLbl.FontName = 'Segoe UI';
            app.T5FxLbl.FontSize = 10.5;
            app.T5FxLbl.FontWeight = 'bold';
            app.T5FxLbl.FontColor = [0.059 0.09 0.165];
            app.T5FxLbl.Layout.Row = 3;
            app.T5FxLbl.Layout.Column = 1;
            app.T5FxLbl.Text = 'Hàm số f(x):';

            % Create T5FxEdit
            app.T5FxEdit = uieditfield(app.T5InputGrid, 'text');
            app.T5FxEdit.FontName = 'Consolas';
            app.T5FxEdit.FontSize = 10.5;
            app.T5FxEdit.FontColor = [0.059 0.09 0.165];
            app.T5FxEdit.BackgroundColor = [1 1 1];
            app.T5FxEdit.Layout.Row = 3;
            app.T5FxEdit.Layout.Column = 2;
            app.T5FxEdit.Value = 'x^3 * sin(x)';

            % Create T5XLbl
            app.T5XLbl = uilabel(app.T5InputGrid);
            app.T5XLbl.HorizontalAlignment = 'left';
            app.T5XLbl.FontName = 'Segoe UI';
            app.T5XLbl.FontSize = 10.5;
            app.T5XLbl.FontWeight = 'bold';
            app.T5XLbl.FontColor = [0.059 0.09 0.165];
            app.T5XLbl.Layout.Row = 4;
            app.T5XLbl.Layout.Column = 1;
            app.T5XLbl.Text = 'Mảng x:';

            % Create T5XEdit
            app.T5XEdit = uitextarea(app.T5InputGrid);
            app.T5XEdit.ValueChangedFcn = createCallbackFcn(app, @T5XChanged, true);
            app.T5XEdit.Editable = 'on';
            app.T5XEdit.FontName = 'Consolas';
            app.T5XEdit.FontSize = 9.5;
            app.T5XEdit.FontColor = [0.059 0.09 0.165];
            app.T5XEdit.BackgroundColor = [1 1 1];
            app.T5XEdit.Layout.Row = 4;
            app.T5XEdit.Layout.Column = 2;
            app.T5XEdit.Value = {'0, 0.25, 0.5, 0.75, 1.0, 1.25, 1.5'};

            % Create T5YLbl
            app.T5YLbl = uilabel(app.T5InputGrid);
            app.T5YLbl.HorizontalAlignment = 'left';
            app.T5YLbl.FontName = 'Segoe UI';
            app.T5YLbl.FontSize = 10.5;
            app.T5YLbl.FontWeight = 'bold';
            app.T5YLbl.FontColor = [0.059 0.09 0.165];
            app.T5YLbl.Layout.Row = 5;
            app.T5YLbl.Layout.Column = 1;
            app.T5YLbl.Text = 'Mảng y:';

            % Create T5YEdit
            app.T5YEdit = uitextarea(app.T5InputGrid);
            app.T5YEdit.Editable = 'on';
            app.T5YEdit.FontName = 'Consolas';
            app.T5YEdit.FontSize = 9.5;
            app.T5YEdit.FontColor = [0.059 0.09 0.165];
            app.T5YEdit.BackgroundColor = [1 1 1];
            app.T5YEdit.Layout.Row = 5;
            app.T5YEdit.Layout.Column = 2;
            app.T5YEdit.Value = {'0, 0.00386, 0.05993, 0.28759, 0.84147, 1.85348, 3.36654'};

            % Create T5ALbl
            app.T5ALbl = uilabel(app.T5InputGrid);
            app.T5ALbl.HorizontalAlignment = 'left';
            app.T5ALbl.FontName = 'Segoe UI';
            app.T5ALbl.FontSize = 10.5;
            app.T5ALbl.FontWeight = 'bold';
            app.T5ALbl.FontColor = [0.059 0.09 0.165];
            app.T5ALbl.Layout.Row = 6;
            app.T5ALbl.Layout.Column = 1;
            app.T5ALbl.Text = 'Cận dưới a:';

            % Create T5AEdit
            app.T5AEdit = uieditfield(app.T5InputGrid, 'numeric');
            app.T5AEdit.ValueDisplayFormat = '%.8g';
            app.T5AEdit.FontName = 'Consolas';
            app.T5AEdit.FontSize = 11;
            app.T5AEdit.FontColor = [0.059 0.09 0.165];
            app.T5AEdit.BackgroundColor = [1 1 1];
            app.T5AEdit.Layout.Row = 6;
            app.T5AEdit.Layout.Column = 2;
            app.T5AEdit.Value = 0;

            % Create T5BLbl
            app.T5BLbl = uilabel(app.T5InputGrid);
            app.T5BLbl.HorizontalAlignment = 'left';
            app.T5BLbl.FontName = 'Segoe UI';
            app.T5BLbl.FontSize = 10.5;
            app.T5BLbl.FontWeight = 'bold';
            app.T5BLbl.FontColor = [0.059 0.09 0.165];
            app.T5BLbl.Layout.Row = 7;
            app.T5BLbl.Layout.Column = 1;
            app.T5BLbl.Text = 'Cận trên b:';

            % Create T5BEdit
            app.T5BEdit = uieditfield(app.T5InputGrid, 'numeric');
            app.T5BEdit.ValueDisplayFormat = '%.8g';
            app.T5BEdit.FontName = 'Consolas';
            app.T5BEdit.FontSize = 11;
            app.T5BEdit.FontColor = [0.059 0.09 0.165];
            app.T5BEdit.BackgroundColor = [1 1 1];
            app.T5BEdit.Layout.Row = 7;
            app.T5BEdit.Layout.Column = 2;
            app.T5BEdit.Value = 1;

            % Create T5NLbl
            app.T5NLbl = uilabel(app.T5InputGrid);
            app.T5NLbl.HorizontalAlignment = 'left';
            app.T5NLbl.FontName = 'Segoe UI';
            app.T5NLbl.FontSize = 10.5;
            app.T5NLbl.FontWeight = 'bold';
            app.T5NLbl.FontColor = [0.059 0.09 0.165];
            app.T5NLbl.Layout.Row = 8;
            app.T5NLbl.Layout.Column = 1;
            app.T5NLbl.Text = 'Số đoạn N:';

            % Create T5NEdit
            app.T5NEdit = uieditfield(app.T5InputGrid, 'numeric');
            app.T5NEdit.ValueDisplayFormat = '%.0f';
            app.T5NEdit.FontName = 'Consolas';
            app.T5NEdit.FontSize = 11;
            app.T5NEdit.FontColor = [0.059 0.09 0.165];
            app.T5NEdit.BackgroundColor = [1 1 1];
            app.T5NEdit.Layout.Row = 8;
            app.T5NEdit.Layout.Column = 2;
            app.T5NEdit.Value = 12;
            app.T5NEdit.Limits = [1 1000000];
            app.T5NEdit.RoundFractionalValues = 'on';
            app.T5NEdit.Tooltip = {'Số đoạn chia N (với Gauss-Legendre: số đoạn con chia ghép; Romberg tự chia 2^k)'};

            % Create T5MethodLbl
            app.T5MethodLbl = uilabel(app.T5InputGrid);
            app.T5MethodLbl.HorizontalAlignment = 'left';
            app.T5MethodLbl.FontName = 'Segoe UI';
            app.T5MethodLbl.FontSize = 10.5;
            app.T5MethodLbl.FontWeight = 'bold';
            app.T5MethodLbl.FontColor = [0.059 0.09 0.165];
            app.T5MethodLbl.Layout.Row = 9;
            app.T5MethodLbl.Layout.Column = 1;
            app.T5MethodLbl.Text = 'Phương pháp:';

            % Create T5MethodDD
            app.T5MethodDD = uidropdown(app.T5InputGrid);
            app.T5MethodDD.Items = {'Hình thang', 'Simpson 1/3', 'Simpson 3/8', 'Simpson hỗn hợp (1/3 + 3/8)', 'Tích phân Romberg', 'Gauss-Legendre'};
            app.T5MethodDD.ValueChangedFcn = createCallbackFcn(app, @T5MethodChanged, true);
            app.T5MethodDD.FontName = 'Segoe UI';
            app.T5MethodDD.FontSize = 10.5;
            app.T5MethodDD.FontColor = [0.059 0.09 0.165];
            app.T5MethodDD.BackgroundColor = [1 1 1];
            app.T5MethodDD.Layout.Row = 9;
            app.T5MethodDD.Layout.Column = 2;
            app.T5MethodDD.Value = 'Simpson 1/3';
            app.T5MethodDD.Tooltip = {'Gồm Hình thang, Simpson 1/3, 3/8, Hỗn hợp, Romberg và cầu phương Gauss-Legendre'};

            % Create T5GaussLbl
            app.T5GaussLbl = uilabel(app.T5InputGrid);
            app.T5GaussLbl.HorizontalAlignment = 'left';
            app.T5GaussLbl.FontName = 'Segoe UI';
            app.T5GaussLbl.FontSize = 10.5;
            app.T5GaussLbl.FontWeight = 'bold';
            app.T5GaussLbl.FontColor = [0.059 0.09 0.165];
            app.T5GaussLbl.Layout.Row = 10;
            app.T5GaussLbl.Layout.Column = 1;
            app.T5GaussLbl.Text = 'Nút Gauss:';

            % Create T5GaussPtsDD
            app.T5GaussPtsDD = uidropdown(app.T5InputGrid);
            app.T5GaussPtsDD.Items = {'2 điểm', '3 điểm', '4 điểm', '5 điểm'};
            app.T5GaussPtsDD.FontName = 'Segoe UI';
            app.T5GaussPtsDD.FontSize = 10.5;
            app.T5GaussPtsDD.FontColor = [0.059 0.09 0.165];
            app.T5GaussPtsDD.BackgroundColor = [1 1 1];
            app.T5GaussPtsDD.Layout.Row = 10;
            app.T5GaussPtsDD.Layout.Column = 2;
            app.T5GaussPtsDD.Value = '3 điểm';
            app.T5GaussPtsDD.Tooltip = {'Số nút cầu phương Gauss-Legendre trên mỗi đoạn con (chính xác đa thức bậc 2m-1)'};

            % Create T5CalcBtn
            app.T5CalcBtn = uibutton(app.T5InputGrid, 'push');
            app.T5CalcBtn.ButtonPushedFcn = createCallbackFcn(app, @T5CalcPushed, true);
            app.T5CalcBtn.BackgroundColor = [0.114 0.306 0.847];
            app.T5CalcBtn.FontName = 'Segoe UI';
            app.T5CalcBtn.FontSize = 11;
            app.T5CalcBtn.FontWeight = 'bold';
            app.T5CalcBtn.FontColor = [1 1 1];
            app.T5CalcBtn.Layout.Row = 11;
            app.T5CalcBtn.Layout.Column = [1 2];
            app.T5CalcBtn.Text = 'Tính tích phân I (Ctrl+Enter)';
            app.T5CalcBtn.Tooltip = {'Tính tích phân xác định bằng phương pháp đang chọn'};

            % Create T5CompareBtn
            app.T5CompareBtn = uibutton(app.T5InputGrid, 'push');
            app.T5CompareBtn.ButtonPushedFcn = createCallbackFcn(app, @T5ComparePushed, true);
            app.T5CompareBtn.BackgroundColor = [0.878 0.906 1];
            app.T5CompareBtn.FontName = 'Segoe UI';
            app.T5CompareBtn.FontSize = 11;
            app.T5CompareBtn.FontWeight = 'bold';
            app.T5CompareBtn.FontColor = [0.118 0.227 0.541];
            app.T5CompareBtn.Layout.Row = 12;
            app.T5CompareBtn.Layout.Column = [1 2];
            app.T5CompareBtn.Text = 'So sánh các phương pháp';
            app.T5CompareBtn.Tooltip = {'Đối chiếu sai số giữa 6 phương pháp (chế độ Hàm số) hoặc 4 phương pháp (chế độ Dữ liệu)'};

            % Create T5ToolGrid
            app.T5ToolGrid = uigridlayout(app.T5InputGrid);
            app.T5ToolGrid.ColumnWidth = {'1x', '1x'};
            app.T5ToolGrid.RowHeight = {'1x'};
            app.T5ToolGrid.ColumnSpacing = 8;
            app.T5ToolGrid.RowSpacing = 0;
            app.T5ToolGrid.Padding = [0 0 0 0];
            app.T5ToolGrid.BackgroundColor = [1 1 1];
            app.T5ToolGrid.Layout.Row = 13;
            app.T5ToolGrid.Layout.Column = [1 2];

            % Create T5ImportBtn
            app.T5ImportBtn = uibutton(app.T5ToolGrid, 'push');
            app.T5ImportBtn.ButtonPushedFcn = createCallbackFcn(app, @T5ImportPushed, true);
            app.T5ImportBtn.BackgroundColor = [0.973 0.98 0.988];
            app.T5ImportBtn.FontName = 'Segoe UI';
            app.T5ImportBtn.FontSize = 11;
            app.T5ImportBtn.FontWeight = 'normal';
            app.T5ImportBtn.FontColor = [0.059 0.09 0.165];
            app.T5ImportBtn.Layout.Row = 1;
            app.T5ImportBtn.Layout.Column = 1;
            app.T5ImportBtn.Text = 'Nhập CSV/Excel';
            app.T5ImportBtn.Tooltip = {'Nhập bảng (x, y) từ tệp ngoài và tự chuyển sang chế độ Dữ liệu (x, y)'};

            % Create T5ClearBtn
            app.T5ClearBtn = uibutton(app.T5ToolGrid, 'push');
            app.T5ClearBtn.ButtonPushedFcn = createCallbackFcn(app, @T5ClearPushed, true);
            app.T5ClearBtn.BackgroundColor = [0.973 0.98 0.988];
            app.T5ClearBtn.FontName = 'Segoe UI';
            app.T5ClearBtn.FontSize = 11;
            app.T5ClearBtn.FontWeight = 'normal';
            app.T5ClearBtn.FontColor = [0.059 0.09 0.165];
            app.T5ClearBtn.Layout.Row = 1;
            app.T5ClearBtn.Layout.Column = 2;
            app.T5ClearBtn.Text = 'Xóa kết quả';

            % Create T5HintLbl
            app.T5HintLbl = uilabel(app.T5InputGrid);
            app.T5HintLbl.VerticalAlignment = 'top';
            app.T5HintLbl.WordWrap = 'on';
            app.T5HintLbl.FontName = 'Segoe UI';
            app.T5HintLbl.FontSize = 9;
            app.T5HintLbl.FontColor = [0.278 0.333 0.412];
            app.T5HintLbl.Layout.Row = 14;
            app.T5HintLbl.Layout.Column = [1 2];
            app.T5HintLbl.Text = 'Simpson 1/3 cần N chẵn · 3/8 cần N⋮3 · Hỗn hợp mọi N≥3 · Romberg tự tăng tầng · Gauss-Legendre chính xác đa thức bậc 2m-1.';

            % Create T5RightGrid
            app.T5RightGrid = uigridlayout(app.T5Grid);
            app.T5RightGrid.ColumnWidth = {'1x'};
            app.T5RightGrid.RowHeight = {68, 38, '1.22x', '0.90x'};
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

            % Create T5StatusGrid
            app.T5StatusGrid = uigridlayout(app.T5RightGrid);
            app.T5StatusGrid.ColumnWidth = {'1x', 76, 76, 78};
            app.T5StatusGrid.RowHeight = {'1x'};
            app.T5StatusGrid.ColumnSpacing = 6;
            app.T5StatusGrid.RowSpacing = 0;
            app.T5StatusGrid.Padding = [0 0 0 0];
            app.T5StatusGrid.BackgroundColor = [0.945 0.961 0.976];
            app.T5StatusGrid.Layout.Row = 2;
            app.T5StatusGrid.Layout.Column = 1;

            % Create T5NoteLbl
            app.T5NoteLbl = uilabel(app.T5StatusGrid);
            app.T5NoteLbl.VerticalAlignment = 'top';
            app.T5NoteLbl.WordWrap = 'on';
            app.T5NoteLbl.FontName = 'Segoe UI';
            app.T5NoteLbl.FontSize = 9.5;
            app.T5NoteLbl.FontColor = [0.278 0.333 0.412];
            app.T5NoteLbl.Layout.Row = 1;
            app.T5NoteLbl.Layout.Column = 1;
            app.T5NoteLbl.Text = 'Đồ thị tô bóng miền diện tích tích phân (hỗ trợ cả hàm âm và cận đảo a > b).';

            % Create T5ExportPngBtn
            app.T5ExportPngBtn = uibutton(app.T5StatusGrid, 'push');
            app.T5ExportPngBtn.ButtonPushedFcn = createCallbackFcn(app, @T5ExportPngPushed, true);
            app.T5ExportPngBtn.BackgroundColor = [1 1 1];
            app.T5ExportPngBtn.FontName = 'Segoe UI';
            app.T5ExportPngBtn.FontSize = 9.5;
            app.T5ExportPngBtn.FontWeight = 'bold';
            app.T5ExportPngBtn.FontColor = [0.059 0.165 0.373];
            app.T5ExportPngBtn.Layout.Row = 1;
            app.T5ExportPngBtn.Layout.Column = 2;
            app.T5ExportPngBtn.Text = 'Xuất PNG';
            app.T5ExportPngBtn.Tooltip = {'Xuất đồ thị hiện tại ra tệp ảnh PNG độ phân giải 300 DPI'};

            % Create T5ExportCsvBtn
            app.T5ExportCsvBtn = uibutton(app.T5StatusGrid, 'push');
            app.T5ExportCsvBtn.ButtonPushedFcn = createCallbackFcn(app, @T5ExportCsvPushed, true);
            app.T5ExportCsvBtn.BackgroundColor = [1 1 1];
            app.T5ExportCsvBtn.FontName = 'Segoe UI';
            app.T5ExportCsvBtn.FontSize = 9.5;
            app.T5ExportCsvBtn.FontWeight = 'bold';
            app.T5ExportCsvBtn.FontColor = [0.059 0.165 0.373];
            app.T5ExportCsvBtn.Layout.Row = 1;
            app.T5ExportCsvBtn.Layout.Column = 3;
            app.T5ExportCsvBtn.Text = 'Xuất CSV';
            app.T5ExportCsvBtn.Tooltip = {'Xuất bảng kết quả hiện tại ra tệp CSV (UTF-8 BOM cho Excel)'};

            % Create T5CopyBtn
            app.T5CopyBtn = uibutton(app.T5StatusGrid, 'push');
            app.T5CopyBtn.ButtonPushedFcn = createCallbackFcn(app, @T5CopyPushed, true);
            app.T5CopyBtn.BackgroundColor = [1 1 1];
            app.T5CopyBtn.FontName = 'Segoe UI';
            app.T5CopyBtn.FontSize = 9.5;
            app.T5CopyBtn.FontWeight = 'bold';
            app.T5CopyBtn.FontColor = [0.059 0.165 0.373];
            app.T5CopyBtn.Layout.Row = 1;
            app.T5CopyBtn.Layout.Column = 4;
            app.T5CopyBtn.Text = 'Sao chép';
            app.T5CopyBtn.Tooltip = {'Sao chép nhanh tóm tắt kết quả tính vào clipboard'};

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
            app.T5Table.ColumnWidth = {142, 96, 76, 76, '1x'};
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
            app.T6HeroTitle.FontSize = 14.2;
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
            app.T6HeroMeta.FontSize = 10.2;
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
            app.T6GithubBtn.Tooltip = {'Mở trang kho mã nguồn GitHub của nhóm trên trình duyệt'};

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
            app.T6Mem1Duty.Text = 'Kiến trúc mô-đun & giao diện .mlapp, quản trị Git/GitHub, Tab 1 (Tìm nghiệm 6 PP & hội tụ) & Tab 6, kiểm thử tích hợp & hoàn thiện báo cáo.';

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
            app.T6Mem2Duty.Text = 'Thuật toán, lưu đồ, kiểm thử và báo cáo cho Tab 2 (Nội suy Newton, Lagrange, Spline bậc 3) và Tab 3 (Hồi quy 6 mô hình & R² hiệu chỉnh).';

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
            app.T6Mem3Duty.Text = 'Thuật toán, lưu đồ, kiểm thử và báo cáo cho Tab 4 (Đạo hàm cấp 1, cấp 2, Richardson) và Tab 5 (Tích phân, Romberg, Gauss-Legendre).';

            % Create T6SummaryPanel
            app.T6SummaryPanel = uipanel(app.T6Grid);
            app.T6SummaryPanel.ForegroundColor = [0.059 0.165 0.373];
            app.T6SummaryPanel.BorderType = 'line';
            app.T6SummaryPanel.Title = 'Tổng quan Kiến trúc Mô-đun (36 hàm thuần số) & Đáp ứng 25 Tiêu chí Rubric + Điểm cộng';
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
            app.T6FeatureTable.ColumnName = {'Phân hệ', 'Phương pháp cốt lõi (Rubric)', 'Tính năng mở rộng', 'Thư mục hàm độc lập'};
            app.T6FeatureTable.ColumnWidth = {125, '10x', '11x', 175};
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