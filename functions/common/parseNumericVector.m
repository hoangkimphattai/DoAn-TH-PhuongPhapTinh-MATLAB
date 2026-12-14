function vec = parseNumericVector(inputVal, varName)
% PARSENUMERICVECTOR Chuyen chuoi hoac mang so thanh vector hang double hop le.
%   Ho tro nhap cach nhau bang dau phay, khoang trang, cham phay, ngoac vuong,
%   hoac cu phap day so don gian "a:b" / "a:h:b".

    if nargin < 2 || isempty(varName)
        varName = 'dữ liệu';
    end

    if isnumeric(inputVal)
        vec = double(inputVal(:)).';
    elseif ischar(inputVal) || isstring(inputVal)
        raw = strtrim(char(inputVal));
        if isempty(raw)
            error('PPT:EmptyVector', 'Vui lòng nhập mảng %s.', varName);
        end
        % Go bo ngoac vuong bao ngoai neu co
        raw = regexprep(raw, '^\[|\]$', '');
        raw = strtrim(raw);

        % Ho tro cu phap day so a:b hoac a:h:b (chi chua so thuc va dau :)
        if contains(raw, ':') && isempty(regexp(raw, '[^0-9eE.+\-:\s]', 'once'))
            parts = strsplit(raw, ':');
            nums = str2double(parts);
            if any(isnan(nums)) || numel(nums) < 2 || numel(nums) > 3
                error('PPT:InvalidVector', 'Dãy số "%s" trong %s không hợp lệ.', raw, varName);
            end
            if numel(nums) == 2
                vec = nums(1):nums(2);
            else
                if nums(2) == 0
                    error('PPT:InvalidVector', 'Bước nhảy trong %s phải khác 0.', varName);
                end
                vec = nums(1):nums(2):nums(3);
            end
        else
            % Tach theo dau phay, cham phay hoac khoang trang
            tokens = regexp(raw, '[^,\s;]+', 'match');
            if isempty(tokens)
                error('PPT:EmptyVector', 'Vui lòng nhập mảng %s.', varName);
            end
            vec = zeros(1, numel(tokens));
            for k = 1:numel(tokens)
                val = str2double(tokens{k});
                if isnan(val)
                    error('PPT:InvalidVector', ...
                        'Phần tử "%s" trong %s không phải số thực hợp lệ.', tokens{k}, varName);
                end
                vec(k) = val;
            end
        end
    else
        error('PPT:InvalidVector', 'Định dạng %s không được hỗ trợ.', varName);
    end

    if isempty(vec) || any(~isfinite(vec)) || ~isreal(vec)
        error('PPT:InvalidVector', 'Mảng %s phải gồm các số thực hữu hạn.', varName);
    end
end
