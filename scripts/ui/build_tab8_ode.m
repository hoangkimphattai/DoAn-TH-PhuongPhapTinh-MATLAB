function S = build_tab8_ode(S, tg, C, K)
% BUILD_TAB8_ODE Dung giao dien Tab 8: Phuong trinh vi phan thuong Cauchy (Chuong 11-12).

    [tab8, S] = K.mkTab(S, tg, 'Tab8ODE', 'TabGroup', '8. Vi phân (ODE)', C.canvas);
    [t8G, S]  = K.mkGrid(S, tab8, 'T8Grid', 'Tab8ODE', {'1x'}, {365, '1x'}, [10 10 10 10], 10, 10, C.canvas);

    [t8InP, S] = K.mkPanel(S, t8G, 'T8InputPanel', 'T8Grid', 1, 1, 'Bài toán Cauchy: y'' = f(x, y), y(x₀) = y₀', C.white, 'line', C.cobalt);
    [t8InG, S] = K.mkGrid(S, t8InP, 'T8InputGrid', 'T8InputPanel', ...
        {25, 27, 27, 25, 25, 25, 25, 25, 25, 30, 28, 26, '1x'}, {112, '1x'}, [10 8 10 8], 5, 8, C.white);

    [~, S] = K.mkLabel(S, t8InG, 'T8PresetLbl', 'T8InputGrid', 1, 1, 'Ví dụ mẫu:', 10.5, 'bold', C.textDark, 'left');
    [t8Pre, S] = K.mkDropDown(S, t8InG, 'T8PresetDD', 'T8InputGrid', 1, 2, { ...
        'Mạch RC ĐTVT: y'' = (5 - y)/2', ...
        'Giáo trình Cauchy: y'' = y - x^2 + 1', ...
        'Suy giảm Gauss: y'' = -2*x*y', ...
        'BTVN Ch.11-12 (gần tiệm cận): y'' = y^2 + y/x', ...
        'Đáp ứng cưỡng bức (RC nguồn cos): y'' = cos(x) - y'}, ...
        'Mạch RC ĐTVT: y'' = (5 - y)/2', 'T8PresetChanged');
    S = K.setTooltip(S, t8Pre, 'Chọn nhanh 5 bài toán Cauchy mẫu gồm mạch RC ĐTVT, giáo trình và BTVN Chương 11-12');

    [~, S] = K.mkLabel(S, t8InG, 'T8FuncLbl', 'T8InputGrid', 2, 1, 'PT y'' = f(x, y):', 10.5, 'bold', C.textDark, 'left');
    [t8Fn, S] = K.mkTextEdit(S, t8InG, 'T8FuncEdit', 'T8InputGrid', 2, 2, '(5 - y)/2', 'Consolas', 10.5);
    S = K.setTooltip(S, t8Fn, 'Nhập vế phải f(x, y); hỗ trợ y''=, dy/dx=, sin, cos, ln, exp, e^x, 2xy');

    [~, S] = K.mkLabel(S, t8InG, 'T8ExactLbl', 'T8InputGrid', 3, 1, 'y(x) (tùy chọn):', 10.5, 'bold', C.textDark, 'left');
    [t8Ex, S] = K.mkTextEdit(S, t8InG, 'T8ExactEdit', 'T8InputGrid', 3, 2, '5*(1 - exp(-x/2))', 'Consolas', 10);
    S = K.setTooltip(S, t8Ex, 'Nghiệm giải tích y(x) để tính sai số thực; để trống sẽ tự dùng ode45 làm chuẩn đối chiếu');

    [~, S] = K.mkLabel(S, t8InG, 'T8X0Lbl', 'T8InputGrid', 4, 1, 'Điểm đầu x₀:', 10.5, 'bold', C.textDark, 'left');
    [t8X0, S] = K.mkNumEdit(S, t8InG, 'T8X0Edit', 'T8InputGrid', 4, 2, 0, '%.8g');
    S = K.setTooltip(S, t8X0, 'Hoành độ điều kiện ban đầu x₀');

    [~, S] = K.mkLabel(S, t8InG, 'T8Y0Lbl', 'T8InputGrid', 5, 1, 'Giá trị đầu y₀:', 10.5, 'bold', C.textDark, 'left');
    [t8Y0, S] = K.mkNumEdit(S, t8InG, 'T8Y0Edit', 'T8InputGrid', 5, 2, 0, '%.8g');
    S = K.setTooltip(S, t8Y0, 'Giá trị ban đầu y(x₀) = y₀');

    [~, S] = K.mkLabel(S, t8InG, 'T8XEndLbl', 'T8InputGrid', 6, 1, 'Điểm cuối x_cuối:', 10.5, 'bold', C.textDark, 'left');
    [t8Xe, S] = K.mkNumEdit(S, t8InG, 'T8XEndEdit', 'T8InputGrid', 6, 2, 10, '%.8g');
    S = K.setTooltip(S, t8Xe, 'Điểm kết thúc x_cuối (hỗ trợ cả tích phân lùi khi x_cuối < x₀)');

    [~, S] = K.mkLabel(S, t8InG, 'T8HLbl', 'T8InputGrid', 7, 1, 'Bước h (> 0):', 10.5, 'bold', C.textDark, 'left');
    [t8H, S] = K.mkNumEdit(S, t8InG, 'T8HEdit', 'T8InputGrid', 7, 2, 0.5, '%.8g');
    t8H.Limits = [1e-9 Inf];
    S = K.appendCode(S, t8H, {'app.T8HEdit.Limits = [1e-9 Inf];'});
    S = K.setTooltip(S, t8H, 'Độ dài bước dương h > 0 (chiều tiến/lùi tự xác định theo x_cuối - x₀)');

    [~, S] = K.mkLabel(S, t8InG, 'T8MethodLbl', 'T8InputGrid', 8, 1, 'Phương pháp:', 10.5, 'bold', C.textDark, 'left');
    [t8Met, S] = K.mkDropDown(S, t8InG, 'T8MethodDD', 'T8InputGrid', 8, 2, { ...
        'Euler hiện (6.38)', ...
        'Heun / Euler cải tiến (6.43)', ...
        'Runge-Kutta bậc 4 (6.50)'}, ...
        'Runge-Kutta bậc 4 (6.50)', 'T8MethodChanged');
    S = K.setTooltip(S, t8Met, 'Chọn công thức giải ODE: Euler hiện O(h), Heun O(h²), hoặc Runge-Kutta bậc 4 O(h⁴)');

    [~, S] = K.mkLabel(S, t8InG, 'T8PlotModeLbl', 'T8InputGrid', 9, 1, 'Kiểu đồ thị:', 10.5, 'bold', C.textDark, 'left');
    [t8Pm, S] = K.mkDropDown(S, t8InG, 'T8PlotModeDD', 'T8InputGrid', 9, 2, ...
        {'Đường cong nghiệm y(x)', 'Sai số toàn cục log10|e(x)|'}, 'Đường cong nghiệm y(x)', 'T8PlotModeChanged');
    S = K.setTooltip(S, t8Pm, 'Chuyển giữa đường cong nghiệm y(x) và đường cong sai số toàn cục log10|e(x)|');

    [t8Solve, S] = K.mkButton(S, t8InG, 'T8SolveBtn', 'T8InputGrid', 10, [1 2], 'Giải bài toán Cauchy (Ctrl+Enter)', C.primary, C.white, 'bold', 'T8SolvePushed');
    S = K.setTooltip(S, t8Solve, 'Giải bài toán Cauchy bằng phương pháp đang chọn (phím tắt Ctrl+Enter)');
    [t8Cmp, S] = K.mkButton(S, t8InG, 'T8CompareBtn', 'T8InputGrid', 11, [1 2], 'So sánh cả 3 phương pháp', C.secBg, C.secFg, 'bold', 'T8ComparePushed');
    S = K.setTooltip(S, t8Cmp, 'Chạy song song Euler, Heun và RK4 trên cùng lưới và đối chiếu sai số với y(x) hoặc ode45');
    [t8Clr, S] = K.mkButton(S, t8InG, 'T8ClearBtn', 'T8InputGrid', 12, [1 2], 'Xóa kết quả', C.neuBg, C.textDark, 'normal', 'T8ClearPushed');
    S = K.setTooltip(S, t8Clr, 'Xóa kết quả, đồ thị và bảng của Tab 8');

    [~, S] = K.mkWrapLabel(S, t8InG, 'T8HintLbl', 'T8InputGrid', 13, [1 2], ...
        ['Euler hiện (6.38) bậc O(h) · Heun (6.43) bậc O(h²) · RK4 (6.50) bậc O(h⁴).' newline ...
         'Để trống ô y(x) sẽ tự đối chiếu bằng ode45 (RelTol = 1e-10). Chuyển "Sai số toàn cục" để thấy khoảng cách giữa 3 bậc hội tụ.'], ...
        9.0, C.textMuted);

    [t8RG, S] = K.mkGrid(S, t8G, 'T8RightGrid', 'T8Grid', {68, 38, '1.22x', '0.90x'}, {'1x'}, [0 0 0 0], 8, 8, C.canvas);
    t8RG.Layout.Row = 1; t8RG.Layout.Column = 2;
    S = K.appendCode(S, t8RG, {'app.T8RightGrid.Layout.Row = 1;', 'app.T8RightGrid.Layout.Column = 2;'});

    [t8KpiG, S] = K.mkGrid(S, t8RG, 'T8KpiGrid', 'T8RightGrid', {'1x'}, {'1.15x', '1.15x', '1.10x'}, [0 0 0 0], 0, 8, C.canvas);
    t8KpiG.Layout.Row = 1; t8KpiG.Layout.Column = 1;
    S = K.appendCode(S, t8KpiG, {'app.T8KpiGrid.Layout.Row = 1;', 'app.T8KpiGrid.Layout.Column = 1;'});
    S = K.mkKpiCard(S, t8KpiG, 'T8KpiYEnd',   'T8KpiGrid', 1, 1, 'Nghiệm cuối y(x_cuối)', '—', C);
    S = K.mkKpiCard(S, t8KpiG, 'T8KpiMaxErr', 'T8KpiGrid', 1, 2, 'Sai số cực đại max|e|', '—', C);
    S = K.mkKpiCard(S, t8KpiG, 'T8KpiSteps',  'T8KpiGrid', 1, 3, 'Số bước N & Bậc PP', '—', C);

    S = K.mkStatusExportBar(S, t8RG, 'T8', 'T8RightGrid', 2, 1, ...
        'Nhấn "Giải bài toán Cauchy" (Ctrl+Enter) hoặc "So sánh cả 3 phương pháp" để bắt đầu.', C);

    [t8AxP, S] = K.mkPanel(S, t8RG, 'T8AxesPanel', 'T8RightGrid', 3, 1, '', C.white, 'line', C.border);
    [t8AxG, S] = K.mkGrid(S, t8AxP, 'T8AxesGrid', 'T8AxesPanel', {'1x'}, {'1x'}, [4 4 4 4], 0, 0, C.white);
    [~, S] = K.mkAxes(S, t8AxG, 'T8Axes', 'T8AxesGrid', 1, 1, 'Đường cong nghiệm bài toán Cauchy y'' = f(x, y)', 'x', 'y(x)');

    [~, S] = K.mkTable(S, t8RG, 'T8Table', 'T8RightGrid', 4, 1, ...
        {'Bước n', 'x_n', 'y_n', 'k₁', 'k₂', 'k₃', 'k₄', 'Sai số'}, {54, 68, 96, 84, 84, 84, 84, 88});
end
