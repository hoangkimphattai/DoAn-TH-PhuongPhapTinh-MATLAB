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

    % 10. Tab 7: 6 Preset, 5 PP (Gauss/RREF/LU/Jacobi/GS), So sanh 5 PP, 2 kieu do thi
    check('UI-11: Tab 7 du 6 Preset, 5 PP (RREF vo so/vo nghiem), So sanh 5 PP & 2 do thi', @() verifyTab7HePT(app));

    % 11. Tab 8: 5 Preset, Euler/Heun/RK4, So sanh 3 PP (y(x) & ode45), 2 do thi, bung no
    check('UI-12: Tab 8 du 5 Preset, Euler/Heun/RK4, So sanh 3 PP (y(x)/ode45) & bung no', @() verifyTab8ODE(app));

    % 12. Ctrl+Enter Tab 7-8 (co dong trong cuoi) & callback that Import CSV / Export PNG / CSV
    check('UI-13: Ctrl+Enter Tab 7-8 va callback that Import CSV, Export PNG, Export CSV', @() verifyTab78CtrlEnterAndIO(app));

    % 13. Callback that Export HTML5 (Tab 1, Tab 7 trong Dark Mode, Tab 8)
    check('UI-14: Callback that Xuat HTML5 Tab 1/7/8 (anh nen trang trong Dark Mode & ve sinh)', @() verifyHtmlExportCallbacks(app));

    % 14. Chuyen doi Sang -> Toi -> Sang: IsDarkTheme, NoteLbl, UITable schema, ax.Children
    check('UI-15: Cong tac Sang -> Toi -> Sang (Tag, UITable schema, do thi, NoteLbl)', @() verifyThemeToggleCycle(app));

    % 15. Du 8 tab dung thu tu, 0 |, 0 chuoi phien ban tren toan bo UI, 0 %, 0 OnTapVanDap/Studio
    check('UI-16: 8 tab dung thu tu, 0 chuoi phien ban tren UI, 0 % dong gop, 0 |', @() verifyGlobalHygiene(app));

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
    tbls = {app.T1Table, app.T2Table, app.T3Table, app.T4Table, app.T5Table, app.T6FeatureTable, app.T7Table, app.T8Table};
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

