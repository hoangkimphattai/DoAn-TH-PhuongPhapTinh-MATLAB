function results = capture_report_figures()
% CAPTURE_REPORT_FIGURES Khoi chay DoAnPPT.mlapp, thuc thi toan bo test case Rubric #7-#25
%   + diem cong, chup anh giao dien do phan giai cao vao report/figures/ va xuat
%   report/figures/test_results.json de bao cao Word dung 100% so lieu thuc.

    scriptDir = fileparts(mfilename('fullpath'));
    rootDir = fileparts(scriptDir);
    figDir = fullfile(rootDir, 'report', 'figures');
    if ~isfolder(figDir)
        mkdir(figDir);
    end
    addpath(rootDir);
    addpath(genpath(fullfile(rootDir, 'functions')));
    rehash;

    app = DoAnPPT();
    cleanupObj = onCleanup(@() safeDelete(app)); %#ok<NASGU>
    results = struct();

    % -------------------- TAB 1: TIM NGHIEM (#7-#10 + Bonus) --------------------
    app.TabGroup.SelectedTab = app.Tab1Nghiem;
    drawnow; pause(0.35);

    % TC01 (#7): Chia doi — Lab3 Bai 2a
    app.T1FxEdit.Value = 'x - sin(x) - 0.25';
    app.T1AEdit.Value = -1; app.T1BEdit.Value = 2; app.T1EpsEdit.Value = 5e-5;
    app.T1MethodDD.Value = 'Chia đôi';
    app.T1MethodDD.ValueChangedFcn(app.T1MethodDD, []);
    app.T1CalcBtn.ButtonPushedFcn(app.T1CalcBtn, []);
    results.tc01_chiadoi = snap(app, figDir, 'ui_tab1_tc01_chiadoi.png', ...
        struct('root', app.T1KpiRootVal.Text, 'iter', app.T1KpiIterVal.Text, 'err', app.T1KpiErrVal.Text, 'note', app.T1NoteLbl.Text));

    % TC02 (#8): Lap don — Lab3 Bai 2a (explicit phi)
    app.T1MethodDD.Value = 'Lặp đơn';
    app.T1AutoPhiCB.Value = false;
    app.T1PhiEdit.Value = 'sin(x) + 0.25';
    app.T1MethodDD.ValueChangedFcn(app.T1MethodDD, []);
    app.T1CalcBtn.ButtonPushedFcn(app.T1CalcBtn, []);
    results.tc02_lap = snap(app, figDir, 'ui_tab1_tc02_lap.png', ...
        struct('root', app.T1KpiRootVal.Text, 'iter', app.T1KpiIterVal.Text, 'err', app.T1KpiErrVal.Text, 'note', app.T1NoteLbl.Text));

    % TC03 (#9): Tiep tuyen (Newton) — Lab3 Bai 2c Fourier challenge (khong doi xung quanh 0)
    app.T1FxEdit.Value = 'x^2 - sin(pi*x)';
    app.T1AEdit.Value = -0.4; app.T1BEdit.Value = 0.5; app.T1EpsEdit.Value = 5e-5;
    app.T1MethodDD.Value = 'Tiếp tuyến (Newton)';
    app.T1MethodDD.ValueChangedFcn(app.T1MethodDD, []);
    app.T1CalcBtn.ButtonPushedFcn(app.T1CalcBtn, []);
    results.tc03_tieptuyen_fourier = snap(app, figDir, 'ui_tab1_tc03_tieptuyen_fourier.png', ...
        struct('root', app.T1KpiRootVal.Text, 'iter', app.T1KpiIterVal.Text, 'err', app.T1KpiErrVal.Text, 'note', app.T1NoteLbl.Text));

    % TC04 (#10): Day cung — Lab3 Bai 2a
    app.T1FxEdit.Value = 'x - sin(x) - 0.25';
    app.T1AEdit.Value = -1; app.T1BEdit.Value = 2; app.T1EpsEdit.Value = 5e-5;
    app.T1MethodDD.Value = 'Dây cung';
    app.T1MethodDD.ValueChangedFcn(app.T1MethodDD, []);
    app.T1CalcBtn.ButtonPushedFcn(app.T1CalcBtn, []);
    results.tc04_daycung = snap(app, figDir, 'ui_tab1_tc04_daycung.png', ...
        struct('root', app.T1KpiRootVal.Text, 'iter', app.T1KpiIterVal.Text, 'err', app.T1KpiErrVal.Text, 'note', app.T1NoteLbl.Text));

    % Bonus Tab 1: So sanh 6 phuong phap (do thi f(x) + do thi hoi tu log10|e_k|)
    app.T1AutoPhiCB.Value = true;
    app.T1PlotModeDD.Value = 'Đồ thị f(x)';
    app.T1CompareBtn.ButtonPushedFcn(app.T1CompareBtn, []);
    results.tab1_compare4 = snap(app, figDir, 'ui_tab1_bonus_compare4.png', ...
        struct('table', {app.T1Table.Data}, 'note', app.T1NoteLbl.Text));

    app.T1PlotModeDD.Value = 'Hội tụ log10|e_k|';
    app.T1PlotModeDD.ValueChangedFcn(app.T1PlotModeDD, []);
    results.tab1_v020_convergence = snap(app, figDir, 'ui_tab1_v020_convergence.png', ...
        struct('plotMode', app.T1PlotModeDD.Value, 'table', {app.T1Table.Data}, 'note', app.T1NoteLbl.Text));
    app.T1PlotModeDD.Value = 'Đồ thị f(x)';
    app.T1PlotModeDD.ValueChangedFcn(app.T1PlotModeDD, []);

    % -------------------- TAB 2: NOI SUY (#11-#14 + Bonus) --------------------
    app.TabGroup.SelectedTab = app.Tab2NoiSuy;
    drawnow; pause(0.35);
    app.T2XEdit.Value = {'0.1, 0.2, 0.3, 0.4'};
    app.T2YEdit.Value = {'0.09983, 0.19867, 0.29552, 0.38942'};
    app.T2XqEdit.Value = 0.14;

    % TC05 (#11, #12): Noi suy Lagrange (gia tri + da thuc)
    app.T2MethodDD.Value = 'Nội suy Lagrange';
    app.T2CalcBtn.ButtonPushedFcn(app.T2CalcBtn, []);
    results.tc05_lagrange = snap(app, figDir, 'ui_tab2_tc05_lagrange.png', ...
        struct('val', app.T2KpiValVal.Text, 'deg', app.T2KpiDegVal.Text, 'diff', app.T2KpiDiffVal.Text, 'poly', strjoin(app.T2PolyArea.Value, ' ')));

    % TC06 (#13, #14): Noi suy Newton (gia tri + da thuc + bang ty hieu)
    app.T2MethodDD.Value = 'Nội suy Newton';
    app.T2CalcBtn.ButtonPushedFcn(app.T2CalcBtn, []);
    results.tc06_newton = snap(app, figDir, 'ui_tab2_tc06_newton.png', ...
        struct('val', app.T2KpiValVal.Text, 'deg', app.T2KpiDegVal.Text, 'diff', app.T2KpiDiffVal.Text, 'poly', strjoin(app.T2PolyArea.Value, ' | ')));

    % Bonus Tab 2: So sanh Newton vs Lagrange vs Spline bac 3 (4 moc + Runge 11 moc)
    app.T2CompareBtn.ButtonPushedFcn(app.T2CompareBtn, []);
    results.tab2_compare = snap(app, figDir, 'ui_tab2_bonus_compare.png', ...
        struct('table', {app.T2Table.Data}, 'note', app.T2NoteLbl.Text));

    app.T2PresetDD.Value = 'Hiện tượng Runge: 1/(1+25x^2) (11 mốc)';
    app.T2PresetDD.ValueChangedFcn(app.T2PresetDD, []);
    app.T2CompareBtn.ButtonPushedFcn(app.T2CompareBtn, []);
    results.tab2_v020_runge_spline = snap(app, figDir, 'ui_tab2_v020_runge_spline.png', ...
        struct('table', {app.T2Table.Data}, 'note', app.T2NoteLbl.Text));

    % -------------------- TAB 3: HOI QUY (#15-#17 + Bonus) --------------------
    app.TabGroup.SelectedTab = app.Tab3HoiQuy;
    drawnow; pause(0.35);

    % TC07 (#15): Hoi quy tuyen tinh — Lab6 Bai 1
    app.T3XEdit.Value = {'1, 2, 3, 4, 5, 6, 7'};
    app.T3YEdit.Value = {'0.5, 2.5, 2.0, 4.0, 3.5, 6.0, 5.5'};
    app.T3XqEdit.Value = 4.5;
    app.T3MethodDD.Value = 'Tuyến tính (y = a₀ + a₁x)';
    app.T3CalcBtn.ButtonPushedFcn(app.T3CalcBtn, []);
    results.tc07_tuyentinh = snap(app, figDir, 'ui_tab3_tc07_tuyentinh.png', ...
        struct('pred', app.T3KpiPredVal.Text, 'r2', app.T3KpiR2Val.Text, 'rmse', app.T3KpiRmseVal.Text, 'eq', strjoin(app.T3EqArea.Value, ' | ')));

    % TC08 (#16): Hoi quy ham mu a*x^b — Lab6 Bai 2
    app.T3XEdit.Value = {'2.5, 3.5, 5, 6, 7.5, 10, 12.5, 15, 17.5, 20'};
    app.T3YEdit.Value = {'13, 11, 8.5, 8.2, 7, 6.2, 5.2, 4.8, 4.6, 4.3'};
    app.T3XqEdit.Value = 9;
    app.T3MethodDD.Value = 'Hàm mũ (y = a·x^b)';
    app.T3CalcBtn.ButtonPushedFcn(app.T3CalcBtn, []);
    results.tc08_hammu = snap(app, figDir, 'ui_tab3_tc08_hammu.png', ...
        struct('pred', app.T3KpiPredVal.Text, 'r2', app.T3KpiR2Val.Text, 'rmse', app.T3KpiRmseVal.Text, 'eq', strjoin(app.T3EqArea.Value, ' | ')));

    % TC09 (#17): Hoi quy ham mu e a*e^(bx)
    app.T3XEdit.Value = {'0, 1, 2, 3, 4, 5'};
    app.T3YEdit.Value = {'3.2, 5.02, 7.87, 12.34, 19.36, 30.36'};
    app.T3XqEdit.Value = 2.5;
    app.T3MethodDD.Value = 'Hàm mũ e (y = a·e^(bx))';
    app.T3CalcBtn.ButtonPushedFcn(app.T3CalcBtn, []);
    results.tc09_mue = snap(app, figDir, 'ui_tab3_tc09_mue.png', ...
        struct('pred', app.T3KpiPredVal.Text, 'r2', app.T3KpiR2Val.Text, 'rmse', app.T3KpiRmseVal.Text, 'eq', strjoin(app.T3EqArea.Value, ' | ')));

    % Bonus Tab 3: So sanh & xep hang 6 mo hinh tren Lab6 Bai 2 + Chuoi nam 2020-2025 QR
    app.T3XEdit.Value = {'2.5, 3.5, 5, 6, 7.5, 10, 12.5, 15, 17.5, 20'};
    app.T3YEdit.Value = {'13, 11, 8.5, 8.2, 7, 6.2, 5.2, 4.8, 4.6, 4.3'};
    app.T3XqEdit.Value = 9;
    app.T3DegEdit.Value = 2;
    app.T3CompareBtn.ButtonPushedFcn(app.T3CompareBtn, []);
    results.tab3_compare5 = snap(app, figDir, 'ui_tab3_bonus_compare5.png', ...
        struct('table', {app.T3Table.Data}, 'note', app.T3NoteLbl.Text));

    app.T3PresetDD.Value = 'Chuỗi năm 2020-2025 (đa thức QR)';
    app.T3PresetDD.ValueChangedFcn(app.T3PresetDD, []);
    app.T3CompareBtn.ButtonPushedFcn(app.T3CompareBtn, []);
    results.tab3_v020_poly_qr2020 = snap(app, figDir, 'ui_tab3_v020_poly_qr2020.png', ...
        struct('table', {app.T3Table.Data}, 'pred', app.T3KpiPredVal.Text, 'r2', app.T3KpiR2Val.Text, 'note', app.T3NoteLbl.Text));

    % -------------------- TAB 4: DAO HAM (#18-#20 + Bonus) --------------------
    app.TabGroup.SelectedTab = app.Tab4DaoHam;
    drawnow; pause(0.35);

    % TC10 (#19): Dao ham ham so — Xap xi tien O(h)
    app.T4ModeDD.Value = 'Hàm số f(x)';
    app.T4FxEdit.Value = 'exp(x)';
    app.T4X0Edit.Value = 1.0; app.T4HEdit.Value = 0.05;
    app.T4MethodDD.Value = 'Xấp xỉ tiến';
    app.T4ModeDD.ValueChangedFcn(app.T4ModeDD, []);
    app.T4MethodDD.ValueChangedFcn(app.T4MethodDD, []);
    app.T4OrderDD.Value = 'O(h)';
    app.T4CalcBtn.ButtonPushedFcn(app.T4CalcBtn, []);
    results.tc10_daoham_func_oh = snap(app, figDir, 'ui_tab4_tc10_daoham_func_oh.png', ...
        struct('dy', app.T4KpiDyVal.Text, 'exact', app.T4KpiExactVal.Text, 'err', app.T4KpiErrVal.Text, 'formula', strjoin(app.T4FormulaArea.Value, ' | ')));

    % TC11 (#20): Dao ham ham so — Xap xi trung tam O(h^2) (khoa O(h))
    app.T4MethodDD.Value = 'Xấp xỉ trung tâm';
    app.T4MethodDD.ValueChangedFcn(app.T4MethodDD, []);
    app.T4CalcBtn.ButtonPushedFcn(app.T4CalcBtn, []);
    results.tc11_daoham_func_oh2 = snap(app, figDir, 'ui_tab4_tc11_daoham_func_oh2.png', ...
        struct('dy', app.T4KpiDyVal.Text, 'exact', app.T4KpiExactVal.Text, 'err', app.T4KpiErrVal.Text, 'orderEnable', app.T4OrderDD.Enable));

    % TC12 (#18): Dao ham du lieu (x, y) — bang sin(x) tai x0 = 0.5 (tu khoa h)
    app.T4ModeDD.Value = 'Dữ liệu (x, y)';
    app.T4XEdit.Value = {'0, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7, 0.8, 0.9, 1.0'};
    app.T4YEdit.Value = {'0, 0.09983, 0.19867, 0.29552, 0.38942, 0.47943, 0.56464, 0.64422, 0.71736, 0.78333, 0.84147'};
    app.T4X0Edit.Value = 0.5;
    app.T4MethodDD.Value = 'Xấp xỉ trung tâm';
    app.T4ModeDD.ValueChangedFcn(app.T4ModeDD, []);
    app.T4CalcBtn.ButtonPushedFcn(app.T4CalcBtn, []);
    results.tc12_daoham_data = snap(app, figDir, 'ui_tab4_tc12_daoham_data.png', ...
        struct('dy', app.T4KpiDyVal.Text, 'hLocked', app.T4HEdit.Value, 'hEnable', app.T4HEdit.Enable, 'note', app.T4NoteLbl.Text));

    % Bonus Tab 4: Dao ham noi suy Lagrange + Richardson So sanh + Dao ham cap 2 parabol
    app.T4XEdit.Value = {'0, 0.3, 1.1, 2.5'};
    app.T4YEdit.Value = {'-1, 0.401, 6.073, 45.875'};
    app.T4X0Edit.Value = 0.85;
    app.T4MethodDD.Value = 'Đạo hàm nội suy Lagrange';
    app.T4MethodDD.ValueChangedFcn(app.T4MethodDD, []);
    app.T4CalcBtn.ButtonPushedFcn(app.T4CalcBtn, []);
    results.tab4_bonus_lagrange = snap(app, figDir, 'ui_tab4_bonus_lagrange.png', ...
        struct('dy', app.T4KpiDyVal.Text, 'formula', strjoin(app.T4FormulaArea.Value, ' | ')));

    app.T4PresetDD.Value = 'Ngoại suy Richardson: sin(x)*e^(0.3x)';
    app.T4PresetDD.ValueChangedFcn(app.T4PresetDD, []);
    app.T4CompareBtn.ButtonPushedFcn(app.T4CompareBtn, []);
    results.tab4_v020_richardson_cmp = snap(app, figDir, 'ui_tab4_v020_richardson_cmp.png', ...
        struct('dy', app.T4KpiDyVal.Text, 'exact', app.T4KpiExactVal.Text, 'table', {app.T4Table.Data}, 'note', app.T4NoteLbl.Text));

    app.T4PresetDD.Value = 'Đạo hàm cấp 2: x^4 - 2x^2 tại x₀ = 1';
    app.T4PresetDD.ValueChangedFcn(app.T4PresetDD, []);
    app.T4CalcBtn.ButtonPushedFcn(app.T4CalcBtn, []);
    results.tab4_v020_cap2_parabol = snap(app, figDir, 'ui_tab4_v020_cap2_parabol.png', ...
        struct('dy', app.T4KpiDyVal.Text, 'exact', app.T4KpiExactVal.Text, 'err', app.T4KpiErrVal.Text, 'note', app.T4NoteLbl.Text));

    % -------------------- TAB 5: TICH PHAN (#21-#24 + Bonus) --------------------
    app.TabGroup.SelectedTab = app.Tab5TichPhan;
    drawnow; pause(0.35);

    % TC13 (#21): Hinh thang du lieu (x, y) luoi khong deu (tu khoa a, b, N)
    app.T5ModeDD.Value = 'Dữ liệu (x, y)';
    app.T5XEdit.Value = {'0, 0.5, 1.7, 3.1, 4.0'};
    app.T5YEdit.Value = {'1, 2, 4.4, 7.2, 9'};
    app.T5MethodDD.Value = 'Hình thang';
    app.T5ModeDD.ValueChangedFcn(app.T5ModeDD, []);
    app.T5CalcBtn.ButtonPushedFcn(app.T5CalcBtn, []);
    results.tc13_hinhthang_xy = snap(app, figDir, 'ui_tab5_tc13_hinhthang_xy.png', ...
        struct('I', app.T5KpiValVal.Text, 'aEnable', app.T5AEdit.Enable, 'nEnable', app.T5NEdit.Enable, 'note', app.T5NoteLbl.Text));

    % TC14 (#22): Hinh thang ham so f(x) = x^3*sin(x), [0, 1], N = 12
    app.T5ModeDD.Value = 'Hàm số f(x)';
    app.T5FxEdit.Value = 'x^3 * sin(x)';
    app.T5AEdit.Value = 0; app.T5BEdit.Value = 1; app.T5NEdit.Value = 12;
    app.T5MethodDD.Value = 'Hình thang';
    app.T5ModeDD.ValueChangedFcn(app.T5ModeDD, []);
    app.T5CalcBtn.ButtonPushedFcn(app.T5CalcBtn, []);
    results.tc14_hinhthang_fx = snap(app, figDir, 'ui_tab5_tc14_hinhthang_fx.png', ...
        struct('I', app.T5KpiValVal.Text, 'exact', app.T5KpiExactVal.Text, 'err', app.T5KpiErrVal.Text));

    % TC15 (#23): Simpson 1/3 (N = 12)
    app.T5MethodDD.Value = 'Simpson 1/3';
    app.T5MethodDD.ValueChangedFcn(app.T5MethodDD, []);
    app.T5CalcBtn.ButtonPushedFcn(app.T5CalcBtn, []);
    results.tc15_simpson13 = snap(app, figDir, 'ui_tab5_tc15_simpson13.png', ...
        struct('I', app.T5KpiValVal.Text, 'exact', app.T5KpiExactVal.Text, 'err', app.T5KpiErrVal.Text));

    % TC16 (#24): Simpson 3/8 (N = 12)
    app.T5MethodDD.Value = 'Simpson 3/8';
    app.T5MethodDD.ValueChangedFcn(app.T5MethodDD, []);
    app.T5CalcBtn.ButtonPushedFcn(app.T5CalcBtn, []);
    results.tc16_simpson38 = snap(app, figDir, 'ui_tab5_tc16_simpson38.png', ...
        struct('I', app.T5KpiValVal.Text, 'exact', app.T5KpiExactVal.Text, 'err', app.T5KpiErrVal.Text));

    % Bonus Tab 5: So sanh 6 PP (N = 12) + Simpson hon hop (N = 7 le) + Gauss-Legendre bac 9
    app.T5CompareBtn.ButtonPushedFcn(app.T5CompareBtn, []);
    results.tab5_compare12 = snap(app, figDir, 'ui_tab5_bonus_compare12.png', ...
        struct('table', {app.T5Table.Data}, 'note', app.T5NoteLbl.Text));

    app.T5FxEdit.Value = '4*x^3 - 2*x^2 + 3*x + 1';
    app.T5AEdit.Value = 0; app.T5BEdit.Value = 2; app.T5NEdit.Value = 7;
    app.T5MethodDD.Value = 'Simpson hỗn hợp (1/3 + 3/8)';
    app.T5MethodDD.ValueChangedFcn(app.T5MethodDD, []);
    app.T5CompareBtn.ButtonPushedFcn(app.T5CompareBtn, []);
    results.tab5_bonus_mixed7 = snap(app, figDir, 'ui_tab5_bonus_mixed7.png', ...
        struct('I', app.T5KpiValVal.Text, 'exact', app.T5KpiExactVal.Text, 'err', app.T5KpiErrVal.Text, 'table', {app.T5Table.Data}));

    app.T5PresetDD.Value = 'Đa thức bậc 9 (Gauss-Legendre 5 điểm)';
    app.T5PresetDD.ValueChangedFcn(app.T5PresetDD, []);
    app.T5CompareBtn.ButtonPushedFcn(app.T5CompareBtn, []);
    results.tab5_v020_romberg_gauss = snap(app, figDir, 'ui_tab5_v020_romberg_gauss.png', ...
        struct('I', app.T5KpiValVal.Text, 'exact', app.T5KpiExactVal.Text, 'err', app.T5KpiErrVal.Text, 'table', {app.T5Table.Data}));

    % -------------------- TAB 6: GIOI THIEU NHOM (#25) --------------------
    app.TabGroup.SelectedTab = app.Tab6GioiThieu;
    drawnow; pause(0.35);
    results.tab6_gioithieu = snap(app, figDir, 'ui_tab6_gioithieu.png', ...
        struct('rows', size(app.T6FeatureTable.Data, 1)));

    % -------------------- TAB 7: HE PHUONG TRINH TUYEN TINH (CHUONG 9) --------------------
    app.TabGroup.SelectedTab = app.Tab7HePT;
    drawnow; pause(0.35);

    % 30) Mach KCL 4 nut bang Khu Gauss
    app.T7PresetDD.Value = 'Mạch điện ĐTVT 4 nút (KCL)';
    app.T7PresetDD.ValueChangedFcn(app.T7PresetDD, []);
    app.T7MethodDD.Value = 'Khử Gauss (chọn trụ)';
    app.T7MethodDD.ValueChangedFcn(app.T7MethodDD, []);
    app.T7PlotModeDD.Value = 'Biểu đồ nghiệm x_i';
    app.T7SolveBtn.ButtonPushedFcn(app.T7SolveBtn, []);
    results.tab7_gauss_kcl = snap(app, figDir, 'ui_tab7_gauss_kcl.png', ...
        struct('status', app.T7KpiStatusVal.Text, 'res', app.T7KpiResVal.Text, 'cond', app.T7KpiCondVal.Text, ...
               'table', {app.T7Table.Data}, 'note', app.T7NoteLbl.Text));

    % 31) Vo so nghiem tham so hoa bang Gauss-Jordan (RREF)
    app.T7PresetDD.Value = 'Vô số nghiệm (RREF tham số hóa)';
    app.T7PresetDD.ValueChangedFcn(app.T7PresetDD, []);
    app.T7SolveBtn.ButtonPushedFcn(app.T7SolveBtn, []);
    results.tab7_gaussjordan_rref = snap(app, figDir, 'ui_tab7_gaussjordan_rref.png', ...
        struct('status', app.T7KpiStatusVal.Text, 'res', app.T7KpiResVal.Text, 'cond', app.T7KpiCondVal.Text, ...
               'table', {app.T7Table.Data}, 'note', app.T7NoteLbl.Text));

    % 32) So sanh 5 PP tren Preset 1 + Do thi hoi tu log10||Delta x_k||_inf
    app.T7PresetDD.Value = 'Chéo trội 3×3 (nghiệm [1; 2; -1])';
    app.T7PresetDD.ValueChangedFcn(app.T7PresetDD, []);
    app.T7CompareBtn.ButtonPushedFcn(app.T7CompareBtn, []);
    app.T7PlotModeDD.Value = 'Hội tụ log10‖Δx_k‖∞';
    app.T7PlotModeDD.ValueChangedFcn(app.T7PlotModeDD, []);
    results.tab7_compare_iter = snap(app, figDir, 'ui_tab7_compare_iter.png', ...
        struct('status', app.T7KpiStatusVal.Text, 'res', app.T7KpiResVal.Text, 'cond', app.T7KpiCondVal.Text, ...
               'table', {app.T7Table.Data}, 'note', app.T7NoteLbl.Text));

    % 33) Ma tran Hilbert 4x4 dieu kien xau (cond2 ~ 1.55e4)
    app.T7PresetDD.Value = 'Ma trận Hilbert 4×4 (điều kiện xấu)';
    app.T7PresetDD.ValueChangedFcn(app.T7PresetDD, []);
    app.T7PlotModeDD.Value = 'Biểu đồ nghiệm x_i';
    app.T7SolveBtn.ButtonPushedFcn(app.T7SolveBtn, []);
    results.tab7_hilbert_cond = snap(app, figDir, 'ui_tab7_hilbert_cond.png', ...
        struct('status', app.T7KpiStatusVal.Text, 'res', app.T7KpiResVal.Text, 'cond', app.T7KpiCondVal.Text, ...
               'table', {app.T7Table.Data}, 'note', app.T7NoteLbl.Text));

    % -------------------- TAB 8: VI PHAN ODE CAUCHY (CHUONG 11-12) --------------------
    app.TabGroup.SelectedTab = app.Tab8ODE;
    drawnow; pause(0.35);

    % 34) Mach RC DTVT giai bang Runge-Kutta bac 4 (6.50)
    app.T8PresetDD.Value = 'Mạch RC ĐTVT: y'' = (5 - y)/2';
    app.T8PresetDD.ValueChangedFcn(app.T8PresetDD, []);
    app.T8MethodDD.Value = 'Runge-Kutta bậc 4 (6.50)';
    app.T8MethodDD.ValueChangedFcn(app.T8MethodDD, []);
    app.T8PlotModeDD.Value = 'Đường cong nghiệm y(x)';
    app.T8SolveBtn.ButtonPushedFcn(app.T8SolveBtn, []);
    results.tab8_rk4_rc = snap(app, figDir, 'ui_tab8_rk4_rc.png', ...
        struct('yEnd', app.T8KpiYEndVal.Text, 'maxErr', app.T8KpiMaxErrVal.Text, 'steps', app.T8KpiStepsVal.Text, ...
               'note', app.T8NoteLbl.Text));

    % 35) So sanh 3 PP tren Giao trinh Cauchy + Do thi sai so toan cuc log10|e(x)|
    app.T8PresetDD.Value = 'Giáo trình Cauchy: y'' = y - x^2 + 1';
    app.T8PresetDD.ValueChangedFcn(app.T8PresetDD, []);
    app.T8CompareBtn.ButtonPushedFcn(app.T8CompareBtn, []);
    app.T8PlotModeDD.Value = 'Sai số toàn cục log10|e(x)|';
    app.T8PlotModeDD.ValueChangedFcn(app.T8PlotModeDD, []);
    results.tab8_compare_ode = snap(app, figDir, 'ui_tab8_compare_ode.png', ...
        struct('yEnd', app.T8KpiYEndVal.Text, 'maxErr', app.T8KpiMaxErrVal.Text, 'steps', app.T8KpiStepsVal.Text, ...
               'table', {app.T8Table.Data}, 'note', app.T8NoteLbl.Text));

    % -------------------- CHE DO TOI (DARK MODE) --------------------
    if ~app.IsDarkTheme
        app.ThemeToggleBtn.ButtonPushedFcn(app.ThemeToggleBtn, []);
    end
    drawnow; pause(0.35);

    % 36) Dark Mode - Tab 1 So sanh 6 PP + Do thi hoi tu log10|e_k|
    app.TabGroup.SelectedTab = app.Tab1Nghiem;
    drawnow; pause(0.25);
    app.T1FxEdit.Value = 'x - sin(x) - 0.25';
    app.T1AEdit.Value = -1; app.T1BEdit.Value = 2; app.T1EpsEdit.Value = 5e-5;
    app.T1AutoPhiCB.Value = true;
    app.T1CompareBtn.ButtonPushedFcn(app.T1CompareBtn, []);
    app.T1PlotModeDD.Value = 'Hội tụ log10|e_k|';
    app.T1PlotModeDD.ValueChangedFcn(app.T1PlotModeDD, []);
    results.dark_tab1_compare = snap(app, figDir, 'ui_dark_tab1_compare.png', ...
        struct('theme', 'dark', 'plotMode', app.T1PlotModeDD.Value, 'note', app.T1NoteLbl.Text));

    % 37) Dark Mode - Tab 7 Mach KCL 4 nut
    app.TabGroup.SelectedTab = app.Tab7HePT;
    drawnow; pause(0.25);
    app.T7PresetDD.Value = 'Mạch điện ĐTVT 4 nút (KCL)';
    app.T7PresetDD.ValueChangedFcn(app.T7PresetDD, []);
    app.T7MethodDD.Value = 'Khử Gauss (chọn trụ)';
    app.T7MethodDD.ValueChangedFcn(app.T7MethodDD, []);
    app.T7PlotModeDD.Value = 'Biểu đồ nghiệm x_i';
    app.T7SolveBtn.ButtonPushedFcn(app.T7SolveBtn, []);
    results.dark_tab7_kcl = snap(app, figDir, 'ui_dark_tab7_kcl.png', ...
        struct('theme', 'dark', 'status', app.T7KpiStatusVal.Text, 'res', app.T7KpiResVal.Text, 'note', app.T7NoteLbl.Text));

    % Khoi phuc Light Mode truoc khi dong
    if app.IsDarkTheme
        app.ThemeToggleBtn.ButtonPushedFcn(app.ThemeToggleBtn, []);
    end
    drawnow;

    % Luu JSON ket qua thuc te de bao cao Word su dung (tuong thich ca R2020b)
    jsonPath = fullfile(figDir, 'test_results.json');
    try
        jsonTxt = jsonencode(results, 'PrettyPrint', true);
    catch
        jsonTxt = jsonencode(results);
    end
    fid = fopen(jsonPath, 'w', 'n', 'UTF-8');
    fwrite(fid, jsonTxt, 'char');
    fclose(fid);
    fprintf('=== CAPTURE HOAN TAT: %d anh PNG + test_results.json ===\n', numel(fieldnames(results)));
end

function rec = snap(app, figDir, fileName, rec)
    drawnow;
    pause(0.20);
    outPath = fullfile(figDir, fileName);
    tmpPath = [tempname, '.png'];
    lastErr = [];
    ok = false;
    for attempt = 1:3
        try
            if isfile(tmpPath)
                delete(tmpPath);
            end
            exportapp(app.UIFigure, tmpPath);
            if isfile(tmpPath)
                copyfile(tmpPath, outPath, 'f');
                delete(tmpPath);
                ok = true;
                break;
            end
        catch ME
            lastErr = ME;
            drawnow;
            pause(0.60);
        end
    end
    if ~ok
        if ~isempty(lastErr)
            rethrow(lastErr);
        else
            error('PPT:ExportAppFailed', 'Khong the xuat anh %s.', fileName);
        end
    end
    info = dir(outPath);
    rec.file = fileName;
    rec.bytes = info.bytes;
    fprintf('  [SNAP] %-38s (%d bytes)\n', fileName, info.bytes);
end

function safeDelete(app)
    if ~isempty(app) && isvalid(app)
        delete(app);
    end
end
