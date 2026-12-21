function K = ui_kit()
% UI_KIT Factory tao thanh phan UI dong bo DesignTimeProperties & code App Designer.

    K.newState     = @newState;
    K.reg          = @reg;
    K.appendCode   = @appendCode;
    K.setTag       = @setTag;
    K.setTooltip   = @setTooltip;
    K.mkGrid       = @mkGrid;
    K.mkTab        = @mkTab;
    K.mkPanel      = @mkPanel;
    K.mkLabel      = @mkLabel;
    K.mkWrapLabel  = @mkWrapLabel;
    K.mkTextEdit   = @mkTextEdit;
    K.mkNumEdit    = @mkNumEdit;
    K.mkTextArea   = @mkTextArea;
    K.mkDropDown   = @mkDropDown;
    K.mkCheckBox        = @mkCheckBox;
    K.mkButton          = @mkButton;
    K.mkSmallButton     = @mkSmallButton;
    K.mkStatusExportBar = @mkStatusExportBar;
    K.mkAxes            = @mkAxes;
    K.mkTable      = @mkTable;
    K.mkKpiCard    = @mkKpiCard;
    K.mkMemberCard = @mkMemberCard;
    K.esc          = @esc;
    K.fmtVec       = @fmtVec;
    K.fmtIdx       = @fmtIdx;
    K.fmtCell      = @fmtCell;
    K.onOff        = @onOff;
    K.tfStr        = @tfStr;
end

function S = newState()
    S.props = cell(0, 2);
    S.compBlocks = cell(0, 1);
end

function S = reg(S, comp, codeName, codeLines)
    codeLines = codeLines(:);
    if ~isprop(comp, 'DesignTimeProperties')
        addprop(comp, 'DesignTimeProperties');
    end
    comp.DesignTimeProperties = struct( ...
        'CodeName', codeName, ...
        'GroupId', '', ...
        'ComponentCode', {codeLines}, ...
        'ImageRelativePath', '', ...
        'DirtyProps', struct());
    S.props(end+1, :) = {codeName, class(comp)};
    S.compBlocks{end+1, 1} = struct('codeName', codeName, 'lines', {codeLines});
end

function S = appendCode(S, comp, extraLines)
    extraLines = extraLines(:);
    dtp = comp.DesignTimeProperties;
    dtp.ComponentCode = [dtp.ComponentCode; extraLines];
    comp.DesignTimeProperties = dtp;
    idx = find(strcmp(S.props(:, 1), dtp.CodeName), 1, 'last');
    S.compBlocks{idx}.lines = [S.compBlocks{idx}.lines; extraLines];
end

function S = setTag(S, comp, tagStr)
    if isempty(tagStr) || ~isprop(comp, 'Tag')
        return;
    end
    comp.Tag = char(tagStr);
    name = comp.DesignTimeProperties.CodeName;
    tagLine = sprintf('app.%s.Tag = ''%s'';', name, esc(tagStr));
    dtp = comp.DesignTimeProperties;
    prefix = sprintf('app.%s.Tag = ', name);
    hit = find(startsWith(dtp.ComponentCode, prefix), 1, 'last');
    idx = find(strcmp(S.props(:, 1), name), 1, 'last');
    if ~isempty(hit)
        dtp.ComponentCode{hit} = tagLine;
        comp.DesignTimeProperties = dtp;
        S.compBlocks{idx}.lines = dtp.ComponentCode;
    else
        S = appendCode(S, comp, {tagLine});
    end
end

function S = setTooltip(S, comp, tipStr)
    if isempty(tipStr)
        return;
    end
    if isprop(comp, 'Tooltip')
        comp.Tooltip = {char(tipStr)};
    end
    name = comp.DesignTimeProperties.CodeName;
    S = appendCode(S, comp, {sprintf('app.%s.Tooltip = {''%s''};', name, esc(tipStr))});
end

