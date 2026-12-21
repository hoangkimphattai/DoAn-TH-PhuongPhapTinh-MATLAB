function build_mlapp()
% BUILD_MLAPP Sinh tu dong DoAnPPT.mlapp (chuan App Designer R2020b-R2026b) va DoAnPPT_Source.m
%   Tu mot nguon duy nhat: scripts/ui/ + scripts/logic/ (qua app_ui_spec.m)
%   Kiem dinh 3 tang:
%     1) MLAPPSerializer -> DoAnPPT.mlapp
%     2) MLAPPDeserializer + MLAPPReleaseValidator + MLAPPTypeValidator (0 warnings, du DTP + ComponentData)
%     3) Runtime khoi chay DoAnPPT() + smoke test 7 tab tinh toan + nhung anh thu nho (ScreenshotPath)

    scriptDir = fileparts(mfilename('fullpath'));
    rootDir = fileparts(scriptDir);
    addpath(scriptDir);
    addpath(genpath(fullfile(rootDir, 'functions')));

    mlappPath  = fullfile(rootDir, 'DoAnPPT.mlapp');
    sourcePath = fullfile(rootDir, 'DoAnPPT_Source.m');
    logicDir   = fullfile(scriptDir, 'logic');

    fprintf('=== [1/4] Xay dung mo hinh UI & Doc cac mo-dun logic ===\n');
    ui = app_ui_spec();
    logic = parseLogicDir(logicDir);

    fprintf('  Tong so component co DesignTimeProperties: %d\n', size(ui.props, 1));
    fprintf('  Tong so callbacks: %d\n', numel(logic.callbacks));
    expectedCallbacks = 77;
    assert(numel(logic.callbacks) == expectedCallbacks, ...
        'So luong callback khong khop ky vong (%d ~= %d)!', numel(logic.callbacks), expectedCallbacks);

    % Sinh ma classdef DoAnPPT chuan App Designer
    matlabCodeText = assembleClassCode(ui, logic);

    % Luu ban doc nguon .m dong bo 100% (UTF-8)
    fid = fopen(sourcePath, 'w', 'n', 'UTF-8');
    assert(fid ~= -1, 'Khong the ghi DoAnPPT_Source.m');
    fwrite(fid, matlabCodeText, 'char');
    fclose(fid);
    fprintf('  Da ghi DoAnPPT_Source.m (%d bytes)\n', dir(sourcePath).bytes);

    fprintf('=== [2/4] Dong goi DoAnPPT.mlapp bang MLAPPSerializer ===\n');
    saveMlappFile(mlappPath, ui.fig, matlabCodeText, logic, '');
    delete(ui.fig);

    fprintf('=== [3/4] Kiem dinh Design-Time bang MLAPPDeserializer ===\n');
    verifyDeserialization(mlappPath, size(ui.props, 1), expectedCallbacks);

    fprintf('=== [4/4] Smoke test Runtime + Nhung anh xem truoc vao .mlapp ===\n');
    addpath(rootDir);
    rehash;
    app = DoAnPPT();
    % Tat uialert trong batch test bang reflection neu can (chi de verify khong loi)
    app.T1CalcBtn.ButtonPushedFcn(app.T1CalcBtn, []);
    drawnow;
    assert(~strcmp(app.T1KpiRootVal.Text, '—'), 'Tab 1 Calc khong cap nhat KPI!');
    fprintf('  Tab 1 OK: x* = %s (%s)\n', app.T1KpiRootVal.Text, app.T1KpiIterVal.Text);

    % Chup thumbnail dep cua Tab 1 sau khi tinh de nhung vao .mlapp gallery preview
    thumbPath = fullfile(tempdir, 'DoAnPPT_thumb.png');
    exportapp(app.UIFigure, thumbPath);

    app.TabGroup.SelectedTab = app.Tab2NoiSuy;
    app.T2CalcBtn.ButtonPushedFcn(app.T2CalcBtn, []);
    drawnow;
    assert(~strcmp(app.T2KpiValVal.Text, '—'), 'Tab 2 Calc khong cap nhat KPI!');
    fprintf('  Tab 2 OK: P(x*) = %s\n', app.T2KpiValVal.Text);

    app.TabGroup.SelectedTab = app.Tab3HoiQuy;
    app.T3CalcBtn.ButtonPushedFcn(app.T3CalcBtn, []);
    drawnow;
    assert(~strcmp(app.T3KpiPredVal.Text, '—'), 'Tab 3 Calc khong cap nhat KPI!');
    fprintf('  Tab 3 OK: y_hat = %s, R2 = %s\n', app.T3KpiPredVal.Text, app.T3KpiR2Val.Text);

    app.TabGroup.SelectedTab = app.Tab4DaoHam;
    app.T4CalcBtn.ButtonPushedFcn(app.T4CalcBtn, []);
    drawnow;
    assert(~strcmp(app.T4KpiDyVal.Text, '—'), 'Tab 4 Calc khong cap nhat KPI!');
    fprintf('  Tab 4 OK: f''(x0) = %s\n', app.T4KpiDyVal.Text);

    app.TabGroup.SelectedTab = app.Tab5TichPhan;
    app.T5CalcBtn.ButtonPushedFcn(app.T5CalcBtn, []);
    drawnow;
    assert(~strcmp(app.T5KpiValVal.Text, '—'), 'Tab 5 Calc khong cap nhat KPI!');
    fprintf('  Tab 5 OK: I = %s\n', app.T5KpiValVal.Text);

    app.TabGroup.SelectedTab = app.Tab7HePT;
    app.T7SolveBtn.ButtonPushedFcn(app.T7SolveBtn, []);
    drawnow;
    assert(~strcmp(app.T7KpiStatusVal.Text, '—'), 'Tab 7 Solve khong cap nhat KPI!');
    fprintf('  Tab 7 OK: %s | res = %s\n', app.T7KpiStatusVal.Text, app.T7KpiResVal.Text);

    app.TabGroup.SelectedTab = app.Tab8ODE;
    app.T8SolveBtn.ButtonPushedFcn(app.T8SolveBtn, []);
    drawnow;
    assert(~strcmp(app.T8KpiYEndVal.Text, '—'), 'Tab 8 Solve khong cap nhat KPI!');
    fprintf('  Tab 8 OK: y_end = %s | max|e| = %s\n', app.T8KpiYEndVal.Text, app.T8KpiMaxErrVal.Text);

    % Smoke test cong tac Sang / Toi
    app.ThemeToggleBtn.ButtonPushedFcn(app.ThemeToggleBtn, []);
    assert(app.IsDarkTheme && strcmp(app.ThemeToggleBtn.Text, 'Chế độ: Tối'), 'Dark Mode smoke test that bai!');
    app.ThemeToggleBtn.ButtonPushedFcn(app.ThemeToggleBtn, []);
    assert(~app.IsDarkTheme && strcmp(app.ThemeToggleBtn.Text, 'Chế độ: Sáng'), 'Light Mode restore smoke test that bai!');
    fprintf('  Light/Dark Theme toggle OK\n');

    delete(app);

    % Dong goi lai lan cuoi voi ScreenshotPath nhung trong .mlapp va kiem dinh lai ban cuoi
    if isfile(thumbPath)
        ui2 = app_ui_spec();
        saveMlappFile(mlappPath, ui2.fig, matlabCodeText, logic, thumbPath);
        delete(ui2.fig);
        delete(thumbPath);
        fprintf('  Da nhung ScreenshotPath vao DoAnPPT.mlapp (%d bytes)\n', dir(mlappPath).bytes);
        verifyDeserialization(mlappPath, size(ui.props, 1), expectedCallbacks);
    end

    fprintf('=== BUILD_MLAPP HOAN TAT THANH CONG (100%% PASS) ===\n');
