function results = run_ui_tests()
% RUN_UI_TESTS Bo kiem thu giao dien tu dong cho DoAnPPT.mlapp (v0.2.0).
%   Chay toan bo tuong tac UI, phim tat Ctrl+Enter, preset, chong bay khoa,
%   thuat toan moi, xuat PNG/CSV va kiem tra ve sinh tieu de bang / Tab 6.

    testDir = fileparts(mfilename('fullpath'));
    rootDir = fileparts(testDir);
    addpath(rootDir);
    addpath(genpath(fullfile(rootDir, 'functions')));
    rehash;

    app = DoAnPPT();
    cleanupObj = onCleanup(@() safeDelete(app)); %#ok<NASGU>

    passed = 0;
    failed = 0;
    details = {};

    function check(name, fn)
        try
            fn();
            passed = passed + 1;
            details{end+1} = sprintf('[PASS] %s', name); %#ok<AGROW>
            fprintf('[PASS] %s\n', name);
        catch ME
            failed = failed + 1;
            details{end+1} = sprintf('[FAIL] %s -> %s', name, ME.message); %#ok<AGROW>
            fprintf('[FAIL] %s -> %s\n', name, ME.message);
        end
    end

    % 1. Light Theme lock
    check('UI-01: Khoa Light Theme tren UIFigure', @() verifyLightTheme(app));

    % 2. Phim tat Ctrl+Enter (va Enter don khong kich hoat Calc)
    check('UI-02: Phim tat Ctrl+Enter kich hoat Calc, Enter don khong kich hoat', @() verifyCtrlEnter(app));

    % 3. Tab 1: Presets, Illinois, Secant, auto-phi, Compare 6 PP, log10|e_k|
    check('UI-03: Tab 1 tat ca Preset, Illinois vs Day cung, Cat tuyen va auto-phi', @() verifyTab1Methods(app));
    check('UI-04: Tab 1 So sanh 6 PP va chuyen do thi hoi tu log10|e_k|', @() verifyTab1CompareAndPlot(app));

    % 4. Tab 2: Presets, Spline bac 3 tren Runge 11 moc, So sanh 3 PP
    check('UI-05: Tab 2 Spline bac 3 chong dao dong Runge va So sanh 3 PP', @() verifyTab2Spline(app));

    % 5. Tab 3: Presets, Da thuc bac m (2020-2025 QR), R2 hieu chinh, So sanh 6 mo hinh
    check('UI-06: Tab 3 Da thuc QR 2020-2025, R2 hieu chinh va So sanh 6 mo hinh', @() verifyTab3Poly(app));

    % 6. Tab 4: Chong bay khoa che do/phuong phap, Richardson, Dao ham cap 2, So sanh
    check('UI-07: Tab 4 chong bay khoa che do, Richardson, Cap 2 O(h^4) va So sanh', @() verifyTab4Derivs(app));

    % 7. Tab 5: Chong bay khoa che do/phuong phap, Romberg, Gauss-Legendre 5 diem, So sanh 6 PP
    check('UI-08: Tab 5 chong bay khoa che do, Romberg, Gauss-Legendre 5 diem va So sanh 6 PP', @() verifyTab5Integrals(app));

    % 8. Xuat PNG 300 DPI, xuat CSV UTF-8 BOM, nhap CSV va Copy an toan
    check('UI-09: Quy trinh xuat PNG 300 DPI, xuat CSV UTF-8 BOM, nhap CSV va Copy', @() verifyExportImport(app));

    % 9. Kiem tra toan bo tieu de UITable (khong rong, khong dau |) va ve sinh Tab 6
    check('UI-10: Khong co ky tu | trong ColumnName va Tab 6 khong chua % dong gop', @() verifyTableHeadersAndTab6(app));

    fprintf('\n====================================================\n');
    fprintf('KET QUA KIEM THU UI: %d PASSED, %d FAILED (TONG %d)\n', passed, failed, passed + failed);
    fprintf('====================================================\n');

    results = struct('passed', passed, 'failed', failed, 'details', {details});
    if failed > 0
        error('PPT:UITestFailed', 'Co %d bai kiem thu UI that bai.', failed);
    end
