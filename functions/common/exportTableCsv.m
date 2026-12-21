function exportTableCsv(filePath, colNames, tableData)
% EXPORTTABLECSV Xuat bang du lieu ra file CSV chuan RFC 4180 co UTF-8 BOM.
%   exportTableCsv(filePath, colNames, tableData)
%   Tuong thich Excel Windows (hien thi dung tieng Viet co dau, khong loi font).

    if ~(ischar(filePath) || isstring(filePath)) || isempty(strtrim(char(filePath)))
        error('PPT:InvalidFilePath', 'Đường dẫn tệp CSV đầu ra không hợp lệ.');
    end
    filePath = char(strtrim(filePath));

    % Chuan hoa tableData thanh cell array 2D
    if isempty(tableData)
        dataCell = cell(0, numel(colNames));
    elseif istable(tableData)
        if isempty(colNames)
            colNames = tableData.Properties.VariableNames;
        end
        dataCell = table2cell(tableData);
    elseif iscell(tableData)
        dataCell = tableData;
    elseif isnumeric(tableData) || islogical(tableData)
        dataCell = num2cell(tableData);
    elseif isstring(tableData)
        dataCell = cellstr(tableData);
    else
        error('PPT:InvalidTableData', 'Dữ liệu bảng cần xuất phải ở dạng cell, numeric, string hoặc table.');
    end

    if isstring(colNames)
        colNames = cellstr(colNames);
    elseif ischar(colNames)
        colNames = {colNames};
    end

    lines = {};
    if ~isempty(colNames)
        hdrEsc = cellfun(@(s) escapeCsvField(toCellText(s)), colNames(:).', 'UniformOutput', false);
        lines{end+1, 1} = strjoin(hdrEsc, ',');
    end

    [nRows, nCols] = size(dataCell);
    for r = 1:nRows
        rowEsc = cell(1, nCols);
        for c = 1:nCols
            rowEsc{c} = escapeCsvField(toCellText(dataCell{r, c}));
        end
        lines{end+1, 1} = strjoin(rowEsc, ','); %#ok<AGROW>
    end

    csvText = [strjoin(lines, sprintf('\r\n')) sprintf('\r\n')];
    utf8Bytes = unicode2native(csvText, 'UTF-8');

    fid = fopen(filePath, 'wb');
    if fid == -1
        error('PPT:CannotWriteFile', 'Không thể mở tệp để ghi CSV: %s', filePath);
    end
    cleaner = onCleanup(@() fclose(fid)); %#ok<NASGU>

    % Ghi UTF-8 BOM (EF BB BF) de Excel Windows nhan dung dau tieng Viet
    fwrite(fid, uint8([239 187 191]), 'uint8');
    fwrite(fid, utf8Bytes, 'uint8');
end

function txt = toCellText(val)
    if isempty(val)
        txt = '';
    elseif ischar(val)
        txt = val;
    elseif isstring(val)
        if ismissing(val)
            txt = '';
        else
            txt = char(val);
        end
    elseif islogical(val)
        if val
            txt = 'true';
        else
            txt = 'false';
        end
    elseif isnumeric(val)
        if isnan(val)
            txt = '';
        else
            txt = sprintf('%.12g', double(val));
        end
    else
        txt = '';
    end
end

function out = escapeCsvField(s)
    s = char(s);
    if any(s == ',' | s == '"' | s == sprintf('\n') | s == sprintf('\r'))
        out = ['"' strrep(s, '"', '""') '"'];
    else
        out = s;
    end
end
