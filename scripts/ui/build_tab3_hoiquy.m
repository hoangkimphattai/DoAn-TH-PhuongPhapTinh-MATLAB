function S = build_tab3_hoiquy(S, tg, C, K)
% BUILD_TAB3_HOIQUY Dung giao dien Tab 3: Hoi quy thuc nghiem 6 mo hinh (v0.2.0).

    [tab3, S] = K.mkTab(S, tg, 'Tab3HoiQuy', 'TabGroup', '3. Hồi quy', C.canvas);
    [t3G, S]  = K.mkGrid(S, tab3, 'T3Grid', 'Tab3HoiQuy', {'1x'}, {365, '1x'}, [10 10 10 10], 10, 10, C.canvas);

    [t3InP, S] = K.mkPanel(S, t3G, 'T3InputPanel', 'T3Grid', 1, 1, 'Dữ liệu thực nghiệm & Mô hình hồi quy', C.white, 'line', C.cobalt);
    [t3InG, S] = K.mkGrid(S, t3InP, 'T3InputGrid', 'T3InputPanel', ...
        {26, 44, 44, 26, 26, 26, 32, 30, 28, 18, 66, '1x'}, {108, '1x'}, [10 8 10 8], 5, 8, C.white);

    [~, S] = K.mkLabel(S, t3InG, 'T3PresetLbl', 'T3InputGrid', 1, 1, 'Ví dụ mẫu:', 10.5, 'bold', C.textDark, 'left');
    [t3Pre, S] = K.mkDropDown(S, t3InG, 'T3PresetDD', 'T3InputGrid', 1, 2, { ...
        'Lab6 Bài 2: Hàm mũ a·x^b', ...
        'Lab6 Bài 1: Hồi quy tuyến tính', ...
        'Tăng trưởng: Hàm mũ e (a·e^(bx))', ...
        'Bão hòa Michaelis-Menten', ...
        'Parabol bậc 2 (có x âm)', ...
        'Logarit: y = a + b·ln(x)', ...
        'Chuỗi năm 2020-2025 (đa thức QR)'}, ...
        'Lab6 Bài 2: Hàm mũ a·x^b', 'T3PresetChanged');
    S = K.setTooltip(S, t3Pre, 'Chọn bộ dữ liệu thực nghiệm mẫu để kiểm chứng từng mô hình');

    [~, S] = K.mkLabel(S, t3InG, 'T3XLbl', 'T3InputGrid', 2, 1, 'Mảng x:', 10.5, 'bold', C.textDark, 'left');
    [~, S] = K.mkTextArea(S, t3InG, 'T3XEdit', 'T3InputGrid', 2, 2, {'2.5, 3.5, 5, 6, 7.5, 10, 12.5, 15, 17.5, 20'}, true, 'Consolas', 10, C.white);

    [~, S] = K.mkLabel(S, t3InG, 'T3YLbl', 'T3InputGrid', 3, 1, 'Mảng y:', 10.5, 'bold', C.textDark, 'left');
    [~, S] = K.mkTextArea(S, t3InG, 'T3YEdit', 'T3InputGrid', 3, 2, {'13, 11, 8.5, 8.2, 7, 6.2, 5.2, 4.8, 4.6, 4.3'}, true, 'Consolas', 10, C.white);

    [~, S] = K.mkLabel(S, t3InG, 'T3XqLbl', 'T3InputGrid', 4, 1, 'Dự đoán tại x:', 10.5, 'bold', C.textDark, 'left');
    [~, S] = K.mkNumEdit(S, t3InG, 'T3XqEdit', 'T3InputGrid', 4, 2, 9, '%.8g');

    [~, S] = K.mkLabel(S, t3InG, 'T3MethodLbl', 'T3InputGrid', 5, 1, 'Mô hình:', 10.5, 'bold', C.textDark, 'left');
    [t3Met, S] = K.mkDropDown(S, t3InG, 'T3MethodDD', 'T3InputGrid', 5, 2, ...
        {'Tuyến tính (y = a₀ + a₁x)', 'Hàm mũ (y = a·x^b)', 'Hàm mũ e (y = a·e^(bx))', ...
         'Logarit (y = a + b·ln(x))', 'Bão hòa (y = ax/(b+x))', 'Đa thức bậc m'}, ...
        'Hàm mũ (y = a·x^b)', '');
    S = K.setTooltip(S, t3Met, 'Chọn mô hình hồi quy cần khớp; hỗ trợ đa thức bậc 2..6 chuẩn hóa QR');

    [~, S] = K.mkLabel(S, t3InG, 'T3DegLbl', 'T3InputGrid', 6, 1, 'Bậc đa thức m:', 10.5, 'bold', C.textDark, 'left');
    [t3Deg, S] = K.mkNumEdit(S, t3InG, 'T3DegEdit', 'T3InputGrid', 6, 2, 2, '%.0f');
    t3Deg.Limits = [2 6]; t3Deg.RoundFractionalValues = 'on';
    S = K.appendCode(S, t3Deg, {'app.T3DegEdit.Limits = [2 6];', 'app.T3DegEdit.RoundFractionalValues = ''on'';'});
    S = K.setTooltip(S, t3Deg, 'Bậc đa thức m (từ 2 đến 6) dùng cho mô hình Đa thức bậc m và bảng So sánh 6 mô hình');

    [t3Calc, S] = K.mkButton(S, t3InG, 'T3CalcBtn', 'T3InputGrid', 7, [1 2], 'Hồi quy & Dự đoán (Ctrl+Enter)', C.primary, C.white, 'bold', 'T3CalcPushed');
    S = K.setTooltip(S, t3Calc, 'Khớp mô hình đang chọn và dự đoán giá trị tại x');
    [t3Cmp, S] = K.mkButton(S, t3InG, 'T3CompareBtn', 'T3InputGrid', 8, [1 2], 'So sánh & Xếp hạng 6 mô hình', C.secBg, C.secFg, 'bold', 'T3ComparePushed');
    S = K.setTooltip(S, t3Cmp, 'Chạy tất cả 6 mô hình (gồm Đa thức bậc m), hiển thị R² gốc và R² hiệu chỉnh');

    [t3ToolG, S] = K.mkGrid(S, t3InG, 'T3ToolGrid', 'T3InputGrid', {'1x'}, {'1x', '1x'}, [0 0 0 0], 0, 8, C.white);
    t3ToolG.Layout.Row = 9; t3ToolG.Layout.Column = [1 2];
    S = K.appendCode(S, t3ToolG, {'app.T3ToolGrid.Layout.Row = 9;', 'app.T3ToolGrid.Layout.Column = [1 2];'});
    [t3Imp, S] = K.mkButton(S, t3ToolG, 'T3ImportBtn', 'T3ToolGrid', 1, 1, 'Nhập CSV/Excel', C.neuBg, C.textDark, 'normal', 'T3ImportPushed');
    S = K.setTooltip(S, t3Imp, 'Đọc cặp dữ liệu (x, y) từ tệp .csv, .txt, .tsv, .xlsx hoặc .xls');
    [~, S] = K.mkButton(S, t3ToolG, 'T3ClearBtn', 'T3ToolGrid', 1, 2, 'Xóa kết quả', C.neuBg, C.textDark, 'normal', 'T3ClearPushed');

    [~, S] = K.mkLabel(S, t3InG, 'T3EqTitleLbl', 'T3InputGrid', 10, [1 2], 'Phương trình hồi quy:', 10, 'bold', C.cobalt, 'left');
    [~, S] = K.mkTextArea(S, t3InG, 'T3EqArea', 'T3InputGrid', 11, [1 2], {'Chưa chạy mô hình hồi quy.'}, false, 'Consolas', 9.5, C.neuBg);

    [~, S] = K.mkWrapLabel(S, t3InG, 'T3HintLbl', 'T3InputGrid', 12, [1 2], ...
        'Miền XĐ: Mũ (x>0, y>0); Mũ e (y>0); Log (x>0); Bão hòa (x≠0, y≠0); Đa thức nhận mọi x thực và báo R² hiệu chỉnh để tránh quá khớp.', ...
        9.0, C.textMuted);

    [t3RG, S] = K.mkGrid(S, t3G, 'T3RightGrid', 'T3Grid', {68, 38, '1.22x', '0.90x'}, {'1x'}, [0 0 0 0], 8, 8, C.canvas);
    t3RG.Layout.Row = 1; t3RG.Layout.Column = 2;
    S = K.appendCode(S, t3RG, {'app.T3RightGrid.Layout.Row = 1;', 'app.T3RightGrid.Layout.Column = 2;'});

    [t3KpiG, S] = K.mkGrid(S, t3RG, 'T3KpiGrid', 'T3RightGrid', {'1x'}, {'1.10x', '1.35x', '0.95x'}, [0 0 0 0], 0, 8, C.canvas);
    t3KpiG.Layout.Row = 1; t3KpiG.Layout.Column = 1;
    S = K.appendCode(S, t3KpiG, {'app.T3KpiGrid.Layout.Row = 1;', 'app.T3KpiGrid.Layout.Column = 1;'});
    S = K.mkKpiCard(S, t3KpiG, 'T3KpiPred', 'T3KpiGrid', 1, 1, 'Giá trị dự đoán ŷ(x)', '—', C);
    S = K.mkKpiCard(S, t3KpiG, 'T3KpiR2',   'T3KpiGrid', 1, 2, 'R² gốc / R² hiệu chỉnh', '—', C);
    S = K.mkKpiCard(S, t3KpiG, 'T3KpiRmse', 'T3KpiGrid', 1, 3, 'Sai số RMSE', '—', C);

    S = K.mkStatusExportBar(S, t3RG, 'T3', 'T3RightGrid', 2, 1, ...
        'Nhấn "Hồi quy & Dự đoán" (Ctrl+Enter) hoặc "So sánh & Xếp hạng 6 mô hình".', C);

    [t3AxP, S] = K.mkPanel(S, t3RG, 'T3AxesPanel', 'T3RightGrid', 3, 1, '', C.white, 'line', C.border);
    [t3AxG, S] = K.mkGrid(S, t3AxP, 'T3AxesGrid', 'T3AxesPanel', {'1x'}, {'1x'}, [4 4 4 4], 0, 0, C.white);
    [~, S] = K.mkAxes(S, t3AxG, 'T3Axes', 'T3AxesGrid', 1, 1, 'Đồ thị hồi quy thực nghiệm và điểm dự đoán', 'x', 'y');

    [~, S] = K.mkTable(S, t3RG, 'T3Table', 'T3RightGrid', 4, 1, ...
        {'Hạng', 'Mô hình', 'Phương trình', 'R² gốc', 'R² hiệu chỉnh', 'R² tuyến tính', 'RMSE'}, ...
        {42, 118, '1x', 62, 74, 78, 62});
end