function verifyTab7HePT(app)
    app.TabGroup.SelectedTab = app.Tab7HePT;
    items = app.T7PresetDD.Items;
    assert(numel(items) == 6, 'Tab 7 phai co du 6 Preset');
    for i = 1:numel(items)
        app.T7PresetDD.Value = items{i};
        app.T7PresetDD.ValueChangedFcn(app.T7PresetDD, []);
    end

    % 1) Mach KCL 4 nut bang Gauss & LU
    app.T7PresetDD.Value = 'Mạch điện ĐTVT 4 nút (KCL)';
    app.T7PresetDD.ValueChangedFcn(app.T7PresetDD, []);
    app.T7MethodDD.Value = 'Khử Gauss (chọn trụ)';
    app.T7MethodDD.ValueChangedFcn(app.T7MethodDD, []);
    assert(strcmp(app.T7X0Edit.Enable, 'off'), 'Khu Gauss phai khoa o x(0)');
    app.T7SolveBtn.ButtonPushedFcn(app.T7SolveBtn, []);
    assert(size(app.T7Table.Data, 1) == 4 && abs(str2double(app.T7Table.Data{1, 2}) - 3.75) < 1e-6, 'KCL Gauss sai V1');

    app.T7MethodDD.Value = 'Phân tích LU (PA = LU)';
    app.T7MethodDD.ValueChangedFcn(app.T7MethodDD, []);
    app.T7SolveBtn.ButtonPushedFcn(app.T7SolveBtn, []);
    assert(abs(str2double(app.T7Table.Data{4, 2}) - 1.25) < 1e-6, 'KCL LU sai V4');

    % 2) Khong cheo troi: Jacobi phan ky, GS hoi tu + thong bao dieu kien du
    app.T7PresetDD.Value = 'Không chéo trội: Jacobi phân kỳ, GS hội tụ';
    app.T7PresetDD.ValueChangedFcn(app.T7PresetDD, []);
    app.T7MethodDD.Value = 'Lặp Jacobi';
    app.T7MethodDD.ValueChangedFcn(app.T7MethodDD, []);
    assert(strcmp(app.T7X0Edit.Enable, 'on'), 'Jacobi phai mo o x(0)');
    app.T7SolveBtn.ButtonPushedFcn(app.T7SolveBtn, []);
    assert(contains(app.T7KpiStatusVal.Text, 'Phân kỳ'), 'Preset 3 Jacobi phai bao phan ky');
    assert(contains(app.T7NoteLbl.Text, 'điều kiện đủ không thỏa'), 'Thieu chan doan dieu kien du cheo troi');

    app.T7MethodDD.Value = 'Lặp Gauss-Seidel';
    app.T7MethodDD.ValueChangedFcn(app.T7MethodDD, []);
    app.T7SolveBtn.ButtonPushedFcn(app.T7SolveBtn, []);
    assert(contains(app.T7KpiStatusVal.Text, 'Hội tụ'), 'Preset 3 GS phai hoi tu');

    % 3) RREF vo so nghiem & vo nghiem
    app.T7PresetDD.Value = 'Vô số nghiệm (RREF tham số hóa)';
    app.T7PresetDD.ValueChangedFcn(app.T7PresetDD, []);
    app.T7SolveBtn.ButtonPushedFcn(app.T7SolveBtn, []);
    assert(contains(app.T7KpiStatusVal.Text, 'Vô số'), 'Preset 4 phai bao Vo so nghiem');

    app.T7PresetDD.Value = 'Hệ vô nghiệm (rank(A) < rank([A|b]))';
    app.T7PresetDD.ValueChangedFcn(app.T7PresetDD, []);
    app.T7SolveBtn.ButtonPushedFcn(app.T7SolveBtn, []);
    assert(contains(app.T7KpiStatusVal.Text, 'Vô nghiệm'), 'Preset 6 phai bao Vo nghiem');

    % 4) So sanh 5 PP tren Preset 1 & chuyen 2 kieu do thi
    app.T7PresetDD.Value = 'Chéo trội 3×3 (nghiệm [1; 2; -1])';
    app.T7PresetDD.ValueChangedFcn(app.T7PresetDD, []);
    app.T7CompareBtn.ButtonPushedFcn(app.T7CompareBtn, []);
    assert(size(app.T7Table.Data, 1) == 5, 'Bang so sanh Tab 7 phai co 5 dong');

    app.T7PlotModeDD.Value = 'Hội tụ log10‖Δx_k‖∞';
    app.T7PlotModeDD.ValueChangedFcn(app.T7PlotModeDD, []);
    drawnow;
    assert(~isempty(app.T7Axes.Children) && contains(app.T7Axes.Title.String, 'log10'), 'Do thi hoi tu Tab 7 chua cap nhat');
    app.T7PlotModeDD.Value = 'Biểu đồ nghiệm x_i';
    app.T7PlotModeDD.ValueChangedFcn(app.T7PlotModeDD, []);
end

