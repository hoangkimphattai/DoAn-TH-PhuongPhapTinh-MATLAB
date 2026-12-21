function [fHandle, cleanStr] = parseOdeInput(exprStr)
% PARSEODEINPUT Chuyen chuoi ve phai ODE f(x, y) thanh function handle @(x, y) an toan.
%   [fHandle, cleanStr] = parseOdeInput(exprStr)
%   Ho tro tien to y'=, y’= (U+2019), dy/dx=, f(x,y)=, @(x,y), ten ham Viet (ln, lg,
%   tg, cotg, arctg, cbrt), nhan ngam (2xy, xe^x, y sin(x)), khong dung syms.

    if isa(exprStr, 'function_handle')
        fHandle = exprStr;
        cleanStr = func2str(exprStr);
        return;
    end
    if isstring(exprStr)
        exprStr = char(strjoin(exprStr(:), ' '));
    end
    if ~ischar(exprStr) || isempty(strtrim(exprStr))
        error('PPT:EmptyExpression', 'Biểu thức phương trình vi phân y'' = f(x, y) không được để trống.');
    end

    raw = strtrim(exprStr);

    % Cat cac tien to thuong gap cua phuong trinh vi phan cap 1 (ke ca dau nhay cong U+2019/U+2032)
    primeChars = ['''' char(8217) char(8242)];
    raw = regexprep(raw, '^\s*@\s*\(\s*[xX]\s*,\s*[yY]\s*\)\s*', '');
    raw = regexprep(raw, '^\s*d\s*[yY]\s*/\s*d\s*[xX]\s*=\s*', '', 'ignorecase');
    raw = regexprep(raw, ['^\s*[yY]\s*[' primeChars ']\s*(?:\(\s*[xX]\s*\))?\s*=\s*'], '', 'ignorecase');
    raw = regexprep(raw, '^\s*[fF]\s*\(\s*[xX]\s*,\s*[yY]\s*\)\s*=\s*', '', 'ignorecase');
    raw = strtrim(raw);

    if isempty(raw)
        error('PPT:EmptyExpression', 'Vế phải f(x, y) của phương trình vi phân không được để trống.');
    end

    [cleanStr, rawHandle] = parseMathCore(raw, {'x', 'y'});
    fHandle = @(x, y) evalOdeSafe(rawHandle, x, y);

    % Kiem thu da diem (tranh ky di x=0 hoac y=0) ca vo huong lan vector 2 phan tu
    probePts = { ...
        [0.5, 1.25], [1.0, 2.0]; ...
        [1.5, 2.3],  [2.0, 4.0]; ...
        [2.0, 3.0],  [0.5, 1.5]; ...
        [-0.7, -0.3],[0.8, 1.2]; ...
        [0.2, 0.4],  [-0.5, -0.9]};
    anyValid = false;
    lastErr = '';
    for k = 1:size(probePts, 1)
        try
            valVec = fHandle(probePts{k, 1}, probePts{k, 2});
            valSc  = fHandle(probePts{k, 1}(1), probePts{k, 2}(1));
            if isnumeric(valVec) && isequal(size(valVec), [1 2]) && isnumeric(valSc) && isscalar(valSc)
                anyValid = true;
                break;
            end
        catch ME
            lastErr = ME.message;
        end
    end
    if ~anyValid
        error('PPT:InvalidExpression', ...
            'Biểu thức ODE "%s" không hợp lệ (chỉ dùng biến x, y và các hàm toán học MATLAB). Chi tiết: %s', ...
            exprStr, lastErr);
    end
end

function val = evalOdeSafe(rawHandle, x, y)
    val = rawHandle(x, y);
    if isscalar(val)
        if ~isscalar(x)
            val = repmat(val, size(x));
        elseif ~isscalar(y)
            val = repmat(val, size(y));
        end
    end
end
