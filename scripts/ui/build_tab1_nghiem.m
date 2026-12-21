function S = build_tab1_nghiem(S, tg, C, K)
% BUILD_TAB1_NGHIEM Dung giao dien Tab 1: Tim nghiem phuong trinh f(x) = 0.

    [tab1, S] = K.mkTab(S, tg, 'Tab1Nghiem', 'TabGroup', '1. Tìm nghiệm', C.canvas);
    [t1G, S]  = K.mkGrid(S, tab1, 'T1Grid', 'Tab1Nghiem', {'1x'}, {355, '1x'}, [10 10 10 10], 10, 10, C.canvas);

    [t1InP, S] = K.mkPanel(S, t1G, 'T1InputPanel', 'T1Grid', 1, 1, 'Thông số phương trình f(x) = 0', C.white, 'line', C.cobalt);
    [t1InG, S] = K.mkGrid(S, t1InP, 'T1InputGrid', 'T1InputPanel', ...
        {28, 28, 28, 28, 28, 24, 28, 34, 34, 30, '1x'}, {112, '1x'}, [10 10 10 10], 7, 8, C.white);

    [~, S] = K.mkLabel(S, t1InG, 'T1FxLbl', 'T1InputGrid', 1, 1, 'Hàm số f(x):', 11, 'bold', C.textDark, 'left');
    [~, S] = K.mkTextEdit(S, t1InG, 'T1FxEdit', 'T1InputGrid', 1, 2, 'x - sin(x) - 0.25', 'Consolas', 11);

    [~, S] = K.mkLabel(S, t1InG, 'T1ALbl', 'T1InputGrid', 2, 1, 'Cận trái a:', 11, 'bold', C.textDark, 'left');
    [~, S] = K.mkNumEdit(S, t1InG, 'T1AEdit', 'T1InputGrid', 2, 2, -1, '%.8g');

    [~, S] = K.mkLabel(S, t1InG, 'T1BLbl', 'T1InputGrid', 3, 1, 'Cận phải b:', 11, 'bold', C.textDark, 'left');
    [~, S] = K.mkNumEdit(S, t1InG, 'T1BEdit', 'T1InputGrid', 3, 2, 2, '%.8g');

    [~, S] = K.mkLabel(S, t1InG, 'T1EpsLbl', 'T1InputGrid', 4, 1, 'Sai số ε:', 11, 'bold', C.textDark, 'left');
    [t1Eps, S] = K.mkNumEdit(S, t1InG, 'T1EpsEdit', 'T1InputGrid', 4, 2, 5e-5, '%.6g');
    t1Eps.Limits = [1e-12 Inf];
    S = K.appendCode(S, t1Eps, {'app.T1EpsEdit.Limits = [1e-12 Inf];'});

    [~, S] = K.mkLabel(S, t1InG, 'T1MethodLbl', 'T1InputGrid', 5, 1, 'Phương pháp:', 11, 'bold', C.textDark, 'left');
    [~, S] = K.mkDropDown(S, t1InG, 'T1MethodDD', 'T1InputGrid', 5, 2, ...
        {'Chia đôi', 'Lặp đơn', 'Tiếp tuyến (Newton)', 'Dây cung'}, 'Chia đôi', 'T1MethodChanged');

    [~, S] = K.mkCheckBox(S, t1InG, 'T1AutoPhiCB', 'T1InputGrid', 6, [1 2], ...
        'Tự động tạo φ(x) = x - λ·f(x) (cho Lặp đơn)', true, 'T1AutoPhiChanged');

    [~, S] = K.mkLabel(S, t1InG, 'T1PhiLbl', 'T1InputGrid', 7, 1, 'Hàm lặp φ(x):', 11, 'bold', C.textDark, 'left');
    [~, S] = K.mkTextEdit(S, t1InG, 'T1PhiEdit', 'T1InputGrid', 7, 2, 'sin(x) + 0.25', 'Consolas', 11);

    [~, S] = K.mkButton(S, t1InG, 'T1CalcBtn', 'T1InputGrid', 8, [1 2], 'Tìm nghiệm', C.primary, C.white, 'bold', 'T1CalcPushed');
    [~, S] = K.mkButton(S, t1InG, 'T1CompareBtn', 'T1InputGrid', 9, [1 2], 'So sánh cả 4 phương pháp', C.secBg, C.secFg, 'bold', 'T1ComparePushed');
    [~, S] = K.mkButton(S, t1InG, 'T1SampleBtn', 'T1InputGrid', 10, 1, 'Ví dụ mẫu', C.neuBg, C.textDark, 'normal', 'T1SamplePushed');
    [~, S] = K.mkButton(S, t1InG, 'T1ClearBtn', 'T1InputGrid', 10, 2, 'Xóa kết quả', C.neuBg, C.textDark, 'normal', 'T1ClearPushed');

    [~, S] = K.mkWrapLabel(S, t1InG, 'T1HintLbl', 'T1InputGrid', 11, [1 2], ...
        ['Gợi ý cú pháp: hỗ trợ sin, cos, tan, ln, lg, sqrt, e^x, pi, 2x^2, 3sin(x).' newline ...
         'Tiếp tuyến tự kiểm tra điều kiện Fourier f(x₀)·f''''(x₀) > 0 và tự thu hẹp khoảng khi gặp điểm uốn.'], ...
        9.5, C.textMuted);

    [t1RG, S] = K.mkGrid(S, t1G, 'T1RightGrid', 'T1Grid', {72, 38, '1.22x', '0.92x'}, {'1x'}, [0 0 0 0], 8, 8, C.canvas);
    t1RG.Layout.Row = 1; t1RG.Layout.Column = 2;
    S = K.appendCode(S, t1RG, {'app.T1RightGrid.Layout.Row = 1;', 'app.T1RightGrid.Layout.Column = 2;'});

    [t1KpiG, S] = K.mkGrid(S, t1RG, 'T1KpiGrid', 'T1RightGrid', {'1x'}, {'1.15x', '0.95x', '1.25x'}, [0 0 0 0], 0, 8, C.canvas);
    t1KpiG.Layout.Row = 1; t1KpiG.Layout.Column = 1;
    S = K.appendCode(S, t1KpiG, {'app.T1KpiGrid.Layout.Row = 1;', 'app.T1KpiGrid.Layout.Column = 1;'});
    S = K.mkKpiCard(S, t1KpiG, 'T1KpiRoot', 'T1KpiGrid', 1, 1, 'Nghiệm gần đúng x*', '—', C);
    S = K.mkKpiCard(S, t1KpiG, 'T1KpiIter', 'T1KpiGrid', 1, 2, 'Số bước lặp n', '—', C);
    S = K.mkKpiCard(S, t1KpiG, 'T1KpiErr',  'T1KpiGrid', 1, 3, '|f(x*)|  &  Sai số bước cuối', '—', C);

    [~, S] = K.mkWrapLabel(S, t1RG, 'T1NoteLbl', 'T1RightGrid', 2, 1, ...
        'Nhấn "Tìm nghiệm" hoặc "So sánh cả 4 phương pháp" để bắt đầu tính toán.', 10, C.textMuted);

    [t1AxP, S] = K.mkPanel(S, t1RG, 'T1AxesPanel', 'T1RightGrid', 3, 1, '', C.white, 'line', C.border);
    [t1AxG, S] = K.mkGrid(S, t1AxP, 'T1AxesGrid', 'T1AxesPanel', {'1x'}, {'1x'}, [4 4 4 4], 0, 0, C.white);
    [~, S] = K.mkAxes(S, t1AxG, 'T1Axes', 'T1AxesGrid', 1, 1, 'Đồ thị hàm số f(x) và vị trí nghiệm', 'x', 'f(x)');

    [~, S] = K.mkTable(S, t1RG, 'T1Table', 'T1RightGrid', 4, 1, ...
        {'Bước k', 'a / x(k-1)', 'b / x_k', 'c / f(x_k)', 'Sai số'}, {64, '1x', '1x', '1x', '1x'});
end