function verifyTab8ODE(app)
    app.TabGroup.SelectedTab = app.Tab8ODE;
    items = app.T8PresetDD.Items;
    assert(numel(items) == 5, 'Tab 8 phai co du 5 Preset');
    for i = 1:numel(items)
        app.T8PresetDD.Value = items{i};
        app.T8PresetDD.ValueChangedFcn(app.T8PresetDD, []);
    end

    % 1) Preset 1 mach RC: Euler, Heun, RK4
    app.T8PresetDD.Value = 'Mạch RC ĐTVT: y'' = (5 - y)/2';
    app.T8PresetDD.ValueChangedFcn(app.T8PresetDD, []);
    methods = app.T8MethodDD.Items;
    for m = 1:numel(methods)
        app.T8MethodDD.Value = methods{m};
        app.T8MethodDD.ValueChangedFcn(app.T8MethodDD, []);
        app.T8SolveBtn.ButtonPushedFcn(app.T8SolveBtn, []);
        assert(isfinite(str2double(app.T8KpiYEndVal.Text)), 'Tab 8 giai that bai voi %s', methods{m});
    end

    % 2) So sanh 3 PP co y(x) + chuyen 2 kieu do thi
    app.T8PresetDD.Value = 'Giáo trình Cauchy: y'' = y - x^2 + 1';
    app.T8PresetDD.ValueChangedFcn(app.T8PresetDD, []);
    app.T8CompareBtn.ButtonPushedFcn(app.T8CompareBtn, []);
    assert(size(app.T8Table.Data, 1) == 3, 'Bang so sanh Tab 8 phai co 3 dong');
    app.T8PlotModeDD.Value = 'Sai số toàn cục log10|e(x)|';
    app.T8PlotModeDD.ValueChangedFcn(app.T8PlotModeDD, []);
    drawnow;
    assert(~isempty(app.T8Axes.Children) && contains(app.T8Axes.Title.String, 'log10'), 'Do thi sai so Tab 8 chua cap nhat');
    app.T8PlotModeDD.Value = 'Đường cong nghiệm y(x)';
    app.T8PlotModeDD.ValueChangedFcn(app.T8PlotModeDD, []);

    % 3) De trong y(x) -> tu dung ode45
    app.T8ExactEdit.Value = '';
    app.T8CompareBtn.ButtonPushedFcn(app.T8CompareBtn, []);
    assert(contains(app.T8NoteLbl.Text, 'ode45'), 'De trong y(x) phai tu dung ode45');

    % 4) Bung no qua tiem can [2, 2.5]
    app.T8PresetDD.Value = 'BTVN Ch.11-12 (gần tiệm cận): y'' = y^2 + y/x';
    app.T8PresetDD.ValueChangedFcn(app.T8PresetDD, []);
    app.T8XEndEdit.Value = 2.5;
    app.T8SolveBtn.ButtonPushedFcn(app.T8SolveBtn, []);
    assert(contains(app.T8KpiYEndVal.Text, 'Bùng nổ'), 'ODE bung no qua tiem can phai bao Bung no');
end

function verifyTab78CtrlEnterAndIO(app)
    tmpIn  = fullfile(tempdir, 'ui13_mat_in.csv');
    tmpP7  = fullfile(tempdir, 'ui13_t7.png');
    tmpC7  = fullfile(tempdir, 'ui13_t7.csv');
    tmpP8  = fullfile(tempdir, 'ui13_t8.png');
    tmpC8  = fullfile(tempdir, 'ui13_t8.csv');
    cClean = onCleanup(@() cleanupFiles({tmpIn, tmpP7, tmpC7, tmpP8, tmpC8})); %#ok<NASGU>

    % 1) Ctrl+Enter Tab 7 voi dong trong cuoi trong uitextarea
    app.TabGroup.SelectedTab = app.Tab7HePT;
    app.T7PresetDD.Value = 'Chéo trội 3×3 (nghiệm [1; 2; -1])';
    app.T7PresetDD.ValueChangedFcn(app.T7PresetDD, []);
    app.T7ClearBtn.ButtonPushedFcn(app.T7ClearBtn, []);
    app.T7MatrixAEdit.Value = {'4, -1, 0'; '-1, 4, -1'; '0, -1, 4'; ''};
    evCtrl = struct('Key', 'return', 'Modifier', {{'control'}});
    app.UIFigure.WindowKeyPressFcn(app.UIFigure, evCtrl);
    drawnow;
    assert(~strcmp(app.T7KpiStatusVal.Text, '—'), 'Ctrl+Enter Tab 7 (co dong trong cuoi) khong giai duoc');

    % 2) Callback that T7ImportCsvBtn qua setTestFileOverride
    fid = fopen(tmpIn, 'w', 'n', 'UTF-8');
    fprintf(fid, 'a1,a2,b\n2,1,5\n1,3,10\n');
    fclose(fid);
    app.setTestFileOverride(tmpIn);
    app.T7ImportCsvBtn.ButtonPushedFcn(app.T7ImportCsvBtn, []);
    assert(numel(app.T7MatrixAEdit.Value) == 2 && contains(app.T7VecBEdit.Value, '5'), 'Callback that T7ImportCsvBtn khong nap ma tran');
    app.T7SolveBtn.ButtonPushedFcn(app.T7SolveBtn, []);

    % 3) Callback that T7ExportPngBtn & T7ExportCsvBtn
    app.setTestFileOverride(tmpP7);
    app.T7ExportPngBtn.ButtonPushedFcn(app.T7ExportPngBtn, []);
    assert(isfile(tmpP7) && dir(tmpP7).bytes > 4000, 'Callback that T7ExportPngBtn that bai');
    app.setTestFileOverride(tmpC7);
    app.T7ExportCsvBtn.ButtonPushedFcn(app.T7ExportCsvBtn, []);
    assert(isfile(tmpC7) && dir(tmpC7).bytes > 20, 'Callback that T7ExportCsvBtn that bai');

    % 4) Ctrl+Enter Tab 8 & callback that T8ExportPngBtn / T8ExportCsvBtn
    app.TabGroup.SelectedTab = app.Tab8ODE;
    app.T8PresetDD.Value = 'Mạch RC ĐTVT: y'' = (5 - y)/2';
    app.T8PresetDD.ValueChangedFcn(app.T8PresetDD, []);
    app.T8ClearBtn.ButtonPushedFcn(app.T8ClearBtn, []);
    app.UIFigure.WindowKeyPressFcn(app.UIFigure, evCtrl);
    drawnow;
    assert(~strcmp(app.T8KpiYEndVal.Text, '—'), 'Ctrl+Enter Tab 8 khong giai duoc');

    app.setTestFileOverride(tmpP8);
    app.T8ExportPngBtn.ButtonPushedFcn(app.T8ExportPngBtn, []);
    assert(isfile(tmpP8) && dir(tmpP8).bytes > 4000, 'Callback that T8ExportPngBtn that bai');
    app.setTestFileOverride(tmpC8);
    app.T8ExportCsvBtn.ButtonPushedFcn(app.T8ExportCsvBtn, []);
    assert(isfile(tmpC8) && dir(tmpC8).bytes > 20, 'Callback that T8ExportCsvBtn that bai');
