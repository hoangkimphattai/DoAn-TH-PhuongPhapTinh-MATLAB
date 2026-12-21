function outPath = exportReportHtml(outPath, reportData)
% EXPORTREPORTHTML Xuat bao cao ket qua doc lap HTML5 (nhung PNG Base64 + in A4).
%   outPath = exportReportHtml(outPath, reportData)
%   Ghi UTF-8 bang fopen('wb') + unicode2native de chong vo tieng Viet tren Windows.
%   Khong tu xoa tep reportData.pngPath (quyen so huu thuoc ben goi).

    if ~(ischar(outPath) || isstring(outPath)) || isempty(strtrim(char(outPath)))
        error('PPT:ExportHtmlFailed', 'Đường dẫn tệp báo cáo HTML không hợp lệ.');
    end
    outPath = char(strtrim(outPath));
    if nargin < 2 || ~isstruct(reportData)
        error('PPT:ExportHtmlFailed', 'Dữ liệu báo cáo HTML phải là một struct hợp lệ.');
    end

    titleStr   = getFieldStr(reportData, 'title', 'Báo cáo kết quả tính toán');
    tabName    = getFieldStr(reportData, 'tabName', 'Phương pháp tính');
    methodName = getFieldStr(reportData, 'methodName', '');
    noteStr    = getFieldStr(reportData, 'note', '');
    timestamp  = getFieldStr(reportData, 'timestamp', datestr(now, 'dd/mm/yyyy HH:MM:SS')); %#ok<TNOW1,DATST>

    % Nhung anh PNG 300 DPI duoi dang Base64 neu co duong dan hop le
    imgBlock = '';
    pngPath = getFieldStr(reportData, 'pngPath', '');
    if ~isempty(pngPath) && isfile(pngPath)
        fidImg = fopen(pngPath, 'rb');
        if fidImg ~= -1
            imgCleaner = onCleanup(@() fclose(fidImg)); %#ok<NASGU>
            imgBytes = fread(fidImg, Inf, '*uint8');
            if ~isempty(imgBytes)
                b64 = matlab.net.base64encode(imgBytes);
                imgBlock = sprintf([ ...
                    '<section class="card">\n' ...
                    '  <h2>Đồ thị minh họa</h2>\n' ...
                    '  <div class="chart-wrap"><img src="data:image/png;base64,%s" alt="%s"></div>\n' ...
                    '</section>\n'], b64, escapeHtml(titleStr));
            end
        end
    end

    % Khoi tham so dau vao
    inputsBlock = '';
    if isfield(reportData, 'inputs') && ~isempty(reportData.inputs)
        inp = reportData.inputs;
        if iscell(inp) && size(inp, 2) >= 2
            rowsHtml = cell(size(inp, 1), 1);
            for i = 1:size(inp, 1)
                rowsHtml{i} = sprintf('<tr><th>%s</th><td><code>%s</code></td></tr>', ...
                    escapeHtml(toDisplayStr(inp{i, 1})), escapeHtml(toDisplayStr(inp{i, 2})));
            end
            inputsBlock = sprintf([ ...
                '<section class="card">\n' ...
                '  <h2>Tham số bài toán</h2>\n' ...
                '  <table class="meta-table"><tbody>\n%s\n  </tbody></table>\n' ...
                '</section>\n'], strjoin(rowsHtml, sprintf('\n')));
        end
    end

    % Khoi 3 the KPI
    kpiBlock = '';
    if isfield(reportData, 'kpis') && ~isempty(reportData.kpis)
        kpis = reportData.kpis;
        cards = {};
        if isstruct(kpis)
            for i = 1:numel(kpis)
                kt = getFieldStr(kpis(i), 'title', '');
                kv = getFieldStr(kpis(i), 'value', '-');
                cards{end+1} = sprintf('<div class="kpi"><div class="kpi-title">%s</div><div class="kpi-val">%s</div></div>', ...
                    escapeHtml(kt), escapeHtml(kv)); %#ok<AGROW>
            end
        elseif iscell(kpis) && size(kpis, 2) >= 2
            for i = 1:size(kpis, 1)
                cards{end+1} = sprintf('<div class="kpi"><div class="kpi-title">%s</div><div class="kpi-val">%s</div></div>', ...
                    escapeHtml(toDisplayStr(kpis{i, 1})), escapeHtml(toDisplayStr(kpis{i, 2}))); %#ok<AGROW>
            end
        end
        if ~isempty(cards)
            kpiBlock = sprintf('<section class="kpi-grid">\n%s\n</section>\n', strjoin(cards, sprintf('\n')));
        end
    end

    % Khoi nhan xet / chan doan
    noteBlock = '';
    if ~isempty(noteStr)
        noteBlock = sprintf('<div class="note-box"><strong>Nhận xét:</strong> %s</div>\n', escapeHtml(noteStr));
    end

    % Khoi bang ket qua
    tableBlock = '';
    colNames = {};
    if isfield(reportData, 'colNames') && ~isempty(reportData.colNames)
        if isstring(reportData.colNames)
            colNames = cellstr(reportData.colNames);
        elseif iscell(reportData.colNames)
            colNames = reportData.colNames;
        end
    end
    dataCell = {};
    if isfield(reportData, 'tableData') && ~isempty(reportData.tableData)
        td = reportData.tableData;
        if istable(td)
            if isempty(colNames)
                colNames = td.Properties.VariableNames;
            end
            dataCell = table2cell(td);
        elseif iscell(td)
            dataCell = td;
        elseif isnumeric(td) || islogical(td)
            dataCell = num2cell(td);
        elseif isstring(td)
            dataCell = cellstr(td);
        end
    end

    if ~isempty(colNames) || ~isempty(dataCell)
        hdrHtml = '';
        if ~isempty(colNames)
            thCells = cell(1, numel(colNames));
            for c = 1:numel(colNames)
                thCells{c} = sprintf('<th>%s</th>', escapeHtml(toDisplayStr(colNames{c})));
            end
            hdrHtml = sprintf('<thead><tr>%s</tr></thead>', strjoin(thCells, ''));
        end
        [nR, nC] = size(dataCell);
        bodyRows = cell(nR, 1);
        for r = 1:nR
            tdCells = cell(1, nC);
            for c = 1:nC
                tdCells{c} = sprintf('<td>%s</td>', escapeHtml(toDisplayStr(dataCell{r, c})));
            end
            bodyRows{r} = sprintf('<tr>%s</tr>', strjoin(tdCells, ''));
        end
        tableBlock = sprintf([ ...
            '<section class="card">\n' ...
            '  <h2>Bảng kết quả chi tiết</h2>\n' ...
            '  <div class="table-wrap"><table class="data-table">%s<tbody>\n%s\n  </tbody></table></div>\n' ...
            '</section>\n'], hdrHtml, strjoin(bodyRows, sprintf('\n')));
    end

    subtitleParts = {};
    if ~isempty(tabName)
        subtitleParts{end+1} = tabName;
    end
    if ~isempty(methodName)
        subtitleParts{end+1} = methodName;
    end
    subtitleParts{end+1} = ['Xuất lúc ' timestamp];
    subtitleStr = strjoin(subtitleParts, ' · ');

    css = [ ...
        '*{box-sizing:border-box;}' ...
        'body{margin:0;padding:24px;font-family:"Segoe UI",Arial,sans-serif;color:#111827;background:#f8fafc;line-height:1.5;}' ...
        '.page{max-width:960px;margin:0 auto;}' ...
        '.header{background:#0f2a5f;color:#ffffff;padding:20px 24px;border-radius:10px;margin-bottom:18px;}' ...
        '.header h1{margin:0 0 6px 0;font-size:21px;font-weight:700;}' ...
        '.header .sub{font-size:13px;color:#cbd5e1;}' ...
        '.kpi-grid{display:grid;grid-template-columns:repeat(3,1fr);gap:12px;margin-bottom:16px;}' ...
        '.kpi{background:#ffffff;border:1px solid #cbd5e1;border-radius:8px;padding:12px 14px;}' ...
        '.kpi-title{font-size:12px;color:#475569;margin-bottom:4px;font-weight:600;}' ...
        '.kpi-val{font-size:16px;color:#0f2a5f;font-weight:700;word-break:break-word;}' ...
        '.note-box{background:#eff6ff;border-left:4px solid #1d4ed8;padding:10px 14px;border-radius:6px;margin-bottom:16px;font-size:13.5px;color:#1e293b;}' ...
        '.card{background:#ffffff;border:1px solid #cbd5e1;border-radius:8px;padding:16px 18px;margin-bottom:16px;}' ...
        '.card h2{margin:0 0 12px 0;font-size:15px;color:#0f2a5f;border-bottom:1px solid #e2e8f0;padding-bottom:6px;}' ...
        '.chart-wrap{text-align:center;}' ...
        '.chart-wrap img{max-width:100%;height:auto;border:1px solid #e2e8f0;border-radius:4px;}' ...
        '.meta-table{width:100%;border-collapse:collapse;font-size:13px;}' ...
        '.meta-table th{width:28%;text-align:left;padding:6px 10px;background:#f1f5f9;border:1px solid #e2e8f0;color:#334155;}' ...
        '.meta-table td{padding:6px 10px;border:1px solid #e2e8f0;color:#111827;}' ...
        '.meta-table code{font-family:Consolas,"Courier New",monospace;white-space:pre-wrap;word-break:break-word;}' ...
        '.table-wrap{overflow-x:auto;}' ...
        '.data-table{width:100%;border-collapse:collapse;font-size:12.5px;}' ...
        '.data-table th{background:#0f2a5f;color:#ffffff;padding:7px 8px;text-align:left;border:1px solid #0f2a5f;}' ...
        '.data-table td{padding:6px 8px;border:1px solid #e2e8f0;color:#111827;}' ...
        '.data-table tbody tr:nth-child(even){background:#f8fafc;}' ...
        '.footer{text-align:center;font-size:12px;color:#64748b;margin-top:18px;padding-top:10px;border-top:1px solid #e2e8f0;}' ...
        '@media print{@page{size:A4;margin:14mm;}body{background:#ffffff;padding:0;}.card,.kpi,.header,.note-box{break-inside:avoid;}}' ...
    ];

    htmlStr = sprintf([ ...
        '<!DOCTYPE html>\n' ...
        '<html lang="vi">\n' ...
        '<head>\n' ...
        '<meta charset="UTF-8">\n' ...
        '<meta name="viewport" content="width=device-width, initial-scale=1.0">\n' ...
        '<title>%s - Phương pháp tính</title>\n' ...
        '<style>%s</style>\n' ...
        '</head>\n' ...
        '<body>\n' ...
        '<main class="page">\n' ...
        '<header class="header">\n' ...
        '  <h1>Phương pháp tính: %s</h1>\n' ...
        '  <div class="sub">%s</div>\n' ...
        '</header>\n' ...
        '%s%s%s%s%s' ...
        '<footer class="footer">Đồ án Thực hành Phương pháp tính · Trường ĐH KHTN - ĐHQG TP.HCM · Khoa ĐTVT · Lớp 24DTV_DKD1 · GVHD: Huỳnh Quốc Thịnh</footer>\n' ...
        '</main>\n' ...
        '</body>\n' ...
        '</html>\n'], ...
        escapeHtml(titleStr), css, escapeHtml(titleStr), escapeHtml(subtitleStr), ...
        kpiBlock, noteBlock, inputsBlock, imgBlock, tableBlock);

    % Ghi nhi phan UTF-8 tranh loi ma hoa Windows-1252 tren R2020b
    utf8Bytes = unicode2native(htmlStr, 'UTF-8');
    fid = fopen(outPath, 'wb');
    if fid == -1
        error('PPT:ExportHtmlFailed', 'Không thể mở tệp để ghi báo cáo HTML: %s', outPath);
    end
    cleaner = onCleanup(@() fclose(fid)); %#ok<NASGU>
    fwrite(fid, utf8Bytes, 'uint8');
end

function s = getFieldStr(st, fieldName, defaultVal)
    if isfield(st, fieldName) && ~isempty(st.(fieldName))
        s = toDisplayStr(st.(fieldName));
    else
        s = defaultVal;
    end
end

function txt = toDisplayStr(val)
    if isempty(val)
        txt = '';
    elseif ischar(val)
        txt = val;
    elseif isstring(val)
        if any(ismissing(val))
            txt = '';
        else
            txt = char(strjoin(val(:), ' '));
        end
    elseif islogical(val)
        if val
            txt = 'true';
        else
            txt = 'false';
        end
    elseif isnumeric(val)
        if isscalar(val)
            if isnan(val)
                txt = '-';
            else
                txt = sprintf('%.10g', double(val));
            end
        else
            txt = strjoin(arrayfun(@(v) sprintf('%.6g', double(v)), val(:).', 'UniformOutput', false), ', ');
        end
    else
        txt = '';
    end
end

function out = escapeHtml(s)
    out = char(s);
    out = strrep(out, '&', '&amp;');
    out = strrep(out, '<', '&lt;');
    out = strrep(out, '>', '&gt;');
    out = strrep(out, '"', '&quot;');
    out = strrep(out, '''', '&#39;');
end