end

function verifyDeserialization(mlappPath, expectedCompCount, expectedCallbackCount)
    validators = { ...
        appdesigner.internal.serialization.validator.deserialization.MLAPPReleaseValidator(), ...
        appdesigner.internal.serialization.validator.deserialization.MLAPPTypeValidator()};
    deser = appdesigner.internal.serialization.MLAPPDeserializer(mlappPath, validators);
    loaded = deser.getAppData();
    nWarn = numel(deser.Warnings);
    loadedComps = findall(loaded.components.UIFigure, '-property', 'DesignTimeProperties');
    nCbs = numel(loaded.code.Callbacks);
    nBound = 0;
    for k = 1:nCbs
        if isfield(loaded.code.Callbacks, 'ComponentData') && ~isempty(loaded.code.Callbacks(k).ComponentData)
            nBound = nBound + 1;
        else
            fprintf('  [CANH BAO] Callback chua gan ComponentData: %s\n', loaded.code.Callbacks(k).Name);
        end
    end
    delete(loaded.components.UIFigure);
    fprintf('  Warnings: %d | Restored DTP comps: %d/%d | Bound callbacks: %d/%d\n', ...
        nWarn, numel(loadedComps), expectedCompCount, nBound, nCbs);
    assert(nWarn == 0, 'MLAPPDeserializer phat sinh %d canh bao!', nWarn);
    assert(numel(loadedComps) == expectedCompCount, 'Thieu DesignTimeProperties khi deserialize!');
    assert(nCbs == expectedCallbackCount, 'Tong so callback deserialize (%d) ~= %d!', nCbs, expectedCallbackCount);
    assert(nBound == nCbs, 'Co callback chua khoi phuc ComponentData (%d/%d)!', nBound, nCbs);
