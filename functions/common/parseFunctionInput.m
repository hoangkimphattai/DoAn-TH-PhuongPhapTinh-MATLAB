function [fHandle, cleanStr, symExpr] = parseFunctionInput(exprStr)
% PARSEFUNCTIONINPUT Chuyen chuoi ham so f(x) thanh function handle vector hoa an toan.
%   Ho tro: ln(x), lg(x), arcsin/arccos/arctan, hang so e (khong pha 1e-5),
%   pi, nhan ngam (2x, 2(x+1), 2sin(x)), tu dong vector hoa (.*, ./, .^).
%   Khong phu thuoc cung Symbolic Math Toolbox (symExpr = [] neu khong co).

    if isstring(exprStr)
        exprStr = char(exprStr);
    end
    if ~ischar(exprStr) || isempty(strtrim(exprStr))
        error('PPT:EmptyExpression', 'Biểu thức hàm số không được để trống.');
    end

    raw = strtrim(exprStr);

    % Cho phep nhap dang "f(x) = ...", "y = ...", "phi(x) = ..." hoac "@(x) ..."
    raw = regexprep(raw, '^\s*@\s*\(\s*[xX]\s*\)\s*', '');
    raw = regexprep(raw, '^\s*[A-Za-z_][A-Za-z0-9_]*\s*(\(\s*[xX]\s*\))?\s*=\s*', '');
    raw = strtrim(raw);

    % Chan cac lenh he thong / ham nguy hiem
    forbidden = {'system', 'eval', 'feval', 'unix', 'dos', 'delete', ...
                 'rmdir', 'mkdir', 'fopen', 'fclose', 'fwrite', 'fread', ...
                 'webread', 'webwrite', 'urlread', 'java', 'py\.', '!', ';'};
    for k = 1:numel(forbidden)
        if ~isempty(regexpi(raw, ['(^|[^A-Za-z0-9_])' forbidden{k}], 'once'))
            error('PPT:UnsafeExpression', 'Biểu thức chứa từ khóa hoặc ký tự không được phép.');
        end
    end

    % Chuan hoa ten bien X -> x (chi khi dung doc lap)
    s = regexprep(raw, '(?<![A-Za-z0-9_])X(?![A-Za-z0-9_])', 'x');

    % Chuan hoa cac ham toan hoc quen thuoc
    s = regexprep(s, '(?<![A-Za-z0-9_])ln\s*\(', 'log(');
    s = regexprep(s, '(?<![A-Za-z0-9_])lg\s*\(', 'log10(');
    s = regexprep(s, '(?<![A-Za-z0-9_])arcsin\s*\(', 'asin(');
    s = regexprep(s, '(?<![A-Za-z0-9_])arccos\s*\(', 'acos(');
    s = regexprep(s, '(?<![A-Za-z0-9_])arctan\s*\(', 'atan(');

    % Xu ly hang so e (bao toan ky hieu khoa hoc nhu 1e-5, 2.5e+3)
    % Truong hop 2e^x hoac (x+1)e^x
    s = regexprep(s, '([0-9)])\s*e\s*\^', '$1*exp(1)^');
    % Truong hop hang so e dung doc lap (khong co chu so hoac dau cham ngay truoc)
    s = regexprep(s, '(?<![0-9A-Za-z_.])e(?![0-9A-Za-z_])', 'exp(1)');

    % Chen dau nhan ngam an toan (khong lam hong 1e-5 hay ten ham sin/cos/...)
    funcList = 'sin|cos|tan|cot|sec|csc|asin|acos|atan|sinh|cosh|tanh|exp|log|log10|log2|sqrt|abs|nthroot|sign';
    s = regexprep(s, ['([0-9)])\s*((' funcList ')\s*\()'], '$1*$2');
    s = regexprep(s, '([0-9])\s*(x(?![A-Za-z0-9_])|pi(?![A-Za-z0-9_])|\()', '$1*$2');
    s = regexprep(s, '(\))\s*([0-9]|x(?![A-Za-z0-9_])|pi(?![A-Za-z0-9_])|\()', '$1*$2');
    s = regexprep(s, '(?<![A-Za-z0-9_])(x|pi)\s*(\()', '$1*$2');
    s = regexprep(s, '(?<![A-Za-z0-9_])(pi)\s*(x(?![A-Za-z0-9_])|[0-9])', '$1*$2');
    s = regexprep(s, '(?<![A-Za-z0-9_])(x)\s*(pi(?![A-Za-z0-9_]))', '$1*$2');

    % Tu dong vector hoa phep toan *, /, ^
    s = regexprep(s, '(?<!\.)\*', '.*');
    s = regexprep(s, '(?<!\.)/', './');
    s = regexprep(s, '(?<!\.)\^', '.^');
    cleanStr = s;

    % Tao function handle va bao boc ho tro ham hang (f(x) = 5 -> tra ve cung kich thuoc x)
    try
        rawHandle = str2func(['@(x) ' cleanStr]);
    catch ME
        error('PPT:InvalidExpression', 'Không thể phân tích biểu thức "%s": %s', exprStr, ME.message);
    end

    fHandle = @(x) evalVectorSafe(rawHandle, x);

    % Kiem thu nhanh tai vai diem de phat hien loi cu phap / ten bien la
    testPts = [0.5, 1.25, 2.3, -0.7];
    anyValid = false;
    lastErr = '';
    for k = 1:numel(testPts)
        try
            val = fHandle(testPts(k));
            if isnumeric(val) && isscalar(val)
                anyValid = true;
                break;
            end
        catch ME
            lastErr = ME.message;
        end
    end
    if ~anyValid
        error('PPT:InvalidExpression', ...
            'Biểu thức "%s" không hợp lệ (chỉ dùng biến x và các hàm toán học MATLAB). Chi tiết: %s', ...
            exprStr, lastErr);
    end

    % Tuy chon tao bieu thuc symbolic neu may co Symbolic Math Toolbox
    symExpr = [];
    if nargout >= 3 && license('test', 'Symbolic_Toolbox') && exist('syms', 'file') > 0
        try
            xSym = sym('x');
            symExpr = rawHandle(xSym);
        catch
            symExpr = [];
        end
    end
end

function y = evalVectorSafe(rawHandle, x)
    y = rawHandle(x);
    if isscalar(y) && ~isscalar(x)
        y = repmat(y, size(x));
    end
end
