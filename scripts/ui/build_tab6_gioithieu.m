function S = build_tab6_gioithieu(S, tg, C, K)
% BUILD_TAB6_GIOITHIEU Dung giao dien Tab 6: Gioi thieu nhom va kien truc.

    [tab6, S] = K.mkTab(S, tg, 'Tab6GioiThieu', 'TabGroup', '6. Giới thiệu nhóm', C.canvas);
    [t6G, S]  = K.mkGrid(S, tab6, 'T6Grid', 'Tab6GioiThieu', {102, 184, '1x'}, {'1x'}, [14 12 14 12], 12, 12, C.canvas);

    [t6HeroP, S] = K.mkPanel(S, t6G, 'T6HeroPanel', 'T6Grid', 1, 1, '', C.kpiBg, 'line', C.primary);
    S = K.setTag(S, t6HeroP, 'role:hero');
    [t6HeroG, S] = K.mkGrid(S, t6HeroP, 'T6HeroGrid', 'T6HeroPanel', {28, 30, 22}, {'1x', 155}, [16 8 16 8], 2, 12, C.kpiBg);
    S = K.setTag(S, t6HeroG, 'role:hero');
    [~, S] = K.mkLabel(S, t6HeroG, 'T6HeroTitle', 'T6HeroGrid', 1, 1, ...
        'ĐỒ ÁN THỰC HÀNH PHƯƠNG PHÁP TÍNH - ỨNG DỤNG MATLAB APP DESIGNER', 14.2, 'bold', C.cobalt, 'left');
    [~, S] = K.mkLabel(S, t6HeroG, 'T6HeroSub', 'T6HeroGrid', 2, 1, ...
        'Trường Đại học Khoa học Tự nhiên - ĐHQG TP.HCM   |   Khoa Điện tử - Viễn thông   |   Lớp: 24DTV_DKD1', 11, 'bold', C.secFg, 'left');
    [~, S] = K.mkLabel(S, t6HeroG, 'T6HeroMeta', 'T6HeroGrid', 3, 1, ...
        'Giảng viên hướng dẫn: Huỳnh Quốc Thịnh   ·   Hạn nộp: 26/12/2026   ·   GitHub: github.com/hoangkimphattai/DoAn-TH-PhuongPhapTinh-MATLAB', 10.2, 'normal', C.textMuted, 'left');
    [t6Btn, S] = K.mkButton(S, t6HeroG, 'T6GithubBtn', 'T6HeroGrid', 2, 2, 'Mở kho GitHub', C.primary, C.white, 'bold', 'T6GithubPushed');
    S = K.setTooltip(S, t6Btn, 'Mở trang kho mã nguồn GitHub của nhóm trên trình duyệt');

    [t6MemG, S] = K.mkGrid(S, t6G, 'T6MembersGrid', 'T6Grid', {'1x'}, {'1x', '1x', '1x'}, [0 0 0 0], 0, 12, C.canvas);
    t6MemG.Layout.Row = 2; t6MemG.Layout.Column = 1;
    S = K.appendCode(S, t6MemG, {'app.T6MembersGrid.Layout.Row = 2;', 'app.T6MembersGrid.Layout.Column = 1;'});

    S = K.mkMemberCard(S, t6MemG, 'T6Mem1', 'T6MembersGrid', 1, 1, ...
        'HOÀNG KIM PHÁT TÀI', 'MSSV: 24207039  ·  Nhóm trưởng', 'GitHub: @hoangkimphattai (Owner)', ...
        'Kiến trúc mô-đun & giao diện .mlapp 8 tab, quản trị Git/GitHub, Tab 1 (Tìm nghiệm), Tab 6, Tab 7 (Hệ PTTT), chế độ Sáng/Tối, xuất HTML và kiểm thử tích hợp.', C, true);
    S = K.mkMemberCard(S, t6MemG, 'T6Mem2', 'T6MembersGrid', 1, 2, ...
        'VÕ MINH HUY', 'MSSV: 24207017  ·  Thành viên', 'GitHub: @vominhhuy3406-del (Collaborator)', ...
        'Thuật toán, lưu đồ, kiểm thử và báo cáo cho Tab 2 (Nội suy Newton, Lagrange, Spline bậc 3) và Tab 3 (Hồi quy 6 mô hình & R² hiệu chỉnh).', C, false);
    S = K.mkMemberCard(S, t6MemG, 'T6Mem3', 'T6MembersGrid', 1, 3, ...
        'LÊ TRUNG HƯNG', 'MSSV: 24207053  ·  Thành viên', 'GitHub: @lehung19 (Collaborator)', ...
        'Thuật toán, lưu đồ, kiểm thử và báo cáo cho Tab 4 (Đạo hàm cấp 1-2, Richardson), Tab 5 (Tích phân, Romberg, Gauss) và Tab 8 (Vi phân ODE).', C, false);

    [t6SumP, S] = K.mkPanel(S, t6G, 'T6SummaryPanel', 'T6Grid', 3, 1, ...
        'Tổng quan Kiến trúc Mô-đun (8 tab · 50 hàm thuần số) & Đáp ứng 25 Tiêu chí Rubric + Điểm cộng', C.white, 'line', C.cobalt);
    [t6SumG, S] = K.mkGrid(S, t6SumP, 'T6SummaryGrid', 'T6SummaryPanel', {'1x'}, {'1x'}, [8 8 8 8], 0, 0, C.white);
    [~, S] = K.mkTable(S, t6SumG, 'T6FeatureTable', 'T6SummaryGrid', 1, 1, ...
        {'Phân hệ', 'Phương pháp cốt lõi (Rubric)', 'Tính năng mở rộng', 'Thư mục hàm độc lập'}, ...
        {125, '10x', '11x', 175});
end