function [gl, S] = mkGrid(S, parent, name, parentName, rowH, colW, pad, rSp, cSp, bg)
    gl = uigridlayout(parent);
    gl.RowHeight = rowH;
    gl.ColumnWidth = colW;
    gl.Padding = pad;
    gl.RowSpacing = rSp;
    gl.ColumnSpacing = cSp;
    gl.BackgroundColor = bg;
    tagRole = inferContainerRole(bg);
    gl.Tag = tagRole;
    lines = { ...
        sprintf('app.%s = uigridlayout(app.%s);', name, parentName), ...
        sprintf('app.%s.ColumnWidth = %s;', name, fmtCell(colW)), ...
        sprintf('app.%s.RowHeight = %s;', name, fmtCell(rowH)), ...
        sprintf('app.%s.ColumnSpacing = %g;', name, cSp), ...
        sprintf('app.%s.RowSpacing = %g;', name, rSp), ...
        sprintf('app.%s.Padding = %s;', name, fmtVec(pad)), ...
        sprintf('app.%s.BackgroundColor = %s;', name, fmtVec(bg)), ...
        sprintf('app.%s.Tag = ''%s'';', name, tagRole)};
    S = reg(S, gl, name, lines);
end

function [tb, S] = mkTab(S, parent, name, parentName, titleStr, bg)
    tb = uitab(parent);
    tb.Title = titleStr;
    tb.BackgroundColor = bg;
    tb.Tag = 'role:canvas';
    lines = { ...
        sprintf('app.%s = uitab(app.%s);', name, parentName), ...
        sprintf('app.%s.Title = ''%s'';', name, esc(titleStr)), ...
        sprintf('app.%s.BackgroundColor = %s;', name, fmtVec(bg)), ...
        sprintf('app.%s.Tag = ''role:canvas'';', name)};
    S = reg(S, tb, name, lines);
end

function [p, S] = mkPanel(S, parent, name, parentName, row, col, titleStr, bg, borderType, fg)
    p = uipanel(parent);
    p.Title = titleStr;
    p.BackgroundColor = bg;
    p.BorderType = borderType;
    p.ForegroundColor = fg;
    p.FontName = 'Segoe UI';
    p.FontWeight = 'bold';
    p.FontSize = 11;
    p.Layout.Row = row;
    p.Layout.Column = col;
    tagRole = inferContainerRole(bg);
    p.Tag = tagRole;
    lines = { ...
        sprintf('app.%s = uipanel(app.%s);', name, parentName), ...
        sprintf('app.%s.ForegroundColor = %s;', name, fmtVec(fg)), ...
        sprintf('app.%s.BorderType = ''%s'';', name, borderType), ...
        sprintf('app.%s.Title = ''%s'';', name, esc(titleStr)), ...
        sprintf('app.%s.BackgroundColor = %s;', name, fmtVec(bg)), ...
        sprintf('app.%s.FontName = ''Segoe UI'';', name), ...
        sprintf('app.%s.FontWeight = ''bold'';', name), ...
        sprintf('app.%s.FontSize = 11;', name), ...
        sprintf('app.%s.Layout.Row = %s;', name, fmtIdx(row)), ...
        sprintf('app.%s.Layout.Column = %s;', name, fmtIdx(col)), ...
        sprintf('app.%s.Tag = ''%s'';', name, tagRole)};
    S = reg(S, p, name, lines);
end

function [lbl, S] = mkLabel(S, parent, name, parentName, row, col, txt, fSize, fWeight, fg, hAlign)
    lbl = uilabel(parent);
    lbl.Text = txt;
    lbl.FontName = 'Segoe UI';
    lbl.FontSize = fSize;
    lbl.FontWeight = fWeight;
    lbl.FontColor = fg;
    lbl.HorizontalAlignment = hAlign;
    lbl.Layout.Row = row;
    lbl.Layout.Column = col;
    tagRole = inferLabelRole(fg);
    lbl.Tag = tagRole;
    lines = { ...
        sprintf('app.%s = uilabel(app.%s);', name, parentName), ...
        sprintf('app.%s.HorizontalAlignment = ''%s'';', name, hAlign), ...
        sprintf('app.%s.FontName = ''Segoe UI'';', name), ...
        sprintf('app.%s.FontSize = %g;', name, fSize), ...
        sprintf('app.%s.FontWeight = ''%s'';', name, fWeight), ...
        sprintf('app.%s.FontColor = %s;', name, fmtVec(fg)), ...
        sprintf('app.%s.Layout.Row = %s;', name, fmtIdx(row)), ...
        sprintf('app.%s.Layout.Column = %s;', name, fmtIdx(col)), ...
        sprintf('app.%s.Tag = ''%s'';', name, tagRole), ...
        sprintf('app.%s.Text = ''%s'';', name, esc(txt))};
    S = reg(S, lbl, name, lines);
