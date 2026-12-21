function [fHandle, cleanStr, symExpr] = parseFunctionInput(exprStr, mode)
% PARSEFUNCTIONINPUT Chuyen chuoi ham so f(x) thanh function handle vector hoa an toan.
%   [fHandle, cleanStr, symExpr] = parseFunctionInput(exprStr)
%   [fHandle, cleanStr, symExpr] = parseFunctionInput(exprStr, mode)
%   mode: 'expr' (mac dinh, cho f(x)=0; tu dong doi LHS=RHS thanh (LHS)-(RHS))
%         'fixedpoint' (cho ham lap x = phi(x); cat bo tien to x = / phi(x) =)
%   Uy thac chuan hoa va kiem dinh whitelist cho private/parseMathCore.m;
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

    [cleanStr, rawHandle] = parseMathCore(raw, {'x'});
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
