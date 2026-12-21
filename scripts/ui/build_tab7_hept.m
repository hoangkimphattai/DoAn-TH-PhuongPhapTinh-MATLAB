function S = build_tab7_hept(S, tg, C, K)
% BUILD_TAB7_HEPT Dung giao dien Tab 7: He phuong trinh tuyen tinh Ax = b (Chuong 9).

    [tab7, S] = K.mkTab(S, tg, 'Tab7HePT', 'TabGroup', '7. Hệ PT (Ax=b)', C.canvas);
    [t7G, S]  = K.mkGrid(S, tab7, 'T7Grid', 'Tab7HePT', {'1x'}, {365, '1x'}, [10 10 10 10], 10, 10, C.canvas);

    [t7InP, S] = K.mkPanel(S, t7G, 'T7InputPanel', 'T7Grid', 1, 1, 'Hệ phương trình tuyến tính Ax = b', C.white, 'line', C.cobalt);
    [t7InG, S] = K.mkGrid(S, t7InP, 'T7InputGrid', 'T7InputPanel', ...
        {25, 96, 26, 25, 25, 25, 25, 25, 30, 28, 26, '1x'}, {108, '1x'}, [10 8 10 8], 5, 8, C.white);

    [~, S] = K.mkLabel(S, t7InG, 'T7PresetLbl', 'T7InputGrid', 1, 1, 'Ví dụ mẫu:', 10.5, 'bold', C.textDark, 'left');
    [t7Pre, S] = K.mkDropDown(S, t7InG, 'T7PresetDD', 'T7InputGrid', 1, 2, { ...
        'Chéo trội 3×3 (nghiệm [1; 2; -1])', ...
        'Mạch điện ĐTVT 4 nút (KCL)', ...
        'Không chéo trội: Jacobi phân kỳ, GS hội tụ', ...
        'Vô số nghiệm (RREF tham số hóa)', ...
        'Ma trận Hilbert 4×4 (điều kiện xấu)', ...
        'Hệ vô nghiệm (rank(A) < rank([A|b]))'}, ...
        'Chéo trội 3×3 (nghiệm [1; 2; -1])', 'T7PresetChanged');
    S = K.setTooltip(S, t7Pre, 'Chọn nhanh 6 hệ phương trình mẫu (chéo trội, mạch KCL, không chéo trội, RREF, Hilbert, vô nghiệm)');

    [~, S] = K.mkLabel(S, t7InG, 'T7MatALbl', 'T7InputGrid', 2, 1, 'Ma trận A:', 10.5, 'bold', C.textDark, 'left');
    [t7MatA, S] = K.mkTextArea(S, t7InG, 'T7MatrixAEdit', 'T7InputGrid', 2, 2, ...
        {'4, -1, 0', '-1, 4, -1', '0, -1, 4'}, true, 'Consolas', 10, C.white);
    S = K.setTooltip(S, t7MatA, 'Mỗi dòng là một hàng của ma trận A (hỗ trợ phân số 1/3, sqrt(2), phân cách dấu phẩy hoặc khoảng trắng)');

    [~, S] = K.mkLabel(S, t7InG, 'T7VecBLbl', 'T7InputGrid', 3, 1, 'Vector b:', 10.5, 'bold', C.textDark, 'left');
    [t7VecB, S] = K.mkTextEdit(S, t7InG, 'T7VecBEdit', 'T7InputGrid', 3, 2, '2, 8, -6', 'Consolas', 10);
    S = K.setTooltip(S, t7VecB, 'Vector vế phải b có đúng m phần tử bằng số hàng của A (hỗ trợ phân số 25/12, biểu thức số học)');

    [~, S] = K.mkLabel(S, t7InG, 'T7X0Lbl', 'T7InputGrid', 4, 1, 'Nghiệm đầu x⁽⁰⁾:', 10.5, 'bold', C.textDark, 'left');
    [t7X0, S] = K.mkTextEdit(S, t7InG, 'T7X0Edit', 'T7InputGrid', 4, 2, '0, 0, 0', 'Consolas', 10);
    S = K.setTooltip(S, t7X0, 'Vector khởi tạo cho Jacobi và Gauss-Seidel (để trống mặc định vector 0)');

    [~, S] = K.mkLabel(S, t7InG, 'T7TolLbl', 'T7InputGrid', 5, 1, 'Sai số ε:', 10.5, 'bold', C.textDark, 'left');
    [t7Tol, S] = K.mkNumEdit(S, t7InG, 'T7TolEdit', 'T7InputGrid', 5, 2, 1e-6, '%.6g');
    t7Tol.Limits = [1e-12 Inf];
    S = K.appendCode(S, t7Tol, {'app.T7TolEdit.Limits = [1e-12 Inf];'});
    S = K.setTooltip(S, t7Tol, 'Ngưỡng dừng chuẩn vô cùng ||x^(k) - x^(k-1)||_inf cho phương pháp lặp');

    [~, S] = K.mkLabel(S, t7InG, 'T7MaxIterLbl', 'T7InputGrid', 6, 1, 'Số lặp tối đa:', 10.5, 'bold', C.textDark, 'left');
    [t7Max, S] = K.mkNumEdit(S, t7InG, 'T7MaxIterEdit', 'T7InputGrid', 6, 2, 200, '%.0f');
    t7Max.Limits = [1 10000]; t7Max.RoundFractionalValues = 'on';
    S = K.appendCode(S, t7Max, {'app.T7MaxIterEdit.Limits = [1 10000];', 'app.T7MaxIterEdit.RoundFractionalValues = ''on'';'});
    S = K.setTooltip(S, t7Max, 'Số bước lặp tối đa cho Jacobi và Gauss-Seidel (1 đến 10000)');

    [~, S] = K.mkLabel(S, t7InG, 'T7MethodLbl', 'T7InputGrid', 7, 1, 'Phương pháp:', 10.5, 'bold', C.textDark, 'left');
    [t7Met, S] = K.mkDropDown(S, t7InG, 'T7MethodDD', 'T7InputGrid', 7, 2, { ...
        'Khử Gauss (chọn trụ)', ...
        'Gauss-Jordan (RREF)', ...
        'Phân tích LU (PA = LU)', ...
        'Lặp Jacobi', ...
        'Lặp Gauss-Seidel'}, ...
        'Khử Gauss (chọn trụ)', 'T7MethodChanged');
    S = K.setTooltip(S, t7Met, 'Gồm 3 phương pháp trực tiếp (Gauss, Gauss-Jordan RREF, LU) và 2 phương pháp lặp (Jacobi, Gauss-Seidel)');

    [~, S] = K.mkLabel(S, t7InG, 'T7PlotModeLbl', 'T7InputGrid', 8, 1, 'Kiểu đồ thị:', 10.5, 'bold', C.textDark, 'left');
    [t7Pm, S] = K.mkDropDown(S, t7InG, 'T7PlotModeDD', 'T7InputGrid', 8, 2, ...
        {'Biểu đồ nghiệm x_i', 'Hội tụ log10‖Δx_k‖∞'}, 'Biểu đồ nghiệm x_i', 'T7PlotModeChanged');
    S = K.setTooltip(S, t7Pm, 'Chuyển giữa biểu đồ cột nghiệm x_i và đường cong hội tụ sai số lặp log10||Δx_k||_inf');

    [t7Solve, S] = K.mkButton(S, t7InG, 'T7SolveBtn', 'T7InputGrid', 9, [1 2], 'Giải hệ Ax = b (Ctrl+Enter)', C.primary, C.white, 'bold', 'T7SolvePushed');
    S = K.setTooltip(S, t7Solve, 'Giải hệ Ax = b bằng phương pháp đang chọn (phím tắt Ctrl+Enter)');
    [t7Cmp, S] = K.mkButton(S, t7InG, 'T7CompareBtn', 'T7InputGrid', 10, [1 2], 'So sánh cả 5 phương pháp', C.secBg, C.secFg, 'bold', 'T7ComparePushed');
    S = K.setTooltip(S, t7Cmp, 'Chạy độc lập cả 5 phương pháp, đối chiếu chuẩn dư, bán kính phổ ρ(B) và tốc độ hội tụ');

    [t7ToolG, S] = K.mkGrid(S, t7InG, 'T7ToolGrid', 'T7InputGrid', {'1x'}, {'1x', '1x'}, [0 0 0 0], 0, 8, C.white);
    t7ToolG.Layout.Row = 11; t7ToolG.Layout.Column = [1 2];
    S = K.appendCode(S, t7ToolG, {'app.T7ToolGrid.Layout.Row = 11;', 'app.T7ToolGrid.Layout.Column = [1 2];'});
    [t7Imp, S] = K.mkButton(S, t7ToolG, 'T7ImportCsvBtn', 'T7ToolGrid', 1, 1, 'Nhập CSV [A|b]', C.neuBg, C.textDark, 'normal', 'T7ImportCsvPushed');
    S = K.setTooltip(S, t7Imp, 'Đọc ma trận mở rộng [A | b] từ tệp .csv, .txt hoặc .tsv (tự nhận dấu , hoặc ; Excel VN)');
    [t7Clr, S] = K.mkButton(S, t7ToolG, 'T7ClearBtn', 'T7ToolGrid', 1, 2, 'Xóa kết quả', C.neuBg, C.textDark, 'normal', 'T7ClearPushed');
    S = K.setTooltip(S, t7Clr, 'Xóa kết quả, đồ thị và bảng của Tab 7');

    [~, S] = K.mkWrapLabel(S, t7InG, 'T7HintLbl', 'T7InputGrid', 12, [1 2], ...
        ['Nhập A theo từng dòng (hỗ trợ 1/3, sqrt(2)). Gauss-Jordan (RREF) hỗ trợ cả hệ chữ nhật m×n, hệ vô nghiệm và tham số hóa vô số nghiệm.' newline ...
         'Mẹo: dùng "So sánh cả 5 phương pháp" rồi chuyển sang "Hội tụ log10‖Δx_k‖∞" để so Jacobi với Gauss-Seidel.'], ...
        9.0, C.textMuted);

    [t7RG, S] = K.mkGrid(S, t7G, 'T7RightGrid', 'T7Grid', {68, 38, '1.22x', '0.90x'}, {'1x'}, [0 0 0 0], 8, 8, C.canvas);
    t7RG.Layout.Row = 1; t7RG.Layout.Column = 2;
    S = K.appendCode(S, t7RG, {'app.T7RightGrid.Layout.Row = 1;', 'app.T7RightGrid.Layout.Column = 2;'});

    [t7KpiG, S] = K.mkGrid(S, t7RG, 'T7KpiGrid', 'T7RightGrid', {'1x'}, {'1.25x', '1.00x', '1.15x'}, [0 0 0 0], 0, 8, C.canvas);
    t7KpiG.Layout.Row = 1; t7KpiG.Layout.Column = 1;
    S = K.appendCode(S, t7KpiG, {'app.T7KpiGrid.Layout.Row = 1;', 'app.T7KpiGrid.Layout.Column = 1;'});
    S = K.mkKpiCard(S, t7KpiG, 'T7KpiStatus', 'T7KpiGrid', 1, 1, 'Trạng thái / Hạng / Số bước', '—', C);
    S = K.mkKpiCard(S, t7KpiG, 'T7KpiRes',    'T7KpiGrid', 1, 2, 'Chuẩn dư ‖Ax − b‖∞', '—', C);
    S = K.mkKpiCard(S, t7KpiG, 'T7KpiCond',   'T7KpiGrid', 1, 3, 'cond₂(A) hoặc ρ(B)', '—', C);

    S = K.mkStatusExportBar(S, t7RG, 'T7', 'T7RightGrid', 2, 1, ...
        'Nhấn "Giải hệ Ax = b" (Ctrl+Enter) hoặc "So sánh cả 5 phương pháp" để bắt đầu.', C);

    [t7AxP, S] = K.mkPanel(S, t7RG, 'T7AxesPanel', 'T7RightGrid', 3, 1, '', C.white, 'line', C.border);
    [t7AxG, S] = K.mkGrid(S, t7AxP, 'T7AxesGrid', 'T7AxesPanel', {'1x'}, {'1x'}, [4 4 4 4], 0, 0, C.white);
    [~, S] = K.mkAxes(S, t7AxG, 'T7Axes', 'T7AxesGrid', 1, 1, 'Biểu đồ nghiệm x_i của hệ Ax = b', 'Chỉ số ẩn i', 'Giá trị x_i');

    [~, S] = K.mkTable(S, t7RG, 'T7Table', 'T7RightGrid', 4, 1, ...
        {'Ẩn x_i', 'Giá trị nghiệm', 'Vế phải b_i', 'Sai số dư (Ax − b)_i'}, {84, '1x', '1x', '1x'});
end
