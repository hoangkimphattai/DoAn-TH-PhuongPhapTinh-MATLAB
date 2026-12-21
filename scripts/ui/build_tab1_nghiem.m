function S = build_tab1_nghiem(S, tg, C, K)
% BUILD_TAB1_NGHIEM Dung giao dien Tab 1: Tim nghiem phuong trinh f(x) = 0 (v0.2.0).

    [tab1, S] = K.mkTab(S, tg, 'Tab1Nghiem', 'TabGroup', '1. Tìm nghiệm', C.canvas);
    [t1G, S]  = K.mkGrid(S, tab1, 'T1Grid', 'Tab1Nghiem', {'1x'}, {365, '1x'}, [10 10 10 10], 10, 10, C.canvas);

    [t1InP, S] = K.mkPanel(S, t1G, 'T1InputPanel', 'T1Grid', 1, 1, 'Thông số phương trình f(x) = 0', C.white, 'line', C.cobalt);
    [t1InG, S] = K.mkGrid(S, t1InP, 'T1InputGrid', 'T1InputPanel', ...
        {26, 26, 26, 26, 26, 26, 22, 26, 26, 32, 30, 28, '1x'}, {112, '1x'}, [10 8 10 8], 6, 8, C.white);

    [~, S] = K.mkLabel(S, t1InG, 'T1PresetLbl', 'T1InputGrid', 1, 1, 'Ví dụ mẫu:', 10.5, 'bold', C.textDark, 'left');
    [t1Pre, S] = K.mkDropDown(S, t1InG, 'T1PresetDD', 'T1InputGrid', 1, 2, { ...
        'Lab3 2a: x - sin(x) - 0.25', ...
        'Lab3 2c (Fourier): x^2 - sin(pi*x)', ...
        'Siêu việt: e^x - 3*x', ...
        'Thử thách Illinois: x^10 - 1', ...
        'Dạng phương trình: x = cos(x)'}, ...
        'Lab3 2a: x - sin(x) - 0.25', 'T1PresetChanged');
    S = K.setTooltip(S, t1Pre, 'Chọn nhanh bài toán mẫu để nạp hàm f(x), khoảng [a, b] và sai số');

    [~, S] = K.mkLabel(S, t1InG, 'T1FxLbl', 'T1InputGrid', 2, 1, 'Hàm số f(x):', 10.5, 'bold', C.textDark, 'left');
    [t1Fx, S] = K.mkTextEdit(S, t1InG, 'T1FxEdit', 'T1InputGrid', 2, 2, 'x - sin(x) - 0.25', 'Consolas', 10.5);
    S = K.setTooltip(S, t1Fx, 'Hỗ trợ sin, cos, tan, ln, lg, sqrt, e^x, pi, nhân ẩn (2x^2) và dạng LHS = RHS');

    [~, S] = K.mkLabel(S, t1InG, 'T1ALbl', 'T1InputGrid', 3, 1, 'Cận trái a:', 10.5, 'bold', C.textDark, 'left');
    [~, S] = K.mkNumEdit(S, t1InG, 'T1AEdit', 'T1InputGrid', 3, 2, -1, '%.8g');

    [~, S] = K.mkLabel(S, t1InG, 'T1BLbl', 'T1InputGrid', 4, 1, 'Cận phải b:', 10.5, 'bold', C.textDark, 'left');
    [~, S] = K.mkNumEdit(S, t1InG, 'T1BEdit', 'T1InputGrid', 4, 2, 2, '%.8g');

    [~, S] = K.mkLabel(S, t1InG, 'T1EpsLbl', 'T1InputGrid', 5, 1, 'Sai số ε:', 10.5, 'bold', C.textDark, 'left');
    [t1Eps, S] = K.mkNumEdit(S, t1InG, 'T1EpsEdit', 'T1InputGrid', 5, 2, 5e-5, '%.6g');
    t1Eps.Limits = [1e-12 Inf];
    S = K.appendCode(S, t1Eps, {'app.T1EpsEdit.Limits = [1e-12 Inf];'});
    S = K.setTooltip(S, t1Eps, 'Ngưỡng dừng hội tụ (tối thiểu 1e-12)');

    [~, S] = K.mkLabel(S, t1InG, 'T1MethodLbl', 'T1InputGrid', 6, 1, 'Phương pháp:', 10.5, 'bold', C.textDark, 'left');
    [t1Met, S] = K.mkDropDown(S, t1InG, 'T1MethodDD', 'T1InputGrid', 6, 2, { ...
        'Chia đôi', 'Lặp đơn', 'Tiếp tuyến (Newton)', 'Dây cung', ...
        'Dây cung (Illinois)', 'Cát tuyến (Secant)'}, 'Chia đôi', 'T1MethodChanged');
    S = K.setTooltip(S, t1Met, 'Gồm 4 phương pháp cốt lõi và 2 phương pháp tăng tốc (Illinois, Cát tuyến)');

    [t1Cb, S] = K.mkCheckBox(S, t1InG, 'T1AutoPhiCB', 'T1InputGrid', 7, [1 2], ...
        'Tự động tạo φ(x) = x - λ·f(x) (cho Lặp đơn)', true, 'T1AutoPhiChanged');
    S = K.setTooltip(S, t1Cb, 'Tự chọn hệ số λ tối ưu theo đạo hàm trên [a, b] để thỏa điều kiện co |φ''(x)| < 1');

    [~, S] = K.mkLabel(S, t1InG, 'T1PhiLbl', 'T1InputGrid', 8, 1, 'Hàm lặp φ(x):', 10.5, 'bold', C.textDark, 'left');
    [t1Phi, S] = K.mkTextEdit(S, t1InG, 'T1PhiEdit', 'T1InputGrid', 8, 2, 'sin(x) + 0.25', 'Consolas', 10.5);
    S = K.setTooltip(S, t1Phi, 'Khi bật Tự động, ô này hiển thị công thức φ(x) thực tế vừa được sinh');

    [~, S] = K.mkLabel(S, t1InG, 'T1PlotModeLbl', 'T1InputGrid', 9, 1, 'Kiểu đồ thị:', 10.5, 'bold', C.textDark, 'left');
    [t1Pm, S] = K.mkDropDown(S, t1InG, 'T1PlotModeDD', 'T1InputGrid', 9, 2, ...
        {'Đồ thị f(x)', 'Hội tụ log10|e_k|'}, 'Đồ thị f(x)', 'T1PlotModeChanged');
    S = K.setTooltip(S, t1Pm, 'Chuyển đổi tức thì giữa đồ thị hàm số f(x) và đường cong hội tụ sai số log10|e_k|');

    [t1Calc, S] = K.mkButton(S, t1InG, 'T1CalcBtn', 'T1InputGrid', 10, [1 2], 'Tìm nghiệm (Ctrl+Enter)', C.primary, C.white, 'bold', 'T1CalcPushed');
    S = K.setTooltip(S, t1Calc, 'Chạy phương pháp tìm nghiệm đang chọn (phím tắt Ctrl+Enter)');
    [t1Cmp, S] = K.mkButton(S, t1InG, 'T1CompareBtn', 'T1InputGrid', 11, [1 2], 'So sánh cả 6 phương pháp', C.secBg, C.secFg, 'bold', 'T1ComparePushed');
    S = K.setTooltip(S, t1Cmp, 'Chạy song song cả 6 phương pháp và so sánh tốc độ hội tụ trên cùng [a, b]');
    [~, S] = K.mkButton(S, t1InG, 'T1ClearBtn', 'T1InputGrid', 12, [1 2], 'Xóa kết quả', C.neuBg, C.textDark, 'normal', 'T1ClearPushed');

    [~, S] = K.mkWrapLabel(S, t1InG, 'T1HintLbl', 'T1InputGrid', 13, [1 2], ...
        ['Cú pháp: sin, cos, tan, ln, lg, sqrt, e^x, pi, 2x^2, 3sin(x), hoặc LHS = RHS.' newline ...
         'Mẹo: dùng "So sánh cả 6 phương pháp" rồi chuyển sang "Hội tụ log10|e_k|" để quan sát tốc độ hội tụ bậc 1 / 1.62 / 2.'], ...
        9.2, C.textMuted);

    [t1RG, S] = K.mkGrid(S, t1G, 'T1RightGrid', 'T1Grid', {68, 38, '1.22x', '0.90x'}, {'1x'}, [0 0 0 0], 8, 8, C.canvas);
    t1RG.Layout.Row = 1; t1RG.Layout.Column = 2;
    S = K.appendCode(S, t1RG, {'app.T1RightGrid.Layout.Row = 1;', 'app.T1RightGrid.Layout.Column = 2;'});

    [t1KpiG, S] = K.mkGrid(S, t1RG, 'T1KpiGrid', 'T1RightGrid', {'1x'}, {'1.15x', '0.95x', '1.25x'}, [0 0 0 0], 0, 8, C.canvas);
    t1KpiG.Layout.Row = 1; t1KpiG.Layout.Column = 1;
    S = K.appendCode(S, t1KpiG, {'app.T1KpiGrid.Layout.Row = 1;', 'app.T1KpiGrid.Layout.Column = 1;'});
    S = K.mkKpiCard(S, t1KpiG, 'T1KpiRoot', 'T1KpiGrid', 1, 1, 'Nghiệm gần đúng x*', '—', C);
    S = K.mkKpiCard(S, t1KpiG, 'T1KpiIter', 'T1KpiGrid', 1, 2, 'Số bước lặp n', '—', C);
    S = K.mkKpiCard(S, t1KpiG, 'T1KpiErr',  'T1KpiGrid', 1, 3, '|f(x*)|  &  Sai số bước cuối', '—', C);

    S = K.mkStatusExportBar(S, t1RG, 'T1', 'T1RightGrid', 2, 1, ...
        'Nhấn "Tìm nghiệm" (Ctrl+Enter) hoặc "So sánh cả 6 phương pháp" để bắt đầu.', C);

    [t1AxP, S] = K.mkPanel(S, t1RG, 'T1AxesPanel', 'T1RightGrid', 3, 1, '', C.white, 'line', C.border);
    [t1AxG, S] = K.mkGrid(S, t1AxP, 'T1AxesGrid', 'T1AxesPanel', {'1x'}, {'1x'}, [4 4 4 4], 0, 0, C.white);
    [~, S] = K.mkAxes(S, t1AxG, 'T1Axes', 'T1AxesGrid', 1, 1, 'Đồ thị hàm số f(x) và vị trí nghiệm', 'x', 'f(x)');

    [~, S] = K.mkTable(S, t1RG, 'T1Table', 'T1RightGrid', 4, 1, ...
        {'Bước k', 'a / x(k-1)', 'b / x_k', 'c / f(x_k)', 'Sai số'}, {64, '1x', '1x', '1x', '1x'});
end