end

function [lbl, S] = mkWrapLabel(S, parent, name, parentName, row, col, txt, fSize, fg)
    lbl = uilabel(parent);
    lbl.Text = txt;
    lbl.WordWrap = 'on';
    lbl.VerticalAlignment = 'top';
    lbl.FontName = 'Segoe UI';
    lbl.FontSize = fSize;
    lbl.FontColor = fg;
    lbl.Layout.Row = row;
    lbl.Layout.Column = col;
    tagRole = inferLabelRole(fg);
    lbl.Tag = tagRole;
    txtParts = split(string(txt), newline);
    if numel(txtParts) == 1
        txtExpr = sprintf('''%s''', esc(char(txtParts(1))));
    else
        seg = arrayfun(@(s) sprintf('''%s''', esc(char(s))), txtParts, 'UniformOutput', false);
        txtExpr = ['[' strjoin(seg, ' newline ') ']'];
    end
    lines = { ...
        sprintf('app.%s = uilabel(app.%s);', name, parentName), ...
        sprintf('app.%s.VerticalAlignment = ''top'';', name), ...
        sprintf('app.%s.WordWrap = ''on'';', name), ...
        sprintf('app.%s.FontName = ''Segoe UI'';', name), ...
        sprintf('app.%s.FontSize = %g;', name, fSize), ...
        sprintf('app.%s.FontColor = %s;', name, fmtVec(fg)), ...
        sprintf('app.%s.Layout.Row = %s;', name, fmtIdx(row)), ...
        sprintf('app.%s.Layout.Column = %s;', name, fmtIdx(col)), ...
        sprintf('app.%s.Tag = ''%s'';', name, tagRole), ...
        sprintf('app.%s.Text = %s;', name, txtExpr)};
    S = reg(S, lbl, name, lines);
end

function [ef, S] = mkTextEdit(S, parent, name, parentName, row, col, val, fName, fSize)
    ef = uieditfield(parent, 'text');
    ef.Value = val;
    ef.FontName = fName;
    ef.FontSize = fSize;
    ef.FontColor = [0.059 0.090 0.165];
    ef.BackgroundColor = [1 1 1];
    ef.Layout.Row = row;
    ef.Layout.Column = col;
    ef.Tag = 'role:input';
    lines = { ...
        sprintf('app.%s = uieditfield(app.%s, ''text'');', name, parentName), ...
        sprintf('app.%s.FontName = ''%s'';', name, fName), ...
        sprintf('app.%s.FontSize = %g;', name, fSize), ...
        sprintf('app.%s.FontColor = [0.059 0.09 0.165];', name), ...
        sprintf('app.%s.BackgroundColor = [1 1 1];', name), ...
        sprintf('app.%s.Layout.Row = %s;', name, fmtIdx(row)), ...
        sprintf('app.%s.Layout.Column = %s;', name, fmtIdx(col)), ...
        sprintf('app.%s.Tag = ''role:input'';', name), ...
        sprintf('app.%s.Value = ''%s'';', name, esc(val))};
    S = reg(S, ef, name, lines);
end

function [ef, S] = mkNumEdit(S, parent, name, parentName, row, col, val, fmtStr)
    ef = uieditfield(parent, 'numeric');
    ef.Value = val;
    ef.ValueDisplayFormat = fmtStr;
    ef.FontName = 'Consolas';
    ef.FontSize = 11;
    ef.FontColor = [0.059 0.090 0.165];
    ef.BackgroundColor = [1 1 1];
    ef.Layout.Row = row;
    ef.Layout.Column = col;
    ef.Tag = 'role:input';
    lines = { ...
        sprintf('app.%s = uieditfield(app.%s, ''numeric'');', name, parentName), ...
        sprintf('app.%s.ValueDisplayFormat = ''%s'';', name, esc(fmtStr)), ...
        sprintf('app.%s.FontName = ''Consolas'';', name), ...
        sprintf('app.%s.FontSize = 11;', name), ...
        sprintf('app.%s.FontColor = [0.059 0.09 0.165];', name), ...
        sprintf('app.%s.BackgroundColor = [1 1 1];', name), ...
        sprintf('app.%s.Layout.Row = %s;', name, fmtIdx(row)), ...
        sprintf('app.%s.Layout.Column = %s;', name, fmtIdx(col)), ...
        sprintf('app.%s.Tag = ''role:input'';', name), ...
        sprintf('app.%s.Value = %.15g;', name, val)};
    S = reg(S, ef, name, lines);
