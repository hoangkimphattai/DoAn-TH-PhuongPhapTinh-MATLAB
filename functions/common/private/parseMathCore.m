function [cleanStr, rawHandle] = parseMathCore(raw, varNames)
% PARSEMATHCORE Loi chuan hoa va kiem dinh whitelist bieu thuc toan hoc dung chung.
%   [cleanStr, rawHandle] = parseMathCore(raw, varNames)
%   varNames: cellstr ten bien hop le, vi du {'x'} hoac {'x', 'y'}.
%   Day la nguon chan ly duy nhat cho parseFunctionInput.m va parseOdeInput.m.

    if isstring(raw)
        raw = char(strjoin(raw(:), ' '));
    end
    raw = strtrim(char(raw));
    if isempty(raw)
        error('PPT:EmptyExpression', 'Biểu thức hàm số không được để trống.');
    end

    if nargin < 2 || isempty(varNames)
        varNames = {'x'};
    end
    varNames = cellstr(varNames);
    hasY = any(strcmp(varNames, 'y'));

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
    raw = strtrim(raw);

    % Chan ngay cac ky tu khong thuoc cu phap toan hoc an toan
    if ~isempty(regexp(raw, '[''"{}@~;!%$&\\|<>?\[\]=]', 'once'))
        error('PPT:UnsafeExpression', 'Biểu thức chứa ký tự hoặc cú pháp không được phép.');
    end

    % Chuan hoa ten bien hoa -> thuong khi dung doc lap
    s = regexprep(raw, '(?<![A-Za-z0-9_])X(?![A-Za-z0-9_])', 'x');
    if hasY
        s = regexprep(s, '(?<![A-Za-z0-9_])Y(?![A-Za-z0-9_])', 'y');
    end

    % Chuan hoa cac ten ham quen thuoc trong giao trinh tieng Viet
    s = regexprep(s, '(?<![A-Za-z0-9_])ln\s*\(',     'log(');
    s = regexprep(s, '(?<![A-Za-z0-9_])lg\s*\(',     'log10(');
    s = regexprep(s, '(?<![A-Za-z0-9_])arcsin\s*\(', 'asin(');
    s = regexprep(s, '(?<![A-Za-z0-9_])arccos\s*\(', 'acos(');
    s = regexprep(s, '(?<![A-Za-z0-9_])arctan\s*\(', 'atan(');
    s = regexprep(s, '(?<![A-Za-z0-9_])arctg\s*\(',  'atan(');
    s = regexprep(s, '(?<![A-Za-z0-9_])cotg\s*\(',   'cot(');
    s = regexprep(s, '(?<![A-Za-z0-9_])tg\s*\(',     'tan(');
    s = rewriteCbrt(s);

    % Chen dau nhan ngam an toan (khong dung lookahead long nhau, bao toan log10/log2 & 1e-5):
    numPat = '(?:[0-9]+\.[0-9]+|[0-9]+|\.[0-9]+)';
    % 1) So khoa hoc theo sau boi chu hoac '(' (vd 1e-5x, 2.5e+3(x+1))
    s = regexprep(s, ['(?<![A-Za-z0-9_.])(' numPat '[eE][\+\-]?[0-9]+)\s*([A-Za-z_]|\()'], '$1*$2');
    % 2) So thuc thuong theo sau boi chu khac e/E hoac '(' (vd 2x^2, 3sin(x), 2xy, 2(x+1); bao toan log10/log2)
    s = regexprep(s, ['(?<![A-Za-z0-9_.])(' numPat ')\s*([A-DF-Za-df-z_]|\()'], '$1*$2');
    % 3) So thuc thuong theo sau boi e/E KHONG phai mu khoa hoc (vd 2e^x, 2exp(x), 2e)
    s = regexprep(s, ['(?<![A-Za-z0-9_.])(' numPat ')\s*([eE](?![\+\-]?[0-9]))'], '$1*$2');

    % 4) Tach tich gon giua bien (xy, yx, xe^x, ye^x, xsin(y)...) - khong dung cham exp/fix
    funcList = ['sin|cos|tan|cot|sec|csc|asin|acos|atan|acot|asec|acsc|' ...
                'sinh|cosh|tanh|coth|sech|csch|asinh|acosh|atanh|' ...
                'exp|log|log10|log2|sqrt|abs|nthroot|sign|ceil|floor|round|fix|mod|rem'];

    if hasY
        s = regexprep(s, '(?<![A-Za-z0-9_])xye\s*\^', 'x*y*e^');
        s = regexprep(s, '(?<![A-Za-z0-9_])yxe\s*\^', 'y*x*e^');
        s = regexprep(s, '(?<![A-Za-z0-9_])xy\s*\(',  'x*y*(');
        s = regexprep(s, '(?<![A-Za-z0-9_])yx\s*\(',  'y*x*(');
        s = regexprep(s, '(?<![A-Za-z0-9_])xy(?![A-Za-z0-9_])', 'x*y');
        s = regexprep(s, '(?<![A-Za-z0-9_])yx(?![A-Za-z0-9_])', 'y*x');
        varAtom = 'x|y';
    else
        varAtom = 'x';
    end

    % xe^x, ye^x, xe, ye
    s = regexprep(s, ['(?<![A-Za-z0-9_])(' varAtom ')e\s*\^'], '$1*e^');
    s = regexprep(s, ['(?<![A-Za-z0-9_])(' varAtom ')e(?![0-9A-Za-z_])'], '$1*e');
    % xsin(x), y sin(x), xexp(x)
    s = regexprep(s, ['(?<![A-Za-z0-9_])(' varAtom '|pi)\s*((' funcList ')\s*\()'], '$1*$2');
    % Sau dau ')' theo sau boi so, chu hoac '(' (vd (x+1)(y-1), (x+1)e^x, (x+1)sin(x))
    s = regexprep(s, '\)\s*([0-9A-Za-z_]|\()', ')*$1');
    % Bien/pi theo sau boi '(' hoac bien/pi/so (chay 2 luot cho chuoi 3 bien nhu x y pi)
    for pass = 1:2
        s = regexprep(s, ['(?<![A-Za-z0-9_])(' varAtom '|pi)\s*(\()'], '$1*$2');
        s = regexprep(s, ['(?<![A-Za-z0-9_])(' varAtom '|pi)\s+([0-9A-Za-z_])'], '$1*$2');
        s = regexprep(s, ['(?<![A-Za-z0-9_])(pi)\s*(' varAtom '(?![A-Za-z0-9_])|[0-9])'], '$1*$2');
        s = regexprep(s, ['(?<![A-Za-z0-9_])(' varAtom ')\s*(pi(?![A-Za-z0-9_])|[0-9])'], '$1*$2');
    end
    clear pass;

    % 4) Thay hang so e doc lap thanh exp(1) (sau khi da tach 2*e, x*e, (x+1)*e)
    s = regexprep(s, '(?<![0-9A-Za-z_.])e(?![0-9A-Za-z_])', 'exp(1)');

    % Kiem dinh strict identifier whitelist (loai tru so khoa hoc truoc khi quet ten)
    sNoNum = regexprep(s, '(?<![A-Za-z0-9_])(?:[0-9]+\.?[0-9]*|\.[0-9]+)(?:[eE][\+\-]?[0-9]+)?', ' ');
    [toks, ~, ends] = regexp(sNoNum, '[A-Za-z_][A-Za-z0-9_]*', 'match', 'start', 'end');
    baseAllowed = {'pi', 'inf', 'Inf', 'eps', ...
                   'sin', 'cos', 'tan', 'cot', 'sec', 'csc', ...
                   'asin', 'acos', 'atan', 'acot', 'asec', 'acsc', ...
                   'sinh', 'cosh', 'tanh', 'coth', 'sech', 'csch', ...
                   'asinh', 'acosh', 'atanh', ...
                   'exp', 'log', 'log10', 'log2', 'sqrt', 'abs', 'nthroot', ...
                   'sign', 'ceil', 'floor', 'round', 'fix', 'mod', 'rem'};
    allowedIds = [varNames(:).', baseAllowed];

    varHint = strjoin(varNames, ', ');
    for k = 1:numel(toks)
        id = toks{k};
        if ~any(strcmp(id, allowedIds))
            tailStr = strtrim(sNoNum((ends(k) + 1):end));
            isCallOrObj = (~isempty(tailStr) && (tailStr(1) == '(' || tailStr(1) == '.')) || ...
                          any(strcmpi(id, {'system','eval','feval','unix','dos','delete','rmdir','mkdir','java','py','str2func','arrayfun'}));
            if isCallOrObj
                error('PPT:UnsafeExpression', ...
                    'Hàm hoặc định danh "%s" không nằm trong danh sách toán học cho phép.', id);
            else
                error('PPT:InvalidExpression', ...
                    'Biểu thức chứa biến/ký hiệu không hợp lệ "%s" (chỉ hỗ trợ biến %s và các hàm toán học cơ bản).', id, varHint);
            end
        end
    end

    % Tu dong vector hoa phep toan *, /, ^
    s = regexprep(s, '(?<!\.)\*', '.*');
    s = regexprep(s, '(?<!\.)/',  './');
    s = regexprep(s, '(?<!\.)\^', '.^');
    cleanStr = s;

    argList = strjoin(varNames, ',');
    try
        rawHandle = str2func(['@(' argList ') ' cleanStr]);
    catch ME
        error('PPT:InvalidExpression', 'Không thể phân tích biểu thức "%s": %s', raw, ME.message);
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