end

function verifyLightTheme(app)
    if isprop(app.UIFigure, 'Theme') && ~isempty(app.UIFigure.Theme)
        assert(strcmpi(char(app.UIFigure.Theme.BaseColorStyle), 'light'), ...
            'UIFigure.Theme.BaseColorStyle phai la light.');
    end
end

function verifyCtrlEnter(app)
    app.TabGroup.SelectedTab = app.Tab1Nghiem;
    app.T1ClearBtn.ButtonPushedFcn(app.T1ClearBtn, []);
    assert(strcmp(app.T1KpiRootVal.Text, '—'), 'Clear phai dat lai KPI.');

    % Enter don khong duoc chay Calc
    evPlain = struct('Key', 'return', 'Modifier', {{}});
    app.UIFigure.WindowKeyPressFcn(app.UIFigure, evPlain);
    assert(strcmp(app.T1KpiRootVal.Text, '—'), 'Enter don da kich hoat Calc ngoai y muon!');

    % Ctrl+Enter phai chay Calc
    evCtrl = struct('Key', 'return', 'Modifier', {{'control'}});
    app.UIFigure.WindowKeyPressFcn(app.UIFigure, evCtrl);
    drawnow;
    assert(~strcmp(app.T1KpiRootVal.Text, '—'), 'Ctrl+Enter khong kich hoat Tab 1 Calc!');
end

function verifyTab1Methods(app)
    app.TabGroup.SelectedTab = app.Tab1Nghiem;
    items = app.T1PresetDD.Items;
    for i = 1:numel(items)
        app.T1PresetDD.Value = items{i};
        app.T1PresetDD.ValueChangedFcn(app.T1PresetDD, []);
    end

    % Thu thach Illinois: x^10 - 1 tren [0, 1.5]
    app.T1PresetDD.Value = 'Thử thách Illinois: x^10 - 1';
    app.T1PresetDD.ValueChangedFcn(app.T1PresetDD, []);
    app.T1MethodDD.Value = 'Dây cung (Illinois)';
    app.T1MethodDD.ValueChangedFcn(app.T1MethodDD, []);
    app.T1CalcBtn.ButtonPushedFcn(app.T1CalcBtn, []);
    rIll = str2double(app.T1KpiRootVal.Text);
    assert(abs(rIll - 1.0) < 1e-5, 'Illinois khong hoi tu ve 1.0');

    % Cat tuyen
    app.T1MethodDD.Value = 'Cát tuyến (Secant)';
    app.T1MethodDD.ValueChangedFcn(app.T1MethodDD, []);
    app.T1PresetDD.Value = 'Lab3 2a: x - sin(x) - 0.25';
    app.T1PresetDD.ValueChangedFcn(app.T1PresetDD, []);
    app.T1CalcBtn.ButtonPushedFcn(app.T1CalcBtn, []);
    rSec = str2double(app.T1KpiRootVal.Text);
    assert(abs(rSec - 1.17122965) < 1e-4, 'Cat tuyen sai nghiem Lab3 2a');

    % Auto-phi ghi lai cong thuc vao T1PhiEdit
    app.T1MethodDD.Value = 'Lặp đơn';
    app.T1AutoPhiCB.Value = true;
    app.T1PhiEdit.Value = '';
    app.T1MethodDD.ValueChangedFcn(app.T1MethodDD, []);
    app.T1CalcBtn.ButtonPushedFcn(app.T1CalcBtn, []);
    assert(~isempty(strtrim(app.T1PhiEdit.Value)), 'Auto-phi khong hien thi cong thuc vao T1PhiEdit');
end

