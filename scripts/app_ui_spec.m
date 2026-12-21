function ui = app_ui_spec()
% APP_UI_SPEC Single-source-of-truth UI builder cho DoAnPPT (Modern Scientific Studio).
%   Tra ve struct ui gom:
%     ui.fig       : Handle UIFigure thiet ke (Visible='off') voi DesignTimeProperties day du
%     ui.props     : Nx2 cell {CodeName, ClassType} cho properties (Access = public)
%     ui.compBlocks: Nx1 cell cua cell-lines code khoi tao tung thanh phan
%
%   Tuong thich MATLAB R2020b+ (uifigure, uigridlayout, uitabgroup, uiaxes, uitable...).
%   Font 'Segoe UI' duoc ep ro rang tren moi control & UIAxes de hien thi chuan tieng Viet.

    S = newState();

    % Bang mau Modern Scientific Studio (HCMUS Cobalt + Light Slate)
    C.canvas    = [0.945 0.961 0.976]; % #F1F5F9
    C.white     = [1.000 1.000 1.000]; % #FFFFFF
    C.cobalt    = [0.059 0.165 0.373]; % #0F2A5F
    C.primary   = [0.114 0.306 0.847]; % #1D4ED8
    C.secBg     = [0.878 0.906 1.000]; % #E0E7FF
    C.secFg     = [0.118 0.227 0.541]; % #1E3A8A
    C.neuBg     = [0.973 0.980 0.988]; % #F8FAFC
    C.kpiBg     = [0.937 0.965 1.000]; % #EFF6FF
    C.border    = [0.796 0.835 0.882]; % #CBD5E1
    C.textDark  = [0.059 0.090 0.165]; % #0F172A
    C.textMuted = [0.278 0.333 0.412]; % #475569
    C.subLight  = [0.820 0.890 1.000]; % #D1E3FF

    % ==================== 0. CUA SO CHINH & HEADER ====================
    fig = uifigure('Visible', 'off');
    fig.Color = C.canvas;
    fig.Position = [80 60 1120 680];
    fig.Name = 'Phương pháp tính - Đồ án Thực hành (HCMUS - Khoa ĐTVT)';
    S = reg(S, fig, 'UIFigure', { ...
        'app.UIFigure = uifigure(''Visible'', ''off'');', ...
        sprintf('app.UIFigure.Color = %s;', fmtVec(C.canvas)), ...
        'app.UIFigure.Position = [80 60 1120 680];', ...
        'app.UIFigure.Name = ''Phương pháp tính - Đồ án Thực hành (HCMUS - Khoa ĐTVT)'';'});

    [mainG, S] = mkGrid(S, fig, 'MainGrid', 'UIFigure', {56, '1x'}, {'1x'}, [0 0 0 0], 0, 0, C.canvas);

    % Header Cobalt
    [hdrP, S] = mkPanel(S, mainG, 'HeaderPanel', 'MainGrid', 1, 1, '', C.cobalt, 'none', C.cobalt);
    [hdrG, S] = mkGrid(S, hdrP, 'HeaderGrid', 'HeaderPanel', {'1x'}, {'1x', 340}, [20 8 20 8], 0, 12, C.cobalt);
    [~, S] = mkLabel(S, hdrG, 'HeaderTitleLabel', 'HeaderGrid', 1, 1, ...
        'PHƯƠNG PHÁP TÍNH   |   Đồ án Thực hành MATLAB', 15, 'bold', C.white, 'left');
    [~, S] = mkLabel(S, hdrG, 'HeaderMetaLabel', 'HeaderGrid', 1, 2, ...
        'ĐH KHTN TP.HCM · Khoa ĐTVT · Lớp 24DTV_DKD1', 11, 'normal', C.subLight, 'right');

    % Body wrapper co padding xung quanh TabGroup
    [bodyG, S] = mkGrid(S, mainG, 'BodyGrid', 'MainGrid', {'1x'}, {'1x'}, [10 10 10 10], 0, 0, C.canvas);
    bodyG.Layout.Row = 2; bodyG.Layout.Column = 1;
    S = appendCode(S, bodyG, {'app.BodyGrid.Layout.Row = 2;', 'app.BodyGrid.Layout.Column = 1;'});

    tg = uitabgroup(bodyG);
    tg.Layout.Row = 1; tg.Layout.Column = 1;
    S = reg(S, tg, 'TabGroup', { ...
        'app.TabGroup = uitabgroup(app.BodyGrid);', ...
        'app.TabGroup.Layout.Row = 1;', ...
        'app.TabGroup.Layout.Column = 1;'});

    % ==================== TAB 1: TIM NGHIEM ====================
    [tab1, S] = mkTab(S, tg, 'Tab1Nghiem', 'TabGroup', '1. Tìm nghiệm', C.canvas);
    [t1G, S]  = mkGrid(S, tab1, 'T1Grid', 'Tab1Nghiem', {'1x'}, {355, '1x'}, [10 10 10 10], 10, 10, C.canvas);

    [t1InP, S] = mkPanel(S, t1G, 'T1InputPanel', 'T1Grid', 1, 1, 'Thông số phương trình f(x) = 0', C.white, 'line', C.cobalt);
    [t1InG, S] = mkGrid(S, t1InP, 'T1InputGrid', 'T1InputPanel', ...
        {28, 28, 28, 28, 28, 24, 28, 34, 34, 30, '1x'}, {112, '1x'}, [10 10 10 10], 7, 8, C.white);

    [~, S] = mkLabel(S, t1InG, 'T1FxLbl', 'T1InputGrid', 1, 1, 'Hàm số f(x):', 11, 'bold', C.textDark, 'left');
    [~, S] = mkTextEdit(S, t1InG, 'T1FxEdit', 'T1InputGrid', 1, 2, 'x - sin(x) - 0.25', 'Consolas', 11);

    [~, S] = mkLabel(S, t1InG, 'T1ALbl', 'T1InputGrid', 2, 1, 'Cận trái a:', 11, 'bold', C.textDark, 'left');
    [~, S] = mkNumEdit(S, t1InG, 'T1AEdit', 'T1InputGrid', 2, 2, -1, '%.8g');

    [~, S] = mkLabel(S, t1InG, 'T1BLbl', 'T1InputGrid', 3, 1, 'Cận phải b:', 11, 'bold', C.textDark, 'left');
    [~, S] = mkNumEdit(S, t1InG, 'T1BEdit', 'T1InputGrid', 3, 2, 2, '%.8g');

    [~, S] = mkLabel(S, t1InG, 'T1EpsLbl', 'T1InputGrid', 4, 1, 'Sai số ε:', 11, 'bold', C.textDark, 'left');
    [t1Eps, S] = mkNumEdit(S, t1InG, 'T1EpsEdit', 'T1InputGrid', 4, 2, 5e-5, '%.6g');
    t1Eps.Limits = [1e-12 Inf];
    S = appendCode(S, t1Eps, {'app.T1EpsEdit.Limits = [1e-12 Inf];'});

    [~, S] = mkLabel(S, t1InG, 'T1MethodLbl', 'T1InputGrid', 5, 1, 'Phương pháp:', 11, 'bold', C.textDark, 'left');
    [~, S] = mkDropDown(S, t1InG, 'T1MethodDD', 'T1InputGrid', 5, 2, ...
        {'Chia đôi', 'Lặp đơn', 'Tiếp tuyến (Newton)', 'Dây cung'}, 'Chia đôi', 'T1MethodChanged');

    [~, S] = mkCheckBox(S, t1InG, 'T1AutoPhiCB', 'T1InputGrid', 6, [1 2], ...
        'Tự động tạo φ(x) = x - λ·f(x) (cho Lặp đơn)', true, 'T1AutoPhiChanged');

    [~, S] = mkLabel(S, t1InG, 'T1PhiLbl', 'T1InputGrid', 7, 1, 'Hàm lặp φ(x):', 11, 'bold', C.textDark, 'left');
    [~, S] = mkTextEdit(S, t1InG, 'T1PhiEdit', 'T1InputGrid', 7, 2, 'sin(x) + 0.25', 'Consolas', 11);

    [~, S] = mkButton(S, t1InG, 'T1CalcBtn', 'T1InputGrid', 8, [1 2], 'Tìm nghiệm', C.primary, C.white, 'bold', 'T1CalcPushed');
    [~, S] = mkButton(S, t1InG, 'T1CompareBtn', 'T1InputGrid', 9, [1 2], 'So sánh cả 4 phương pháp', C.secBg, C.secFg, 'bold', 'T1ComparePushed');
    [~, S] = mkButton(S, t1InG, 'T1SampleBtn', 'T1InputGrid', 10, 1, 'Ví dụ mẫu', C.neuBg, C.textDark, 'normal', 'T1SamplePushed');
    [~, S] = mkButton(S, t1InG, 'T1ClearBtn', 'T1InputGrid', 10, 2, 'Xóa kết quả', C.neuBg, C.textDark, 'normal', 'T1ClearPushed');

    [~, S] = mkWrapLabel(S, t1InG, 'T1HintLbl', 'T1InputGrid', 11, [1 2], ...
        ['Gợi ý cú pháp: hỗ trợ sin, cos, tan, ln, lg, sqrt, e^x, pi, 2x^2, 3sin(x).' newline ...
         'Tiếp tuyến tự kiểm tra điều kiện Fourier f(x₀)·f''''(x₀) > 0 và tự thu hẹp khoảng khi gặp điểm uốn.'], ...
        9.5, C.textMuted);

    % Tab 1 Right: KPI + Note + Axes + Table
    [t1RG, S] = mkGrid(S, t1G, 'T1RightGrid', 'T1Grid', {72, 38, '1.22x', '0.92x'}, {'1x'}, [0 0 0 0], 8, 8, C.canvas);
    t1RG.Layout.Row = 1; t1RG.Layout.Column = 2;
    S = appendCode(S, t1RG, {'app.T1RightGrid.Layout.Row = 1;', 'app.T1RightGrid.Layout.Column = 2;'});

    [t1KpiG, S] = mkGrid(S, t1RG, 'T1KpiGrid', 'T1RightGrid', {'1x'}, {'1.15x', '0.95x', '1.25x'}, [0 0 0 0], 0, 8, C.canvas);
    t1KpiG.Layout.Row = 1; t1KpiG.Layout.Column = 1;
    S = appendCode(S, t1KpiG, {'app.T1KpiGrid.Layout.Row = 1;', 'app.T1KpiGrid.Layout.Column = 1;'});
    S = mkKpiCard(S, t1KpiG, 'T1KpiRoot', 'T1KpiGrid', 1, 1, 'Nghiệm gần đúng x*', '—', C);
    S = mkKpiCard(S, t1KpiG, 'T1KpiIter', 'T1KpiGrid', 1, 2, 'Số bước lặp n', '—', C);
    S = mkKpiCard(S, t1KpiG, 'T1KpiErr',  'T1KpiGrid', 1, 3, '|f(x*)|  &  Sai số bước cuối', '—', C);

    [~, S] = mkWrapLabel(S, t1RG, 'T1NoteLbl', 'T1RightGrid', 2, 1, ...
        'Nhấn "Tìm nghiệm" hoặc "So sánh cả 4 phương pháp" để bắt đầu tính toán.', 10, C.textMuted);

    [t1AxP, S] = mkPanel(S, t1RG, 'T1AxesPanel', 'T1RightGrid', 3, 1, '', C.white, 'line', C.border);
    [t1AxG, S] = mkGrid(S, t1AxP, 'T1AxesGrid', 'T1AxesPanel', {'1x'}, {'1x'}, [4 4 4 4], 0, 0, C.white);
    [~, S] = mkAxes(S, t1AxG, 'T1Axes', 'T1AxesGrid', 1, 1, 'Đồ thị hàm số f(x) và vị trí nghiệm', 'x', 'f(x)');

    [~, S] = mkTable(S, t1RG, 'T1Table', 'T1RightGrid', 4, 1, ...
        {'Bước k', 'a / x(k-1)', 'b / x_k', 'c / f(x_k)', 'Sai số'}, {64, '1x', '1x', '1x', '1x'});

    % ==================== TAB 2: NOI SUY ====================
    [tab2, S] = mkTab(S, tg, 'Tab2NoiSuy', 'TabGroup', '2. Nội suy', C.canvas);
    [t2G, S]  = mkGrid(S, tab2, 'T2Grid', 'Tab2NoiSuy', {'1x'}, {355, '1x'}, [10 10 10 10], 10, 10, C.canvas);

    [t2InP, S] = mkPanel(S, t2G, 'T2InputPanel', 'T2Grid', 1, 1, 'Dữ liệu mốc & Điểm cần nội suy', C.white, 'line', C.cobalt);
    [t2InG, S] = mkGrid(S, t2InP, 'T2InputGrid', 'T2InputPanel', ...
        {48, 48, 28, 28, 34, 34, 30, 20, '1x'}, {106, '1x'}, [10 10 10 10], 7, 8, C.white);

    [~, S] = mkLabel(S, t2InG, 'T2XLbl', 'T2InputGrid', 1, 1, 'Mảng x:', 11, 'bold', C.textDark, 'left');
    [~, S] = mkTextArea(S, t2InG, 'T2XEdit', 'T2InputGrid', 1, 2, {'0.1, 0.2, 0.3, 0.4'}, true, 'Consolas', 10.5, C.white);

    [~, S] = mkLabel(S, t2InG, 'T2YLbl', 'T2InputGrid', 2, 1, 'Mảng y:', 11, 'bold', C.textDark, 'left');
    [~, S] = mkTextArea(S, t2InG, 'T2YEdit', 'T2InputGrid', 2, 2, {'0.09983, 0.19867, 0.29552, 0.38942'}, true, 'Consolas', 10.5, C.white);

    [~, S] = mkLabel(S, t2InG, 'T2XqLbl', 'T2InputGrid', 3, 1, 'Điểm tính x*:', 11, 'bold', C.textDark, 'left');
    [~, S] = mkNumEdit(S, t2InG, 'T2XqEdit', 'T2InputGrid', 3, 2, 0.14, '%.8g');

    [~, S] = mkLabel(S, t2InG, 'T2MethodLbl', 'T2InputGrid', 4, 1, 'Phương pháp:', 11, 'bold', C.textDark, 'left');
    [~, S] = mkDropDown(S, t2InG, 'T2MethodDD', 'T2InputGrid', 4, 2, ...
        {'Nội suy Newton', 'Nội suy Lagrange'}, 'Nội suy Newton', '');

    [~, S] = mkButton(S, t2InG, 'T2CalcBtn', 'T2InputGrid', 5, [1 2], 'Tính nội suy & Đa thức', C.primary, C.white, 'bold', 'T2CalcPushed');
    [~, S] = mkButton(S, t2InG, 'T2CompareBtn', 'T2InputGrid', 6, [1 2], 'So sánh Newton & Lagrange', C.secBg, C.secFg, 'bold', 'T2ComparePushed');
    [~, S] = mkButton(S, t2InG, 'T2SampleBtn', 'T2InputGrid', 7, 1, 'Ví dụ mẫu', C.neuBg, C.textDark, 'normal', 'T2SamplePushed');
    [~, S] = mkButton(S, t2InG, 'T2ClearBtn', 'T2InputGrid', 7, 2, 'Xóa kết quả', C.neuBg, C.textDark, 'normal', 'T2ClearPushed');

    [~, S] = mkLabel(S, t2InG, 'T2PolyTitleLbl', 'T2InputGrid', 8, [1 2], 'Đa thức nội suy P(x):', 10.5, 'bold', C.cobalt, 'left');
    [~, S] = mkTextArea(S, t2InG, 'T2PolyArea', 'T2InputGrid', 9, [1 2], {'Chưa tính đa thức nội suy.'}, false, 'Consolas', 10, C.neuBg);

    [t2RG, S] = mkGrid(S, t2G, 'T2RightGrid', 'T2Grid', {72, 38, '1.22x', '0.92x'}, {'1x'}, [0 0 0 0], 8, 8, C.canvas);
    t2RG.Layout.Row = 1; t2RG.Layout.Column = 2;
    S = appendCode(S, t2RG, {'app.T2RightGrid.Layout.Row = 1;', 'app.T2RightGrid.Layout.Column = 2;'});

    [t2KpiG, S] = mkGrid(S, t2RG, 'T2KpiGrid', 'T2RightGrid', {'1x'}, {'1.25x', '0.75x', '1.25x'}, [0 0 0 0], 0, 8, C.canvas);
    t2KpiG.Layout.Row = 1; t2KpiG.Layout.Column = 1;
    S = appendCode(S, t2KpiG, {'app.T2KpiGrid.Layout.Row = 1;', 'app.T2KpiGrid.Layout.Column = 1;'});
    S = mkKpiCard(S, t2KpiG, 'T2KpiVal',  'T2KpiGrid', 1, 1, 'Giá trị nội suy P(x*)', '—', C);
    S = mkKpiCard(S, t2KpiG, 'T2KpiDeg',  'T2KpiGrid', 1, 2, 'Bậc đa thức n', '—', C);
    S = mkKpiCard(S, t2KpiG, 'T2KpiDiff', 'T2KpiGrid', 1, 3, 'Chênh lệch |P_N - P_L|', '—', C);

    [~, S] = mkWrapLabel(S, t2RG, 'T2NoteLbl', 'T2RightGrid', 2, 1, ...
        'Đa thức nội suy tính thuần số (không cần Symbolic Toolbox), hỗ trợ cả lưới không đều.', 10, C.textMuted);

    [t2AxP, S] = mkPanel(S, t2RG, 'T2AxesPanel', 'T2RightGrid', 3, 1, '', C.white, 'line', C.border);
    [t2AxG, S] = mkGrid(S, t2AxP, 'T2AxesGrid', 'T2AxesPanel', {'1x'}, {'1x'}, [4 4 4 4], 0, 0, C.white);
    [~, S] = mkAxes(S, t2AxG, 'T2Axes', 'T2AxesGrid', 1, 1, 'Đường cong nội suy P(x) và các mốc dữ liệu', 'x', 'y');

    [~, S] = mkTable(S, t2RG, 'T2Table', 'T2RightGrid', 4, 1, ...
        {'x_i', 'f[x_i]', 'Tỷ hiệu bậc 1', 'Tỷ hiệu bậc 2', 'Tỷ hiệu bậc 3'}, {'1x', '1x', '1x', '1x', '1x'});

    % ==================== TAB 3: HOI QUY ====================
    [tab3, S] = mkTab(S, tg, 'Tab3HoiQuy', 'TabGroup', '3. Hồi quy', C.canvas);
    [t3G, S]  = mkGrid(S, tab3, 'T3Grid', 'Tab3HoiQuy', {'1x'}, {355, '1x'}, [10 10 10 10], 10, 10, C.canvas);

    [t3InP, S] = mkPanel(S, t3G, 'T3InputPanel', 'T3Grid', 1, 1, 'Dữ liệu thực nghiệm & Mô hình hồi quy', C.white, 'line', C.cobalt);
    [t3InG, S] = mkGrid(S, t3InP, 'T3InputGrid', 'T3InputPanel', ...
        {50, 50, 28, 28, 34, 34, 30, 20, 74, '1x'}, {106, '1x'}, [10 10 10 10], 7, 8, C.white);

    [~, S] = mkLabel(S, t3InG, 'T3XLbl', 'T3InputGrid', 1, 1, 'Mảng x:', 11, 'bold', C.textDark, 'left');
    [~, S] = mkTextArea(S, t3InG, 'T3XEdit', 'T3InputGrid', 1, 2, {'2.5, 3.5, 5, 6, 7.5, 10, 12.5, 15, 17.5, 20'}, true, 'Consolas', 10.5, C.white);

    [~, S] = mkLabel(S, t3InG, 'T3YLbl', 'T3InputGrid', 2, 1, 'Mảng y:', 11, 'bold', C.textDark, 'left');
    [~, S] = mkTextArea(S, t3InG, 'T3YEdit', 'T3InputGrid', 2, 2, {'13, 11, 8.5, 8.2, 7, 6.2, 5.2, 4.8, 4.6, 4.3'}, true, 'Consolas', 10.5, C.white);

    [~, S] = mkLabel(S, t3InG, 'T3XqLbl', 'T3InputGrid', 3, 1, 'Dự đoán tại x:', 11, 'bold', C.textDark, 'left');
    [~, S] = mkNumEdit(S, t3InG, 'T3XqEdit', 'T3InputGrid', 3, 2, 9, '%.8g');

    [~, S] = mkLabel(S, t3InG, 'T3MethodLbl', 'T3InputGrid', 4, 1, 'Mô hình:', 11, 'bold', C.textDark, 'left');
    [~, S] = mkDropDown(S, t3InG, 'T3MethodDD', 'T3InputGrid', 4, 2, ...
        {'Tuyến tính (y = a₀ + a₁x)', 'Hàm mũ (y = a·x^b)', 'Hàm mũ e (y = a·e^(bx))', ...
         'Logarit (y = a + b·ln(x))', 'Bão hòa (y = ax/(b+x))'}, 'Hàm mũ (y = a·x^b)', '');

    [~, S] = mkButton(S, t3InG, 'T3CalcBtn', 'T3InputGrid', 5, [1 2], 'Hồi quy & Dự đoán', C.primary, C.white, 'bold', 'T3CalcPushed');
    [~, S] = mkButton(S, t3InG, 'T3CompareBtn', 'T3InputGrid', 6, [1 2], 'So sánh & Xếp hạng 5 mô hình', C.secBg, C.secFg, 'bold', 'T3ComparePushed');
    [~, S] = mkButton(S, t3InG, 'T3SampleBtn', 'T3InputGrid', 7, 1, 'Ví dụ mẫu', C.neuBg, C.textDark, 'normal', 'T3SamplePushed');
    [~, S] = mkButton(S, t3InG, 'T3ClearBtn', 'T3InputGrid', 7, 2, 'Xóa kết quả', C.neuBg, C.textDark, 'normal', 'T3ClearPushed');

    [~, S] = mkLabel(S, t3InG, 'T3EqTitleLbl', 'T3InputGrid', 8, [1 2], 'Phương trình hồi quy:', 10.5, 'bold', C.cobalt, 'left');
    [~, S] = mkTextArea(S, t3InG, 'T3EqArea', 'T3InputGrid', 9, [1 2], {'Chưa chạy mô hình hồi quy.'}, false, 'Consolas', 10.5, C.neuBg);

    [~, S] = mkWrapLabel(S, t3InG, 'T3HintLbl', 'T3InputGrid', 10, [1 2], ...
        'Lưu ý miền xác định: Hàm mũ (x>0, y>0); Mũ e (y>0); Logarit (x>0); Bão hòa (x≠0, y≠0). So sánh xếp hạng theo R² gốc.', ...
        9.5, C.textMuted);

    [t3RG, S] = mkGrid(S, t3G, 'T3RightGrid', 'T3Grid', {72, 38, '1.22x', '0.92x'}, {'1x'}, [0 0 0 0], 8, 8, C.canvas);
    t3RG.Layout.Row = 1; t3RG.Layout.Column = 2;
    S = appendCode(S, t3RG, {'app.T3RightGrid.Layout.Row = 1;', 'app.T3RightGrid.Layout.Column = 2;'});

    [t3KpiG, S] = mkGrid(S, t3RG, 'T3KpiGrid', 'T3RightGrid', {'1x'}, {'1.15x', '1.30x', '0.95x'}, [0 0 0 0], 0, 8, C.canvas);
    t3KpiG.Layout.Row = 1; t3KpiG.Layout.Column = 1;
    S = appendCode(S, t3KpiG, {'app.T3KpiGrid.Layout.Row = 1;', 'app.T3KpiGrid.Layout.Column = 1;'});
    S = mkKpiCard(S, t3KpiG, 'T3KpiPred', 'T3KpiGrid', 1, 1, 'Giá trị dự đoán ŷ(x)', '—', C);
    S = mkKpiCard(S, t3KpiG, 'T3KpiR2',   'T3KpiGrid', 1, 2, 'Hệ số R² (gốc / tuyến tính)', '—', C);
    S = mkKpiCard(S, t3KpiG, 'T3KpiRmse', 'T3KpiGrid', 1, 3, 'Sai số RMSE', '—', C);

    [~, S] = mkWrapLabel(S, t3RG, 'T3NoteLbl', 'T3RightGrid', 2, 1, ...
        'Nhấn "Hồi quy & Dự đoán" cho 1 mô hình hoặc "So sánh & Xếp hạng 5 mô hình".', 10, C.textMuted);

    [t3AxP, S] = mkPanel(S, t3RG, 'T3AxesPanel', 'T3RightGrid', 3, 1, '', C.white, 'line', C.border);
    [t3AxG, S] = mkGrid(S, t3AxP, 'T3AxesGrid', 'T3AxesPanel', {'1x'}, {'1x'}, [4 4 4 4], 0, 0, C.white);
    [~, S] = mkAxes(S, t3AxG, 'T3Axes', 'T3AxesGrid', 1, 1, 'Đồ thị hồi quy thực nghiệm và điểm dự đoán', 'x', 'y');

    [~, S] = mkTable(S, t3RG, 'T3Table', 'T3RightGrid', 4, 1, ...
        {'Hạng', 'Mô hình', 'Phương trình', 'R² gốc', 'R² tuyến tính', 'RMSE'}, {44, 128, '1x', 68, 96, 68});

    % ==================== TAB 4: DAO HAM ====================
    [tab4, S] = mkTab(S, tg, 'Tab4DaoHam', 'TabGroup', '4. Đạo hàm', C.canvas);
    [t4G, S]  = mkGrid(S, tab4, 'T4Grid', 'Tab4DaoHam', {'1x'}, {355, '1x'}, [10 10 10 10], 10, 10, C.canvas);

    [t4InP, S] = mkPanel(S, t4G, 'T4InputPanel', 'T4Grid', 1, 1, 'Thiết lập tính đạo hàm cấp 1', C.white, 'line', C.cobalt);
    [t4InG, S] = mkGrid(S, t4InP, 'T4InputGrid', 'T4InputPanel', ...
        {28, 28, 44, 44, 28, 28, 28, 28, 34, 30, 18, '1x'}, {112, '1x'}, [10 10 10 10], 6, 8, C.white);

    [~, S] = mkLabel(S, t4InG, 'T4ModeLbl', 'T4InputGrid', 1, 1, 'Chế độ nhập:', 11, 'bold', C.textDark, 'left');
    [~, S] = mkDropDown(S, t4InG, 'T4ModeDD', 'T4InputGrid', 1, 2, ...
        {'Hàm số f(x)', 'Dữ liệu (x, y)'}, 'Hàm số f(x)', 'T4ModeChanged');

    [~, S] = mkLabel(S, t4InG, 'T4FxLbl', 'T4InputGrid', 2, 1, 'Hàm số f(x):', 11, 'bold', C.textDark, 'left');
    [~, S] = mkTextEdit(S, t4InG, 'T4FxEdit', 'T4InputGrid', 2, 2, 'exp(x)', 'Consolas', 11);

    [~, S] = mkLabel(S, t4InG, 'T4XLbl', 'T4InputGrid', 3, 1, 'Mảng x:', 11, 'bold', C.textDark, 'left');
    [~, S] = mkTextArea(S, t4InG, 'T4XEdit', 'T4InputGrid', 3, 2, {'0, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7, 0.8, 0.9, 1.0'}, true, 'Consolas', 10, C.white, 'T4XChanged');

    [~, S] = mkLabel(S, t4InG, 'T4YLbl', 'T4InputGrid', 4, 1, 'Mảng y:', 11, 'bold', C.textDark, 'left');
    [~, S] = mkTextArea(S, t4InG, 'T4YEdit', 'T4InputGrid', 4, 2, {'0, 0.09983, 0.19867, 0.29552, 0.38942, 0.47943, 0.56464, 0.64422, 0.71736, 0.78333, 0.84147'}, true, 'Consolas', 10, C.white);

    [~, S] = mkLabel(S, t4InG, 'T4X0Lbl', 'T4InputGrid', 5, 1, 'Điểm tính x₀:', 11, 'bold', C.textDark, 'left');
    [~, S] = mkNumEdit(S, t4InG, 'T4X0Edit', 'T4InputGrid', 5, 2, 1.0, '%.8g');

    [~, S] = mkLabel(S, t4InG, 'T4HLbl', 'T4InputGrid', 6, 1, 'Bước tính h:', 11, 'bold', C.textDark, 'left');
    [t4H, S] = mkNumEdit(S, t4InG, 'T4HEdit', 'T4InputGrid', 6, 2, 0.05, '%.8g');
    t4H.Limits = [1e-12 Inf];
    S = appendCode(S, t4H, {'app.T4HEdit.Limits = [1e-12 Inf];'});

    [~, S] = mkLabel(S, t4InG, 'T4MethodLbl', 'T4InputGrid', 7, 1, 'Phương pháp:', 11, 'bold', C.textDark, 'left');
    [~, S] = mkDropDown(S, t4InG, 'T4MethodDD', 'T4InputGrid', 7, 2, ...
        {'Xấp xỉ tiến', 'Xấp xỉ lùi', 'Xấp xỉ trung tâm', 'Đạo hàm nội suy Lagrange'}, 'Xấp xỉ trung tâm', 'T4MethodChanged');

    [~, S] = mkLabel(S, t4InG, 'T4OrderLbl', 'T4InputGrid', 8, 1, 'Bậc sai số:', 11, 'bold', C.textDark, 'left');
    [~, S] = mkDropDown(S, t4InG, 'T4OrderDD', 'T4InputGrid', 8, 2, {'O(h)', 'O(h²)'}, 'O(h²)', '');

    [~, S] = mkButton(S, t4InG, 'T4CalcBtn', 'T4InputGrid', 9, [1 2], 'Tính đạo hàm f''(x₀)', C.primary, C.white, 'bold', 'T4CalcPushed');
    [~, S] = mkButton(S, t4InG, 'T4SampleBtn', 'T4InputGrid', 10, 1, 'Ví dụ mẫu', C.neuBg, C.textDark, 'normal', 'T4SamplePushed');
    [~, S] = mkButton(S, t4InG, 'T4ClearBtn', 'T4InputGrid', 10, 2, 'Xóa kết quả', C.neuBg, C.textDark, 'normal', 'T4ClearPushed');

    [~, S] = mkLabel(S, t4InG, 'T4FormulaLbl', 'T4InputGrid', 11, [1 2], 'Công thức áp dụng:', 10, 'bold', C.cobalt, 'left');
    [~, S] = mkTextArea(S, t4InG, 'T4FormulaArea', 'T4InputGrid', 12, [1 2], {'f''(x₀) ≈ [f(x₀ + h) - f(x₀ - h)] / (2h)'}, false, 'Consolas', 10, C.neuBg);

    [t4RG, S] = mkGrid(S, t4G, 'T4RightGrid', 'T4Grid', {72, 38, '1x'}, {'1x'}, [0 0 0 0], 8, 8, C.canvas);
    t4RG.Layout.Row = 1; t4RG.Layout.Column = 2;
    S = appendCode(S, t4RG, {'app.T4RightGrid.Layout.Row = 1;', 'app.T4RightGrid.Layout.Column = 2;'});

    [t4KpiG, S] = mkGrid(S, t4RG, 'T4KpiGrid', 'T4RightGrid', {'1x'}, {'1.15x', '1.15x', '1.25x'}, [0 0 0 0], 0, 8, C.canvas);
    t4KpiG.Layout.Row = 1; t4KpiG.Layout.Column = 1;
    S = appendCode(S, t4KpiG, {'app.T4KpiGrid.Layout.Row = 1;', 'app.T4KpiGrid.Layout.Column = 1;'});
    S = mkKpiCard(S, t4KpiG, 'T4KpiDy',    'T4KpiGrid', 1, 1, 'Đạo hàm gần đúng f''(x₀)', '—', C);
    S = mkKpiCard(S, t4KpiG, 'T4KpiExact', 'T4KpiGrid', 1, 2, 'Đạo hàm tham chiếu', '—', C);
    S = mkKpiCard(S, t4KpiG, 'T4KpiErr',   'T4KpiGrid', 1, 3, 'Sai số tuyệt đối & %', '—', C);

    [~, S] = mkWrapLabel(S, t4RG, 'T4NoteLbl', 'T4RightGrid', 2, 1, ...
        'Đồ thị hiển thị đường cong và tiếp tuyến tại (x₀, y₀) với hệ số góc f''(x₀).', 10, C.textMuted);

    [t4AxP, S] = mkPanel(S, t4RG, 'T4AxesPanel', 'T4RightGrid', 3, 1, '', C.white, 'line', C.border);
    [t4AxG, S] = mkGrid(S, t4AxP, 'T4AxesGrid', 'T4AxesPanel', {'1x'}, {'1x'}, [4 4 4 4], 0, 0, C.white);
    [~, S] = mkAxes(S, t4AxG, 'T4Axes', 'T4AxesGrid', 1, 1, 'Đồ thị hàm số và đường tiếp tuyến tại x₀', 'x', 'y');

    % ==================== TAB 5: TICH PHAN ====================
    [tab5, S] = mkTab(S, tg, 'Tab5TichPhan', 'TabGroup', '5. Tích phân', C.canvas);
    [t5G, S]  = mkGrid(S, tab5, 'T5Grid', 'Tab5TichPhan', {'1x'}, {355, '1x'}, [10 10 10 10], 10, 10, C.canvas);

    [t5InP, S] = mkPanel(S, t5G, 'T5InputPanel', 'T5Grid', 1, 1, 'Thiết lập tính tích phân xác định', C.white, 'line', C.cobalt);
    [t5InG, S] = mkGrid(S, t5InP, 'T5InputGrid', 'T5InputPanel', ...
        {28, 28, 44, 44, 28, 28, 28, 28, 34, 34, 30, '1x'}, {112, '1x'}, [10 10 10 10], 6, 8, C.white);

    [~, S] = mkLabel(S, t5InG, 'T5ModeLbl', 'T5InputGrid', 1, 1, 'Chế độ nhập:', 11, 'bold', C.textDark, 'left');
    [~, S] = mkDropDown(S, t5InG, 'T5ModeDD', 'T5InputGrid', 1, 2, ...
        {'Hàm số f(x)', 'Dữ liệu (x, y)'}, 'Hàm số f(x)', 'T5ModeChanged');

    [~, S] = mkLabel(S, t5InG, 'T5FxLbl', 'T5InputGrid', 2, 1, 'Hàm số f(x):', 11, 'bold', C.textDark, 'left');
    [~, S] = mkTextEdit(S, t5InG, 'T5FxEdit', 'T5InputGrid', 2, 2, 'x^3 * sin(x)', 'Consolas', 11);

    [~, S] = mkLabel(S, t5InG, 'T5XLbl', 'T5InputGrid', 3, 1, 'Mảng x:', 11, 'bold', C.textDark, 'left');
    [~, S] = mkTextArea(S, t5InG, 'T5XEdit', 'T5InputGrid', 3, 2, {'0, 0.25, 0.5, 0.75, 1.0, 1.25, 1.5'}, true, 'Consolas', 10, C.white, 'T5XChanged');

    [~, S] = mkLabel(S, t5InG, 'T5YLbl', 'T5InputGrid', 4, 1, 'Mảng y:', 11, 'bold', C.textDark, 'left');
    [~, S] = mkTextArea(S, t5InG, 'T5YEdit', 'T5InputGrid', 4, 2, {'0, 0.00386, 0.05993, 0.28759, 0.84147, 1.85348, 3.36654'}, true, 'Consolas', 10, C.white);

    [~, S] = mkLabel(S, t5InG, 'T5ALbl', 'T5InputGrid', 5, 1, 'Cận dưới a:', 11, 'bold', C.textDark, 'left');
    [~, S] = mkNumEdit(S, t5InG, 'T5AEdit', 'T5InputGrid', 5, 2, 0, '%.8g');

    [~, S] = mkLabel(S, t5InG, 'T5BLbl', 'T5InputGrid', 6, 1, 'Cận trên b:', 11, 'bold', C.textDark, 'left');
    [~, S] = mkNumEdit(S, t5InG, 'T5BEdit', 'T5InputGrid', 6, 2, 1, '%.8g');

    [~, S] = mkLabel(S, t5InG, 'T5NLbl', 'T5InputGrid', 7, 1, 'Số đoạn chia N:', 11, 'bold', C.textDark, 'left');
    [t5N, S] = mkNumEdit(S, t5InG, 'T5NEdit', 'T5InputGrid', 7, 2, 12, '%.0f');
    t5N.Limits = [1 1000000]; t5N.RoundFractionalValues = 'on';
    S = appendCode(S, t5N, {'app.T5NEdit.Limits = [1 1000000];', 'app.T5NEdit.RoundFractionalValues = ''on'';'});

    [~, S] = mkLabel(S, t5InG, 'T5MethodLbl', 'T5InputGrid', 8, 1, 'Phương pháp:', 11, 'bold', C.textDark, 'left');
    [~, S] = mkDropDown(S, t5InG, 'T5MethodDD', 'T5InputGrid', 8, 2, ...
        {'Hình thang', 'Simpson 1/3', 'Simpson 3/8', 'Simpson hỗn hợp (1/3 + 3/8)'}, 'Simpson 1/3', '');

    [~, S] = mkButton(S, t5InG, 'T5CalcBtn', 'T5InputGrid', 9, [1 2], 'Tính tích phân xác định I', C.primary, C.white, 'bold', 'T5CalcPushed');
    [~, S] = mkButton(S, t5InG, 'T5CompareBtn', 'T5InputGrid', 10, [1 2], 'So sánh tất cả các phương pháp', C.secBg, C.secFg, 'bold', 'T5ComparePushed');
    [~, S] = mkButton(S, t5InG, 'T5SampleBtn', 'T5InputGrid', 11, 1, 'Ví dụ mẫu', C.neuBg, C.textDark, 'normal', 'T5SamplePushed');
    [~, S] = mkButton(S, t5InG, 'T5ClearBtn', 'T5InputGrid', 11, 2, 'Xóa kết quả', C.neuBg, C.textDark, 'normal', 'T5ClearPushed');

    [~, S] = mkWrapLabel(S, t5InG, 'T5HintLbl', 'T5InputGrid', 12, [1 2], ...
        'Quy tắc: Simpson 1/3 yêu cầu N chẵn · Simpson 3/8 yêu cầu N ⋮ 3 · Simpson hỗn hợp dùng cho mọi N ≥ 3.', ...
        9.5, C.textMuted);

    [t5RG, S] = mkGrid(S, t5G, 'T5RightGrid', 'T5Grid', {72, 38, '1.22x', '0.92x'}, {'1x'}, [0 0 0 0], 8, 8, C.canvas);
    t5RG.Layout.Row = 1; t5RG.Layout.Column = 2;
    S = appendCode(S, t5RG, {'app.T5RightGrid.Layout.Row = 1;', 'app.T5RightGrid.Layout.Column = 2;'});

    [t5KpiG, S] = mkGrid(S, t5RG, 'T5KpiGrid', 'T5RightGrid', {'1x'}, {'1.15x', '1.15x', '1.25x'}, [0 0 0 0], 0, 8, C.canvas);
    t5KpiG.Layout.Row = 1; t5KpiG.Layout.Column = 1;
    S = appendCode(S, t5KpiG, {'app.T5KpiGrid.Layout.Row = 1;', 'app.T5KpiGrid.Layout.Column = 1;'});
    S = mkKpiCard(S, t5KpiG, 'T5KpiVal',   'T5KpiGrid', 1, 1, 'Giá trị tích phân I', '—', C);
    S = mkKpiCard(S, t5KpiG, 'T5KpiExact', 'T5KpiGrid', 1, 2, 'Tham chiếu integral()', '—', C);
    S = mkKpiCard(S, t5KpiG, 'T5KpiErr',   'T5KpiGrid', 1, 3, 'Sai số tuyệt đối & %', '—', C);

    [~, S] = mkWrapLabel(S, t5RG, 'T5NoteLbl', 'T5RightGrid', 2, 1, ...
        'Đồ thị tô bóng miền diện tích tích phân và hiển thị lưới chia N đoạn.', 10, C.textMuted);

    [t5AxP, S] = mkPanel(S, t5RG, 'T5AxesPanel', 'T5RightGrid', 3, 1, '', C.white, 'line', C.border);
    [t5AxG, S] = mkGrid(S, t5AxP, 'T5AxesGrid', 'T5AxesPanel', {'1x'}, {'1x'}, [4 4 4 4], 0, 0, C.white);
    [~, S] = mkAxes(S, t5AxG, 'T5Axes', 'T5AxesGrid', 1, 1, 'Miền diện tích tích phân xác định', 'x', 'f(x)');

    [~, S] = mkTable(S, t5RG, 'T5Table', 'T5RightGrid', 4, 1, ...
        {'Phương pháp', 'Giá trị I', 'Sai số', 'Sai số (%)', 'Ghi chú'}, {145, 92, 82, 72, '1x'});

    % ==================== TAB 6: GIOI THIEU NHOM ====================
    [tab6, S] = mkTab(S, tg, 'Tab6GioiThieu', 'TabGroup', '6. Giới thiệu nhóm', C.canvas);
    [t6G, S]  = mkGrid(S, tab6, 'T6Grid', 'Tab6GioiThieu', {102, 184, '1x'}, {'1x'}, [14 12 14 12], 12, 12, C.canvas);

    % Hero Banner
    [t6HeroP, S] = mkPanel(S, t6G, 'T6HeroPanel', 'T6Grid', 1, 1, '', C.kpiBg, 'line', C.primary);
    [t6HeroG, S] = mkGrid(S, t6HeroP, 'T6HeroGrid', 'T6HeroPanel', {28, 30, 22}, {'1x', 155}, [16 8 16 8], 2, 12, C.kpiBg);
    [~, S] = mkLabel(S, t6HeroG, 'T6HeroTitle', 'T6HeroGrid', 1, 1, ...
        'ĐỒ ÁN THỰC HÀNH PHƯƠNG PHÁP TÍNH - ỨNG DỤNG MATLAB APP DESIGNER', 14.5, 'bold', C.cobalt, 'left');
    [~, S] = mkLabel(S, t6HeroG, 'T6HeroSub', 'T6HeroGrid', 2, 1, ...
        'Trường Đại học Khoa học Tự nhiên - ĐHQG TP.HCM   |   Khoa Điện tử - Viễn thông   |   Lớp: 24DTV_DKD1', 11, 'bold', C.secFg, 'left');
    [~, S] = mkLabel(S, t6HeroG, 'T6HeroMeta', 'T6HeroGrid', 3, 1, ...
        'Giảng viên hướng dẫn: Huỳnh Quốc Thịnh   ·   Hạn nộp: 26/12/2026   ·   GitHub: github.com/hoangkimphattai/DoAn-TH-PhuongPhapTinh-MATLAB', 10.5, 'normal', C.textMuted, 'left');
    [~, S] = mkButton(S, t6HeroG, 'T6GithubBtn', 'T6HeroGrid', 2, 2, 'Mở kho GitHub', C.primary, C.white, 'bold', 'T6GithubPushed');

    % 3 Member Cards
    [t6MemG, S] = mkGrid(S, t6G, 'T6MembersGrid', 'T6Grid', {'1x'}, {'1x', '1x', '1x'}, [0 0 0 0], 0, 12, C.canvas);
    t6MemG.Layout.Row = 2; t6MemG.Layout.Column = 1;
    S = appendCode(S, t6MemG, {'app.T6MembersGrid.Layout.Row = 2;', 'app.T6MembersGrid.Layout.Column = 1;'});

    S = mkMemberCard(S, t6MemG, 'T6Mem1', 'T6MembersGrid', 1, 1, ...
        'HOÀNG KIM PHÁT TÀI', 'MSSV: 24207039  ·  Nhóm trưởng', 'GitHub: @hoangkimphattai (Owner)', ...
        'Kiến trúc tổng thể & hệ thống UI .mlapp, quản trị Git/GitHub, Tab 1 (Tìm nghiệm) & Tab 6, kiểm thử tích hợp & hoàn thiện báo cáo.', C, true);
    S = mkMemberCard(S, t6MemG, 'T6Mem2', 'T6MembersGrid', 1, 2, ...
        'VÕ MINH HUY', 'MSSV: 24207017  ·  Thành viên', 'GitHub: @vominhhuy3406-del (Collaborator)', ...
        'Thuật toán, lưu đồ, bộ test case và nội dung báo cáo cho Tab 2 (Nội suy Newton/Lagrange) và Tab 3 (Hồi quy 5 mô hình).', C, false);
    S = mkMemberCard(S, t6MemG, 'T6Mem3', 'T6MembersGrid', 1, 3, ...
        'LÊ TRUNG HƯNG', 'MSSV: 24207053  ·  Thành viên', 'GitHub: @lehung19 (Collaborator)', ...
        'Thuật toán, lưu đồ, bộ test case và nội dung báo cáo cho Tab 4 (Đạo hàm số) và Tab 5 (Tích phân số), phân tích hạn chế & đề xuất.', C, false);

    % Feature & Architecture Summary Table
    [t6SumP, S] = mkPanel(S, t6G, 'T6SummaryPanel', 'T6Grid', 3, 1, ...
        'Tổng quan Kiến trúc Mô-đun & Đáp ứng 25 Tiêu chí Rubric + Điểm cộng', C.white, 'line', C.cobalt);
    [t6SumG, S] = mkGrid(S, t6SumP, 'T6SummaryGrid', 'T6SummaryPanel', {'1x'}, {'1x'}, [8 8 8 8], 0, 0, C.white);
    [~, S] = mkTable(S, t6SumG, 'T6FeatureTable', 'T6SummaryGrid', 1, 1, ...
        {'Phân hệ', 'Phương pháp cốt lõi (Rubric)', 'Tính năng mở rộng (Điểm cộng)', 'Thư mục hàm độc lập'}, ...
        {130, '2x', '2x', 180});

    ui.fig = fig;
    ui.props = S.props;
    ui.compBlocks = S.compBlocks;
end

% ==================== HELPER BUILDERS ====================

function S = newState()
    S.props = cell(0, 2);
    S.compBlocks = cell(0, 1);
end

function S = reg(S, comp, codeName, codeLines)
    codeLines = codeLines(:);
    if ~isprop(comp, 'DesignTimeProperties')
        addprop(comp, 'DesignTimeProperties');
    end
    comp.DesignTimeProperties = struct( ...
        'CodeName', codeName, ...
        'GroupId', '', ...
        'ComponentCode', {codeLines}, ...
        'ImageRelativePath', '', ...
        'DirtyProps', struct());
    S.props(end+1, :) = {codeName, class(comp)};
    S.compBlocks{end+1, 1} = struct('codeName', codeName, 'lines', {codeLines});
end

function S = appendCode(S, comp, extraLines)
    extraLines = extraLines(:);
    dtp = comp.DesignTimeProperties;
    dtp.ComponentCode = [dtp.ComponentCode; extraLines];
    comp.DesignTimeProperties = dtp;
    idx = find(strcmp(S.props(:, 1), dtp.CodeName), 1, 'last');
    S.compBlocks{idx}.lines = [S.compBlocks{idx}.lines; extraLines];
end

function [gl, S] = mkGrid(S, parent, name, parentName, rowH, colW, pad, rSp, cSp, bg)
    gl = uigridlayout(parent);
    gl.RowHeight = rowH;
    gl.ColumnWidth = colW;
    gl.Padding = pad;
    gl.RowSpacing = rSp;
    gl.ColumnSpacing = cSp;
    gl.BackgroundColor = bg;
    lines = { ...
        sprintf('app.%s = uigridlayout(app.%s);', name, parentName), ...
        sprintf('app.%s.ColumnWidth = %s;', name, fmtCell(colW)), ...
        sprintf('app.%s.RowHeight = %s;', name, fmtCell(rowH)), ...
        sprintf('app.%s.ColumnSpacing = %g;', name, cSp), ...
        sprintf('app.%s.RowSpacing = %g;', name, rSp), ...
        sprintf('app.%s.Padding = %s;', name, fmtVec(pad)), ...
        sprintf('app.%s.BackgroundColor = %s;', name, fmtVec(bg))};
    S = reg(S, gl, name, lines);
end

function [tb, S] = mkTab(S, parent, name, parentName, titleStr, bg)
    tb = uitab(parent);
    tb.Title = titleStr;
    tb.BackgroundColor = bg;
    lines = { ...
        sprintf('app.%s = uitab(app.%s);', name, parentName), ...
        sprintf('app.%s.Title = ''%s'';', name, esc(titleStr)), ...
        sprintf('app.%s.BackgroundColor = %s;', name, fmtVec(bg))};
    S = reg(S, tb, name, lines);
end

function [p, S] = mkPanel(S, parent, name, parentName, row, col, titleStr, bg, borderType, fg)
    p = uipanel(parent);
    p.Title = titleStr;
    p.BackgroundColor = bg;
    p.BorderType = borderType;
    p.ForegroundColor = fg;
    p.FontName = 'Segoe UI';
    p.FontWeight = 'bold';
    p.FontSize = 11;
    p.Layout.Row = row;
    p.Layout.Column = col;
    lines = { ...
        sprintf('app.%s = uipanel(app.%s);', name, parentName), ...
        sprintf('app.%s.ForegroundColor = %s;', name, fmtVec(fg)), ...
        sprintf('app.%s.BorderType = ''%s'';', name, borderType), ...
        sprintf('app.%s.Title = ''%s'';', name, esc(titleStr)), ...
        sprintf('app.%s.BackgroundColor = %s;', name, fmtVec(bg)), ...
        sprintf('app.%s.FontName = ''Segoe UI'';', name), ...
        sprintf('app.%s.FontWeight = ''bold'';', name), ...
        sprintf('app.%s.FontSize = 11;', name), ...
        sprintf('app.%s.Layout.Row = %s;', name, fmtIdx(row)), ...
        sprintf('app.%s.Layout.Column = %s;', name, fmtIdx(col))};
    S = reg(S, p, name, lines);
end

function [lbl, S] = mkLabel(S, parent, name, parentName, row, col, txt, fSize, fWeight, fg, hAlign)
    lbl = uilabel(parent);
    lbl.Text = txt;
    lbl.FontName = 'Segoe UI';
    lbl.FontSize = fSize;
    lbl.FontWeight = fWeight;
    lbl.FontColor = fg;
    lbl.HorizontalAlignment = hAlign;
    lbl.Layout.Row = row;
    lbl.Layout.Column = col;
    lines = { ...
        sprintf('app.%s = uilabel(app.%s);', name, parentName), ...
        sprintf('app.%s.HorizontalAlignment = ''%s'';', name, hAlign), ...
        sprintf('app.%s.FontName = ''Segoe UI'';', name), ...
        sprintf('app.%s.FontSize = %g;', name, fSize), ...
        sprintf('app.%s.FontWeight = ''%s'';', name, fWeight), ...
        sprintf('app.%s.FontColor = %s;', name, fmtVec(fg)), ...
        sprintf('app.%s.Layout.Row = %s;', name, fmtIdx(row)), ...
        sprintf('app.%s.Layout.Column = %s;', name, fmtIdx(col)), ...
        sprintf('app.%s.Text = ''%s'';', name, esc(txt))};
    S = reg(S, lbl, name, lines);
end

function [lbl, S] = mkWrapLabel(S, parent, name, parentName, row, col, txt, fSize, fg)
    lbl = uilabel(parent);
    lbl.Text = txt;
    lbl.WordWrap = 'on';
    lbl.VerticalAlignment = 'top';
    lbl.FontName = 'Segoe UI';
    lbl.FontSize = fSize;
    lbl.FontColor = fg;
    lbl.Layout.Row = row;
    lbl.Layout.Column = col;
    txtParts = split(string(txt), newline);
    if numel(txtParts) == 1
        txtExpr = sprintf('''%s''', esc(char(txtParts(1))));
    else
        seg = arrayfun(@(s) sprintf('''%s''', esc(char(s))), txtParts, 'UniformOutput', false);
        txtExpr = ['[' strjoin(seg, ' newline ') ']'];
    end
    lines = { ...
        sprintf('app.%s = uilabel(app.%s);', name, parentName), ...
        sprintf('app.%s.VerticalAlignment = ''top'';', name), ...
        sprintf('app.%s.WordWrap = ''on'';', name), ...
        sprintf('app.%s.FontName = ''Segoe UI'';', name), ...
        sprintf('app.%s.FontSize = %g;', name, fSize), ...
        sprintf('app.%s.FontColor = %s;', name, fmtVec(fg)), ...
        sprintf('app.%s.Layout.Row = %s;', name, fmtIdx(row)), ...
        sprintf('app.%s.Layout.Column = %s;', name, fmtIdx(col)), ...
        sprintf('app.%s.Text = %s;', name, txtExpr)};
    S = reg(S, lbl, name, lines);
end

function [ef, S] = mkTextEdit(S, parent, name, parentName, row, col, val, fName, fSize)
    ef = uieditfield(parent, 'text');
    ef.Value = val;
    ef.FontName = fName;
    ef.FontSize = fSize;
    ef.FontColor = [0.059 0.090 0.165];
    ef.BackgroundColor = [1 1 1];
    ef.Layout.Row = row;
    ef.Layout.Column = col;
    lines = { ...
        sprintf('app.%s = uieditfield(app.%s, ''text'');', name, parentName), ...
        sprintf('app.%s.FontName = ''%s'';', name, fName), ...
        sprintf('app.%s.FontSize = %g;', name, fSize), ...
        sprintf('app.%s.FontColor = [0.059 0.09 0.165];', name), ...
        sprintf('app.%s.BackgroundColor = [1 1 1];', name), ...
        sprintf('app.%s.Layout.Row = %s;', name, fmtIdx(row)), ...
        sprintf('app.%s.Layout.Column = %s;', name, fmtIdx(col)), ...
        sprintf('app.%s.Value = ''%s'';', name, esc(val))};
    S = reg(S, ef, name, lines);
end

function [ef, S] = mkNumEdit(S, parent, name, parentName, row, col, val, fmtStr)
    ef = uieditfield(parent, 'numeric');
    ef.Value = val;
    ef.ValueDisplayFormat = fmtStr;
    ef.FontName = 'Consolas';
    ef.FontSize = 11;
    ef.FontColor = [0.059 0.090 0.165];
    ef.BackgroundColor = [1 1 1];
    ef.Layout.Row = row;
    ef.Layout.Column = col;
    lines = { ...
        sprintf('app.%s = uieditfield(app.%s, ''numeric'');', name, parentName), ...
        sprintf('app.%s.ValueDisplayFormat = ''%s'';', name, esc(fmtStr)), ...
        sprintf('app.%s.FontName = ''Consolas'';', name), ...
        sprintf('app.%s.FontSize = 11;', name), ...
        sprintf('app.%s.FontColor = [0.059 0.09 0.165];', name), ...
        sprintf('app.%s.BackgroundColor = [1 1 1];', name), ...
        sprintf('app.%s.Layout.Row = %s;', name, fmtIdx(row)), ...
        sprintf('app.%s.Layout.Column = %s;', name, fmtIdx(col)), ...
        sprintf('app.%s.Value = %.15g;', name, val)};
    S = reg(S, ef, name, lines);
end

function [ta, S] = mkTextArea(S, parent, name, parentName, row, col, valCell, isEditable, fName, fSize, bg, cbName)
    ta = uitextarea(parent);
    ta.Value = valCell;
    ta.Editable = onOff(isEditable);
    ta.FontName = fName;
    ta.FontSize = fSize;
    ta.FontColor = [0.059 0.090 0.165];
    ta.BackgroundColor = bg;
    ta.Layout.Row = row;
    ta.Layout.Column = col;
    lines = { ...
        sprintf('app.%s = uitextarea(app.%s);', name, parentName), ...
        sprintf('app.%s.Editable = ''%s'';', name, onOff(isEditable)), ...
        sprintf('app.%s.FontName = ''%s'';', name, fName), ...
        sprintf('app.%s.FontSize = %g;', name, fSize), ...
        sprintf('app.%s.FontColor = [0.059 0.09 0.165];', name), ...
        sprintf('app.%s.BackgroundColor = %s;', name, fmtVec(bg)), ...
        sprintf('app.%s.Layout.Row = %s;', name, fmtIdx(row)), ...
        sprintf('app.%s.Layout.Column = %s;', name, fmtIdx(col)), ...
        sprintf('app.%s.Value = %s;', name, fmtCell(valCell))};
    if nargin >= 12 && ~isempty(cbName)
        ta.ValueChangedFcn = cbName;
        lines = [lines(1), {sprintf('app.%s.ValueChangedFcn = createCallbackFcn(app, @%s, true);', name, cbName)}, lines(2:end)];
    end
    S = reg(S, ta, name, lines);
end

function [dd, S] = mkDropDown(S, parent, name, parentName, row, col, items, val, cbName)
    dd = uidropdown(parent);
    dd.Items = items;
    dd.Value = val;
    dd.FontName = 'Segoe UI';
    dd.FontSize = 10.5;
    dd.FontColor = [0.059 0.090 0.165];
    dd.BackgroundColor = [1 1 1];
    dd.Layout.Row = row;
    dd.Layout.Column = col;
    lines = { ...
        sprintf('app.%s = uidropdown(app.%s);', name, parentName), ...
        sprintf('app.%s.Items = %s;', name, fmtCell(items)), ...
        sprintf('app.%s.FontName = ''Segoe UI'';', name), ...
        sprintf('app.%s.FontSize = 10.5;', name), ...
        sprintf('app.%s.FontColor = [0.059 0.09 0.165];', name), ...
        sprintf('app.%s.BackgroundColor = [1 1 1];', name), ...
        sprintf('app.%s.Layout.Row = %s;', name, fmtIdx(row)), ...
        sprintf('app.%s.Layout.Column = %s;', name, fmtIdx(col)), ...
        sprintf('app.%s.Value = ''%s'';', name, esc(val))};
    if ~isempty(cbName)
        dd.ValueChangedFcn = cbName; % Design-time char callback name!
        lines = [lines(1:2), {sprintf('app.%s.ValueChangedFcn = createCallbackFcn(app, @%s, true);', name, cbName)}, lines(3:end)];
    end
    S = reg(S, dd, name, lines);
end

function [cb, S] = mkCheckBox(S, parent, name, parentName, row, col, txt, val, cbName)
    cb = uicheckbox(parent);
    cb.Text = txt;
    cb.Value = val;
    cb.FontName = 'Segoe UI';
    cb.FontSize = 10;
    cb.FontColor = [0.059 0.090 0.165];
    cb.Layout.Row = row;
    cb.Layout.Column = col;
    lines = { ...
        sprintf('app.%s = uicheckbox(app.%s);', name, parentName), ...
        sprintf('app.%s.Text = ''%s'';', name, esc(txt)), ...
        sprintf('app.%s.FontName = ''Segoe UI'';', name), ...
        sprintf('app.%s.FontSize = 10;', name), ...
        sprintf('app.%s.FontColor = [0.059 0.09 0.165];', name), ...
        sprintf('app.%s.Layout.Row = %s;', name, fmtIdx(row)), ...
        sprintf('app.%s.Layout.Column = %s;', name, fmtIdx(col)), ...
        sprintf('app.%s.Value = %s;', name, tfStr(val))};
    if ~isempty(cbName)
        cb.ValueChangedFcn = cbName;
        lines = [lines(1), {sprintf('app.%s.ValueChangedFcn = createCallbackFcn(app, @%s, true);', name, cbName)}, lines(2:end)];
    end
    S = reg(S, cb, name, lines);
end

function [btn, S] = mkButton(S, parent, name, parentName, row, col, txt, bg, fg, fWeight, cbName)
    btn = uibutton(parent, 'push');
    btn.Text = txt;
    btn.BackgroundColor = bg;
    btn.FontColor = fg;
    btn.FontName = 'Segoe UI';
    btn.FontSize = 11;
    btn.FontWeight = fWeight;
    btn.Layout.Row = row;
    btn.Layout.Column = col;
    btn.ButtonPushedFcn = cbName;
    lines = { ...
        sprintf('app.%s = uibutton(app.%s, ''push'');', name, parentName), ...
        sprintf('app.%s.ButtonPushedFcn = createCallbackFcn(app, @%s, true);', name, cbName), ...
        sprintf('app.%s.BackgroundColor = %s;', name, fmtVec(bg)), ...
        sprintf('app.%s.FontName = ''Segoe UI'';', name), ...
        sprintf('app.%s.FontSize = 11;', name), ...
        sprintf('app.%s.FontWeight = ''%s'';', name, fWeight), ...
        sprintf('app.%s.FontColor = %s;', name, fmtVec(fg)), ...
        sprintf('app.%s.Layout.Row = %s;', name, fmtIdx(row)), ...
        sprintf('app.%s.Layout.Column = %s;', name, fmtIdx(col)), ...
        sprintf('app.%s.Text = ''%s'';', name, esc(txt))};
    S = reg(S, btn, name, lines);
end

function [ax, S] = mkAxes(S, parent, name, parentName, row, col, titleStr, xLbl, yLbl)
    ax = uiaxes(parent);
    title(ax, titleStr, 'FontName', 'Segoe UI', 'FontSize', 11.5, 'FontWeight', 'bold', 'Color', [0.059 0.165 0.373]);
    xlabel(ax, xLbl, 'FontName', 'Segoe UI', 'FontSize', 10.5, 'Color', [0.059 0.090 0.165]);
    ylabel(ax, yLbl, 'FontName', 'Segoe UI', 'FontSize', 10.5, 'Color', [0.059 0.090 0.165]);
    ax.FontName = 'Segoe UI';
    ax.FontSize = 10;
    ax.Color = [1 1 1];
    ax.XColor = [0.059 0.090 0.165];
    ax.YColor = [0.059 0.090 0.165];
    ax.GridColor = [0.580 0.639 0.722];
    ax.Box = 'on';
    ax.XGrid = 'on';
    ax.YGrid = 'on';
    ax.GridAlpha = 0.25;
    ax.Layout.Row = row;
    ax.Layout.Column = col;
    lines = { ...
        sprintf('app.%s = uiaxes(app.%s);', name, parentName), ...
        sprintf('title(app.%s, ''%s'')', name, esc(titleStr)), ...
        sprintf('xlabel(app.%s, ''%s'')', name, esc(xLbl)), ...
        sprintf('ylabel(app.%s, ''%s'')', name, esc(yLbl)), ...
        sprintf('app.%s.FontName = ''Segoe UI'';', name), ...
        sprintf('app.%s.FontSize = 10;', name), ...
        sprintf('app.%s.Color = [1 1 1];', name), ...
        sprintf('app.%s.XColor = [0.059 0.09 0.165];', name), ...
        sprintf('app.%s.YColor = [0.059 0.09 0.165];', name), ...
        sprintf('app.%s.GridColor = [0.58 0.639 0.722];', name), ...
        sprintf('app.%s.Box = ''on'';', name), ...
        sprintf('app.%s.XGrid = ''on'';', name), ...
        sprintf('app.%s.YGrid = ''on'';', name), ...
        sprintf('app.%s.GridAlpha = 0.25;', name), ...
        sprintf('app.%s.Layout.Row = %s;', name, fmtIdx(row)), ...
        sprintf('app.%s.Layout.Column = %s;', name, fmtIdx(col))};
    S = reg(S, ax, name, lines);
end

function [tbl, S] = mkTable(S, parent, name, parentName, row, col, colNames, colWidths)
    tbl = uitable(parent);
    tbl.ColumnName = colNames;
    tbl.ColumnWidth = colWidths;
    tbl.RowName = {};
    tbl.FontName = 'Segoe UI';
    tbl.FontSize = 10;
    tbl.ForegroundColor = [0.059 0.090 0.165];
    tbl.BackgroundColor = [1 1 1; 0.973 0.980 0.988];
    tbl.Layout.Row = row;
    tbl.Layout.Column = col;
    lines = { ...
        sprintf('app.%s = uitable(app.%s);', name, parentName), ...
        sprintf('app.%s.ColumnName = %s;', name, fmtCell(colNames)), ...
        sprintf('app.%s.ColumnWidth = %s;', name, fmtCell(colWidths)), ...
        sprintf('app.%s.RowName = {};', name), ...
        sprintf('app.%s.FontName = ''Segoe UI'';', name), ...
        sprintf('app.%s.FontSize = 10;', name), ...
        sprintf('app.%s.ForegroundColor = [0.059 0.09 0.165];', name), ...
        sprintf('app.%s.BackgroundColor = [1 1 1; 0.973 0.98 0.988];', name), ...
        sprintf('app.%s.Layout.Row = %s;', name, fmtIdx(row)), ...
        sprintf('app.%s.Layout.Column = %s;', name, fmtIdx(col))};
    S = reg(S, tbl, name, lines);
end

function S = mkKpiCard(S, parent, prefix, parentName, row, col, titleStr, initVal, C)
    pName = [prefix 'Panel'];
    gName = [prefix 'Grid'];
    tName = [prefix 'Title'];
    vName = [prefix 'Val'];
    [p, S] = mkPanel(S, parent, pName, parentName, row, col, '', C.kpiBg, 'line', C.border);
    [g, S] = mkGrid(S, p, gName, pName, {20, '1x'}, {'1x'}, [10 6 10 6], 2, 0, C.kpiBg);
    [~, S] = mkLabel(S, g, tName, gName, 1, 1, titleStr, 9.5, 'bold', C.textMuted, 'left');
    valLbl = uilabel(g);
    valLbl.Text = initVal;
    valLbl.FontName = 'Consolas';
    valLbl.FontSize = 13.5;
    valLbl.FontWeight = 'bold';
    valLbl.FontColor = C.cobalt;
    valLbl.HorizontalAlignment = 'left';
    valLbl.Layout.Row = 2;
    valLbl.Layout.Column = 1;
    lines = { ...
        sprintf('app.%s = uilabel(app.%s);', vName, gName), ...
        sprintf('app.%s.FontName = ''Consolas'';', vName), ...
        sprintf('app.%s.FontSize = 13.5;', vName), ...
        sprintf('app.%s.FontWeight = ''bold'';', vName), ...
        sprintf('app.%s.FontColor = %s;', vName, fmtVec(C.cobalt)), ...
        sprintf('app.%s.Layout.Row = 2;', vName), ...
        sprintf('app.%s.Layout.Column = 1;', vName), ...
        sprintf('app.%s.Text = ''%s'';', vName, esc(initVal))};
    S = reg(S, valLbl, vName, lines);
end

function S = mkMemberCard(S, parent, prefix, parentName, row, col, fullName, roleStr, ghStr, duties, C, isLead)
    bg = C.white;
    accent = C.cobalt;
    if isLead
        accent = C.primary;
    end
    [p, S] = mkPanel(S, parent, [prefix 'Panel'], parentName, row, col, '', bg, 'line', accent);
    [g, S] = mkGrid(S, p, [prefix 'Grid'], [prefix 'Panel'], {26, 20, 20, '1x'}, {'1x'}, [12 10 12 10], 4, 0, bg);
    [~, S] = mkLabel(S, g, [prefix 'Name'], [prefix 'Grid'], 1, 1, fullName, 12.5, 'bold', accent, 'left');
    [~, S] = mkLabel(S, g, [prefix 'Role'], [prefix 'Grid'], 2, 1, roleStr, 10.5, 'bold', C.textDark, 'left');
    [~, S] = mkLabel(S, g, [prefix 'Gh'],   [prefix 'Grid'], 3, 1, ghStr, 9.5, 'normal', C.secFg, 'left');
    [~, S] = mkWrapLabel(S, g, [prefix 'Duty'], [prefix 'Grid'], 4, 1, duties, 10, C.textMuted);
end

% ==================== FORMATTING UTILS ====================

function s = esc(str)
    s = strrep(char(str), '''', '''''');
end

function s = fmtVec(v)
    parts = arrayfun(@(x) sprintf('%.4g', x), v, 'UniformOutput', false);
    s = ['[' strjoin(parts, ' ') ']'];
end

function s = fmtIdx(idx)
    if isscalar(idx)
        s = sprintf('%d', idx);
    else
        s = sprintf('[%d %d]', idx(1), idx(2));
    end
end

function s = fmtCell(c)
    if isempty(c)
        s = '{}';
        return;
    end
    items = cell(size(c));
    for k = 1:numel(c)
        if ischar(c{k}) || isstring(c{k})
            items{k} = sprintf('''%s''', esc(c{k}));
        else
            items{k} = sprintf('%g', c{k});
        end
    end
    s = ['{' strjoin(items, ', ') '}'];
end

function s = onOff(tf)
    if tf
        s = 'on';
    else
        s = 'off';
    end
end

function s = tfStr(tf)
    if tf
        s = 'true';
    else
        s = 'false';
    end
end
