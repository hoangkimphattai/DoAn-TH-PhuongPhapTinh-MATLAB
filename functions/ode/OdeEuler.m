function [x, y, info] = OdeEuler(fxy, x0, y0, xEnd, h)
% ODEEULER Giai bai toan Cauchy y' = f(x, y), y(x0) = y0 bang Euler hien (6.38).
%   [x, y, info] = OdeEuler(fxy, x0, y0, xEnd, h)
%   Sai so toan cuc O(h), thoi gian va bo nho O(N).
%   Quy uoc h > 0 (chieu tich phan theo sign(xEnd - x0)), tu khop luoi tranh vi buoc.

    [fHandle, exprStr] = parseOdeInput(fxy);
    [x, nSteps, hVal, hLast, hasShortLastStep, dir] = buildOdeGrid(x0, y0, xEnd, h);

    y = NaN(1, nSteps + 1);
    y(1) = double(y0);
    k1 = NaN(1, nSteps);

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
            slope = evalSlopeSafe(fHandle, x(i), y(i));
            if ~isfinite(slope) || ~isreal(slope)
                blewUp = true;
                blowUpAt = x(i + 1);
                blowUpStep = i;
                break;
            end
            k1(i) = slope;
            yNext = y(i) + hi * slope;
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
        noteStr = sprintf('Euler hiện (6.38) bùng nổ vượt ngưỡng 1e12 tại bước %d (x = %.6g); phần đuôi được đặt NaN.', ...
            blowUpStep, blowUpAt);
    elseif hasShortLastStep
        noteStr = sprintf('Euler hiện (6.38) hoàn tất %d bước (bước cuối rút ngắn h_cuối = %.4g), y(%.6g) = %.8g.', ...
            nSteps, hLast, x(end), y(end));
    else
        noteStr = sprintf('Euler hiện (6.38) hoàn tất %d bước (h = %.4g), y(%.6g) = %.8g.', ...
            nSteps, hVal, x(end), y(end));
    end

    info = struct( ...
        'method', 'Euler hiện (6.38)', ...
        'order', 1, ...
        'exprStr', exprStr, ...
        'nSteps', nSteps, ...
        'h', hVal, ...
        'hLast', hLast, ...
        'hasShortLastStep', hasShortLastStep, ...
        'dir', dir, ...
        'k1', k1, ...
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
