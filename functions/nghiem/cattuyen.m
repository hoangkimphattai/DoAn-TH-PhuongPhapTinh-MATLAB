function [nghiem, n, history, info] = cattuyen(fx, x0, x1, saiso, maxIter)
% CATTUYEN Tim nghiem phuong trinh f(x) = 0 bang phuong phap Cat tuyen (Secant).
%   [nghiem, n, history, info] = cattuyen(fx, x0, x1, saiso, maxIter)
%   Khong can tinh dao ham f'(x), bac hoi tu sieu tuyen tinh p ≈ 1.618.
%   history: [k, x(k-1), x_k, f(x_k), |x_k - x(k-1)|]

    if nargin < 5 || isempty(maxIter)
        maxIter = 200;
    end
    if ischar(fx) || isstring(fx)
        fx = parseFunctionInput(fx, 'expr');
    end
    validateattributes(x0, {'numeric'}, {'scalar', 'real', 'finite'});
    validateattributes(x1, {'numeric'}, {'scalar', 'real', 'finite'});
    validateattributes(saiso, {'numeric'}, {'scalar', 'real', 'positive', 'finite'});
    validateattributes(maxIter, {'numeric'}, {'scalar', 'real', 'positive', 'finite', 'integer'});

    x0 = double(x0);
    x1 = double(x1);
    saiso = double(saiso);
    maxIter = double(maxIter);

    if x0 == x1
        error('PPT:InvalidInitialPoints', 'Hai điểm khởi tạo x₀ và x₁ phải khác nhau (hiện cùng bằng %.6g).', x0);
    end

    f0 = double(fx(x0));
    f1 = double(fx(x1));
    if ~isfinite(f0) || ~isreal(f0) || ~isfinite(f1) || ~isreal(f1)
        error('PPT:NonFiniteValue', 'Hàm f(x) không xác định hoặc nhận giá trị phức tại x₀ = %.6g hoặc x₁ = %.6g.', x0, x1);
    end

    x0Init = x0;
    x1Init = x1;

    if f0 == 0
        nghiem = x0; n = 0; history = zeros(0, 5);
        info = makeInfo(x0Init, x1Init, 0, 0, true, ...
            sprintf('Cát tuyến: x₀ = %.6g là nghiệm chính xác (f(x₀) = 0).', x0), '');
        return;
    end
    if f1 == 0
        nghiem = x1; n = 0; history = zeros(0, 5);
        info = makeInfo(x0Init, x1Init, 0, 0, true, ...
            sprintf('Cát tuyến: x₁ = %.6g là nghiệm chính xác (f(x₁) = 0).', x1), '');
        return;
    end

    % Sap xep lai x0, x1 sao cho |f(x1)| <= |f(x0)| de buoc dau on dinh hon
    if abs(f1) > abs(f0)
        tmpX = x0; x0 = x1; x1 = tmpX;
        tmpF = f0; f0 = f1; f1 = tmpF;
    end

    scaleBound = 1e12 * max([1, abs(x0Init), abs(x1Init), abs(x1Init - x0Init)]);
    history = zeros(maxIter, 5);
    converged = false;
    warningMsg = '';
    n = 0;
    err = abs(x1 - x0);

    for k = 1:maxIter
        denom = f1 - f0;
        if abs(denom) <= 1e-15 * max(1, abs(f0) + abs(f1))
            if abs(f1) <= saiso
                converged = true;
                break;
            end
            error('PPT:ZeroDenominator', ...
                'Cát tuyến dừng ở bước %d vì f(x_k) ≈ f(x_{k-1}) (mẫu số bằng 0). Hãy chọn khoảng [a, b] hẹp hơn.', k);
        end

        x2 = x1 - f1 * (x1 - x0) / denom;
        if ~isfinite(x2) || ~isreal(x2) || abs(x2) > scaleBound
            error('PPT:Diverged', ...
                'Phương pháp Cát tuyến phân kỳ ở bước %d (x_%d vượt giới hạn ổn định). Hãy thu hẹp khoảng [a, b].', k, k);
        end

        f2 = double(fx(x2));
        if ~isfinite(f2) || ~isreal(f2)
            error('PPT:NonFiniteValue', ...
                'Cát tuyến nhảy ra ngoài miền xác định thực tại x = %.6g (bước %d).', x2, k);
        end

        err = abs(x2 - x1);
        n = k;
        history(k, :) = [k, x1, x2, f2, err];

        x0 = x1; f0 = f1;
        x1 = x2; f1 = f2;

        if err < saiso || f2 == 0 || err <= 10 * eps(max(1, abs(x2)))
            converged = true;
            break;
        end
    end

    history = history(1:n, :);
    nghiem = x1;

    if converged
        loB = min(x0Init, x1Init);
        hiB = max(x0Init, x1Init);
        if nghiem < loB || nghiem > hiB
            warningMsg = sprintf('Lưu ý: nghiệm tìm được x* = %.6g nằm ngoài khoảng khởi tạo [%.5g, %.5g].', nghiem, loB, hiB);
        end
        note = sprintf('Cát tuyến (Secant) hội tụ sau %d bước từ (x₀ = %.4g, x₁ = %.4g), |Δx| = %.2e.', ...
            n, x0Init, x1Init, err);
    else
        warningMsg = sprintf('Chưa đạt sai số %.2e sau %d bước tối đa (|Δx| = %.2e).', saiso, maxIter, err);
        note = sprintf('Cát tuyến dừng tại bước tối đa %d (|Δx| = %.2e).', n, err);
    end

    info = makeInfo(x0Init, x1Init, f1, err, converged, note, warningMsg);
end

function info = makeInfo(x0, x1, fRoot, err, converged, note, warningMsg)
    info = struct( ...
        'method', 'Cát tuyến (Secant)', ...
        'x0', x0, ...
        'x1', x1, ...
        'fRoot', fRoot, ...
        'error', err, ...
        'converged', converged, ...
        'note', note, ...
        'warningMsg', warningMsg);
end
