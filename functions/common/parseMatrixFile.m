function [A, b, info] = parseMatrixFile(filePath)
% PARSEMATRIXFILE Doc tep CSV/TXT chua ma tran mo rong [A|b] kich thuoc m x (n+1).
%   [A, b, info] = parseMatrixFile(filePath)
%   Boc UTF-8 BOM, tu nhan dang phan cach ',', ';', tab, khoang trang; ho tro CSV Excel
%   vung Viet Nam dung dau ';' phan cach cot va dau ',' thap phan; khong dung str2num/eval.

    if ~(ischar(filePath) || isstring(filePath)) || isempty(strtrim(char(filePath)))
        error('PPT:InvalidMatrixFile', 'Đường dẫn tệp ma trận [A|b] không hợp lệ.');
    end
    filePath = char(strtrim(filePath));
    if ~isfile(filePath)
        error('PPT:InvalidMatrixFile', 'Không tìm thấy tệp ma trận: %s', filePath);
    end

    [~, ~, ext] = fileparts(filePath);
    ext = lower(ext);
    if ~any(strcmp(ext, {'.csv', '.txt', '.tsv'}))
        error('PPT:InvalidMatrixFile', ...
            'Định dạng "%s" chưa được hỗ trợ cho ma trận [A|b]. Hãy chọn tệp .csv, .txt hoặc .tsv.', ext);
    end

    fid = fopen(filePath, 'rb');
    if fid == -1
        error('PPT:InvalidMatrixFile', 'Không thể mở tệp ma trận để đọc: %s', filePath);
    end
    cleaner = onCleanup(@() fclose(fid)); %#ok<NASGU>
    rawBytes = fread(fid, Inf, '*uint8').';

    if isempty(rawBytes)
        error('PPT:InvalidMatrixFile', 'Tệp ma trận rỗng.');
    end

    % Boc UTF-8 BOM (EF BB BF) neu co
    if numel(rawBytes) >= 3 && isequal(rawBytes(1:3), uint8([239 187 191]))
        rawBytes = rawBytes(4:end);
    end
    text = native2unicode(rawBytes, 'UTF-8');

    % Tach dong, loai dong trong va dong chu thich (# hoac %)
    rawLines = regexp(text, '\r\n|\n|\r', 'split');
    lines = {};
    for i = 1:numel(rawLines)
        ln = strtrim(rawLines{i});
        if ~isempty(ln) && ln(1) ~= '#' && ln(1) ~= '%'
            lines{end+1} = ln; %#ok<AGROW>
        end
    end
    if numel(lines) < 2
        error('PPT:InvalidMatrixFile', 'Tệp [A|b] phải chứa ít nhất 2 hàng số hợp lệ.');
    end

    % Tu dong phat hien dau phan cach va dong tieu de (neu dong 1 la chu)
    skippedHeader = false;
    [delim, delimName, vnDecimalComma] = detectDelimiter(lines);
    [okFirst, firstVals] = tryParseRow(lines{1}, delim, vnDecimalComma);
    startIdx = 1;
    if ~okFirst
        if numel(lines) < 3
            error('PPT:InvalidMatrixFile', 'Dòng đầu không phải số hợp lệ và tệp không đủ 2 hàng dữ liệu.');
        end
        skippedHeader = true;
        startIdx = 2;
        [delim, delimName, vnDecimalComma] = detectDelimiter(lines(startIdx:end));
        [okSecond, firstVals] = tryParseRow(lines{startIdx}, delim, vnDecimalComma);
        if ~okSecond
            error('PPT:InvalidMatrixFile', 'Không thể đọc dữ liệu số từ tệp ma trận [A|b].');
        end
    end

    nRows = numel(lines) - startIdx + 1;
    nTotalCols = numel(firstVals);
    if nTotalCols < 3
        error('PPT:InvalidMatrixFile', ...
            'Ma trận mở rộng [A|b] phải có ít nhất 3 cột (tối thiểu 2 ẩn + 1 cột b); hiện đọc được %d cột.', nTotalCols);
    end
    nColsA = nTotalCols - 1;
    if nRows < 2 || nRows > 200 || nColsA < 2 || nColsA > 200
        error('PPT:MatrixSizeOutOfRange', ...
            'Kích thước hệ đọc từ tệp (%dx%d) vượt ngoài phạm vi cho phép 2×2 đến 200×200.', nRows, nColsA);
    end

    M = zeros(nRows, nTotalCols);
    M(1, :) = firstVals;
    for r = 2:nRows
        [okRow, rowVals] = tryParseRow(lines{startIdx + r - 1}, delim, vnDecimalComma);
        if ~okRow
            error('PPT:InvalidMatrixFile', 'Hàng dữ liệu thứ %d chứa giá trị không hợp lệ.', r);
        end
        if numel(rowVals) ~= nTotalCols
            error('PPT:DimensionMismatch', ...
                'Hàng dữ liệu thứ %d có %d cột nhưng hàng đầu có %d cột.', r, numel(rowVals), nTotalCols);
        end
        M(r, :) = rowVals;
    end

    A = M(:, 1:nColsA);
    b = M(:, end);
    info = struct( ...
        'filePath', filePath, ...
        'm', nRows, ...
        'n', nColsA, ...
        'delimiter', delimName, ...
        'skippedHeader', skippedHeader, ...
        'note', sprintf('Đã nhập hệ %dx%d từ tệp (%s).', nRows, nColsA, delimName));
end

function [delim, delimName, vnDecimalComma] = detectDelimiter(lines)
    sampleLine = lines{min(2, numel(lines))};
    if contains(sampleLine, ';')
        delim = ';';
        delimName = 'CSV phân cách ";"';
        vnDecimalComma = true;
    elseif contains(sampleLine, sprintf('\t'))
        delim = sprintf('\t');
        delimName = 'TSV phân cách Tab';
        vnDecimalComma = false;
    elseif contains(sampleLine, ',')
        delim = ',';
        delimName = 'CSV phân cách ","';
        vnDecimalComma = false;
    else
        delim = 'whitespace';
        delimName = 'phân cách khoảng trắng';
        vnDecimalComma = false;
    end
end

function [ok, vals] = tryParseRow(lineStr, delim, vnDecimalComma)
    ok = false;
    vals = [];
    if strcmp(delim, 'whitespace')
        toks = regexp(strtrim(lineStr), '\S+', 'match');
    else
        toks = strsplit(lineStr, delim);
    end
    toks = cellfun(@(s) stripQuotes(strtrim(s)), toks, 'UniformOutput', false);
    % Bo o trong o cuoi neu file co dau phan cach du cuoi dong
    while ~isempty(toks) && isempty(toks{end})
        toks(end) = [];
    end
    if isempty(toks)
        return;
    end

    out = zeros(1, numel(toks));
    for k = 1:numel(toks)
        tok = toks{k};
        if isempty(tok)
            return;
        end
        if vnDecimalComma && contains(tok, ',') && ~contains(tok, '.')
            tok = strrep(tok, ',', '.');
        end
        if ~isempty(regexp(tok, '[''"{}@~!$%&\\|<>?]', 'once'))
            return;
        end
        try
            v = parseNumericVector(tok, 'ô ma trận');
            if ~isscalar(v) || ~isfinite(v) || ~isreal(v)
                return;
            end
            out(k) = v;
        catch
            return;
        end
    end
    vals = out;
    ok = true;
end

function s = stripQuotes(s)
    if numel(s) >= 2 && s(1) == '"' && s(end) == '"'
        s = strtrim(s(2:(end-1)));
    end
end