function verifyTab1CompareAndPlot(app)
    app.TabGroup.SelectedTab = app.Tab1Nghiem;
    app.T1PresetDD.Value = 'Lab3 2a: x - sin(x) - 0.25';
    app.T1PresetDD.ValueChangedFcn(app.T1PresetDD, []);
    app.T1AutoPhiCB.Value = true;
    app.T1CompareBtn.ButtonPushedFcn(app.T1CompareBtn, []);
    assert(size(app.T1Table.Data, 1) == 6, 'Bang so sanh Tab 1 phai co 6 dong');

    app.T1PlotModeDD.Value = 'Hội tụ log10|e_k|';
    app.T1PlotModeDD.ValueChangedFcn(app.T1PlotModeDD, []);
    drawnow;
    assert(~isempty(app.T1Axes.Children), 'Do thi hoi tu log10|e_k| trong');
    assert(contains(app.T1Axes.Title.String, 'log10'), 'Tieu de do thi hoi tu chua cap nhat');

    app.T1PlotModeDD.Value = 'Đồ thị f(x)';
    app.T1PlotModeDD.ValueChangedFcn(app.T1PlotModeDD, []);
end

function verifyTab2Spline(app)
    app.TabGroup.SelectedTab = app.Tab2NoiSuy;
    items = app.T2PresetDD.Items;
    for i = 1:numel(items)
        app.T2PresetDD.Value = items{i};
        app.T2PresetDD.ValueChangedFcn(app.T2PresetDD, []);
    end

    app.T2PresetDD.Value = 'Hiện tượng Runge: 1/(1+25x^2) (11 mốc)';
    app.T2PresetDD.ValueChangedFcn(app.T2PresetDD, []);
    app.T2MethodDD.Value = 'Spline bậc 3 tự nhiên';
    app.T2CalcBtn.ButtonPushedFcn(app.T2CalcBtn, []);
    yS = str2double(app.T2KpiValVal.Text);
    yExact = 1 / (1 + 25 * 0.85^2);
    assert(abs(yS - yExact) < 0.03, 'Spline bac 3 tren ham Runge sai lech qua lon');
    assert(size(app.T2Table.Data, 1) == 10 && size(app.T2Table.Data, 2) == 6, 'Bang he so Spline phai la 10x6');

    app.T2CompareBtn.ButtonPushedFcn(app.T2CompareBtn, []);
    assert(size(app.T2Table.Data, 1) == 3, 'Bang so sanh Tab 2 phai co 3 dong');
end

function verifyTab3Poly(app)
    app.TabGroup.SelectedTab = app.Tab3HoiQuy;
    items = app.T3PresetDD.Items;
    for i = 1:numel(items)
        app.T3PresetDD.Value = items{i};
        app.T3PresetDD.ValueChangedFcn(app.T3PresetDD, []);
    end

    app.T3PresetDD.Value = 'Chuỗi năm 2020-2025 (đa thức QR)';
    app.T3PresetDD.ValueChangedFcn(app.T3PresetDD, []);
    app.T3CalcBtn.ButtonPushedFcn(app.T3CalcBtn, []);
    eqTxt = strjoin(app.T3EqArea.Value, ' ');
    assert(contains(eqTxt, 'R² hiệu chỉnh'), 'T3EqArea phai hien thi R2 hieu chinh');
    assert(str2double(app.T3KpiPredVal.Text) > 55, 'Du doan nam 2026 khong hop ly');

    app.T3CompareBtn.ButtonPushedFcn(app.T3CompareBtn, []);
    assert(size(app.T3Table.Data, 1) == 6 && size(app.T3Table.Data, 2) == 7, 'Bang so sanh Tab 3 phai la 6x7');
end

