function [fHandle, cleanStr, symExpr] = parseFunctionInput(exprStr, mode)
% PARSEFUNCTIONINPUT Chuyen chuoi ham so f(x) thanh function handle vector hoa an toan.
%   [fHandle, cleanStr, symExpr] = parseFunctionInput(exprStr)
%   [fHandle, cleanStr, symExpr] = parseFunctionInput(exprStr, mode)
%   mode: 'expr' (mac dinh, cho f(x)=0; tu dong doi LHS=RHS thanh (LHS)-(RHS))
%         'fixedpoint' (cho ham lap x = phi(x); cat bo tien to x = / phi(x) =)
%   Dung danh sach cho phep (strict whitelist) cho dinh danh va toan tu;
%   khong phu thuoc Symbolic Math Toolbox (symExpr = [] khi khong yeu cau).

    if nargin < 2 || isempty(mode)
        mode = 'expr';
    end
    mode = lower(strtrim(char(mode)));

    if isstring(exprStr)
        exprStr = char(strjoin(exprStr(:), ' '));
    end
    if ~ischar(exprStr) || isempty(strtrim(exprStr))
        error('PPT:EmptyExpression', 'Biểu thức hàm số không được để trống.');
    end

    raw = strtrim(exprStr);

    % Chuan hoa ky tu toan hoc Unicode va toan tu luy thua Python (**)
    raw = strrep(raw, char(8722), '-');  % Unicode minus U+2212
    raw = strrep(raw, char(8211), '-');  % En-dash
    raw = strrep(raw, char(8212), '-');  % Em-dash
    raw = strrep(raw, char(215),  '*');  % Multiplication sign ×
    raw = strrep(raw, char(183),  '*');  % Middle dot ·
    raw = strrep(raw, char(247),  '/');  % Division sign ÷
    raw = strrep(raw, char(178),  '^2'); % Superscript 2
    raw = strrep(raw, char(179),  '^3'); % Superscript 3
    raw = strrep(raw, '**',       '^');

    % Bo tien to @(x) neu co
    raw = regexprep(raw, '^\s*@\s*\(\s*[xX]\s*\)\s*', '');

    % Xu ly dau '=' theo ngu canh: expr (f(x)=0) hay fixedpoint (x = phi(x))
    if strcmp(mode, 'fixedpoint')
        raw = regexprep(raw, '^\s*(?:x|X|phi|psi|g|f|y)\s*(?:\(\s*[xX]\s*\))?\s*=\s*', '', 'ignorecase');
    else
        raw = regexprep(raw, '^\s*(?:f|g|h|y|phi|psi)\s*(?:\(\s*[xX]\s*\))?\s*=\s*', '', 'ignorecase');
        eqIdx = strfind(raw, '=');
        if ~isempty(eqIdx)
            if numel(eqIdx) > 1
                error('PPT:InvalidExpression', 'Biểu thức "%s" chứa nhiều hơn một dấu "=".', exprStr);
            end
            lhs = strtrim(raw(1:(eqIdx - 1)));
            rhs = strtrim(raw((eqIdx + 1):end));
            if isempty(lhs) || isempty(rhs)
                error('PPT:InvalidExpression', 'Phương trình "%s" thiếu vế trái hoặc vế phải quanh dấu "=".', exprStr);
            end
            raw = sprintf('(%s) - (%s)', lhs, rhs);
        end
    end
    raw = strtrim(raw);
    if isempty(raw)
        error('PPT:EmptyExpression', 'Biểu thức hàm số không được để trống.');
    end

    % Chan ngay cac ky tu khong thuoc cu phap toan hoc an toan
    if ~isempty(regexp(raw, '[''"{}@~;!%$&\\|<>?\[\]=]', 'once'))
        error('PPT:UnsafeExpression', 'Biểu thức chứa ký tự hoặc cú pháp không được phép.');
    end

    % Chuan hoa ten bien X -> x khi dung doc lap
    s = regexprep(raw, '(?<![A-Za-z0-9_])X(?![A-Za-z0-9_])', 'x');

    % Chuan hoa cac ten ham quen thuoc trong giao trinh tieng Viet
    s = regexprep(s, '(?<![A-Za-z0-9_])ln\s*\(', 'log(');
    s = regexprep(s, '(?<![A-Za-z0-9_])lg\s*\(', 'log10(');
    s = regexprep(s, '(?<![A-Za-z0-9_])arcsin\s*\(', 'asin(');
    s = regexprep(s, '(?<![A-Za-z0-9_])arccos\s*\(', 'acos(');
    s = regexprep(s, '(?<![A-Za-z0-9_])arctan\s*\(', 'atan(');
    s = regexprep(s, '(?<![A-Za-z0-9_])arctg\s*\(', 'atan(');
    s = regexprep(s, '(?<![A-Za-z0-9_])cotg\s*\(', 'cot(');
    s = regexprep(s, '(?<![A-Za-z0-9_])tg\s*\(', 'tan(');
    s = rewriteCbrt(s);

    % Xu ly hang so e (bao toan ky hieu khoa hoc 1e-5, 2.5e+3, 1E6)
    % 1) Truong hop 2e^x, (x+1)e^x, xe^x, pi e^x
    s = regexprep(s, '([0-9)]|(?<![A-Za-z0-9_])x|(?<![A-Za-z0-9_])pi)\s*e\s*\^', '$1*exp(1)^');
    % 2) Truong hop 2e, xe (e dung cuoi he so, KHONG theo sau boi so hoac dau mu khoa hoc)
    s = regexprep(s, '([0-9)]|(?<![A-Za-z0-9_])x)\s*e(?![0-9A-Za-z_]|[\+\-][0-9])', '$1*exp(1)');
    % 3) Hang so e doc lap
    s = regexprep(s, '(?<![0-9A-Za-z_.])e(?![0-9A-Za-z_])', 'exp(1)');

    % Chen dau nhan ngam an toan
    funcList = ['sin|cos|tan|cot|sec|csc|asin|acos|atan|acot|asec|acsc|' ...
                'sinh|cosh|tanh|coth|sech|csch|asinh|acosh|atanh|' ...
                'exp|log|log10|log2|sqrt|abs|nthroot|sign|ceil|floor|round|fix|mod|rem'];
    s = regexprep(s, ['([0-9)]|(?<![A-Za-z0-9_])x|(?<![A-Za-z0-9_])pi)\s*((' funcList ')\s*\()'], '$1*$2');
    s = regexprep(s, '([0-9])\s*(x(?![A-Za-z0-9_])|pi(?![A-Za-z0-9_])|\()', '$1*$2');
    s = regexprep(s, '(\))\s*([0-9]|x(?![A-Za-z0-9_])|pi(?![A-Za-z0-9_])|\()', '$1*$2');
    s = regexprep(s, '(?<![A-Za-z0-9_])(x|pi)\s*(\()', '$1*$2');
    s = regexprep(s, '(?<![A-Za-z0-9_])(pi)\s*(x(?![A-Za-z0-9_])|[0-9])', '$1*$2');
    s = regexprep(s, '(?<![A-Za-z0-9_])(x)\s*(pi(?![A-Za-z0-9_])|[0-9])', '$1*$2');

    % Kiem dinh strict identifier whitelist (loai tru so khoa hoc truoc khi quet ten)
    sNoNum = regexprep(s, '(?<![A-Za-z0-9_])(?:[0-9]+\.?[0-9]*|\.[0-9]+)(?:[eE][\+\-]?[0-9]+)?', ' ');
    [toks, starts, ends] = regexp(sNoNum, '[A-Za-z_][A-Za-z0-9_]*', 'match', 'start', 'end');
    allowedIds = {'x', 'pi', 'inf', 'Inf', 'eps', ...
                  'sin', 'cos', 'tan', 'cot', 'sec', 'csc', ...
                  'asin', 'acos', 'atan', 'acot', 'asec', 'acsc', ...
                  'sinh', 'cosh', 'tanh', 'coth', 'sech', 'csch', ...
                  'asinh', 'acosh', 'atanh', ...
                  'exp', 'log', 'log10', 'log2', 'sqrt', 'abs', 'nthroot', ...
                  'sign', 'ceil', 'floor', 'round', 'fix', 'mod', 'rem'};
    for k = 1:numel(toks)
        id = toks{k};
        if ~any(strcmp(id, allowedIds))
            % Neu theo sau boi '(' hoac dau '.' (goi ham / goi goi lenh) -> chan bao mat
            tailStr = strtrim(sNoNum((ends(k) + 1):end));
            isCallOrObj = (~isempty(tailStr) && (tailStr(1) == '(' || tailStr(1) == '.')) || ...
                          any(strcmpi(id, {'system','eval','feval','unix','dos','delete','rmdir','mkdir','java','py','str2func','arrayfun'}));
            if isCallOrObj
                error('PPT:UnsafeExpression', ...
                    'Hàm hoặc định danh "%s" không nằm trong danh sách toán học cho phép.', id);
            else
                error('PPT:InvalidExpression', ...
                    'Biểu thức chứa biến/ký hiệu không hợp lệ "%s" (chỉ hỗ trợ biến x và các hàm toán học cơ bản).', id);
            end
        end
    end
    clear starts;

    % Tu dong vector hoa phep toan *, /, ^
    s = regexprep(s, '(?<!\.)\*', '.*');
    s = regexprep(s, '(?<!\.)/', './');
    s = regexprep(s, '(?<!\.)\^', '.^');
    cleanStr = s;

    % Tao function handle va bao boc ho tro ham hang
    try
        rawHandle = str2func(['@(x) ' cleanStr]);
    catch ME
        error('PPT:InvalidExpression', 'Không thể phân tích biểu thức "%s": %s', exprStr, ME.message);
    end

    fHandle = @(x) evalVectorSafe(rawHandle, x);

    % Kiem thu vector 2 phan tu de xac nhan dung cu phap va ho tro vector hoa
    probePairs = {[0.5, 1.25], [1.5, 2.3], [-0.7, -0.3], [0.1, 0.2], [2.0, 3.0]};
    anyValid = false;
    lastErr = '';
    for k = 1:numel(probePairs)
        try
            val = fHandle(probePairs{k});
            if isnumeric(val) && isequal(size(val), [1 2])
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

    % Tuy chon tao bieu thuc symbolic neu nguoi goi yeu cau dau ra thu 3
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

function s = rewriteCbrt(s)
    % Doi cbrt(arg) thanh nthroot(arg, 3) ho tro ngoac long nhau
    while true
        idx = regexp(s, '(?<![A-Za-z0-9_])cbrt\s*\(', 'once');
        if isempty(idx)
            break;
        end
        openIdx = find(s(idx:end) == '(', 1) + idx - 1;
        depth = 0;
        closeIdx = -1;
        for p = openIdx:numel(s)
            if s(p) == '('
                depth = depth + 1;
            elseif s(p) == ')'
                depth = depth - 1;
                if depth == 0
                    closeIdx = p;
                    break;
                end
            end
        end
        if closeIdx < 0
            break;
        end
        inner = s((openIdx + 1):(closeIdx - 1));
        s = [s(1:(idx - 1)) 'nthroot(' inner ', 3)' s((closeIdx + 1):end)];
    end
end
