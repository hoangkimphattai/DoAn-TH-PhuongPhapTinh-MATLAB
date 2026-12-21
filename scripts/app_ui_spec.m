function ui = app_ui_spec()
% APP_UI_SPEC Bo dieu phoi xay dung giao dien DoAnPPT tu cac mo-dun scripts/ui/.
%   Tra ve struct ui gom:
%     ui.fig       : Handle UIFigure thiet ke (Visible='off') voi DesignTimeProperties day du
%     ui.props     : Nx2 cell {CodeName, ClassType} cho properties (Access = public)
%     ui.compBlocks: Nx1 cell cua cell-lines code khoi tao tung thanh phan

    uiDir = fullfile(fileparts(mfilename('fullpath')), 'ui');
    addpath(uiDir);

    C = ui_palette();
    K = ui_kit();
    S = K.newState();

    % ==================== 0. CUA SO CHINH & HEADER ====================
    fig = uifigure('Visible', 'off');
    fig.Color = C.canvas;
    fig.Position = [70 50 1180 710];
    fig.Name = 'Phương pháp tính - Đồ án Thực hành (HCMUS - Khoa ĐTVT)';
    fig.WindowKeyPressFcn = 'UIFigureKeyPress';
    S = K.reg(S, fig, 'UIFigure', { ...
        'app.UIFigure = uifigure(''Visible'', ''off'');', ...
        sprintf('app.UIFigure.Color = %s;', K.fmtVec(C.canvas)), ...
        'app.UIFigure.Position = [70 50 1180 710];', ...
        'app.UIFigure.Name = ''Phương pháp tính - Đồ án Thực hành (HCMUS - Khoa ĐTVT)'';', ...
        'app.UIFigure.WindowKeyPressFcn = createCallbackFcn(app, @UIFigureKeyPress, true);'});

    [mainG, S] = K.mkGrid(S, fig, 'MainGrid', 'UIFigure', {54, '1x'}, {'1x'}, [0 0 0 0], 0, 0, C.canvas);

    % Header Cobalt
    [hdrP, S] = K.mkPanel(S, mainG, 'HeaderPanel', 'MainGrid', 1, 1, '', C.cobalt, 'none', C.cobalt);
    [hdrG, S] = K.mkGrid(S, hdrP, 'HeaderGrid', 'HeaderPanel', {'1x'}, {'1x', 380}, [20 8 20 8], 0, 12, C.cobalt);
    [~, S] = K.mkLabel(S, hdrG, 'HeaderTitleLabel', 'HeaderGrid', 1, 1, ...
        'PHƯƠNG PHÁP TÍNH   |   Đồ án Thực hành MATLAB', 15, 'bold', C.white, 'left');
    [~, S] = K.mkLabel(S, hdrG, 'HeaderMetaLabel', 'HeaderGrid', 1, 2, ...
        'ĐH KHTN TP.HCM · Khoa ĐTVT · Lớp 24DTV_DKD1 · v0.2.0', 11, 'normal', C.subLight, 'right');

    % Body wrapper co padding xung quanh TabGroup
    [bodyG, S] = K.mkGrid(S, mainG, 'BodyGrid', 'MainGrid', {'1x'}, {'1x'}, [10 10 10 10], 0, 0, C.canvas);
    bodyG.Layout.Row = 2; bodyG.Layout.Column = 1;
    S = K.appendCode(S, bodyG, {'app.BodyGrid.Layout.Row = 2;', 'app.BodyGrid.Layout.Column = 1;'});

    tg = uitabgroup(bodyG);
    tg.Layout.Row = 1; tg.Layout.Column = 1;
    S = K.reg(S, tg, 'TabGroup', { ...
        'app.TabGroup = uitabgroup(app.BodyGrid);', ...
        'app.TabGroup.Layout.Row = 1;', ...
        'app.TabGroup.Layout.Column = 1;'});

    % ==================== CAC TAB CHUC NANG ====================
    S = build_tab1_nghiem(S, tg, C, K);
    S = build_tab2_noisuy(S, tg, C, K);
    S = build_tab3_hoiquy(S, tg, C, K);
    S = build_tab4_daoham(S, tg, C, K);
    S = build_tab5_tichphan(S, tg, C, K);
    S = build_tab6_gioithieu(S, tg, C, K);

    ui.fig = fig;
    ui.props = S.props;
    ui.compBlocks = S.compBlocks;
end
