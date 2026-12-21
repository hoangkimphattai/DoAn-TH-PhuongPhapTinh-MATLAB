function S = build_tab5_tichphan(S, tg, C, K)
% BUILD_TAB5_TICHPHAN Dung giao dien Tab 5: Tich phan so.

    [tab5, S] = K.mkTab(S, tg, 'Tab5TichPhan', 'TabGroup', '5. Tích phân', C.canvas);
    [t5G, S]  = K.mkGrid(S, tab5, 'T5Grid', 'Tab5TichPhan', {'1x'}, {355, '1x'}, [10 10 10 10], 10, 10, C.canvas);

    [t5InP, S] = K.mkPanel(S, t5G, 'T5InputPanel', 'T5Grid', 1, 1, 'Thiết lập tính tích phân xác định', C.white, 'line', C.cobalt);
    [t5InG, S] = K.mkGrid(S, t5InP, 'T5InputGrid', 'T5InputPanel', ...
        {28, 28, 44, 44, 28, 28, 28, 28, 34, 34, 30, '1x'}, {112, '1x'}, [10 10 10 10], 6, 8, C.white);

    [~, S] = K.mkLabel(S, t5InG, 'T5ModeLbl', 'T5InputGrid', 1, 1, 'Chế độ nhập:', 11, 'bold', C.textDark, 'left');
    [~, S] = K.mkDropDown(S, t5InG, 'T5ModeDD', 'T5InputGrid', 1, 2, ...
        {'Hàm số f(x)', 'Dữ liệu (x, y)'}, 'Hàm số f(x)', 'T5ModeChanged');

    [~, S] = K.mkLabel(S, t5InG, 'T5FxLbl', 'T5InputGrid', 2, 1, 'Hàm số f(x):', 11, 'bold', C.textDark, 'left');
    [~, S] = K.mkTextEdit(S, t5InG, 'T5FxEdit', 'T5InputGrid', 2, 2, 'x^3 * sin(x)', 'Consolas', 11);

    [~, S] = K.mkLabel(S, t5InG, 'T5XLbl', 'T5InputGrid', 3, 1, 'Mảng x:', 11, 'bold', C.textDark, 'left');
    [~, S] = K.mkTextArea(S, t5InG, 'T5XEdit', 'T5InputGrid', 3, 2, {'0, 0.25, 0.5, 0.75, 1.0, 1.25, 1.5'}, true, 'Consolas', 10, C.white, 'T5XChanged');

    [~, S] = K.mkLabel(S, t5InG, 'T5YLbl', 'T5InputGrid', 4, 1, 'Mảng y:', 11, 'bold', C.textDark, 'left');
    [~, S] = K.mkTextArea(S, t5InG, 'T5YEdit', 'T5InputGrid', 4, 2, {'0, 0.00386, 0.05993, 0.28759, 0.84147, 1.85348, 3.36654'}, true, 'Consolas', 10, C.white);

    [~, S] = K.mkLabel(S, t5InG, 'T5ALbl', 'T5InputGrid', 5, 1, 'Cận dưới a:', 11, 'bold', C.textDark, 'left');
    [~, S] = K.mkNumEdit(S, t5InG, 'T5AEdit', 'T5InputGrid', 5, 2, 0, '%.8g');

    [~, S] = K.mkLabel(S, t5InG, 'T5BLbl', 'T5InputGrid', 6, 1, 'Cận trên b:', 11, 'bold', C.textDark, 'left');
    [~, S] = K.mkNumEdit(S, t5InG, 'T5BEdit', 'T5InputGrid', 6, 2, 1, '%.8g');

    [~, S] = K.mkLabel(S, t5InG, 'T5NLbl', 'T5InputGrid', 7, 1, 'Số đoạn chia N:', 11, 'bold', C.textDark, 'left');
    [t5N, S] = K.mkNumEdit(S, t5InG, 'T5NEdit', 'T5InputGrid', 7, 2, 12, '%.0f');
    t5N.Limits = [1 1000000]; t5N.RoundFractionalValues = 'on';
    S = K.appendCode(S, t5N, {'app.T5NEdit.Limits = [1 1000000];', 'app.T5NEdit.RoundFractionalValues = ''on'';'});

    [~, S] = K.mkLabel(S, t5InG, 'T5MethodLbl', 'T5InputGrid', 8, 1, 'Phương pháp:', 11, 'bold', C.textDark, 'left');
    [~, S] = K.mkDropDown(S, t5InG, 'T5MethodDD', 'T5InputGrid', 8, 2, ...
        {'Hình thang', 'Simpson 1/3', 'Simpson 3/8', 'Simpson hỗn hợp (1/3 + 3/8)'}, 'Simpson 1/3', '');

    [~, S] = K.mkButton(S, t5InG, 'T5CalcBtn', 'T5InputGrid', 9, [1 2], 'Tính tích phân xác định I', C.primary, C.white, 'bold', 'T5CalcPushed');
    [~, S] = K.mkButton(S, t5InG, 'T5CompareBtn', 'T5InputGrid', 10, [1 2], 'So sánh tất cả các phương pháp', C.secBg, C.secFg, 'bold', 'T5ComparePushed');
    [~, S] = K.mkButton(S, t5InG, 'T5SampleBtn', 'T5InputGrid', 11, 1, 'Ví dụ mẫu', C.neuBg, C.textDark, 'normal', 'T5SamplePushed');
    [~, S] = K.mkButton(S, t5InG, 'T5ClearBtn', 'T5InputGrid', 11, 2, 'Xóa kết quả', C.neuBg, C.textDark, 'normal', 'T5ClearPushed');

    [~, S] = K.mkWrapLabel(S, t5InG, 'T5HintLbl', 'T5InputGrid', 12, [1 2], ...
        'Quy tắc: Simpson 1/3 yêu cầu N chẵn · Simpson 3/8 yêu cầu N ⋮ 3 · Simpson hỗn hợp dùng cho mọi N ≥ 3.', ...
        9.5, C.textMuted);

    [t5RG, S] = K.mkGrid(S, t5G, 'T5RightGrid', 'T5Grid', {72, 38, '1.22x', '0.92x'}, {'1x'}, [0 0 0 0], 8, 8, C.canvas);
    t5RG.Layout.Row = 1; t5RG.Layout.Column = 2;
    S = K.appendCode(S, t5RG, {'app.T5RightGrid.Layout.Row = 1;', 'app.T5RightGrid.Layout.Column = 2;'});

    [t5KpiG, S] = K.mkGrid(S, t5RG, 'T5KpiGrid', 'T5RightGrid', {'1x'}, {'1.15x', '1.15x', '1.25x'}, [0 0 0 0], 0, 8, C.canvas);
    t5KpiG.Layout.Row = 1; t5KpiG.Layout.Column = 1;
    S = K.appendCode(S, t5KpiG, {'app.T5KpiGrid.Layout.Row = 1;', 'app.T5KpiGrid.Layout.Column = 1;'});
    S = K.mkKpiCard(S, t5KpiG, 'T5KpiVal',   'T5KpiGrid', 1, 1, 'Giá trị tích phân I', '—', C);
    S = K.mkKpiCard(S, t5KpiG, 'T5KpiExact', 'T5KpiGrid', 1, 2, 'Tham chiếu integral()', '—', C);
    S = K.mkKpiCard(S, t5KpiG, 'T5KpiErr',   'T5KpiGrid', 1, 3, 'Sai số tuyệt đối & %', '—', C);

    [~, S] = K.mkWrapLabel(S, t5RG, 'T5NoteLbl', 'T5RightGrid', 2, 1, ...
        'Đồ thị tô bóng miền diện tích tích phân và hiển thị lưới chia N đoạn.', 10, C.textMuted);

    [t5AxP, S] = K.mkPanel(S, t5RG, 'T5AxesPanel', 'T5RightGrid', 3, 1, '', C.white, 'line', C.border);
    [t5AxG, S] = K.mkGrid(S, t5AxP, 'T5AxesGrid', 'T5AxesPanel', {'1x'}, {'1x'}, [4 4 4 4], 0, 0, C.white);
    [~, S] = K.mkAxes(S, t5AxG, 'T5Axes', 'T5AxesGrid', 1, 1, 'Miền diện tích tích phân xác định', 'x', 'f(x)');

    [~, S] = K.mkTable(S, t5RG, 'T5Table', 'T5RightGrid', 4, 1, ...
        {'Phương pháp', 'Giá trị I', 'Sai số', 'Sai số (%)', 'Ghi chú'}, {145, 92, 82, 72, '1x'});
end