function verifyTab4Derivs(app)
    app.TabGroup.SelectedTab = app.Tab4DaoHam;
    % Kiem tra chong bay khoa che do/phuong phap
    app.T4ModeDD.Value = 'Hàm số f(x)';
    app.T4MethodDD.Value = 'Đạo hàm nội suy Lagrange';
    app.T4MethodDD.ValueChangedFcn(app.T4MethodDD, []);
    assert(strcmp(app.T4ModeDD.Value, 'Dữ liệu (x, y)'), 'Lagrange phai tu chuyen sang Du lieu');

    app.T4MethodDD.Value = 'Ngoại suy Richardson';
    app.T4MethodDD.ValueChangedFcn(app.T4MethodDD, []);
    assert(strcmp(app.T4ModeDD.Value, 'Hàm số f(x)'), 'Richardson phai tu chuyen sang Ham so');

    app.T4ModeDD.Value = 'Dữ liệu (x, y)';
    app.T4ModeDD.ValueChangedFcn(app.T4ModeDD, []);
    assert(strcmp(app.T4MethodDD.Value, 'Xấp xỉ trung tâm'), 'Chuyen ve Du lieu khi dang o Richardson phai doi sang Trung tam');

    % Richardson
    app.T4PresetDD.Value = 'Ngoại suy Richardson: sin(x)*e^(0.3x)';
    app.T4PresetDD.ValueChangedFcn(app.T4PresetDD, []);
    app.T4CalcBtn.ButtonPushedFcn(app.T4CalcBtn, []);
    assert(size(app.T4Table.Data, 1) >= 2, 'Bang Richardson Tab 4 phai co >= 2 tang');

    % Dao ham cap 2 O(h^4) tren x^4 - 2x^2 tai x0 = 1 -> f''(1) = 8
    app.T4PresetDD.Value = 'Đạo hàm cấp 2: x^4 - 2x^2 tại x₀ = 1';
    app.T4PresetDD.ValueChangedFcn(app.T4PresetDD, []);
    app.T4CalcBtn.ButtonPushedFcn(app.T4CalcBtn, []);
    d2 = str2double(app.T4KpiDyVal.Text);
    assert(abs(d2 - 8.0) < 1e-6, 'Dao ham cap 2 O(h^4) sai gia tri chinh xac 8.0');

    app.T4CompareBtn.ButtonPushedFcn(app.T4CompareBtn, []);
    assert(size(app.T4Table.Data, 1) == 6, 'Bang so sanh Tab 4 phai co 6 dong');
end

function verifyTab5Integrals(app)
    app.TabGroup.SelectedTab = app.Tab5TichPhan;
    % Chong bay khoa che do/phuong phap
    app.T5ModeDD.Value = 'Dữ liệu (x, y)';
    app.T5MethodDD.Value = 'Tích phân Romberg';
    app.T5MethodDD.ValueChangedFcn(app.T5MethodDD, []);
    assert(strcmp(app.T5ModeDD.Value, 'Hàm số f(x)'), 'Romberg phai tu chuyen sang Ham so');
    assert(strcmp(app.T5NEdit.Enable, 'off'), 'Romberg phai khoa T5NEdit');

    app.T5MethodDD.Value = 'Gauss-Legendre';
    app.T5MethodDD.ValueChangedFcn(app.T5MethodDD, []);
    assert(strcmp(app.T5GaussPtsDD.Enable, 'on'), 'Gauss-Legendre phai mo T5GaussPtsDD');

    app.T5ModeDD.Value = 'Dữ liệu (x, y)';
    app.T5ModeDD.ValueChangedFcn(app.T5ModeDD, []);
    assert(strcmp(app.T5MethodDD.Value, 'Hình thang'), 'Chuyen sang Du lieu khi o Gauss phai doi sang Hinh thang');

    % Romberg ham am
    app.T5PresetDD.Value = 'Hàm âm: sin(x) - 1.5 trên [0, pi]';
    app.T5PresetDD.ValueChangedFcn(app.T5PresetDD, []);
    app.T5CalcBtn.ButtonPushedFcn(app.T5CalcBtn, []);
    iRom = str2double(app.T5KpiValVal.Text);
    assert(abs(iRom - (2 - 1.5 * pi)) < 1e-6, 'Romberg ham am sai gia tri');
    assert(size(app.T5Table.Data, 1) >= 2, 'Bang Romberg phai co >= 2 tang');

    % Gauss-Legendre 5 diem bac 9
    app.T5PresetDD.Value = 'Đa thức bậc 9 (Gauss-Legendre 5 điểm)';
    app.T5PresetDD.ValueChangedFcn(app.T5PresetDD, []);
    app.T5CalcBtn.ButtonPushedFcn(app.T5CalcBtn, []);
    iG = str2double(app.T5KpiValVal.Text);
    assert(abs(iG - 10/3) < 1e-7, 'Gauss-Legendre 5 diem sai da thuc bac 9');

    app.T5CompareBtn.ButtonPushedFcn(app.T5CompareBtn, []);
    assert(size(app.T5Table.Data, 1) == 6, 'Bang so sanh Tab 5 (Ham so) phai co 6 dong');