end

function saveMlappFile(mlappPath, fig, matlabCodeText, logic, screenshotPath)
    ser = appdesigner.internal.serialization.MLAPPSerializer(mlappPath, fig);
    ser.OverwriteTargetFile = true;
    ser.ClassName = 'DoAnPPT';
    ser.MatlabCodeText = matlabCodeText;
    ser.EditableSectionCode = logic.editableLines(:);
    ser.StartupCallback = struct('Name', 'startupFcn', 'Code', {logic.startupCode(:)});
    ser.Callbacks = logic.callbacks;
    ser.AppTypeData = struct();
    if ~isempty(screenshotPath) && isfile(screenshotPath)
        ser.ScreenshotPath = screenshotPath;
    end

    meta = appdesigner.internal.model.MetadataModel();
    meta.Name = 'DoAnPPT';
    meta.Author = 'Hoang Kim Phat Tai (24207039), Vo Minh Huy (24207017), Le Trung Hung (24207053)';
    meta.Version = '1.0.0';
    meta.Summary = 'Phuong phap tinh - Do an Thuc hanh Phuong phap tinh (HCMUS - Khoa DTVT)';
    meta.Description = 'Ung dung MATLAB App Designer 8 tab (50 ham thuan so): Tim nghiem, Noi suy (Spline bac 3), Hoi quy (6 mo hinh + R2 hieu chinh), Dao ham (cap 1/cap 2/Richardson), Tich phan (Romberg/Gauss-Legendre), He PT tuyen tinh Ax=b (Gauss/RREF/LU/Jacobi/GS), Vi phan ODE (Euler/Heun/RK4), xuat HTML5/PNG/CSV va che do Sang/Toi.';
    meta.MinimumSupportedMATLABRelease = 'R2020b';
    ser.Metadata = meta;

    fileHash = ser.save();
    fprintf('  MLAPPSerializer.save OK (hash=%s, bytes=%d)\n', fileHash, dir(mlappPath).bytes);
end

