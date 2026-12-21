function S = build_tab3_hoiquy(S, tg, C, K)
% BUILD_TAB3_HOIQUY Dung giao dien Tab 3: Hoi quy thuc nghiem.

    [tab3, S] = K.mkTab(S, tg, 'Tab3HoiQuy', 'TabGroup', '3. Hồi quy', C.canvas);
    [t3G, S]  = K.mkGrid(S, tab3, 'T3Grid', 'Tab3HoiQuy', {'1x'}, {355, '1x'}, [10 10 10 10], 10, 10, C.canvas);

    [t3InP, S] = K.mkPanel(S, t3G, 'T3InputPanel', 'T3Grid', 1, 1, 'Dữ liệu thực nghiệm & Mô hình hồi quy', C.white, 'line', C.cobalt);
    [t3InG, S] = K.mkGrid(S, t3InP, 'T3InputGrid', 'T3InputPanel', ...
        {50, 50, 28, 28, 34, 34, 30, 20, 74, '1x'}, {106, '1x'}, [10 10 10 10], 7, 8, C.white);

    [~, S] = K.mkLabel(S, t3InG, 'T3XLbl', 'T3InputGrid', 1, 1, 'Mảng x:', 11, 'bold', C.textDark, 'left');
    [~, S] = K.mkTextArea(S, t3InG, 'T3XEdit', 'T3InputGrid', 1, 2, {'2.5, 3.5, 5, 6, 7.5, 10, 12.5, 15, 17.5, 20'}, true, 'Consolas', 10.5, C.white);

    [~, S] = K.mkLabel(S, t3InG, 'T3YLbl', 'T3InputGrid', 2, 1, 'Mảng y:', 11, 'bold', C.textDark, 'left');
    [~, S] = K.mkTextArea(S, t3InG, 'T3YEdit', 'T3InputGrid', 2, 2, {'13, 11, 8.5, 8.2, 7, 6.2, 5.2, 4.8, 4.6, 4.3'}, true, 'Consolas', 10.5, C.white);

    [~, S] = K.mkLabel(S, t3InG, 'T3XqLbl', 'T3InputGrid', 3, 1, 'Dự đoán tại x:', 11, 'bold', C.textDark, 'left');
    [~, S] = K.mkNumEdit(S, t3InG, 'T3XqEdit', 'T3InputGrid', 3, 2, 9, '%.8g');

    [~, S] = K.mkLabel(S, t3InG, 'T3MethodLbl', 'T3InputGrid', 4, 1, 'Mô hình:', 11, 'bold', C.textDark, 'left');
    [~, S] = K.mkDropDown(S, t3InG, 'T3MethodDD', 'T3InputGrid', 4, 2, ...
        {'Tuyến tính (y = a₀ + a₁x)', 'Hàm mũ (y = a·x^b)', 'Hàm mũ e (y = a·e^(bx))', ...
         'Logarit (y = a + b·ln(x))', 'Bão hòa (y = ax/(b+x))'}, 'Hàm mũ (y = a·x^b)', '');

    [~, S] = K.mkButton(S, t3InG, 'T3CalcBtn', 'T3InputGrid', 5, [1 2], 'Hồi quy & Dự đoán', C.primary, C.white, 'bold', 'T3CalcPushed');
    [~, S] = K.mkButton(S, t3InG, 'T3CompareBtn', 'T3InputGrid', 6, [1 2], 'So sánh & Xếp hạng 5 mô hình', C.secBg, C.secFg, 'bold', 'T3ComparePushed');
    [~, S] = K.mkButton(S, t3InG, 'T3SampleBtn', 'T3InputGrid', 7, 1, 'Ví dụ mẫu', C.neuBg, C.textDark, 'normal', 'T3SamplePushed');
    [~, S] = K.mkButton(S, t3InG, 'T3ClearBtn', 'T3InputGrid', 7, 2, 'Xóa kết quả', C.neuBg, C.textDark, 'normal', 'T3ClearPushed');

    [~, S] = K.mkLabel(S, t3InG, 'T3EqTitleLbl', 'T3InputGrid', 8, [1 2], 'Phương trình hồi quy:', 10.5, 'bold', C.cobalt, 'left');
    [~, S] = K.mkTextArea(S, t3InG, 'T3EqArea', 'T3InputGrid', 9, [1 2], {'Chưa chạy mô hình hồi quy.'}, false, 'Consolas', 10.5, C.neuBg);

    [~, S] = K.mkWrapLabel(S, t3InG, 'T3HintLbl', 'T3InputGrid', 10, [1 2], ...
        'Lưu ý miền xác định: Hàm mũ (x>0, y>0); Mũ e (y>0); Logarit (x>0); Bão hòa (x≠0, y≠0). So sánh xếp hạng theo R² gốc.', ...
        9.5, C.textMuted);

    [t3RG, S] = K.mkGrid(S, t3G, 'T3RightGrid', 'T3Grid', {72, 38, '1.22x', '0.92x'}, {'1x'}, [0 0 0 0], 8, 8, C.canvas);
    t3RG.Layout.Row = 1; t3RG.Layout.Column = 2;
    S = K.appendCode(S, t3RG, {'app.T3RightGrid.Layout.Row = 1;', 'app.T3RightGrid.Layout.Column = 2;'});

    [t3KpiG, S] = K.mkGrid(S, t3RG, 'T3KpiGrid', 'T3RightGrid', {'1x'}, {'1.15x', '1.30x', '0.95x'}, [0 0 0 0], 0, 8, C.canvas);
    t3KpiG.Layout.Row = 1; t3KpiG.Layout.Column = 1;
    S = K.appendCode(S, t3KpiG, {'app.T3KpiGrid.Layout.Row = 1;', 'app.T3KpiGrid.Layout.Column = 1;'});
    S = K.mkKpiCard(S, t3KpiG, 'T3KpiPred', 'T3KpiGrid', 1, 1, 'Giá trị dự đoán ŷ(x)', '—', C);
    S = K.mkKpiCard(S, t3KpiG, 'T3KpiR2',   'T3KpiGrid', 1, 2, 'Hệ số R² (gốc / tuyến tính)', '—', C);
    S = K.mkKpiCard(S, t3KpiG, 'T3KpiRmse', 'T3KpiGrid', 1, 3, 'Sai số RMSE', '—', C);

    [~, S] = K.mkWrapLabel(S, t3RG, 'T3NoteLbl', 'T3RightGrid', 2, 1, ...
        'Nhấn "Hồi quy & Dự đoán" cho 1 mô hình hoặc "So sánh & Xếp hạng 5 mô hình".', 10, C.textMuted);

    [t3AxP, S] = K.mkPanel(S, t3RG, 'T3AxesPanel', 'T3RightGrid', 3, 1, '', C.white, 'line', C.border);
    [t3AxG, S] = K.mkGrid(S, t3AxP, 'T3AxesGrid', 'T3AxesPanel', {'1x'}, {'1x'}, [4 4 4 4], 0, 0, C.white);
    [~, S] = K.mkAxes(S, t3AxG, 'T3Axes', 'T3AxesGrid', 1, 1, 'Đồ thị hồi quy thực nghiệm và điểm dự đoán', 'x', 'y');

    [~, S] = K.mkTable(S, t3RG, 'T3Table', 'T3RightGrid', 4, 1, ...
        {'Hạng', 'Mô hình', 'Phương trình', 'R² gốc', 'R² tuyến tính', 'RMSE'}, {44, 128, '1x', 68, 96, 68});
end