end

function verifyExportImport(app)
    tmpPng = fullfile(tempdir, 'ui_test_export.png');
    tmpCsv = fullfile(tempdir, 'ui_test_export.csv');
    tmpIn  = fullfile(tempdir, 'ui_test_input.csv');
    c1 = onCleanup(@() cleanupFiles({tmpPng, tmpCsv, tmpIn})); %#ok<NASGU>

    exportgraphics(app.T1Axes, tmpPng, 'Resolution', 300);
    assert(isfile(tmpPng) && dir(tmpPng).bytes > 5000, 'Xuat PNG 300 DPI that bai');

    exportTableCsv(tmpCsv, app.T3Table.ColumnName, app.T3Table.Data);
    fid = fopen(tmpCsv, 'rb');
    bom = fread(fid, 3, 'uint8').';
    fclose(fid);
    assert(isequal(bom, [239 187 191]), 'Tep CSV thieu UTF-8 BOM');

    fid = fopen(tmpIn, 'w', 'n', 'UTF-8');
    fprintf(fid, 'x,y\n0,1\n1,3\n2,7\n');
    fclose(fid);
    [xi, yi, inf] = parseTableFile(tmpIn);
    assert(isequal(xi, [0 1 2]) && isequal(yi, [1 3 7]) && inf.nPoints == 3, 'parseTableFile doc sai du lieu');

    % Nut Copy khong bao loi trong che do batch
    app.T1CopyBtn.ButtonPushedFcn(app.T1CopyBtn, []);
end

function verifyTableHeadersAndTab6(app)
    tbls = {app.T1Table, app.T2Table, app.T3Table, app.T4Table, app.T5Table, app.T6FeatureTable};
    for k = 1:numel(tbls)
        cn = tbls{k}.ColumnName;
        assert(~isempty(cn), 'Co UITable bi trong ColumnName');
        for j = 1:numel(cn)
            assert(~isempty(strtrim(cn{j})), 'Co cot UITable bi trong ten');
            assert(~contains(cn{j}, '|'), 'ColumnName chua ky tu | gay vo tieu de: %s', cn{j});
        end
    end

    % Ve sinh Tab 6
    allT6Txt = strjoin([ ...
        {app.T6HeroTitle.Text, app.T6HeroSub.Text, app.T6HeroMeta.Text, ...
         app.T6Mem1Duty.Text, app.T6Mem2Duty.Text, app.T6Mem3Duty.Text}, ...
        reshape(app.T6FeatureTable.Data, 1, [])], ' ');
    assert(~contains(allT6Txt, '34%') && ~contains(allT6Txt, '33%'), 'Tab 6 khong duoc chua % dong gop');
    assert(~contains(allT6Txt, 'OnTapVanDap'), 'Tab 6 khong duoc nhac OnTapVanDap');
    assert(~contains(allT6Txt, 'Studio'), 'Tab 6 khong duoc chua tu Studio');
end

function cleanupFiles(paths)
    for k = 1:numel(paths)
        if isfile(paths{k})
            delete(paths{k});
        end
    end
end

function safeDelete(app)
    if ~isempty(app) && isvalid(app)
        delete(app);
    end
end