end

function verifyHtmlExportCallbacks(app)
    tmpH1 = fullfile(tempdir, 'ui14_t1.html');
    tmpH7 = fullfile(tempdir, 'ui14_t7_from_dark.html');
    tmpH8 = fullfile(tempdir, 'ui14_t8.html');
    tmpDec = fullfile(tempdir, 'ui14_decoded.png');
    cClean = onCleanup(@() cleanupFiles({tmpH1, tmpH7, tmpH8, tmpDec})); %#ok<NASGU>

    % 1) Tab 1 HTML (Light Mode)
    app.TabGroup.SelectedTab = app.Tab1Nghiem;
    app.T1CalcBtn.ButtonPushedFcn(app.T1CalcBtn, []);
    app.setTestFileOverride(tmpH1);
    app.T1ExportHtmlBtn.ButtonPushedFcn(app.T1ExportHtmlBtn, []);
    assertHtmlValid(tmpH1);

    % 2) Tab 7 HTML KHI DANG BAT DARK MODE -> kiem chung anh nhung nen trang & khong pha Dark Mode
    if ~app.IsDarkTheme
        app.ThemeToggleBtn.ButtonPushedFcn(app.ThemeToggleBtn, []);
    end
    cLight = onCleanup(@() ensureLightMode(app)); %#ok<NASGU>
    app.TabGroup.SelectedTab = app.Tab7HePT;
    app.T7PresetDD.Value = 'Mạch điện ĐTVT 4 nút (KCL)';
    app.T7PresetDD.ValueChangedFcn(app.T7PresetDD, []);
    app.T7SolveBtn.ButtonPushedFcn(app.T7SolveBtn, []);
    app.setTestFileOverride(tmpH7);
    app.T7ExportHtmlBtn.ButtonPushedFcn(app.T7ExportHtmlBtn, []);
    htmlDark = assertHtmlValid(tmpH7);
    assert(app.IsDarkTheme, 'Xuat HTML trong Dark Mode khong duoc lam tat Dark Mode');
    assert(max(app.T7Axes.Color) < 0.30, 'Do thi Tab 7 phai duoc khoi phuc nen toi sau khi xuat HTML');

    % Giai ma anh Base64 ben trong HTML va xac nhan nen trang (RGB >= 245 tai goc)
    tok = regexp(htmlDark, 'data:image/png;base64,([A-Za-z0-9+/=]+)', 'tokens', 'once');
    assert(~isempty(tok), 'Khong tim thay anh Base64 trong HTML Tab 7');
    pngBytes = matlab.net.base64decode(tok{1});
    fid = fopen(tmpDec, 'wb');
    fwrite(fid, pngBytes, 'uint8');
    fclose(fid);
    im = imread(tmpDec);
    cornerRgb = double(squeeze(im(2, 2, :)));
    assert(all(cornerRgb >= 240), 'Anh nhung trong HTML khi xuat tu Dark Mode khong phai nen trang!');

    % 3) Tab 8 HTML (khoi phuc Light Mode)
    ensureLightMode(app);
    app.TabGroup.SelectedTab = app.Tab8ODE;
    app.T8PresetDD.Value = 'Mạch RC ĐTVT: y'' = (5 - y)/2';
    app.T8PresetDD.ValueChangedFcn(app.T8PresetDD, []);
    app.T8SolveBtn.ButtonPushedFcn(app.T8SolveBtn, []);
    app.setTestFileOverride(tmpH8);
    app.T8ExportHtmlBtn.ButtonPushedFcn(app.T8ExportHtmlBtn, []);
    assertHtmlValid(tmpH8);
