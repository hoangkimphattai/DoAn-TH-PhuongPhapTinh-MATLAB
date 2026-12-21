function [x, y, info] = OdeHeun(fxy, x0, y0, xEnd, h)
% ODEHEUN Giai bai toan Cauchy y' = f(x, y), y(x0) = y0 bang Heun / Euler cai tien (6.43).
%   [x, y, info] = OdeHeun(fxy, x0, y0, xEnd, h)
%   Sai so toan cuc O(h^2), thoi gian va bo nho O(N).
%   Tra day du k1, k2 va yPred (du bao Euler) tai tung buoc.

    [fHandle, exprStr] = parseOdeInput(fxy);
    [x, nSteps, hVal, hLast, hasShortLastStep, dir] = buildOdeGrid(x0, y0, xEnd, h);

    y = NaN(1, nSteps + 1);
    y(1) = double(y0);
    k1 = NaN(1, nSteps);
    k2 = NaN(1, nSteps);
    yPred = NaN(1, nSteps);

    blewUp = false;
    blowUpAt = NaN;
    blowUpStep = NaN;

    if abs(y(1)) > 1e12
        blewUp = true;
        blowUpAt = x(1);
        blowUpStep = 0;
    else
        for i = 1:nSteps
            hi = x(i + 1) - x(i);
            s1 = evalSlopeSafe(fHandle, x(i), y(i));
            if ~isfinite(s1) || ~isreal(s1)
                blewUp = true;
                blowUpAt = x(i + 1);
                blowUpStep = i;
                break;
            end
            yp = y(i) + hi * s1;
            if ~isfinite(yp) || ~isreal(yp) || abs(yp) > 1e12
                blewUp = true;
                blowUpAt = x(i + 1);
                blowUpStep = i;
                break;
            end
            s2 = evalSlopeSafe(fHandle, x(i + 1), yp);
            if ~isfinite(s2) || ~isreal(s2)
                blewUp = true;
                blowUpAt = x(i + 1);
                blowUpStep = i;
                break;
            end
            k1(i) = s1;
            yPred(i) = yp;
            k2(i) = s2;
            yNext = y(i) + 0.5 * hi * (s1 + s2);
            if ~isfinite(yNext) || ~isreal(yNext) || abs(yNext) > 1e12
                blewUp = true;
                blowUpAt = x(i + 1);
                blowUpStep = i;
                break;
            end
            y(i + 1) = yNext;
        end
    end

    if blewUp
        noteStr = sprintf('Heun / Euler cải tiến (6.43) bùng nổ vượt ngưỡng 1e12 tại bước %d (x = %.6g); phần đuôi đặt NaN.', ...
            blowUpStep, blowUpAt);
    elseif hasShortLastStep
        noteStr = sprintf('Heun (6.43) hoàn tất %d bước (bước cuối rút ngắn h_cuối = %.4g), y(%.6g) = %.8g.', ...
            nSteps, hLast, x(end), y(end));
    else
        noteStr = sprintf('Heun / Euler cải tiến (6.43) hoàn tất %d bước (h = %.4g), y(%.6g) = %.8g.', ...
            nSteps, hVal, x(end), y(end));
    end

    info = struct( ...
        'method', 'Heun / Euler cải tiến (6.43)', ...
        'order', 2, ...
        'exprStr', exprStr, ...
        'nSteps', nSteps, ...
        'h', hVal, ...
        'hLast', hLast, ...
        'hasShortLastStep', hasShortLastStep, ...
        'dir', dir, ...
        'k1', k1, ...
        'k2', k2, ...
        'yPred', yPred, ...
        'blewUp', blewUp, ...
        'blowUpAt', blowUpAt, ...
        'blowUpStep', blowUpStep, ...
        'yEnd', y(end), ...
        'note', noteStr);
end

function val = evalSlopeSafe(fHandle, xi, yi)
    try
        val = double(fHandle(xi, yi));
        if ~isscalar(val)
            val = NaN;
        end
    catch
        val = NaN;
    end
end

function [x, nSteps, hVal, hLast, hasShortLastStep, dir] = buildOdeGrid(x0, y0, xEnd, h)
    if ~(isnumeric(x0) && isscalar(x0) && isreal(x0) && isfinite(x0)) || ...
       ~(isnumeric(y0) && isscalar(y0) && isreal(y0) && isfinite(y0)) || ...
       ~(isnumeric(xEnd) && isscalar(xEnd) && isreal(xEnd) && isfinite(xEnd)) || ...
       ~(isnumeric(h) && isscalar(h) && isreal(h) && isfinite(h))
        error('PPT:InvalidStep', 'Các tham số x₀, y₀, x_cuối và bước h phải là số thực hữu hạn.');
    end
    x0 = double(x0);
    xEnd = double(xEnd);
    hVal = double(h);
    if hVal <= 0 || xEnd == x0
        error('PPT:InvalidStep', 'Bước h phải lớn hơn 0 và x_cuối phải khác x₀.');
    end

    dir = sign(xEnd - x0);
    span = abs(xEnd - x0);
    r = span / hVal;
    if abs(r - round(r)) <= 1e-9 * max(1, r)
        nSteps = round(r);
        if nSteps > 1e5
            error('PPT:TooManySteps', 'Số bước N = %d vượt quá giới hạn tối đa 100.000. Hãy tăng bước h.', nSteps);
        end
        x = x0 + dir * (0:nSteps) * hVal;
        x(end) = xEnd;
        hLast = hVal;
        hasShortLastStep = false;
    else
        nFull = floor(r);
        nSteps = nFull + 1;
        if nSteps > 1e5
            error('PPT:TooManySteps', 'Số bước N = %d vượt quá giới hạn tối đa 100.000. Hãy tăng bước h.', nSteps);
        end
        x = [x0 + dir * (0:nFull) * hVal, xEnd];
        hLast = abs(xEnd - x(end - 1));
        hasShortLastStep = true;
    end
end
