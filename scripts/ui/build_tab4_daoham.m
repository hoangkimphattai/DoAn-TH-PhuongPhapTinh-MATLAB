function S = build_tab4_daoham(S, tg, C, K)
% BUILD_TAB4_DAOHAM Dung giao dien Tab 4: Dao ham so cap 1, cap 2 & Richardson (v0.2.0).

    [tab4, S] = K.mkTab(S, tg, 'Tab4DaoHam', 'TabGroup', '4. Đạo hàm', C.canvas);
    [t4G, S]  = K.mkGrid(S, tab4, 'T4Grid', 'Tab4DaoHam', {'1x'}, {365, '1x'}, [10 10 10 10], 10, 10, C.canvas);

    [t4InP, S] = K.mkPanel(S, t4G, 'T4InputPanel', 'T4Grid', 1, 1, 'Thiết lập tính đạo hàm cấp 1 & cấp 2', C.white, 'line', C.cobalt);
    [t4InG, S] = K.mkGrid(S, t4InP, 'T4InputGrid', 'T4InputPanel', ...
        {25, 25, 25, 38, 38, 25, 25, 25, 25, 30, 28, 26, 18, '1x'}, {108, '1x'}, [10 8 10 8], 5, 8, C.white);

    [~, S] = K.mkLabel(S, t4InG, 'T4PresetLbl', 'T4InputGrid', 1, 1, 'Ví dụ mẫu:', 10.5, 'bold', C.textDark, 'left');
    [t4Pre, S] = K.mkDropDown(S, t4InG, 'T4PresetDD', 'T4InputGrid', 1, 2, { ...
        'Hàm số: e^x tại x₀ = 1', ...
        'Dữ liệu (x,y): sin(x) tại x₀ = 0.5', ...
        'Lagrange lưới không đều (x₀ = 0.85)', ...
        'Ngoại suy Richardson: sin(x)*e^(0.3x)', ...
        'Đạo hàm cấp 2: x^4 - 2x^2 tại x₀ = 1'}, ...
        'Hàm số: e^x tại x₀ = 1', 'T4PresetChanged');
    S = K.setTooltip(S, t4Pre, 'Chọn nhanh bài toán đạo hàm cấp 1, cấp 2, Richardson hoặc Lagrange');

    [~, S] = K.mkLabel(S, t4InG, 'T4ModeLbl', 'T4InputGrid', 2, 1, 'Chế độ nhập:', 10.5, 'bold', C.textDark, 'left');
    [~, S] = K.mkDropDown(S, t4InG, 'T4ModeDD', 'T4InputGrid', 2, 2, ...
        {'Hàm số f(x)', 'Dữ liệu (x, y)'}, 'Hàm số f(x)', 'T4ModeChanged');

    [~, S] = K.mkLabel(S, t4InG, 'T4FxLbl', 'T4InputGrid', 3, 1, 'Hàm số f(x):', 10.5, 'bold', C.textDark, 'left');
    [~, S] = K.mkTextEdit(S, t4InG, 'T4FxEdit', 'T4InputGrid', 3, 2, 'exp(x)', 'Consolas', 10.5);

    [~, S] = K.mkLabel(S, t4InG, 'T4XLbl', 'T4InputGrid', 4, 1, 'Mảng x:', 10.5, 'bold', C.textDark, 'left');
    [~, S] = K.mkTextArea(S, t4InG, 'T4XEdit', 'T4InputGrid', 4, 2, {'0, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7, 0.8, 0.9, 1.0'}, true, 'Consolas', 9.5, C.white, 'T4XChanged');

    [~, S] = K.mkLabel(S, t4InG, 'T4YLbl', 'T4InputGrid', 5, 1, 'Mảng y:', 10.5, 'bold', C.textDark, 'left');
    [~, S] = K.mkTextArea(S, t4InG, 'T4YEdit', 'T4InputGrid', 5, 2, {'0, 0.09983, 0.19867, 0.29552, 0.38942, 0.47943, 0.56464, 0.64422, 0.71736, 0.78333, 0.84147'}, true, 'Consolas', 9.5, C.white);

    [~, S] = K.mkLabel(S, t4InG, 'T4X0Lbl', 'T4InputGrid', 6, 1, 'Điểm tính x₀:', 10.5, 'bold', C.textDark, 'left');
    [~, S] = K.mkNumEdit(S, t4InG, 'T4X0Edit', 'T4InputGrid', 6, 2, 1.0, '%.8g');

    [~, S] = K.mkLabel(S, t4InG, 'T4HLbl', 'T4InputGrid', 7, 1, 'Bước tính h:', 10.5, 'bold', C.textDark, 'left');
    [t4H, S] = K.mkNumEdit(S, t4InG, 'T4HEdit', 'T4InputGrid', 7, 2, 0.05, '%.8g');
    t4H.Limits = [1e-12 Inf];
    S = K.appendCode(S, t4H, {'app.T4HEdit.Limits = [1e-12 Inf];'});

    [~, S] = K.mkLabel(S, t4InG, 'T4MethodLbl', 'T4InputGrid', 8, 1, 'Phương pháp:', 10.5, 'bold', C.textDark, 'left');
    [t4Met, S] = K.mkDropDown(S, t4InG, 'T4MethodDD', 'T4InputGrid', 8, 2, { ...
        'Xấp xỉ tiến', 'Xấp xỉ lùi', 'Xấp xỉ trung tâm', 'Đạo hàm nội suy Lagrange', ...
        'Ngoại suy Richardson', 'Đạo hàm cấp 2 (Tiến)', 'Đạo hàm cấp 2 (Lùi)', 'Đạo hàm cấp 2 (Trung tâm)'}, ...
        'Xấp xỉ trung tâm', 'T4MethodChanged');
    S = K.setTooltip(S, t4Met, 'Hỗ trợ đạo hàm cấp 1 (sai phân, Lagrange, Richardson) và đạo hàm cấp 2');

    [~, S] = K.mkLabel(S, t4InG, 'T4OrderLbl', 'T4InputGrid', 9, 1, 'Bậc sai số:', 10.5, 'bold', C.textDark, 'left');
    [~, S] = K.mkDropDown(S, t4InG, 'T4OrderDD', 'T4InputGrid', 9, 2, {'O(h)', 'O(h²)', 'O(h⁴)'}, 'O(h²)', '');

    [t4Calc, S] = K.mkButton(S, t4InG, 'T4CalcBtn', 'T4InputGrid', 10, [1 2], 'Tính đạo hàm (Ctrl+Enter)', C.primary, C.white, 'bold', 'T4CalcPushed');
    S = K.setTooltip(S, t4Calc, 'Tính đạo hàm cấp 1 hoặc cấp 2 tại x₀ và vẽ tiếp tuyến / parabol mật tiếp');
    [t4Cmp, S] = K.mkButton(S, t4InG, 'T4CompareBtn', 'T4InputGrid', 11, [1 2], 'So sánh các phương pháp', C.secBg, C.secFg, 'bold', 'T4ComparePushed');
    S = K.setTooltip(S, t4Cmp, 'Đối chiếu sai số giữa tất cả các công thức cùng cấp đạo hàm');

    [t4ToolG, S] = K.mkGrid(S, t4InG, 'T4ToolGrid', 'T4InputGrid', {'1x'}, {'1x', '1x'}, [0 0 0 0], 0, 8, C.white);
    t4ToolG.Layout.Row = 12; t4ToolG.Layout.Column = [1 2];
    S = K.appendCode(S, t4ToolG, {'app.T4ToolGrid.Layout.Row = 12;', 'app.T4ToolGrid.Layout.Column = [1 2];'});
    [t4Imp, S] = K.mkButton(S, t4ToolG, 'T4ImportBtn', 'T4ToolGrid', 1, 1, 'Nhập CSV/Excel', C.neuBg, C.textDark, 'normal', 'T4ImportPushed');
    S = K.setTooltip(S, t4Imp, 'Nhập bảng (x, y) từ tệp ngoài và tự chuyển sang chế độ Dữ liệu (x, y)');
    [~, S] = K.mkButton(S, t4ToolG, 'T4ClearBtn', 'T4ToolGrid', 1, 2, 'Xóa kết quả', C.neuBg, C.textDark, 'normal', 'T4ClearPushed');

    [~, S] = K.mkLabel(S, t4InG, 'T4FormulaLbl', 'T4InputGrid', 13, [1 2], 'Công thức áp dụng:', 10, 'bold', C.cobalt, 'left');
    [~, S] = K.mkTextArea(S, t4InG, 'T4FormulaArea', 'T4InputGrid', 14, [1 2], {'f''(x₀) ≈ [f(x₀ + h) - f(x₀ - h)] / (2h)'}, false, 'Consolas', 9.5, C.neuBg);

    [t4RG, S] = K.mkGrid(S, t4G, 'T4RightGrid', 'T4Grid', {68, 38, '1.22x', '0.90x'}, {'1x'}, [0 0 0 0], 8, 8, C.canvas);
    t4RG.Layout.Row = 1; t4RG.Layout.Column = 2;
    S = K.appendCode(S, t4RG, {'app.T4RightGrid.Layout.Row = 1;', 'app.T4RightGrid.Layout.Column = 2;'});

    [t4KpiG, S] = K.mkGrid(S, t4RG, 'T4KpiGrid', 'T4RightGrid', {'1x'}, {'1.15x', '1.15x', '1.25x'}, [0 0 0 0], 0, 8, C.canvas);
    t4KpiG.Layout.Row = 1; t4KpiG.Layout.Column = 1;
    S = K.appendCode(S, t4KpiG, {'app.T4KpiGrid.Layout.Row = 1;', 'app.T4KpiGrid.Layout.Column = 1;'});
    S = K.mkKpiCard(S, t4KpiG, 'T4KpiDy',    'T4KpiGrid', 1, 1, 'Đạo hàm gần đúng f''(x₀)', '—', C);
    S = K.mkKpiCard(S, t4KpiG, 'T4KpiExact', 'T4KpiGrid', 1, 2, 'Đạo hàm tham chiếu', '—', C);
    S = K.mkKpiCard(S, t4KpiG, 'T4KpiErr',   'T4KpiGrid', 1, 3, 'Sai số tuyệt đối & %', '—', C);

    S = K.mkStatusExportBar(S, t4RG, 'T4', 'T4RightGrid', 2, 1, ...
        'Đồ thị hiển thị tiếp tuyến (cấp 1) hoặc parabol mật tiếp (cấp 2); bảng bên dưới hiển thị Richardson / so sánh.', C);

    [t4AxP, S] = K.mkPanel(S, t4RG, 'T4AxesPanel', 'T4RightGrid', 3, 1, '', C.white, 'line', C.border);
    [t4AxG, S] = K.mkGrid(S, t4AxP, 'T4AxesGrid', 'T4AxesPanel', {'1x'}, {'1x'}, [4 4 4 4], 0, 0, C.white);
    [~, S] = K.mkAxes(S, t4AxG, 'T4Axes', 'T4AxesGrid', 1, 1, 'Đồ thị hàm số và tiếp tuyến / độ cong tại x₀', 'x', 'y');

    [~, S] = K.mkTable(S, t4RG, 'T4Table', 'T4RightGrid', 4, 1, ...
        {'Phương pháp', 'Bậc sai số', 'Giá trị đạo hàm', 'Sai số tuyệt đối', 'Ghi chú'}, ...
        {145, 76, 110, 92, '1x'});
end