end

function [ta, S] = mkTextArea(S, parent, name, parentName, row, col, valCell, isEditable, fName, fSize, bg, cbName)
    ta = uitextarea(parent);
    ta.Value = valCell;
    ta.Editable = onOff(isEditable);
    ta.FontName = fName;
    ta.FontSize = fSize;
    ta.FontColor = [0.059 0.090 0.165];
    ta.BackgroundColor = bg;
    ta.Layout.Row = row;
    ta.Layout.Column = col;
    if isEditable
        tagRole = 'role:input';
    else
        tagRole = 'role:readonly';
    end
    ta.Tag = tagRole;
    lines = { ...
        sprintf('app.%s = uitextarea(app.%s);', name, parentName), ...
        sprintf('app.%s.Editable = ''%s'';', name, onOff(isEditable)), ...
        sprintf('app.%s.FontName = ''%s'';', name, fName), ...
        sprintf('app.%s.FontSize = %g;', name, fSize), ...
        sprintf('app.%s.FontColor = [0.059 0.09 0.165];', name), ...
        sprintf('app.%s.BackgroundColor = %s;', name, fmtVec(bg)), ...
        sprintf('app.%s.Layout.Row = %s;', name, fmtIdx(row)), ...
        sprintf('app.%s.Layout.Column = %s;', name, fmtIdx(col)), ...
        sprintf('app.%s.Tag = ''%s'';', name, tagRole), ...
        sprintf('app.%s.Value = %s;', name, fmtCell(valCell))};
    if nargin >= 12 && ~isempty(cbName)
        ta.ValueChangedFcn = cbName;
        lines = [lines(1), {sprintf('app.%s.ValueChangedFcn = createCallbackFcn(app, @%s, true);', name, cbName)}, lines(2:end)];
    end
    S = reg(S, ta, name, lines);
end

function [dd, S] = mkDropDown(S, parent, name, parentName, row, col, items, val, cbName)
    dd = uidropdown(parent);
    dd.Items = items;
    dd.Value = val;
    dd.FontName = 'Segoe UI';
    dd.FontSize = 10.5;
    dd.FontColor = [0.059 0.090 0.165];
    dd.BackgroundColor = [1 1 1];
    dd.Layout.Row = row;
    dd.Layout.Column = col;
    dd.Tag = 'role:input';
    lines = { ...
        sprintf('app.%s = uidropdown(app.%s);', name, parentName), ...
        sprintf('app.%s.Items = %s;', name, fmtCell(items)), ...
        sprintf('app.%s.FontName = ''Segoe UI'';', name), ...
        sprintf('app.%s.FontSize = 10.5;', name), ...
        sprintf('app.%s.FontColor = [0.059 0.09 0.165];', name), ...
        sprintf('app.%s.BackgroundColor = [1 1 1];', name), ...
        sprintf('app.%s.Layout.Row = %s;', name, fmtIdx(row)), ...
        sprintf('app.%s.Layout.Column = %s;', name, fmtIdx(col)), ...
        sprintf('app.%s.Tag = ''role:input'';', name), ...
        sprintf('app.%s.Value = ''%s'';', name, esc(val))};
    if ~isempty(cbName)
        dd.ValueChangedFcn = cbName;
        lines = [lines(1:2), {sprintf('app.%s.ValueChangedFcn = createCallbackFcn(app, @%s, true);', name, cbName)}, lines(3:end)];
    end
    S = reg(S, dd, name, lines);
end