end

function raw = assertHtmlValid(htmlPath)
    assert(isfile(htmlPath) && dir(htmlPath).bytes > 5000, 'Tep HTML xuat ra khong hop le: %s', htmlPath);
    fid = fopen(htmlPath, 'rb');
    bytes = fread(fid, '*uint8').';
    fclose(fid);
    raw = native2unicode(bytes, 'UTF-8');
    assert(contains(raw, '<!DOCTYPE html>'), 'Thieu DOCTYPE html');
    assert(contains(raw, 'data:image/png;base64,'), 'Thieu anh PNG nhung Base64');
    assert(contains(raw, 'Phương pháp tính'), 'Loi ma hoa UTF-8 tieng Viet trong HTML');
    assert(isempty(regexp(raw, 'v0\.[0-9]|v1\.[0-9]', 'once')), 'HTML khong duoc chua chuoi phien ban');
    assert(isempty(regexp(raw, '\b3[34]\s*%', 'once')), 'HTML khong duoc chua ty le dong gop 33%/34%');
    assert(~contains(raw, 'Studio') && ~contains(raw, 'OnTapVanDap'), 'HTML chua tu cam Studio/OnTapVanDap');
end

function verifyThemeToggleCycle(app)
    ensureLightMode(app);
    cLight = onCleanup(@() ensureLightMode(app)); %#ok<NASGU>

    % Chuan bi do thi co duong xanh royal blue tren Tab 1
    app.TabGroup.SelectedTab = app.Tab1Nghiem;
    app.T1CalcBtn.ButtonPushedFcn(app.T1CalcBtn, []);
    lightAxBg = app.T1Axes.Color;
    assert(all(lightAxBg > 0.95), 'Nen do thi Light Mode phai trang');

    % Bat Dark Mode
    app.ThemeToggleBtn.ButtonPushedFcn(app.ThemeToggleBtn, []);
    assert(app.IsDarkTheme, 'IsDarkTheme phai la true sau khi bat Dark Mode');
    assert(strcmp(app.ThemeToggleBtn.Text, 'Chế độ: Tối'), 'Nhan ThemeToggleBtn phai doi sang Che do: Toi');
    assert(max(app.T1Axes.Color) < 0.30, 'Nen do thi phai doi sang toi trong Dark Mode');
    assert(mean(app.T1NoteLbl.FontColor) > 0.45, 'Mau chu NoteLbl trong Dark Mode phai sang du tuong phan');

    % Kiem tra mau line series trong ax.Children da duoc remap sang tone sang
    hasBrightLine = false;
    for k = 1:numel(app.T1Axes.Children)
        h = app.T1Axes.Children(k);
        if isprop(h, 'Color') && isnumeric(h.Color) && numel(h.Color) == 3 && max(abs(h.Color - [0.376 0.647 0.980])) < 0.05
            hasBrightLine = true;
            break;
        end
    end
    assert(hasBrightLine, 'Chuoi do thi ax.Children chua duoc remap sang xanh sang trong Dark Mode');

    % Doi schema UITable khi dang o Dark Mode -> van giu nen toi va Tag = role:table
    app.T1CompareBtn.ButtonPushedFcn(app.T1CompareBtn, []);
    assert(strcmp(app.T1Table.Tag, 'role:table'), 'setTableSchema lam mat Tag role:table');
    assert(max(app.T1Table.BackgroundColor(1, :)) < 0.30, 'UITable sau doi schema trong Dark Mode bi mat nen toi');
    assert(min(app.T1Table.ForegroundColor) > 0.80, 'UITable sau doi schema trong Dark Mode bi mat chu sang');

    % Tat Dark Mode -> phuc hoi tron ven Light Mode
    app.ThemeToggleBtn.ButtonPushedFcn(app.ThemeToggleBtn, []);
    assert(~app.IsDarkTheme, 'IsDarkTheme phai tro ve false');
    assert(strcmp(app.ThemeToggleBtn.Text, 'Chế độ: Sáng'), 'Nhan ThemeToggleBtn phai tro ve Che do: Sang');
    assert(all(app.T1Axes.Color > 0.95), 'Nen do thi chua phuc hoi Light Mode');
    assert(all(app.T1Table.BackgroundColor(1, :) > 0.95), 'UITable chua phuc hoi nen sang');
