function y = NewtonForm(xa, da, x)
% NEWTONFORM Tinh gia tri da thuc noi suy Newton tai x theo so do Horner.
%   y = NewtonForm(xa, da, x)
%   Tuong thich truc tiep chu ky ham Lab5 Giao trinh PPT 2026.

    xa = double(xa(:)).';
    da = double(da(:)).';
    n = numel(da);
    if numel(xa) ~= n
        error('PPT:LengthMismatch', 'Độ dài xa (%d) và bảng hệ số tỷ hiệu da (%d) phải bằng nhau.', numel(xa), n);
    end

    xEval = double(x);
    y = da(n) * ones(size(xEval));
    for k = (n - 1):-1:1
        y = y .* (xEval - xa(k)) + da(k);
    end
end