function [cb, S] = mkCheckBox(S, parent, name, parentName, row, col, txt, val, cbName)
    cb = uicheckbox(parent);
    cb.Text = txt;
    cb.Value = val;
    cb.FontName = 'Segoe UI';
    cb.FontSize = 10;
    cb.FontColor = [0.059 0.090 0.165];
    cb.Layout.Row = row;
    cb.Layout.Column = col;
    cb.Tag = 'role:textDark';
    lines = { ...
        sprintf('app.%s = uicheckbox(app.%s);', name, parentName), ...
        sprintf('app.%s.Text = ''%s'';', name, esc(txt)), ...
        sprintf('app.%s.FontName = ''Segoe UI'';', name), ...
        sprintf('app.%s.FontSize = 10;', name), ...
        sprintf('app.%s.FontColor = [0.059 0.09 0.165];', name), ...
        sprintf('app.%s.Layout.Row = %s;', name, fmtIdx(row)), ...
        sprintf('app.%s.Layout.Column = %s;', name, fmtIdx(col)), ...
        sprintf('app.%s.Tag = ''role:textDark'';', name), ...
        sprintf('app.%s.Value = %s;', name, tfStr(val))};
    if ~isempty(cbName)
        cb.ValueChangedFcn = cbName;
        lines = [lines(1), {sprintf('app.%s.ValueChangedFcn = createCallbackFcn(app, @%s, true);', name, cbName)}, lines(2:end)];
    end
    S = reg(S, cb, name, lines);
end

function [btn, S] = mkButton(S, parent, name, parentName, row, col, txt, bg, fg, fWeight, cbName)
    btn = uibutton(parent, 'push');
    btn.Text = txt;
    btn.BackgroundColor = bg;
    btn.FontColor = fg;
    btn.FontName = 'Segoe UI';
    btn.FontSize = 11;
    btn.FontWeight = fWeight;
    btn.Layout.Row = row;
    btn.Layout.Column = col;
    btn.ButtonPushedFcn = cbName;
    tagRole = inferButtonRole(bg);
    btn.Tag = tagRole;
    lines = { ...
        sprintf('app.%s = uibutton(app.%s, ''push'');', name, parentName), ...
        sprintf('app.%s.ButtonPushedFcn = createCallbackFcn(app, @%s, true);', name, cbName), ...
        sprintf('app.%s.BackgroundColor = %s;', name, fmtVec(bg)), ...
        sprintf('app.%s.FontName = ''Segoe UI'';', name), ...
        sprintf('app.%s.FontSize = 11;', name), ...
        sprintf('app.%s.FontWeight = ''%s'';', name, fWeight), ...
        sprintf('app.%s.FontColor = %s;', name, fmtVec(fg)), ...
        sprintf('app.%s.Layout.Row = %s;', name, fmtIdx(row)), ...
        sprintf('app.%s.Layout.Column = %s;', name, fmtIdx(col)), ...
        sprintf('app.%s.Tag = ''%s'';', name, tagRole), ...
        sprintf('app.%s.Text = ''%s'';', name, esc(txt))};
    S = reg(S, btn, name, lines);
end

function [btn, S] = mkSmallButton(S, parent, name, parentName, row, col, txt, bg, fg, fWeight, cbName)
    btn = uibutton(parent, 'push');
    btn.Text = txt;
    btn.BackgroundColor = bg;
    btn.FontColor = fg;
    btn.FontName = 'Segoe UI';
    btn.FontSize = 9.5;
    btn.FontWeight = fWeight;
    btn.Layout.Row = row;
    btn.Layout.Column = col;
    btn.ButtonPushedFcn = cbName;
    btn.Tag = 'role:btnExport';
    lines = { ...
        sprintf('app.%s = uibutton(app.%s, ''push'');', name, parentName), ...
        sprintf('app.%s.ButtonPushedFcn = createCallbackFcn(app, @%s, true);', name, cbName), ...
        sprintf('app.%s.BackgroundColor = %s;', name, fmtVec(bg)), ...
        sprintf('app.%s.FontName = ''Segoe UI'';', name), ...
        sprintf('app.%s.FontSize = 9.5;', name), ...
        sprintf('app.%s.FontWeight = ''%s'';', name, fWeight), ...
        sprintf('app.%s.FontColor = %s;', name, fmtVec(fg)), ...
        sprintf('app.%s.Layout.Row = %s;', name, fmtIdx(row)), ...
        sprintf('app.%s.Layout.Column = %s;', name, fmtIdx(col)), ...
        sprintf('app.%s.Tag = ''role:btnExport'';', name), ...
        sprintf('app.%s.Text = ''%s'';', name, esc(txt))};
    S = reg(S, btn, name, lines);
