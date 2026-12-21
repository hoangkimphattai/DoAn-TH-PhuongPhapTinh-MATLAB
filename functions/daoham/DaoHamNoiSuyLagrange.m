function [dy, info] = DaoHamNoiSuyLagrange(x, y, x0)
% DAOHAMNOISUYLAGRANGE Tinh dao ham gan dung f'(x0) ≈ P_n'(x0) tu da thuc noi suy Lagrange.
%   [dy, info] = DaoHamNoiSuyLagrange(x, y, x0)
%   Ho tro ca luoi khong deu va diem x0 khong trung moc du lieu (Giao trinh PPT tr. 44).
%   Dich goc u = x - x0 truoc khi khai trien de giu do chinh xac so hoc cao tren moi thang do.

    x = parseNumericVector(x, 'x');
    y = parseNumericVector(y, 'y');
    validateattributes(x0, {'numeric'}, {'scalar', 'real', 'finite'});
    x0 = double(x0);

    % Dich goc u = x - x0: P_n(x0) = c_0, P_n'(x0) = c_1 (on dinh ngay ca khi x ~ 2020:2026)
    u = x - x0;
    [coeffsShift, ~] = LagrangePoly(u, y);
    y0 = coeffsShift(end);
    if numel(coeffsShift) >= 2
        dy = coeffsShift(end - 1);
    else
        dy = 0;
    end

    % Da thuc theo bien x goc de hien thi cong thuc P(x), P'(x)
    [coeffs, polyStr] = LagrangePoly(x, y);
    dcoeffs = polyder(coeffs);
    if isempty(dcoeffs)
        dcoeffs = 0;
    end
    dPolyStr = ['P''(x) = ' formatPolynomial(dcoeffs, 'x')];

    note = 'Tính từ đạo hàm đa thức nội suy Lagrange (áp dụng được cho lưới không đều & điểm bất kỳ).';
    if x0 < min(x) || x0 > max(x)
        note = [note ' Cảnh báo: x₀ nằm ngoài đoạn dữ liệu [min(x), max(x)].'];
    end
    if numel(x) >= 10
        note = [note sprintf(' Lưu ý: đa thức bậc %d có thể dao động mạnh (hiện tượng Runge).', numel(x) - 1)];
    end

    info = struct( ...
        'mode', 'Dữ liệu (x, y) — Nội suy Lagrange', ...
        'methodLabel', 'Đạo hàm đa thức Lagrange', ...
        'orderLabel', sprintf('Bậc n = %d', numel(x) - 1), ...
        'formulaStr', dPolyStr, ...
        'polyStr', polyStr, ...
        'coeffs', coeffs, ...
        'coeffsShift', coeffsShift, ...
        'dcoeffs', dcoeffs, ...
        'x0', x0, ...
        'y0', y0, ...
        'h', mean(diff(sort(x))), ...
        'exactDy', NaN, ...
        'exactSource', '', ...
        'absErr', NaN, ...
        'relErrPct', NaN, ...
        'note', note);
end