end

function verifyGlobalHygiene(app)
    % 1) Du 8 tab dung thu tu
    tabs = app.TabGroup.Children;
    assert(numel(tabs) == 8, 'Ung dung phai co dung 8 tab (hien co %d)', numel(tabs));
    expectedTitles = { ...
        '1. Tìm nghiệm', '2. Nội suy', '3. Hồi quy', '4. Đạo hàm', ...
        '5. Tích phân', '6. Giới thiệu nhóm', '7. Hệ PT (Ax=b)', '8. Vi phân (ODE)'};
    for k = 1:8
        assert(strcmp(tabs(k).Title, expectedTitles{k}), ...
            'Tab thu %d co tieu de "%s" ~= "%s"', k, tabs(k).Title, expectedTitles{k});
    end

    % 2) Quet toan bo text hien thi tren UI (labels, panels, tables) -> 0 phien ban, 0 %, 0 cam
    allComps = findall(app.UIFigure);
    chunks = {};
    for k = 1:numel(allComps)
        c = allComps(k);
        if isa(c, 'matlab.ui.control.Label') || isa(c, 'matlab.ui.control.Button')
            chunks{end+1} = char(c.Text); %#ok<AGROW>
        elseif isa(c, 'matlab.ui.container.Panel') || isa(c, 'matlab.ui.container.Tab')
            chunks{end+1} = char(c.Title); %#ok<AGROW>
        elseif isa(c, 'matlab.ui.control.Table')
            cn = c.ColumnName;
            for j = 1:numel(cn)
                assert(~contains(cn{j}, '|'), 'ColumnName chua ky tu |: %s', cn{j});
                chunks{end+1} = char(cn{j}); %#ok<AGROW>
            end
            if iscell(c.Data)
                for r = 1:numel(c.Data)
                    if ischar(c.Data{r}) || isstring(c.Data{r})
                        chunks{end+1} = char(c.Data{r}); %#ok<AGROW>
                    end
                end
            end
        end
    end
    fullUiTxt = strjoin(chunks, ' ');
    badCtrl = double(fullUiTxt) < 32 & double(fullUiTxt) ~= 9 & double(fullUiTxt) ~= 10 & double(fullUiTxt) ~= 13;
    assert(~any(badCtrl), 'Phat hien ky tu dieu khien ASCII khong hop le tren giao dien!');
    assert(isempty(regexp(fullUiTxt, 'v0\.[0-9]|v1\.[0-9]', 'once')), 'Phat hien chuoi phien ban tren giao dien!');
    assert(isempty(regexp(fullUiTxt, '\b3[34]\s*%', 'once')), 'Phat hien ty le dong gop 33%/34% tren giao dien!');
    assert(~contains(fullUiTxt, 'OnTapVanDap'), 'Phat hien OnTapVanDap tren giao dien!');
    assert(~contains(fullUiTxt, 'Studio'), 'Phat hien tu Studio tren giao dien!');
end

function ensureLightMode(app)
    if isvalid(app) && app.IsDarkTheme
        app.ThemeToggleBtn.ButtonPushedFcn(app.ThemeToggleBtn, []);
    end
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