end

function S = mkStatusExportBar(S, parent, prefix, parentName, row, col, initNote, C)
    sgName = [prefix 'StatusGrid'];
    [sg, S] = mkGrid(S, parent, sgName, parentName, {'1x'}, {'1x', 84, 74, 72, 78}, [0 0 0 0], 0, 6, C.canvas);
    sg.Layout.Row = row;
    sg.Layout.Column = col;
    S = appendCode(S, sg, { ...
        sprintf('app.%s.Layout.Row = %s;', sgName, fmtIdx(row)), ...
        sprintf('app.%s.Layout.Column = %s;', sgName, fmtIdx(col))});
    [noteLbl, S] = mkWrapLabel(S, sg, [prefix 'NoteLbl'], sgName, 1, 1, initNote, 9.5, C.textMuted);
    S = setTag(S, noteLbl, 'role:note');
    [bHtml, S] = mkSmallButton(S, sg, [prefix 'ExportHtmlBtn'], sgName, 1, 2, 'Xuất HTML', C.white, C.cobalt, 'bold', [prefix 'ExportHtmlPushed']);
    S = setTooltip(S, bHtml, 'Xuất báo cáo HTML5 độc lập chuẩn in A4 kèm đồ thị nhúng nền sáng và bảng kết quả');
    [bPng, S] = mkSmallButton(S, sg, [prefix 'ExportPngBtn'], sgName, 1, 3, 'Xuất PNG', C.white, C.cobalt, 'bold', [prefix 'ExportPngPushed']);
    S = setTooltip(S, bPng, 'Xuất đồ thị hiện tại ra tệp ảnh PNG nền sáng 300 DPI');
    [bCsv, S] = mkSmallButton(S, sg, [prefix 'ExportCsvBtn'], sgName, 1, 4, 'Xuất CSV', C.white, C.cobalt, 'bold', [prefix 'ExportCsvPushed']);
    S = setTooltip(S, bCsv, 'Xuất bảng kết quả hiện tại ra tệp CSV (UTF-8 BOM cho Excel)');
    [bCpy, S] = mkSmallButton(S, sg, [prefix 'CopyBtn'], sgName, 1, 5, 'Sao chép', C.white, C.cobalt, 'bold', [prefix 'CopyPushed']);
    S = setTooltip(S, bCpy, 'Sao chép nhanh tóm tắt kết quả tính vào clipboard');
end

function [ax, S] = mkAxes(S, parent, name, parentName, row, col, titleStr, xLbl, yLbl)
    ax = uiaxes(parent);
    title(ax, titleStr, 'FontName', 'Segoe UI', 'FontSize', 11.5, 'FontWeight', 'bold', 'Color', [0.059 0.165 0.373]);
    xlabel(ax, xLbl, 'FontName', 'Segoe UI', 'FontSize', 10.5, 'Color', [0.059 0.090 0.165]);
    ylabel(ax, yLbl, 'FontName', 'Segoe UI', 'FontSize', 10.5, 'Color', [0.059 0.090 0.165]);
    ax.FontName = 'Segoe UI';
    ax.FontSize = 10;
    ax.Color = [1 1 1];
    ax.XColor = [0.059 0.090 0.165];
    ax.YColor = [0.059 0.090 0.165];
    ax.GridColor = [0.580 0.639 0.722];
    ax.Box = 'on';
    ax.XGrid = 'on';
    ax.YGrid = 'on';
    ax.GridAlpha = 0.25;
    ax.Layout.Row = row;
    ax.Layout.Column = col;
    ax.Tag = 'role:axes';
    lines = { ...
        sprintf('app.%s = uiaxes(app.%s);', name, parentName), ...
        sprintf('title(app.%s, ''%s'')', name, esc(titleStr)), ...
        sprintf('xlabel(app.%s, ''%s'')', name, esc(xLbl)), ...
        sprintf('ylabel(app.%s, ''%s'')', name, esc(yLbl)), ...
        sprintf('app.%s.FontName = ''Segoe UI'';', name), ...
        sprintf('app.%s.FontSize = 10;', name), ...
        sprintf('app.%s.Color = [1 1 1];', name), ...
        sprintf('app.%s.XColor = [0.059 0.09 0.165];', name), ...
        sprintf('app.%s.YColor = [0.059 0.09 0.165];', name), ...
        sprintf('app.%s.GridColor = [0.58 0.639 0.722];', name), ...
        sprintf('app.%s.Box = ''on'';', name), ...
        sprintf('app.%s.XGrid = ''on'';', name), ...
        sprintf('app.%s.YGrid = ''on'';', name), ...
        sprintf('app.%s.GridAlpha = 0.25;', name), ...
        sprintf('app.%s.Layout.Row = %s;', name, fmtIdx(row)), ...
        sprintf('app.%s.Layout.Column = %s;', name, fmtIdx(col)), ...
        sprintf('app.%s.Tag = ''role:axes'';', name)};
    S = reg(S, ax, name, lines);
