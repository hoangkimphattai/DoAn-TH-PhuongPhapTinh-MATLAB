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
app.IsDarkTheme = false;
app.TestFileOverride = '';
app.LastT1 = struct();
app.LastT7 = struct();
app.LastT8 = struct();
app.LastSummary = struct('t1', '', 't2', '', 't3', '', 't4', '', 't5', '', 't7', '', 't8', '');
updateT1Controls(app);
updateT4Controls(app);
updateT5Controls(app);
updateT7Controls(app);
populateAboutTable(app);
%#STARTUP_END

%#EDITABLE_START
    properties (GetAccess = public, SetAccess = private)
        IsDarkTheme logical = false
    end

    properties (Access = private)
        SilentAlerts logical = false
        TestFileOverride char = ''
        LastT1 struct
        LastT7 struct
        LastT8 struct
        LastSummary struct
    end

    methods (Access = public, Hidden = true)

        function setTestFileOverride(app, filePath)
            app.TestFileOverride = char(filePath);
        end
    end

    methods (Access = private)

        function pathOut = consumeTestFileOverride(app)
            pathOut = app.TestFileOverride;
            app.TestFileOverride = '';
        end

        function P = getThemePalette(~, isDark)
            if isDark
                P.canvas       = [0.059 0.090 0.165]; % #0F172A
                P.cardBg       = [0.118 0.161 0.231]; % #1E293B
                P.headerBg     = [0.039 0.098 0.220]; % #0A1938
                P.headerTitle  = [0.973 0.980 0.988]; % #F8FAFC
                P.headerSub    = [0.576 0.773 0.992]; % #93C5FD
                P.primary      = [0.145 0.388 0.922]; % #2563EB
                P.white        = [1.000 1.000 1.000];
                P.secBg        = [0.118 0.227 0.373]; % #1E3A5F
                P.secFg        = [0.749 0.859 0.996]; % #BFDBFE
                P.neuBg        = [0.200 0.255 0.333]; % #334155
                P.kpiBg        = [0.090 0.149 0.259]; % #172642
                P.kpiVal       = [0.576 0.773 0.992]; % #93C5FD
                P.border       = [0.278 0.333 0.412]; % #475569
                P.textDark     = [0.945 0.961 0.976]; % #F1F5F9
                P.textMuted    = [0.690 0.745 0.820]; % #B0BED1
                P.accentText   = [0.576 0.773 0.992]; % #93C5FD
                P.panelTitle   = [0.576 0.773 0.992]; % #93C5FD
                P.inputBg      = [0.075 0.114 0.192]; % #131D31
                P.readonlyBg   = [0.094 0.133 0.212]; % #182236
                P.exportBg     = [0.165 0.220 0.306]; % #2A384E
                P.exportFg     = [0.886 0.933 0.996]; % #E2EEFE
                P.themeBtnBg   = [0.180 0.282 0.459]; % #2E4875
                P.themeBtnFg   = [0.973 0.980 0.988]; % #F8FAFC
                P.tableBg      = [0.118 0.161 0.231; 0.153 0.204 0.286];
                P.axesBg       = [0.094 0.133 0.204]; % #182234
                P.axesText     = [0.886 0.910 0.941]; % #E2E8F0
                P.axesTitle    = [0.576 0.773 0.992]; % #93C5FD
                P.axesGrid     = [0.392 0.455 0.545]; % #64748B
                P.axesGridA    = 0.32;
                P.legendBg     = [0.118 0.161 0.231];
                P.legendEdge   = [0.278 0.333 0.412];
                P.seriesAccent = [0.376 0.647 0.980]; % #60A5FA
                P.noteNormal   = [0.796 0.835 0.882]; % #CBD5E1 (>= 12:1)
                P.noteOk       = [0.204 0.827 0.600]; % #34D399 (>= 9.5:1)
                P.noteWarn     = [0.984 0.749 0.141]; % #FBBF24 (>= 11:1)
                P.noteErr      = [0.973 0.443 0.443]; % #F87171 (>= 6.8:1)
            else
                P.canvas       = [0.945 0.961 0.976]; % #F1F5F9
                P.cardBg       = [1.000 1.000 1.000]; % #FFFFFF
                P.headerBg     = [0.059 0.165 0.373]; % #0F2A5F
                P.headerTitle  = [1.000 1.000 1.000]; % #FFFFFF
                P.headerSub    = [0.820 0.890 1.000]; % #D1E3FF
                P.primary      = [0.114 0.306 0.847]; % #1D4ED8
                P.white        = [1.000 1.000 1.000];
                P.secBg        = [0.878 0.906 1.000]; % #E0E7FF
                P.secFg        = [0.118 0.227 0.541]; % #1E3A8A
                P.neuBg        = [0.973 0.980 0.988]; % #F8FAFC
                P.kpiBg        = [0.937 0.965 1.000]; % #EFF6FF
                P.kpiVal       = [0.059 0.165 0.373]; % #0F2A5F
                P.border       = [0.796 0.835 0.882]; % #CBD5E1
                P.textDark     = [0.059 0.090 0.165]; % #0F172A
                P.textMuted    = [0.278 0.333 0.412]; % #475569
                P.accentText   = [0.059 0.165 0.373]; % #0F2A5F
                P.panelTitle   = [0.059 0.165 0.373]; % #0F2A5F
                P.inputBg      = [1.000 1.000 1.000]; % #FFFFFF
                P.readonlyBg   = [0.973 0.980 0.988]; % #F8FAFC
                P.exportBg     = [1.000 1.000 1.000]; % #FFFFFF
                P.exportFg     = [0.059 0.165 0.373]; % #0F2A5F
                P.themeBtnBg   = [0.125 0.275 0.550]; % #20468C
                P.themeBtnFg   = [0.945 0.969 1.000]; % #F1F7FF
                P.tableBg      = [1.000 1.000 1.000; 0.973 0.980 0.988];
                P.axesBg       = [1.000 1.000 1.000];
                P.axesText     = [0.059 0.090 0.165];
                P.axesTitle    = [0.059 0.165 0.373];
                P.axesGrid     = [0.580 0.639 0.722];
                P.axesGridA    = 0.25;
                P.legendBg     = [1.000 1.000 1.000];
                P.legendEdge   = [0.796 0.835 0.882];
                P.seriesAccent = [0.114 0.306 0.847]; % #1D4ED8
                P.noteNormal   = [0.278 0.333 0.412]; % #475569 (>= 6.8:1)
                P.noteOk       = [0.020 0.478 0.333]; % #057A55 (>= 4.9:1)
                P.noteWarn     = [0.706 0.325 0.035]; % #B45309 (>= 4.6:1)
                P.noteErr      = [0.725 0.110 0.110]; % #B91C1C (>= 5.9:1)
            end
        end

        function cOut = remapPlotColor(~, cIn, isDark)
            cOut = cIn;
            if ~isnumeric(cIn) || numel(cIn) ~= 3
                return;
            end
            cRow = double(cIn(:).');
            % Cap mau song anh 1-1 giua Light va Dark de dao qua lai khong meo mau
            lightTbl = [ ...
                0.059 0.165 0.373; ... % Navy
                0.114 0.306 0.847; ... % Royal Blue
                0.725 0.110 0.110; ... % Dark Crimson
                0.390 0.450 0.550; ... % Dark Gray
                0.059 0.090 0.165];    % Dark Slate
            darkTbl = [ ...
                0.749 0.859 0.996; ... % Sky-200
                0.376 0.647 0.980; ... % Sky-400
                0.988 0.647 0.647; ... % Red-300
                0.740 0.800 0.880; ... % Light Gray
                0.886 0.910 0.941];    % Slate-200
            if isDark
                srcTbl = lightTbl; dstTbl = darkTbl;
            else
                srcTbl = darkTbl; dstTbl = lightTbl;
            end
            for i = 1:size(srcTbl, 1)
                if max(abs(cRow - srcTbl(i, :))) < 0.03
                    cOut = dstTbl(i, :);
                    return;
                end
            end
        end

        function applyAxesTheme(app, ax, isDark)
            if isempty(ax) || ~isvalid(ax)
                return;
            end
            ax.Tag = 'role:axes';
            P = getThemePalette(app, isDark);
            ax.Color = P.axesBg;
            ax.XColor = P.axesText;
            ax.YColor = P.axesText;
            ax.GridColor = P.axesGrid;
            ax.GridAlpha = P.axesGridA;
            if isprop(ax, 'Title') && ~isempty(ax.Title) && isvalid(ax.Title)
                ax.Title.Color = P.axesTitle;
            end
            if isprop(ax, 'XLabel') && ~isempty(ax.XLabel) && isvalid(ax.XLabel)
                ax.XLabel.Color = P.axesText;
            end
            if isprop(ax, 'YLabel') && ~isempty(ax.YLabel) && isvalid(ax.YLabel)
                ax.YLabel.Color = P.axesText;
            end
            if isprop(ax, 'Legend') && ~isempty(ax.Legend) && isvalid(ax.Legend)
                ax.Legend.Color = P.legendBg;
                ax.Legend.TextColor = P.axesText;
                ax.Legend.EdgeColor = P.legendEdge;
            end

            ch = ax.Children;
            colorProps = {'Color', 'MarkerEdgeColor', 'MarkerFaceColor', 'FaceColor', 'EdgeColor'};
            for k = 1:numel(ch)
                h = ch(k);
                if ~isvalid(h)
                    continue;
                end
                for p = 1:numel(colorProps)
                    pr = colorProps{p};
                    if isprop(h, pr)
                        val = h.(pr);
                        if isnumeric(val) && numel(val) == 3
                            newVal = remapPlotColor(app, val, isDark);
                            if ~isequal(newVal, val)
                                h.(pr) = newVal;
                            end
                        end
                    end
                end
            end
        end

        function applyAppTheme(app, isDark)
            isDark = logical(isDark);
            app.IsDarkTheme = isDark;
            P = getThemePalette(app, isDark);

            if isprop(app.UIFigure, 'Theme')
                try
                    if isDark
                        app.UIFigure.Theme = 'dark';
                    else
                        app.UIFigure.Theme = 'light';
                    end
                catch
                end
            end

            if isDark
                app.ThemeToggleBtn.Text = 'Chế độ: Tối';
            else
                app.ThemeToggleBtn.Text = 'Chế độ: Sáng';
            end

            allComps = findall(app.UIFigure);
            for k = 1:numel(allComps)
                c = allComps(k);
                if ~isvalid(c)
                    continue;
                end
                if isa(c, 'matlab.ui.control.UIAxes')
                    applyAxesTheme(app, c, isDark);
                    continue;
                end
                if ~isprop(c, 'Tag')
                    continue;
                end
                tag = char(c.Tag);
                if isempty(tag) || ~startsWith(tag, 'role:')
                    continue;
                end
                switch tag
                    case 'role:canvas'
                        if isa(c, 'matlab.ui.Figure')
                            c.Color = P.canvas;
                        elseif isprop(c, 'BackgroundColor')
                            c.BackgroundColor = P.canvas;
                        end
                    case 'role:header'
                        if isprop(c, 'BackgroundColor')
                            c.BackgroundColor = P.headerBg;
                        end
                        if isa(c, 'matlab.ui.container.Panel')
                            c.ForegroundColor = P.headerBg;
                        end
                    case 'role:headerTitle'
                        c.FontColor = P.headerTitle;
                    case 'role:headerSub'
                        c.FontColor = P.headerSub;
                    case 'role:card'
                        if isprop(c, 'BackgroundColor')
                            c.BackgroundColor = P.cardBg;
                        end
                        if isa(c, 'matlab.ui.container.Panel')
                            if ~isempty(strtrim(char(c.Title)))
                                c.ForegroundColor = P.panelTitle;
                            else
                                c.ForegroundColor = P.border;
                            end
                        end
                    case 'role:hero'
                        if isprop(c, 'BackgroundColor')
                            c.BackgroundColor = P.kpiBg;
                        end
                        if isa(c, 'matlab.ui.container.Panel')
                            c.ForegroundColor = P.primary;
                        end
                    case 'role:kpiCard'
                        if isprop(c, 'BackgroundColor')
                            c.BackgroundColor = P.kpiBg;
                        end
                        if isa(c, 'matlab.ui.container.Panel')
                            c.ForegroundColor = P.border;
                        end
                    case 'role:kpiTitle'
                        c.FontColor = P.textMuted;
                    case 'role:kpiVal'
                        c.FontColor = P.kpiVal;
                    case 'role:textDark'
                        c.FontColor = P.textDark;
                    case 'role:textMuted'
                        c.FontColor = P.textMuted;
                    case 'role:textAccent'
                        c.FontColor = P.accentText;
                    case 'role:note'
                        mode = 'normal';
                        if ischar(c.UserData) && ~isempty(c.UserData)
                            mode = c.UserData;
                        end
                        if strcmp(mode, 'ok')
                            c.FontColor = P.noteOk;
                        elseif strcmp(mode, 'warn')
                            c.FontColor = P.noteWarn;
                        elseif strcmp(mode, 'err')
                            c.FontColor = P.noteErr;
                        else
                            c.FontColor = P.noteNormal;
                        end
                    case 'role:input'
                        if isprop(c, 'BackgroundColor')
                            c.BackgroundColor = P.inputBg;
                        end
                        if isprop(c, 'FontColor')
                            c.FontColor = P.textDark;
                        end
                    case 'role:readonly'
                        if isprop(c, 'BackgroundColor')
                            c.BackgroundColor = P.readonlyBg;
                        end
                        if isprop(c, 'FontColor')
                            c.FontColor = P.textDark;
                        end
                    case 'role:btnPrimary'
                        c.BackgroundColor = P.primary;
                        c.FontColor = P.white;
                    case 'role:btnSecondary'
                        c.BackgroundColor = P.secBg;
                        c.FontColor = P.secFg;
                    case 'role:btnNeutral'
                        c.BackgroundColor = P.neuBg;
                        c.FontColor = P.textDark;
                    case 'role:btnExport'
                        c.BackgroundColor = P.exportBg;
                        c.FontColor = P.exportFg;
                    case 'role:btnTheme'
                        c.BackgroundColor = P.themeBtnBg;
                        c.FontColor = P.themeBtnFg;
                    case 'role:table'
                        c.ForegroundColor = P.textDark;
                        c.BackgroundColor = P.tableBg;
                    case 'role:axes'
                        applyAxesTheme(app, c, isDark);
                end
            end
            drawnow;
        end

        function restoreAxesDark(app, ax)
            if isvalid(app) && isvalid(ax) && app.IsDarkTheme
                applyAxesTheme(app, ax, true);
                drawnow;
            end
        end

        function exportAxesLightPng(app, ax, outPath)
            if app.IsDarkTheme
                applyAxesTheme(app, ax, false);
                drawnow;
                restoreObj = onCleanup(@() restoreAxesDark(app, ax)); %#ok<NASGU>
            end
            exportgraphics(ax, outPath, 'Resolution', 300, 'BackgroundColor', 'white');
        end

        function safeDeleteFile(~, fPath)
            if ~isempty(fPath) && isfile(fPath)
                try
                    delete(fPath);
                catch
                end
            end
        end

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
                setNote(app, noteLbl, ['Lỗi: ' char(msgStr)], 'err');
            end
            if ~app.SilentAlerts && ~batchStartupOptionUsed
                uialert(app.UIFigure, char(msgStr), char(titleStr), 'Icon', 'error');
            end
        end

        function setNote(app, lbl, txt, mode)
            if nargin < 4 || isempty(mode)
                mode = 'normal';
            end
            P = getThemePalette(app, app.IsDarkTheme);
            lbl.Text = char(txt);
            lbl.UserData = char(mode);
            if strcmp(mode, 'normal')
                lbl.FontColor = P.noteNormal;
            elseif strcmp(mode, 'ok')
                lbl.FontColor = P.noteOk;
            elseif strcmp(mode, 'warn')
                lbl.FontColor = P.noteWarn;
            else
                lbl.FontColor = P.noteErr;
            end
        end

        function exportAxesPng(app, ax, defaultName, noteLbl)
            overridePath = consumeTestFileOverride(app);
            try
                if ~isempty(overridePath)
                    outPath = overridePath;
                    [~, fBase, fExt] = fileparts(outPath);
                    fName = [fBase fExt];
                else
                    [fName, pName] = uiputfile('*.png', 'Xuất ảnh đồ thị PNG nền sáng (300 DPI)', defaultName);
                    if isequal(fName, 0) || isequal(pName, 0)
                        return;
                    end
                    outPath = fullfile(pName, fName);
                end
                exportAxesLightPng(app, ax, outPath);
                setNote(app, noteLbl, sprintf('Đã xuất ảnh đồ thị nền sáng 300 DPI: %s', fName), 'ok');
            catch ME
                showErr(app, 'Lỗi xuất ảnh PNG', ME.message, noteLbl);
            end
        end

        function exportTableDataCsv(app, tbl, defaultName, noteLbl)
            overridePath = consumeTestFileOverride(app);
            try
                if isempty(tbl.Data)
                    setNote(app, noteLbl, 'Bảng kết quả đang trống, hãy chạy tính toán trước khi xuất CSV.', 'warn');
                    return;
                end
                if ~isempty(overridePath)
                    outPath = overridePath;
                    [~, fBase, fExt] = fileparts(outPath);
                    fName = [fBase fExt];
                else
                    [fName, pName] = uiputfile('*.csv', 'Xuất bảng kết quả CSV (UTF-8 cho Excel)', defaultName);
                    if isequal(fName, 0) || isequal(pName, 0)
                        return;
                    end
                    outPath = fullfile(pName, fName);
                end
                exportTableCsv(outPath, tbl.ColumnName, tbl.Data);
                setNote(app, noteLbl, sprintf('Đã xuất tệp CSV (UTF-8 BOM): %s', fName), 'ok');
            catch ME
                showErr(app, 'Lỗi xuất CSV', ME.message, noteLbl);
            end
        end

        function exportTabHtml(app, ax, tbl, defaultName, reportMeta, noteLbl)
            overridePath = consumeTestFileOverride(app);
            try
                if ~isempty(overridePath)
                    outPath = overridePath;
                    [~, fBase, fExt] = fileparts(outPath);
                    fName = [fBase fExt];
                else
                    [fName, pName] = uiputfile('*.html', 'Xuất báo cáo HTML5 độc lập (chuẩn in A4)', defaultName);
                    if isequal(fName, 0) || isequal(pName, 0)
                        return;
                    end
                    outPath = fullfile(pName, fName);
                end

                tmpPng = [tempname '.png'];
                cPng = onCleanup(@() safeDeleteFile(app, tmpPng)); %#ok<NASGU>
                exportAxesLightPng(app, ax, tmpPng);

                reportData = struct();
                reportData.title      = reportMeta.title;
                reportData.tabName    = reportMeta.tabName;
                reportData.methodName = reportMeta.methodName;
                reportData.inputs     = reportMeta.inputs;
                reportData.kpis       = reportMeta.kpis;
                reportData.note       = char(noteLbl.Text);
                reportData.colNames   = tbl.ColumnName;
                reportData.tableData  = tbl.Data;
                reportData.pngPath    = tmpPng;
                reportData.timestamp  = char(datetime('now', 'Format', 'dd/MM/yyyy HH:mm:ss'));

                exportReportHtml(outPath, reportData);
                setNote(app, noteLbl, sprintf('Đã xuất báo cáo HTML5 chuẩn in A4: %s', fName), 'ok');
            catch ME
                showErr(app, 'Lỗi xuất báo cáo HTML', ME.message, noteLbl);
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
            overridePath = consumeTestFileOverride(app);
            try
                if ~isempty(overridePath)
                    fullPath = overridePath;
                    [~, fBase, fExt] = fileparts(fullPath);
                    fName = [fBase fExt];
                else
                    [fName, pName] = uigetfile( ...
                        {'*.csv;*.txt;*.tsv;*.xlsx;*.xls', 'Tệp dữ liệu (*.csv, *.txt, *.tsv, *.xlsx, *.xls)'}, ...
                        'Chọn tệp bảng dữ liệu (x, y)');
                    if isequal(fName, 0) || isequal(pName, 0)
                        return;
                    end
                    fullPath = fullfile(pName, fName);
                end
                [xData, yData, fInfo] = parseTableFile(fullPath);
                xEdit.Value = {fmtVectorText(app, xData)};
                yEdit.Value = {fmtVectorText(app, yData)};
                setNote(app, noteLbl, sprintf('Tệp %s: %s', fName, fInfo.note), 'ok');
                ok = true;
            catch ME
                showErr(app, 'Lỗi nhập tệp dữ liệu', ME.message, noteLbl);
            end
        end

        function ok = importMatrixFromFile(app, matEdit, bEdit, x0Edit, noteLbl)
            ok = false;
            overridePath = consumeTestFileOverride(app);
            try
                if ~isempty(overridePath)
                    fullPath = overridePath;
                    [~, fBase, fExt] = fileparts(fullPath);
                    fName = [fBase fExt];
                else
                    [fName, pName] = uigetfile( ...
                        {'*.csv;*.txt;*.tsv', 'Tệp ma trận mở rộng [A|b] (*.csv, *.txt, *.tsv)'}, ...
                        'Chọn tệp CSV chứa ma trận mở rộng [A | b]');
                    if isequal(fName, 0) || isequal(pName, 0)
                        return;
                    end
                    fullPath = fullfile(pName, fName);
                end
                [A, b, fInfo] = parseMatrixFile(fullPath);
                mRows = size(A, 1);
                nCols = size(A, 2);
                lines = cell(mRows, 1);
                for r = 1:mRows
                    lines{r} = fmtVectorText(app, A(r, :));
                end
                matEdit.Value = lines;
                bEdit.Value = fmtVectorText(app, b);
                if ~isempty(x0Edit) && isvalid(x0Edit)
                    x0Edit.Value = fmtVectorText(app, zeros(1, nCols));
                end
                setNote(app, noteLbl, sprintf('Tệp %s: %s', fName, fInfo.note), 'ok');
                ok = true;
            catch ME
                showErr(app, 'Lỗi nhập tệp CSV [A|b]', ME.message, noteLbl);
            end
        end

        function styleAxes(app, ax, ttl, xl, yl)
            title(ax, ttl, 'FontName', 'Segoe UI', 'FontSize', 11, 'FontWeight', 'bold', 'Interpreter', 'none');
            xlabel(ax, xl, 'FontName', 'Segoe UI', 'FontSize', 10, 'Interpreter', 'none');
            ylabel(ax, yl, 'FontName', 'Segoe UI', 'FontSize', 10, 'Interpreter', 'none');
            ax.FontName = 'Segoe UI';
            ax.FontSize = 9.5;
            ax.Box = 'on';
            grid(ax, 'on');
            applyAxesTheme(app, ax, app.IsDarkTheme);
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

        function tbl = setTableSchema(app, tbl, data, colNames, colWidths)
            P = getThemePalette(app, app.IsDarkTheme);
            prevDataCols = size(tbl.Data, 2);
            prevHdrCols = 0;
            if iscell(tbl.ColumnName)
                prevHdrCols = numel(tbl.ColumnName);
            end
            prevCols = max(prevDataCols, prevHdrCols);
            newCols = numel(colNames);
            prevHdr = {};
            if iscell(tbl.ColumnName)
                prevHdr = tbl.ColumnName(:);
            end
            schemaChanged = (prevCols ~= newCols) || ~isequal(prevHdr, colNames(:));

            if schemaChanged && isvalid(tbl) && ~isempty(tbl.Parent) && isvalid(tbl.Parent)
                parentGrid = tbl.Parent;
                rowIdx = tbl.Layout.Row;
                colIdx = tbl.Layout.Column;
                fName = tbl.FontName;
                fSize = tbl.FontSize;
                tagVal = tbl.Tag;
                if isempty(tagVal)
                    tagVal = 'role:table';
                end
                delete(tbl);
                tbl = uitable(parentGrid, ...
                    'Data', data, ...
                    'ColumnName', colNames, ...
                    'ColumnWidth', colWidths, ...
                    'RowName', {}, ...
                    'FontName', fName, ...
                    'FontSize', fSize, ...
                    'ForegroundColor', P.textDark, ...
                    'BackgroundColor', P.tableBg, ...
                    'Tag', tagVal);
                tbl.Layout.Row = rowIdx;
                tbl.Layout.Column = colIdx;
                drawnow;
            else
                tbl.Data = data;
                tbl.ColumnName = colNames;
                tbl.ColumnWidth = colWidths;
                tbl.ForegroundColor = P.textDark;
                tbl.BackgroundColor = P.tableBg;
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

        function updateT7Controls(app)
            isIter = any(strcmp(app.T7MethodDD.Value, {'Lặp Jacobi', 'Lặp Gauss-Seidel'}));
            if isIter
                app.T7X0Edit.Enable = 'on';
            else
                app.T7X0Edit.Enable = 'off';
            end
        end

        function populateAboutTable(app)
            app.T6FeatureTable.Data = { ...
                '1. Tìm nghiệm',      'Chia đôi, Lặp đơn, Tiếp tuyến (Newton), Dây cung (#7-#10)', ...
                'Dây cung Illinois, Cát tuyến (Secant), so sánh 6 PP, đồ thị hội tụ log10|e_k|', 'functions/nghiem/'; ...
                '2. Nội suy',         'Nội suy Lagrange & Newton: giá trị và đa thức (#11-#14)', ...
                'Spline bậc 3 tự nhiên (Thomas O(n)), đối chiếu hiện tượng Runge, nhập CSV/Excel', 'functions/noisuy/'; ...
                '3. Hồi quy',         'Tuyến tính, Hàm mũ a·x^b, Mũ e a·e^(bx) (#15-#17)', ...
                'Logarit, Bão hòa, Đa thức bậc 2..6 (chuẩn hóa QR), xếp hạng 6 mô hình & R² hiệu chỉnh', 'functions/hoiquy/'; ...
                '4. Đạo hàm',         'Tiến/Lùi/Trung tâm bậc O(h) & O(h²) từ f(x) và (x,y) (#18-#20)', ...
                'Đạo hàm Lagrange, Ngoại suy Richardson, Đạo hàm cấp 2 O(h²)/O(h⁴), bảng so sánh', 'functions/daoham/'; ...
                '5. Tích phân',       'Hình thang (x,y) & f(x), Simpson 1/3, Simpson 3/8 (#21-#24)', ...
                'Simpson hỗn hợp (mọi N≥3), Romberg, Gauss-Legendre 2..5 điểm, so sánh 6 PP', 'functions/tichphan/'; ...
                '7. Hệ PT (Ax=b)',    'Khử Gauss, Gauss-Jordan (RREF), Phân tích LU (Chương 9)', ...
                'Lặp Jacobi, Gauss-Seidel, bán kính phổ ρ(B), cond₂(A), tham số hóa RREF, nhập CSV [A|b]', 'functions/hept/'; ...
                '8. Vi phân (ODE)',   'Euler hiện (6.38), Heun (6.43), Runge-Kutta bậc 4 (6.50) (Ch.11-12)', ...
                'So sánh 3 PP với y(x) hoặc ode45 tự động, đồ thị sai số log10|e(x)|, chống bùng nổ', 'functions/ode/'; ...
                'Tiện ích chung',     'Kiến trúc mô-đun scripts/ui & scripts/logic, quản trị GitHub (#6, #25)', ...
                '50 hàm thuần số (0 Symbolic), 84 unit + 16 UI test, HTML5/PNG/CSV, Sáng/Tối', 'functions/common/'};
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
            legend(ax, [hFill, hCurve, hNodes], legLabels, 'Location', 'northwest', 'FontName', 'Segoe UI', 'FontSize', 8.5, 'Interpreter', 'none');
            styleAxes(app, ax, sprintf('Tích phân xác định - %s (I = %.6g)', methodLabel, info.IVal), 'x', 'f(x)');
        end

        function renderT7Axes(app)
            st = app.LastT7;
            if isempty(st) || ~isfield(st, 'mode')
                return;
            end
            ax = app.T7Axes;
            cla(ax, 'reset');

            if strcmp(app.T7PlotModeDD.Value, 'Hội tụ log10‖Δx_k‖∞')
                if isfield(st, 'curves') && ~isempty(st.curves)
                    hold(ax, 'on');
                    colors = [0.114 0.306 0.847; 0.020 0.588 0.412; 0.863 0.149 0.149; 0.851 0.467 0.024];
                    markers = {'o', 's', '^', 'd'};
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
                    if isfield(st, 'tol') && isfinite(st.tol) && st.tol > 0
                        yTol = log10(st.tol);
                        plot(ax, [0, max(maxK, 1)], [yTol, yTol], '--', 'Color', [0.390 0.450 0.550], ...
                            'LineWidth', 1.1, 'DisplayName', sprintf('Ngưỡng log10(ε) = %.2f', yTol));
                    end
                    hold(ax, 'off');
                    if nPlotted > 0
                        legend(ax, 'Location', 'best', 'FontName', 'Segoe UI', 'FontSize', 8.5, 'Interpreter', 'none');
                    end
                    styleAxes(app, ax, sprintf('Hội tụ lặp log10‖Δx_k‖∞ - %s', st.label), 'Bước lặp k', 'log10‖Δx_k‖∞');
                    return;
                else
                    text(ax, 0.5, 0.5, 'Phương pháp trực tiếp không sinh chuỗi lặp. Hãy chọn Lặp Jacobi / Gauss-Seidel hoặc So sánh 5 PP.', ...
                        'Units', 'normalized', 'HorizontalAlignment', 'center', 'FontName', 'Segoe UI', 'FontSize', 10, ...
                        'Color', [0.390 0.450 0.550]);
                    styleAxes(app, ax, sprintf('Hội tụ lặp - %s', st.label), 'Bước lặp k', 'log10‖Δx_k‖∞');
                    return;
                end
            end

            % Che do mac dinh: Bieu do cot nghiem x_i (toi da 30 an dau)
            if strcmp(st.mode, 'inconsistent')
                text(ax, 0.5, 0.5, sprintf('Hệ vô nghiệm: rank(A) = %d < rank([A|b]) = %d', st.rankA, st.rankAb), ...
                    'Units', 'normalized', 'HorizontalAlignment', 'center', 'FontName', 'Segoe UI', 'FontSize', 11, ...
                    'FontWeight', 'bold', 'Color', [0.725 0.110 0.110]);
                styleAxes(app, ax, sprintf('Kết quả RREF - %s', st.label), 'Chỉ số ẩn i', 'Giá trị x_i');
                return;
            end

            if strcmp(st.mode, 'infinite')
                nShow = min(numel(st.xPart), 30);
                nNullShow = min(size(st.nullBasis, 2), 3);
                Ymat = [st.xPart(1:nShow), st.nullBasis(1:nShow, 1:nNullShow)];
                hb = bar(ax, 1:nShow, Ymat, 'grouped');
                barCols = [0.114 0.306 0.847; 0.020 0.588 0.412; 0.851 0.467 0.024; 0.486 0.227 0.929];
                hb(1).FaceColor = barCols(1, :);
                hb(1).DisplayName = 'Nghiệm riêng x_p';
                for j = 1:nNullShow
                    hb(j + 1).FaceColor = barCols(j + 1, :);
                    hb(j + 1).DisplayName = sprintf('Cơ sở hạt nhân v_%d', j);
                end
                xticks(ax, 1:nShow);
                xticklabels(ax, arrayfun(@(i) sprintf('x_%d', i), 1:nShow, 'UniformOutput', false));
                yl = ylim(ax);
                ySpan = max(yl(2) - yl(1), 0.5);
                ylim(ax, [yl(1), yl(2) + 0.28 * ySpan]);
                legend(ax, 'Location', 'north', 'Orientation', 'horizontal', 'FontName', 'Segoe UI', 'FontSize', 8.5, 'Interpreter', 'none');
                styleAxes(app, ax, sprintf('Họ nghiệm tham số RREF (%d biến tự do) - %s', st.nFree, st.label), 'Ẩn số', 'Giá trị thành phần');
                return;
            end

            xSol = st.x(:);
            if isempty(xSol) || ~any(isfinite(xSol))
                text(ax, 0.5, 0.5, 'Nghiệm không hữu hạn (phương pháp lặp phân kỳ).', ...
                    'Units', 'normalized', 'HorizontalAlignment', 'center', 'FontName', 'Segoe UI', 'FontSize', 11, ...
                    'FontWeight', 'bold', 'Color', [0.725 0.110 0.110]);
                styleAxes(app, ax, sprintf('Biểu đồ nghiệm x_i - %s', st.label), 'Ẩn số', 'Giá trị x_i');
                return;
            end

            nTot = numel(xSol);
            nShow = min(nTot, 30);
            hb = bar(ax, 1:nShow, xSol(1:nShow), 0.58, 'FaceColor', [0.114 0.306 0.847], 'EdgeColor', 'none');
            hb.DisplayName = 'Nghiệm x_i';
            if nShow <= 15
                xticks(ax, 1:nShow);
                xticklabels(ax, arrayfun(@(i) sprintf('x_%d', i), 1:nShow, 'UniformOutput', false));
            end
            ttl = sprintf('Biểu đồ nghiệm x_i - %s', st.label);
            if nTot > 30
                ttl = sprintf('Biểu đồ 30/%d ẩn đầu tiên - %s', nTot, st.label);
            end
            styleAxes(app, ax, ttl, 'Chỉ số ẩn i', 'Giá trị x_i');
        end

        function renderT8Axes(app)
            st = app.LastT8;
            if isempty(st) || ~isfield(st, 'xGrid')
                return;
            end
            ax = app.T8Axes;
            cla(ax, 'reset');
            hold(ax, 'on');

            if strcmp(app.T8PlotModeDD.Value, 'Sai số toàn cục log10|e(x)|')
                colors = [0.863 0.149 0.149; 0.851 0.467 0.024; 0.114 0.306 0.847];
                markers = {'^', 's', 'o'};
                nPlotted = 0;
                for idx = 1:numel(st.errCurves)
                    ec = st.errCurves{idx};
                    valid = isfinite(ec.err);
                    if ~any(valid)
                        continue;
                    end
                    xV = double(ec.x(valid));
                    eV = log10(max(abs(double(ec.err(valid))), 1e-16));
                    cIdx = mod(idx - 1, size(colors, 1)) + 1;
                    mIdx = mod(idx - 1, numel(markers)) + 1;
                    if numel(xV) <= 45
                        lSpec = ['-' markers{mIdx}];
                    else
                        lSpec = '-';
                    end
                    plot(ax, xV, eV, lSpec, 'Color', colors(cIdx, :), 'MarkerFaceColor', colors(cIdx, :), ...
                        'LineWidth', 1.8, 'MarkerSize', 4.5, 'DisplayName', ec.name);
                    nPlotted = nPlotted + 1;
                end
                hold(ax, 'off');
                if nPlotted > 0
                    legend(ax, 'Location', 'best', 'FontName', 'Segoe UI', 'FontSize', 8.5, 'Interpreter', 'none');
                else
                    text(ax, 0.5, 0.5, 'Không có dữ liệu sai số hữu hạn để hiển thị.', ...
                        'Units', 'normalized', 'HorizontalAlignment', 'center', 'FontName', 'Segoe UI', 'FontSize', 10, ...
                        'Color', [0.390 0.450 0.550]);
                end
                styleAxes(app, ax, sprintf('Sai số toàn cục log10|e(x)| - %s (tham chiếu: %s)', st.label, st.refSource), 'x', 'log10|y_num - y_ref|');
                return;
            end

            % Duong cong nghiem y(x)
            if isfield(st, 'yRef') && ~isempty(st.yRef) && any(isfinite(st.yRef))
                plot(ax, st.xRef, st.yRef, '--', 'Color', [0.059 0.090 0.165], 'LineWidth', 1.8, ...
                    'DisplayName', ['Tham chiếu (' st.refSource ')']);
            end
            colors = [0.863 0.149 0.149; 0.851 0.467 0.024; 0.114 0.306 0.847];
            markers = {'^', 's', 'o'};
            for idx = 1:numel(st.solCurves)
                sc = st.solCurves{idx};
                cIdx = mod(idx - 1, size(colors, 1)) + 1;
                mIdx = mod(idx - 1, numel(markers)) + 1;
                if numel(sc.x) <= 45
                    lSpec = ['-' markers{mIdx}];
                else
                    lSpec = '-';
                end
                plot(ax, sc.x, sc.y, lSpec, 'Color', colors(cIdx, :), 'MarkerFaceColor', colors(cIdx, :), ...
                    'LineWidth', 1.8, 'MarkerSize', 4.5, 'DisplayName', sc.name);
            end
            hold(ax, 'off');
            legend(ax, 'Location', 'best', 'FontName', 'Segoe UI', 'FontSize', 8.5, 'Interpreter', 'none');
            styleAxes(app, ax, sprintf('Đường cong nghiệm y(x) - %s', st.label), 'x', 'y(x)');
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
elseif isequal(sel, app.Tab7HePT)
    T7SolvePushed(app, event);
elseif isequal(sel, app.Tab8ODE)
    T8SolvePushed(app, event);
end

%#CALLBACK:ThemeTogglePushed
applyAppTheme(app, ~app.IsDarkTheme);
