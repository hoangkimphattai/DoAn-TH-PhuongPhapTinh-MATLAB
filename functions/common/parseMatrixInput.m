function [A, b, info] = parseMatrixInput(aInput, bInput, allowRect)
% PARSEMATRIXINPUT Phan tich ma tran A va vector b an toan (khong dung str2num/eval).
%   [A, b, info] = parseMatrixInput(aInput, bInput)            -> yeu cau A vuong n x n
%   [A, b, info] = parseMatrixInput(aInput, bInput, allowRect) -> cho phep m x n khi allowRect=true
%   Tai dung parseNumericVector theo tung dong, tu bo dong trong dau/cuoi (Ctrl+Enter uitextarea).

    if nargin < 3 || isempty(allowRect)
        allowRect = false;
    end
    allowRect = logical(allowRect);

    % 1) Phan tich ma tran A
    if isnumeric(aInput)
        if isempty(aInput)
            error('PPT:EmptyMatrix', 'Ma trận hệ số A không được để trống.');
        end
        if ndims(aInput) > 2 %#ok<ISMAT>
            error('PPT:DimensionMismatch', 'Ma trận hệ số A phải là mảng 2 chiều.');
        end
        A = double(aInput);
    elseif ischar(aInput) || isstring(aInput) || iscellstr(aInput) || iscell(aInput)
        rawA = normalizeTextBlock(aInput);
        if isempty(rawA)
            error('PPT:EmptyMatrix', 'Vui lòng nhập ma trận hệ số A.');
        end
        assertSafeMatrixText(rawA, 'ma trận A');

        % Bo ngoac vuong bao ngoai [ ... ] neu co
        rawA = regexprep(rawA, '^\s*\[', '');
        rawA = regexprep(rawA, '\]\s*$', '');
        rawA = strtrim(rawA);

        % Tach dong theo ';' hoac ky tu xuong dong, bo dong trong dau/cuoi
        rawRows = regexp(rawA, '[;\r\n]+', 'split');
        rows = {};
        for i = 1:numel(rawRows)
            lineStr = strtrim(rawRows{i});
            if ~isempty(lineStr)
                rows{end+1} = lineStr; %#ok<AGROW>
            end
        end
        if isempty(rows)
            error('PPT:EmptyMatrix', 'Vui lòng nhập ma trận hệ số A.');
        end

        m = numel(rows);
        if m > 200
            error('PPT:MatrixSizeOutOfRange', ...
                'Số hàng của ma trận A (%d) vượt quá giới hạn tối đa 200.', m);
        end

        firstRow = parseNumericVector(rows{1}, 'hàng 1 của ma trận A');
        n = numel(firstRow);
        if n > 200
            error('PPT:MatrixSizeOutOfRange', ...
                'Số cột của ma trận A (%d) vượt quá giới hạn tối đa 200.', n);
        end

        A = zeros(m, n);
        A(1, :) = firstRow;
        for i = 2:m
            rowVec = parseNumericVector(rows{i}, sprintf('hàng %d của ma trận A', i));
            if numel(rowVec) ~= n
                error('PPT:DimensionMismatch', ...
                    'Hàng %d của ma trận A có %d phần tử nhưng hàng 1 có %d phần tử.', i, numel(rowVec), n);
            end
            A(i, :) = rowVec;
        end
    else
        error('PPT:InvalidVector', 'Định dạng ma trận A không được hỗ trợ.');
    end

    [m, n] = size(A);
    if any(~isfinite(A(:))) || ~isreal(A)
        error('PPT:InvalidVector', 'Ma trận A chỉ được chứa các số thực hữu hạn.');
    end
    if m < 2 || n < 2 || m > 200 || n > 200
        error('PPT:MatrixSizeOutOfRange', ...
            'Kích thước ma trận A (%dx%d) phải nằm trong khoảng từ 2×2 đến 200×200.', m, n);
    end
    if ~allowRect && m ~= n
        error('PPT:NonSquareMatrix', ...
            'Ma trận A (%dx%d) không vuông. Chỉ phương pháp Gauss-Jordan (RREF) hỗ trợ hệ chữ nhật m×n.', m, n);
    end

    % 2) Phan tich vector ve phai b
    if isnumeric(bInput)
        if isempty(bInput)
            error('PPT:EmptyMatrix', 'Vector vế phải b không được để trống.');
        end
        b = double(bInput(:));
    elseif ischar(bInput) || isstring(bInput) || iscellstr(bInput) || iscell(bInput)
        rawB = normalizeTextBlock(bInput);
        if isempty(rawB)
            error('PPT:EmptyMatrix', 'Vui lòng nhập vector vế phải b.');
        end
        assertSafeMatrixText(rawB, 'vector b');
        rawB = regexprep(rawB, '[\r\n]+', ' ');
        bVec = parseNumericVector(rawB, 'vector b');
        b = double(bVec(:));
    else
        error('PPT:InvalidVector', 'Định dạng vector b không được hỗ trợ.');
    end

    if any(~isfinite(b)) || ~isreal(b)
        error('PPT:InvalidVector', 'Vector b chỉ được chứa các số thực hữu hạn.');
    end
    if numel(b) ~= m
        error('PPT:DimensionMismatch', ...
            'Số phần tử của vector b (%d) phải bằng số hàng của ma trận A (%d).', numel(b), m);
    end

    info = struct( ...
        'm', m, ...
        'n', n, ...
        'isSquare', m == n, ...
        'note', sprintf('Đã đọc hệ %d phương trình, %d ẩn hợp lệ.', m, n));
end

function txt = normalizeTextBlock(val)
    if iscell(val)
        lines = cellfun(@char, val(:), 'UniformOutput', false);
        txt = strtrim(strjoin(lines, sprintf('\n')));
    elseif isstring(val)
        txt = strtrim(char(strjoin(val(:), sprintf('\n'))));
    else
        txt = strtrim(char(val));
    end
end

function assertSafeMatrixText(raw, label)
    % Chan ky tu / lenh nguy hiem truoc khi giao tung dong cho parseNumericVector
    if ~isempty(regexp(raw, '[''"{}@~!$%&\\|<>?]', 'once'))
        error('PPT:UnsafeExpression', 'Dữ liệu %s chứa ký tự không được phép.', label);
    end
    badKw = {'system', 'eval', 'feval', 'unix', 'dos', 'delete', 'rmdir', 'mkdir', 'str2func', 'str2num', 'java', 'py'};
    ids = regexp(raw, '[A-Za-z_][A-Za-z0-9_]*', 'match');
    for k = 1:numel(ids)
        if any(strcmpi(ids{k}, badKw))
            error('PPT:UnsafeExpression', 'Dữ liệu %s chứa lệnh không được phép "%s".', label, ids{k});
        end
    end
end