end

function [tbl, S] = mkTable(S, parent, name, parentName, row, col, colNames, colWidths)
    tbl = uitable(parent);
    tbl.ColumnName = colNames;
    tbl.ColumnWidth = colWidths;
    tbl.RowName = {};
    tbl.FontName = 'Segoe UI';
    tbl.FontSize = 10;
    tbl.ForegroundColor = [0.059 0.090 0.165];
    tbl.BackgroundColor = [1 1 1; 0.973 0.980 0.988];
    tbl.Layout.Row = row;
    tbl.Layout.Column = col;
    tbl.Tag = 'role:table';
    lines = { ...
        sprintf('app.%s = uitable(app.%s);', name, parentName), ...
        sprintf('app.%s.ColumnName = %s;', name, fmtCell(colNames)), ...
        sprintf('app.%s.ColumnWidth = %s;', name, fmtCell(colWidths)), ...
        sprintf('app.%s.RowName = {};', name), ...
        sprintf('app.%s.FontName = ''Segoe UI'';', name), ...
        sprintf('app.%s.FontSize = 10;', name), ...
        sprintf('app.%s.ForegroundColor = [0.059 0.09 0.165];', name), ...
        sprintf('app.%s.BackgroundColor = [1 1 1; 0.973 0.98 0.988];', name), ...
        sprintf('app.%s.Layout.Row = %s;', name, fmtIdx(row)), ...
        sprintf('app.%s.Layout.Column = %s;', name, fmtIdx(col)), ...
        sprintf('app.%s.Tag = ''role:table'';', name)};
    S = reg(S, tbl, name, lines);
end

function S = mkKpiCard(S, parent, prefix, parentName, row, col, titleStr, initVal, C)
    pName = [prefix 'Panel'];
    gName = [prefix 'Grid'];
    tName = [prefix 'Title'];
    vName = [prefix 'Val'];
    [p, S] = mkPanel(S, parent, pName, parentName, row, col, '', C.kpiBg, 'line', C.border);
    [g, S] = mkGrid(S, p, gName, pName, {20, '1x'}, {'1x'}, [10 6 10 6], 2, 0, C.kpiBg);
    [tLbl, S] = mkLabel(S, g, tName, gName, 1, 1, titleStr, 9.5, 'bold', C.textMuted, 'left');
    S = setTag(S, tLbl, 'role:kpiTitle');
    valLbl = uilabel(g);
    valLbl.Text = initVal;
    valLbl.FontName = 'Consolas';
    valLbl.FontSize = 13.5;
    valLbl.FontWeight = 'bold';
    valLbl.FontColor = C.cobalt;
    valLbl.HorizontalAlignment = 'left';
    valLbl.Layout.Row = 2;
    valLbl.Layout.Column = 1;
    valLbl.Tag = 'role:kpiVal';
    lines = { ...
        sprintf('app.%s = uilabel(app.%s);', vName, gName), ...
        sprintf('app.%s.FontName = ''Consolas'';', vName), ...
        sprintf('app.%s.FontSize = 13.5;', vName), ...
        sprintf('app.%s.FontWeight = ''bold'';', vName), ...
        sprintf('app.%s.FontColor = %s;', vName, fmtVec(C.cobalt)), ...
        sprintf('app.%s.Layout.Row = 2;', vName), ...
        sprintf('app.%s.Layout.Column = 1;', vName), ...
        sprintf('app.%s.Tag = ''role:kpiVal'';', vName), ...
        sprintf('app.%s.Text = ''%s'';', vName, esc(initVal))};
    S = reg(S, valLbl, vName, lines);
