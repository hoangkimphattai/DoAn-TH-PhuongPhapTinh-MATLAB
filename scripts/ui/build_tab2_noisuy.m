function S = build_tab2_noisuy(S, tg, C, K)
% BUILD_TAB2_NOISUY Dung giao dien Tab 2: Noi suy Newton, Lagrange & Spline bac 3 (v0.2.0).

    [tab2, S] = K.mkTab(S, tg, 'Tab2NoiSuy', 'TabGroup', '2. Nội suy', C.canvas);
    [t2G, S]  = K.mkGrid(S, tab2, 'T2Grid', 'Tab2NoiSuy', {'1x'}, {365, '1x'}, [10 10 10 10], 10, 10, C.canvas);

    [t2InP, S] = K.mkPanel(S, t2G, 'T2InputPanel', 'T2Grid', 1, 1, 'Dữ liệu mốc & Điểm cần nội suy', C.white, 'line', C.cobalt);
    [t2InG, S] = K.mkGrid(S, t2InP, 'T2InputGrid', 'T2InputPanel', ...
        {26, 46, 46, 26, 26, 32, 30, 28, 18, '1x'}, {108, '1x'}, [10 8 10 8], 6, 8, C.white);

    [~, S] = K.mkLabel(S, t2InG, 'T2PresetLbl', 'T2InputGrid', 1, 1, 'Ví dụ mẫu:', 10.5, 'bold', C.textDark, 'left');
    [t2Pre, S] = K.mkDropDown(S, t2InG, 'T2PresetDD', 'T2InputGrid', 1, 2, { ...
        'Lab5: Bảng sin(x) (4 mốc)', ...
        'Đa thức bậc 3 lưới không đều', ...
        'Hàm mũ e^x (5 mốc)', ...
        'Hiện tượng Runge: 1/(1+25x^2) (11 mốc)'}, ...
        'Lab5: Bảng sin(x) (4 mốc)', 'T2PresetChanged');
    S = K.setTooltip(S, t2Pre, 'Chọn bộ mốc mẫu; chọn Hiện tượng Runge để thấy ưu thế của Spline bậc 3');

    [~, S] = K.mkLabel(S, t2InG, 'T2XLbl', 'T2InputGrid', 2, 1, 'Mảng x:', 10.5, 'bold', C.textDark, 'left');
    [~, S] = K.mkTextArea(S, t2InG, 'T2XEdit', 'T2InputGrid', 2, 2, {'0.1, 0.2, 0.3, 0.4'}, true, 'Consolas', 10, C.white);

    [~, S] = K.mkLabel(S, t2InG, 'T2YLbl', 'T2InputGrid', 3, 1, 'Mảng y:', 10.5, 'bold', C.textDark, 'left');
    [~, S] = K.mkTextArea(S, t2InG, 'T2YEdit', 'T2InputGrid', 3, 2, {'0.09983, 0.19867, 0.29552, 0.38942'}, true, 'Consolas', 10, C.white);

    [~, S] = K.mkLabel(S, t2InG, 'T2XqLbl', 'T2InputGrid', 4, 1, 'Điểm tính x*:', 10.5, 'bold', C.textDark, 'left');
    [~, S] = K.mkNumEdit(S, t2InG, 'T2XqEdit', 'T2InputGrid', 4, 2, 0.14, '%.8g');

    [~, S] = K.mkLabel(S, t2InG, 'T2MethodLbl', 'T2InputGrid', 5, 1, 'Phương pháp:', 10.5, 'bold', C.textDark, 'left');
    [t2Met, S] = K.mkDropDown(S, t2InG, 'T2MethodDD', 'T2InputGrid', 5, 2, ...
        {'Nội suy Newton', 'Nội suy Lagrange', 'Spline bậc 3 tự nhiên'}, 'Nội suy Newton', '');
    S = K.setTooltip(S, t2Met, 'Newton & Lagrange cho đa thức toàn cục; Spline bậc 3 trơn C² chống dao động biên');

    [t2Calc, S] = K.mkButton(S, t2InG, 'T2CalcBtn', 'T2InputGrid', 6, [1 2], 'Tính nội suy & Biểu thức (Ctrl+Enter)', C.primary, C.white, 'bold', 'T2CalcPushed');
    S = K.setTooltip(S, t2Calc, 'Tính giá trị tại x*, hiển thị đa thức hoặc các đoạn Spline bậc 3');
    [t2Cmp, S] = K.mkButton(S, t2InG, 'T2CompareBtn', 'T2InputGrid', 7, [1 2], 'So sánh Newton, Lagrange & Spline', C.secBg, C.secFg, 'bold', 'T2ComparePushed');
    S = K.setTooltip(S, t2Cmp, 'Vẽ chồng cả 3 đường cong nội suy để đối chiếu trực quan');

    [t2ToolG, S] = K.mkGrid(S, t2InG, 'T2ToolGrid', 'T2InputGrid', {'1x'}, {'1x', '1x'}, [0 0 0 0], 0, 8, C.white);
    t2ToolG.Layout.Row = 8; t2ToolG.Layout.Column = [1 2];
    S = K.appendCode(S, t2ToolG, {'app.T2ToolGrid.Layout.Row = 8;', 'app.T2ToolGrid.Layout.Column = [1 2];'});
    [t2Imp, S] = K.mkButton(S, t2ToolG, 'T2ImportBtn', 'T2ToolGrid', 1, 1, 'Nhập CSV/Excel', C.neuBg, C.textDark, 'normal', 'T2ImportPushed');
    S = K.setTooltip(S, t2Imp, 'Đọc cặp mảng (x, y) từ tệp .csv, .txt, .tsv, .xlsx hoặc .xls');
    [~, S] = K.mkButton(S, t2ToolG, 'T2ClearBtn', 'T2ToolGrid', 1, 2, 'Xóa kết quả', C.neuBg, C.textDark, 'normal', 'T2ClearPushed');

    [~, S] = K.mkLabel(S, t2InG, 'T2PolyTitleLbl', 'T2InputGrid', 9, [1 2], 'Đa thức nội suy P(x) / Các đoạn Spline:', 10, 'bold', C.cobalt, 'left');
    [~, S] = K.mkTextArea(S, t2InG, 'T2PolyArea', 'T2InputGrid', 10, [1 2], {'Chưa tính nội suy.'}, false, 'Consolas', 9.5, C.neuBg);

    [t2RG, S] = K.mkGrid(S, t2G, 'T2RightGrid', 'T2Grid', {68, 38, '1.22x', '0.90x'}, {'1x'}, [0 0 0 0], 8, 8, C.canvas);
    t2RG.Layout.Row = 1; t2RG.Layout.Column = 2;
    S = K.appendCode(S, t2RG, {'app.T2RightGrid.Layout.Row = 1;', 'app.T2RightGrid.Layout.Column = 2;'});

    [t2KpiG, S] = K.mkGrid(S, t2RG, 'T2KpiGrid', 'T2RightGrid', {'1x'}, {'1.25x', '0.85x', '1.15x'}, [0 0 0 0], 0, 8, C.canvas);
    t2KpiG.Layout.Row = 1; t2KpiG.Layout.Column = 1;
    S = K.appendCode(S, t2KpiG, {'app.T2KpiGrid.Layout.Row = 1;', 'app.T2KpiGrid.Layout.Column = 1;'});
    S = K.mkKpiCard(S, t2KpiG, 'T2KpiVal',  'T2KpiGrid', 1, 1, 'Giá trị nội suy P(x*)', '—', C);
    S = K.mkKpiCard(S, t2KpiG, 'T2KpiDeg',  'T2KpiGrid', 1, 2, 'Bậc đa thức n', '—', C);
    S = K.mkKpiCard(S, t2KpiG, 'T2KpiDiff', 'T2KpiGrid', 1, 3, 'Chênh lệch |P_N - P_L|', '—', C);

    S = K.mkStatusExportBar(S, t2RG, 'T2', 'T2RightGrid', 2, 1, ...
        'Hỗ trợ Newton, Lagrange (thuần số không cần Symbolic) và Spline bậc 3 tự nhiên.', C);

    [t2AxP, S] = K.mkPanel(S, t2RG, 'T2AxesPanel', 'T2RightGrid', 3, 1, '', C.white, 'line', C.border);
    [t2AxG, S] = K.mkGrid(S, t2AxP, 'T2AxesGrid', 'T2AxesPanel', {'1x'}, {'1x'}, [4 4 4 4], 0, 0, C.white);
    [~, S] = K.mkAxes(S, t2AxG, 'T2Axes', 'T2AxesGrid', 1, 1, 'Đường cong nội suy P(x) và các mốc dữ liệu', 'x', 'y');

    [~, S] = K.mkTable(S, t2RG, 'T2Table', 'T2RightGrid', 4, 1, ...
        {'x_i', 'f[x_i]', 'Tỷ hiệu bậc 1', 'Tỷ hiệu bậc 2', 'Tỷ hiệu bậc 3'}, {'1x', '1x', '1x', '1x', '1x'});
end