function logic = parseLogicDir(logicDir)
    logicFiles = { ...
        'common_logic.m', ...
        'tab1_logic.m', ...
        'tab2_logic.m', ...
        'tab3_logic.m', ...
        'tab4_logic.m', ...
        'tab5_logic.m', ...
        'tab6_logic.m', ...
        'tab7_logic.m', ...
        'tab8_logic.m'};

    startupCode = {};
    editableLines = {};
    callbacks = struct('Name', {}, 'Code', {});

    for f = 1:numel(logicFiles)
        fPath = fullfile(logicDir, logicFiles{f});
        assert(isfile(fPath), 'Thieu tep logic mo-dun: %s', fPath);
        raw = fileread(fPath);
        raw = strrep(raw, sprintf('\r\n'), newline);
        lines = cellstr(split(string(raw), newline));

        mode = '';
        cbName = '';
        curBuf = {};

        for k = 1:numel(lines)
            ln = lines{k};
            tr = strtrim(ln);
            if strcmp(tr, '%#STARTUP_START')
                mode = 'startup'; curBuf = {}; continue;
            elseif strcmp(tr, '%#STARTUP_END')
                part = trimBlankEdges(curBuf);
                if isempty(startupCode)
                    startupCode = part;
                elseif ~isempty(part)
                    startupCode = [startupCode; {''}; part]; %#ok<AGROW>
                end
                mode = ''; curBuf = {}; continue;
            elseif strcmp(tr, '%#EDITABLE_START')
                mode = 'editable'; curBuf = {}; continue;
            elseif strcmp(tr, '%#EDITABLE_END')
                part = trimBlankEdges(curBuf);
                if isempty(editableLines)
                    editableLines = part;
                elseif ~isempty(part)
                    editableLines = [editableLines; {''}; part]; %#ok<AGROW>
                end
                mode = ''; curBuf = {}; continue;
            elseif startsWith(tr, '%#CALLBACK:')
                if strcmp(mode, 'callback') && ~isempty(cbName)
                    assert(~any(strcmp({callbacks.Name}, cbName)), 'Trung ten callback: %s', cbName);
                    callbacks(end+1) = struct('Name', cbName, 'Code', {trimBlankEdges(curBuf)}); %#ok<AGROW>
                end
                mode = 'callback';
                cbName = strtrim(extractAfter(tr, '%#CALLBACK:'));
                curBuf = {};
                continue;
            elseif strcmp(tr, '%#END')
                if strcmp(mode, 'callback') && ~isempty(cbName)
                    assert(~any(strcmp({callbacks.Name}, cbName)), 'Trung ten callback: %s', cbName);
                    callbacks(end+1) = struct('Name', cbName, 'Code', {trimBlankEdges(curBuf)}); %#ok<AGROW>
                end
                mode = ''; cbName = ''; curBuf = {};
                break;
            end

            if ~isempty(mode)
                curBuf{end+1, 1} = ln; %#ok<AGROW>
            end
        end

        if strcmp(mode, 'callback') && ~isempty(cbName)
            assert(~any(strcmp({callbacks.Name}, cbName)), 'Trung ten callback: %s', cbName);
            callbacks(end+1) = struct('Name', cbName, 'Code', {trimBlankEdges(curBuf)}); %#ok<AGROW>
        end
    end

    logic.startupCode = startupCode;
    logic.editableLines = editableLines;
    logic.callbacks = callbacks;
end

function out = trimBlankEdges(c)
    if isempty(c)
        out = {};
        return;
    end
    nonEmpty = find(~cellfun(@(s) isempty(strtrim(s)), c));
    if isempty(nonEmpty)
        out = {};
    else
        out = c(nonEmpty(1):nonEmpty(end));
    end
end

