function vec = parseNumericVector(inputVal, varName)
% PARSENUMERICVECTOR Chuyen chuoi hoac mang so thanh vector hang double hop le.
%   Ho tro nhap cach nhau bang dau phay, khoang trang, cham phay, ngoac vuong,
%   bieu thuc hang an toan (pi/2, sqrt(2), 1/3), va cu phap day so "a:b" / "a:h:b".

    if nargin < 2 || isempty(varName)
        varName = 'dữ liệu';
    end

    if isnumeric(inputVal)
        vec = double(inputVal(:)).';
    elseif ischar(inputVal) || isstring(inputVal) || iscellstr(inputVal)
        if iscell(inputVal)
            raw = strtrim(strjoin(inputVal, ' '));
        elseif isstring(inputVal)
            raw = strtrim(char(strjoin(inputVal(:), ' ')));
        else
            raw = strtrim(inputVal);
        end
        if isempty(raw)
            error('PPT:EmptyVector', 'Vui lòng nhập mảng %s.', varName);
        end

        % Chuan hoa ky tu dau tru Unicode va bo ngoac vuong bao ngoai
        raw = strrep(raw, char(8722), '-');
        raw = strrep(raw, char(8211), '-');
        raw = strrep(raw, char(215),  '*');
        raw = strrep(raw, char(183),  '*');
        raw = regexprep(raw, '^\[|\]$', '');
        raw = strtrim(raw);

        % Ho tro cu phap day so a:b hoac a:h:b (ke ca 0:pi/4:pi)
        if contains(raw, ':') && ~contains(raw, ',') && ~contains(raw, ';')
            parts = strsplit(raw, ':');
            if numel(parts) < 2 || numel(parts) > 3
                error('PPT:InvalidVector', 'Dãy số "%s" trong %s không hợp lệ.', raw, varName);
            end
            nums = zeros(1, numel(parts));
            for k = 1:numel(parts)
                nums(k) = evalSafeScalar(parts{k}, varName);
            end
            if numel(nums) == 2
                startVal = nums(1); stepVal = 1; stopVal = nums(2);
            else
                startVal = nums(1); stepVal = nums(2); stopVal = nums(3);
                if stepVal == 0
                    error('PPT:InvalidVector', 'Bước nhảy trong %s phải khác 0.', varName);
                end
            end
            estLen = floor((stopVal - startVal) / stepVal) + 1;
            if ~isfinite(estLen) || estLen <= 0
                error('PPT:InvalidVector', ...
                    'Dãy số "%s" trong %s bị rỗng (bước nhảy ngược chiều với cận đầu và cận cuối).', raw, varName);
            end
            if estLen > 1e6
                error('PPT:VectorTooLarge', ...
                    'Dãy số "%s" trong %s vượt quá giới hạn 1.000.000 phần tử.', raw, varName);
            end
            vec = startVal:stepVal:stopVal;
        else
            % Tach theo dau phay, cham phay hoac khoang trang (bao toan bieu thuc nhu pi/2)
            if contains(raw, ',') || contains(raw, ';')
                tokens = regexp(raw, '[^,;]+', 'match');
            else
                tokens = regexp(raw, '\S+', 'match');
            end
            tokens = cellfun(@strtrim, tokens, 'UniformOutput', false);
            tokens = tokens(~cellfun(@isempty, tokens));
            if isempty(tokens)
                error('PPT:EmptyVector', 'Vui lòng nhập mảng %s.', varName);
            end
            if numel(tokens) > 1e6
                error('PPT:VectorTooLarge', 'Mảng %s vượt quá giới hạn 1.000.000 phần tử.', varName);
            end
            vec = zeros(1, numel(tokens));
            for k = 1:numel(tokens)
                vec(k) = evalSafeScalar(tokens{k}, varName);
            end
        end
    else
        error('PPT:InvalidVector', 'Định dạng %s không được hỗ trợ.', varName);
    end

    if isempty(vec) || any(~isfinite(vec)) || ~isreal(vec)
        error('PPT:InvalidVector', 'Mảng %s phải gồm các số thực hữu hạn.', varName);
    end
end

function val = evalSafeScalar(tok, varName)
    tok = strtrim(char(tok));
    if isempty(tok)
        error('PPT:InvalidVector', 'Phần tử rỗng trong %s.', varName);
    end
    val = str2double(tok);
    if isfinite(val) && isreal(val)
        return;
    end
    % Cho phep bieu thuc hang toan hoc don gian: pi/2, sqrt(2), 1/3, -pi, exp(1)
    if ~isempty(regexp(tok, '[^0-9A-Za-z_.+\-*/^()\s]', 'once'))
        error('PPT:InvalidVector', 'Phần tử "%s" trong %s không phải số thực hợp lệ.', tok, varName);
    end
    s = regexprep(tok, '(?<![0-9A-Za-z_.])e(?![0-9A-Za-z_])', 'exp(1)');
    sNoNum = regexprep(s, '(?<![A-Za-z0-9_])(?:[0-9]+\.?[0-9]*|\.[0-9]+)(?:[eE][\+\-]?[0-9]+)?', ' ');
    ids = regexp(sNoNum, '[A-Za-z_][A-Za-z0-9_]*', 'match');
    allowed = {'pi', 'sqrt', 'sin', 'cos', 'tan', 'exp', 'log', 'log10', 'abs'};
    for k = 1:numel(ids)
        if ~any(strcmp(ids{k}, allowed))
            error('PPT:InvalidVector', 'Phần tử "%s" trong %s không phải số thực hợp lệ.', tok, varName);
        end
    end
    try
        fh = str2func(['@() ' s]);
        val = double(fh());
    catch
        error('PPT:InvalidVector', 'Phần tử "%s" trong %s không phải số thực hợp lệ.', tok, varName);
    end
    if ~isscalar(val) || ~isfinite(val) || ~isreal(val)
        error('PPT:InvalidVector', 'Phần tử "%s" trong %s không cho ra số thực hữu hạn.', tok, varName);
    end
end
