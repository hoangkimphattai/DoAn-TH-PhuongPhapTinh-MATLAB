function S = build_tab4_daoham(S, tg, C, K)
% BUILD_TAB4_DAOHAM Dung giao dien Tab 4: Dao ham so.

    [tab4, S] = K.mkTab(S, tg, 'Tab4DaoHam', 'TabGroup', '4. Đạo hàm', C.canvas);
    [t4G, S]  = K.mkGrid(S, tab4, 'T4Grid', 'Tab4DaoHam', {'1x'}, {355, '1x'}, [10 10 10 10], 10, 10, C.canvas);

    [t4InP, S] = K.mkPanel(S, t4G, 'T4InputPanel', 'T4Grid', 1, 1, 'Thiết lập tính đạo hàm cấp 1', C.white, 'line', C.cobalt);
    [t4InG, S] = K.mkGrid(S, t4InP, 'T4InputGrid', 'T4InputPanel', ...
        {28, 28, 44, 44, 28, 28, 28, 28, 34, 30, 18, '1x'}, {112, '1x'}, [10 10 10 10], 6, 8, C.white);

    [~, S] = K.mkLabel(S, t4InG, 'T4ModeLbl', 'T4InputGrid', 1, 1, 'Chế độ nhập:', 11, 'bold', C.textDark, 'left');
    [~, S] = K.mkDropDown(S, t4InG, 'T4ModeDD', 'T4InputGrid', 1, 2, ...
        {'Hàm số f(x)', 'Dữ liệu (x, y)'}, 'Hàm số f(x)', 'T4ModeChanged');

    [~, S] = K.mkLabel(S, t4InG, 'T4FxLbl', 'T4InputGrid', 2, 1, 'Hàm số f(x):', 11, 'bold', C.textDark, 'left');
    [~, S] = K.mkTextEdit(S, t4InG, 'T4FxEdit', 'T4InputGrid', 2, 2, 'exp(x)', 'Consolas', 11);

    [~, S] = K.mkLabel(S, t4InG, 'T4XLbl', 'T4InputGrid', 3, 1, 'Mảng x:', 11, 'bold', C.textDark, 'left');
    [~, S] = K.mkTextArea(S, t4InG, 'T4XEdit', 'T4InputGrid', 3, 2, {'0, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7, 0.8, 0.9, 1.0'}, true, 'Consolas', 10, C.white, 'T4XChanged');

    [~, S] = K.mkLabel(S, t4InG, 'T4YLbl', 'T4InputGrid', 4, 1, 'Mảng y:', 11, 'bold', C.textDark, 'left');
    [~, S] = K.mkTextArea(S, t4InG, 'T4YEdit', 'T4InputGrid', 4, 2, {'0, 0.09983, 0.19867, 0.29552, 0.38942, 0.47943, 0.56464, 0.64422, 0.71736, 0.78333, 0.84147'}, true, 'Consolas', 10, C.white);

    [~, S] = K.mkLabel(S, t4InG, 'T4X0Lbl', 'T4InputGrid', 5, 1, 'Điểm tính x₀:', 11, 'bold', C.textDark, 'left');
    [~, S] = K.mkNumEdit(S, t4InG, 'T4X0Edit', 'T4InputGrid', 5, 2, 1.0, '%.8g');

    [~, S] = K.mkLabel(S, t4InG, 'T4HLbl', 'T4InputGrid', 6, 1, 'Bước tính h:', 11, 'bold', C.textDark, 'left');
    [t4H, S] = K.mkNumEdit(S, t4InG, 'T4HEdit', 'T4InputGrid', 6, 2, 0.05, '%.8g');
    t4H.Limits = [1e-12 Inf];
    S = K.appendCode(S, t4H, {'app.T4HEdit.Limits = [1e-12 Inf];'});

    [~, S] = K.mkLabel(S, t4InG, 'T4MethodLbl', 'T4InputGrid', 7, 1, 'Phương pháp:', 11, 'bold', C.textDark, 'left');
    [~, S] = K.mkDropDown(S, t4InG, 'T4MethodDD', 'T4InputGrid', 7, 2, ...
        {'Xấp xỉ tiến', 'Xấp xỉ lùi', 'Xấp xỉ trung tâm', 'Đạo hàm nội suy Lagrange'}, 'Xấp xỉ trung tâm', 'T4MethodChanged');

    [~, S] = K.mkLabel(S, t4InG, 'T4OrderLbl', 'T4InputGrid', 8, 1, 'Bậc sai số:', 11, 'bold', C.textDark, 'left');
    [~, S] = K.mkDropDown(S, t4InG, 'T4OrderDD', 'T4InputGrid', 8, 2, {'O(h)', 'O(h²)'}, 'O(h²)', '');

    [~, S] = K.mkButton(S, t4InG, 'T4CalcBtn', 'T4InputGrid', 9, [1 2], 'Tính đạo hàm f''(x₀)', C.primary, C.white, 'bold', 'T4CalcPushed');
    [~, S] = K.mkButton(S, t4InG, 'T4SampleBtn', 'T4InputGrid', 10, 1, 'Ví dụ mẫu', C.neuBg, C.textDark, 'normal', 'T4SamplePushed');
    [~, S] = K.mkButton(S, t4InG, 'T4ClearBtn', 'T4InputGrid', 10, 2, 'Xóa kết quả', C.neuBg, C.textDark, 'normal', 'T4ClearPushed');

    [~, S] = K.mkLabel(S, t4InG, 'T4FormulaLbl', 'T4InputGrid', 11, [1 2], 'Công thức áp dụng:', 10, 'bold', C.cobalt, 'left');
    [~, S] = K.mkTextArea(S, t4InG, 'T4FormulaArea', 'T4InputGrid', 12, [1 2], {'f''(x₀) ≈ [f(x₀ + h) - f(x₀ - h)] / (2h)'}, false, 'Consolas', 10, C.neuBg);

    [t4RG, S] = K.mkGrid(S, t4G, 'T4RightGrid', 'T4Grid', {72, 38, '1x'}, {'1x'}, [0 0 0 0], 8, 8, C.canvas);
    t4RG.Layout.Row = 1; t4RG.Layout.Column = 2;
    S = K.appendCode(S, t4RG, {'app.T4RightGrid.Layout.Row = 1;', 'app.T4RightGrid.Layout.Column = 2;'});

    [t4KpiG, S] = K.mkGrid(S, t4RG, 'T4KpiGrid', 'T4RightGrid', {'1x'}, {'1.15x', '1.15x', '1.25x'}, [0 0 0 0], 0, 8, C.canvas);
    t4KpiG.Layout.Row = 1; t4KpiG.Layout.Column = 1;
    S = K.appendCode(S, t4KpiG, {'app.T4KpiGrid.Layout.Row = 1;', 'app.T4KpiGrid.Layout.Column = 1;'});
    S = K.mkKpiCard(S, t4KpiG, 'T4KpiDy',    'T4KpiGrid', 1, 1, 'Đạo hàm gần đúng f''(x₀)', '—', C);
    S = K.mkKpiCard(S, t4KpiG, 'T4KpiExact', 'T4KpiGrid', 1, 2, 'Đạo hàm tham chiếu', '—', C);
    S = K.mkKpiCard(S, t4KpiG, 'T4KpiErr',   'T4KpiGrid', 1, 3, 'Sai số tuyệt đối & %', '—', C);

    [~, S] = K.mkWrapLabel(S, t4RG, 'T4NoteLbl', 'T4RightGrid', 2, 1, ...
        'Đồ thị hiển thị đường cong và tiếp tuyến tại (x₀, y₀) với hệ số góc f''(x₀).', 10, C.textMuted);

    [t4AxP, S] = K.mkPanel(S, t4RG, 'T4AxesPanel', 'T4RightGrid', 3, 1, '', C.white, 'line', C.border);
    [t4AxG, S] = K.mkGrid(S, t4AxP, 'T4AxesGrid', 'T4AxesPanel', {'1x'}, {'1x'}, [4 4 4 4], 0, 0, C.white);
    [~, S] = K.mkAxes(S, t4AxG, 'T4Axes', 'T4AxesGrid', 1, 1, 'Đồ thị hàm số và đường tiếp tuyến tại x₀', 'x', 'y');
end