end

function S = mkMemberCard(S, parent, prefix, parentName, row, col, fullName, roleStr, ghStr, duties, C, isLead)
    bg = C.white;
    accent = C.cobalt;
    if isLead
        accent = C.primary;
    end
    [p, S] = mkPanel(S, parent, [prefix 'Panel'], parentName, row, col, '', bg, 'line', accent);
    [g, S] = mkGrid(S, p, [prefix 'Grid'], [prefix 'Panel'], {26, 20, 20, '1x'}, {'1x'}, [12 10 12 10], 4, 0, bg);
    [~, S] = mkLabel(S, g, [prefix 'Name'], [prefix 'Grid'], 1, 1, fullName, 12.5, 'bold', accent, 'left');
    [~, S] = mkLabel(S, g, [prefix 'Role'], [prefix 'Grid'], 2, 1, roleStr, 10.5, 'bold', C.textDark, 'left');
    [~, S] = mkLabel(S, g, [prefix 'Gh'],   [prefix 'Grid'], 3, 1, ghStr, 9.5, 'normal', C.secFg, 'left');
    [~, S] = mkWrapLabel(S, g, [prefix 'Duty'], [prefix 'Grid'], 4, 1, duties, 10, C.textMuted);
end

function s = esc(str)
    s = strrep(char(str), '''', '''''');
end

function s = fmtVec(v)
    parts = arrayfun(@(x) sprintf('%.4g', x), v, 'UniformOutput', false);
    s = ['[' strjoin(parts, ' ') ']'];
end

function s = fmtIdx(idx)
    if isscalar(idx)
        s = sprintf('%d', idx);
    else
        s = sprintf('[%d %d]', idx(1), idx(2));
    end
end

function s = fmtCell(c)
    if isempty(c)
        s = '{}';
        return;
    end
    items = cell(size(c));
    for k = 1:numel(c)
        if ischar(c{k}) || isstring(c{k})
            items{k} = sprintf('''%s''', esc(c{k}));
        else
            items{k} = sprintf('%g', c{k});
        end
    end
    s = ['{' strjoin(items, ', ') '}'];
end

function s = onOff(tf)
    if tf
        s = 'on';
    else
        s = 'off';
    end
end

function s = tfStr(tf)
    if tf
        s = 'true';
    else
        s = 'false';
    end
end

function tf = sameRgb(a, b)
    tf = numel(a) == 3 && numel(b) == 3 && max(abs(a(:) - b(:))) < 0.015;
end

function role = inferContainerRole(bg)
    C = ui_palette();
    if sameRgb(bg, C.canvas)
        role = 'role:canvas';
    elseif sameRgb(bg, C.cobalt)
        role = 'role:header';
    elseif sameRgb(bg, C.kpiBg)
        role = 'role:kpiCard';
    else
        role = 'role:card';
    end
end

function role = inferLabelRole(fg)
    C = ui_palette();
    if sameRgb(fg, C.white)
        role = 'role:headerTitle';
    elseif sameRgb(fg, C.subLight)
        role = 'role:headerSub';
    elseif sameRgb(fg, C.textMuted)
        role = 'role:textMuted';
    elseif sameRgb(fg, C.cobalt) || sameRgb(fg, C.primary) || sameRgb(fg, C.secFg)
        role = 'role:textAccent';
    else
        role = 'role:textDark';
    end
end

function role = inferButtonRole(bg)
    C = ui_palette();
    if sameRgb(bg, C.primary)
        role = 'role:btnPrimary';
    elseif sameRgb(bg, C.secBg)
        role = 'role:btnSecondary';
    elseif sameRgb(bg, C.themeBtnBg)
        role = 'role:btnTheme';
    else
        role = 'role:btnNeutral';
    end
end