function codeText = assembleClassCode(ui, logic)
    L = {};
    L{end+1,1} = 'classdef DoAnPPT < matlab.apps.AppBase';
    L{end+1,1} = '';
    L{end+1,1} = '    % Properties that correspond to app components';
    L{end+1,1} = '    properties (Access = public)';
    maxLen = max(cellfun(@numel, ui.props(:, 1)));
    for k = 1:size(ui.props, 1)
        padSp = repmat(' ', 1, maxLen - numel(ui.props{k, 1}) + 2);
        L{end+1,1} = sprintf('        %s%s%s', ui.props{k, 1}, padSp, ui.props{k, 2});
    end
    L{end+1,1} = '    end';
    L{end+1,1} = '';

    % Editable section (private properties + helper methods)
    for k = 1:numel(logic.editableLines)
        L{end+1,1} = logic.editableLines{k};
    end
    L{end+1,1} = '';

    % Callbacks block
    L{end+1,1} = '    % Callbacks that handle component events';
    L{end+1,1} = '    methods (Access = private)';
    L{end+1,1} = '';
    L{end+1,1} = '        % Code that executes after component creation';
    L{end+1,1} = '        function startupFcn(app)';
    for k = 1:numel(logic.startupCode)
        if isempty(strtrim(logic.startupCode{k}))
            L{end+1,1} = '';
        else
            L{end+1,1} = ['            ' logic.startupCode{k}];
        end
    end
    L{end+1,1} = '        end';

    for c = 1:numel(logic.callbacks)
        cb = logic.callbacks(c);
        L{end+1,1} = '';
        L{end+1,1} = sprintf('        %% Callback function: %s', cb.Name);
        L{end+1,1} = sprintf('        function %s(app, event)', cb.Name);
        for k = 1:numel(cb.Code)
            if isempty(strtrim(cb.Code{k}))
                L{end+1,1} = '';
            else
                L{end+1,1} = ['            ' cb.Code{k}];
            end
        end
        L{end+1,1} = '        end';
    end
    L{end+1,1} = '    end';
    L{end+1,1} = '';

    % Component initialization
    L{end+1,1} = '    % Component initialization';
    L{end+1,1} = '    methods (Access = private)';
    L{end+1,1} = '';
    L{end+1,1} = '        % Create UIFigure and components';
    L{end+1,1} = '        function createComponents(app)';
    L{end+1,1} = '';
    for b = 1:numel(ui.compBlocks)
        blk = ui.compBlocks{b};
        L{end+1,1} = sprintf('            %% Create %s', blk.codeName);
        for j = 1:numel(blk.lines)
            L{end+1,1} = ['            ' blk.lines{j}];
        end
        L{end+1,1} = '';
    end
    L{end+1,1} = '            % Show the figure after all components are created';
    L{end+1,1} = '            app.UIFigure.Visible = ''on'';';
    L{end+1,1} = '        end';
    L{end+1,1} = '    end';
    L{end+1,1} = '';

    % App creation and deletion
    L{end+1,1} = '    % App creation and deletion';
    L{end+1,1} = '    methods (Access = public)';
    L{end+1,1} = '';
    L{end+1,1} = '        % Construct app';
    L{end+1,1} = '        function app = DoAnPPT';
    L{end+1,1} = '';
    L{end+1,1} = '            % Create UIFigure and components';
    L{end+1,1} = '            createComponents(app)';
    L{end+1,1} = '';
    L{end+1,1} = '            % Register the app with App Designer';
    L{end+1,1} = '            registerApp(app, app.UIFigure)';
    L{end+1,1} = '';
    L{end+1,1} = '            % Execute the startup function';
    L{end+1,1} = '            runStartupFcn(app, @startupFcn)';
    L{end+1,1} = '';
    L{end+1,1} = '            if nargout == 0';
    L{end+1,1} = '                clear app';
    L{end+1,1} = '            end';
    L{end+1,1} = '        end';
    L{end+1,1} = '';
    L{end+1,1} = '        % Code that executes before app deletion';
    L{end+1,1} = '        function delete(app)';
    L{end+1,1} = '';
    L{end+1,1} = '            % Delete UIFigure when app is deleted';
    L{end+1,1} = '            delete(app.UIFigure)';
    L{end+1,1} = '        end';
    L{end+1,1} = '    end';
    L{end+1,1} = 'end';

    codeText = strjoin(L, newline);
end
