function [x, y, info] = parseTableFile(filePath)
% PARSETABLEFILE Doc file du lieu .csv / .txt / .tsv / .xlsx / .xls thanh cap mang (x, y).
%   [x, y, info] = parseTableFile(filePath)
%   Tu dong nhan dien dinh dang 2 cot (N x 2) hoac 2 hang (2 x N), bo dong tieu de.

    if ~(ischar(filePath) || isstring(filePath)) || isempty(strtrim(char(filePath)))
        error('PPT:InvalidFilePath', 'Đường dẫn tệp dữ liệu không hợp lệ.');
    end
    filePath = char(strtrim(filePath));
    if ~isfile(filePath)
        error('PPT:FileNotFound', 'Không tìm thấy tệp dữ liệu: %s', filePath);
    end

    [~, ~, ext] = fileparts(filePath);
    ext = lower(ext);
    if ~any(strcmp(ext, {'.csv', '.txt', '.tsv', '.xlsx', '.xls'}))
        error('PPT:UnsupportedFormat', 'Định dạng "%s" chưa được hỗ trợ. Chỉ nhận .csv, .txt, .tsv, .xlsx hoặc .xls.', ext);
    end

    try
        M = readmatrix(filePath, 'OutputType', 'double');
    catch ME
        error('PPT:ReadFileError', 'Không thể đọc tệp dữ liệu "%s": %s', filePath, ME.message);
    end

    if isempty(M) || ~isnumeric(M)
        error('PPT:EmptyDataFile', 'Tệp dữ liệu không chứa bảng số hợp lệ.');
    end

    % Loai bo cac hang/cot toan NaN (dong tieu de hoac o trong trong Excel)
    M = M(~all(isnan(M), 2), ~all(isnan(M), 1));
    [nRows, nCols] = size(M);

    if nRows == 2 && nCols >= 2 && nCols > nRows
        xRaw = M(1, :);
        yRaw = M(2, :);
        orientation = '2 hàng (2 x N)';
    elseif nCols >= 2 && nRows >= 2
        xRaw = M(:, 1).';
        yRaw = M(:, 2).';
        orientation = '2 cột (N x 2)';
    else
        error('PPT:InvalidTableShape', ...
            'Bảng dữ liệu phải có ít nhất 2 điểm (2 cột x, y hoặc 2 hàng x, y); hiện đọc được kích thước %dx%d.', nRows, nCols);
    end

    % Loai cap (NaN, NaN) o mep neu con sot
    bothNan = isnan(xRaw) & isnan(yRaw);
    xRaw = xRaw(~bothNan);
    yRaw = yRaw(~bothNan);

    if numel(xRaw) < 2
        error('PPT:InsufficientPoints', 'Tệp dữ liệu cần ít nhất 2 cặp giá trị (x, y) hợp lệ.');
    end
    if numel(xRaw) > 1e6
        error('PPT:VectorTooLarge', 'Số điểm dữ liệu (%d) vượt quá giới hạn 1.000.000.', numel(xRaw));
    end
    if any(~isfinite(xRaw)) || any(~isreal(xRaw)) || any(~isfinite(yRaw)) || any(~isreal(yRaw))
        error('PPT:NonFiniteData', 'Tệp chứa ô trống hoặc giá trị không phải số thực hữu hạn trong cặp (x, y).');
    end

    x = double(xRaw(:).');
    y = double(yRaw(:).');
    info = struct( ...
        'filePath', filePath, ...
        'nPoints', numel(x), ...
        'orientation', orientation, ...
        'note', sprintf('Đã nhập %d cặp điểm (x, y) theo dạng %s.', numel(x), orientation));
end
