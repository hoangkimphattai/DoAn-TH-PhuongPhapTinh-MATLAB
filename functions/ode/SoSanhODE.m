function [summaryTable, details] = SoSanhODE(fxy, x0, y0, xEnd, h, exactExpr)
% SOSANHODE Chay dong thoi Euler (6.38), Heun (6.43), RK4 (6.50) va doi chieu nghiem chuan.
%   [summaryTable, details] = SoSanhODE(fxy, x0, y0, xEnd, h)
%   [summaryTable, details] = SoSanhODE(fxy, x0, y0, xEnd, h, exactExpr)
%   Neu exactExpr rong, tu dong dung ode45 (RelTol=1e-10, AbsTol=1e-12) va xu ly an toan
%   truong hop ode45 bi dung som do ky di / tiem can (dien NaN phan duoi, ghi refStoppedAt).

    [fHandle, exprStr] = parseOdeInput(fxy);
    [xE, yE, infoE] = OdeEuler(fHandle, x0, y0, xEnd, h);
    [~,  yH, infoH] = OdeHeun(fHandle,  x0, y0, xEnd, h);
    [~,  yR, infoR] = OdeRK4(fHandle,   x0, y0, xEnd, h);

    xGrid = xE;
    nPts = numel(xGrid);
    yRef = NaN(1, nPts);
    refTruncated = false;
    refStoppedAt = NaN;

    hasExact = false;
    if nargin >= 6 && ~isempty(exactExpr)
        if isa(exactExpr, 'function_handle')
            fExact = exactExpr;
            hasExact = true;
        elseif (ischar(exactExpr) || isstring(exactExpr)) && ~isempty(strtrim(char(exactExpr)))
            fExact = parseFunctionInput(exactExpr);
            hasExact = true;
        end
    end

    if hasExact
        refSource = 'Nghiệm đúng y(x)';
        try
            vals = double(fExact(xGrid));
            if isscalar(vals)
                vals = repmat(vals, size(xGrid));
            end
            vals = vals(:).';
            badMask = ~isfinite(vals) | ~isreal(vals) | abs(vals) > 1e12;
            vals(badMask) = NaN;
            yRef = real(vals);
        catch
            yRef = NaN(1, nPts);
        end
    else
        refSource = 'ode45 (tự động)';
        wState = warning('off', 'MATLAB:ode45:IntegrationTolNotMet');
        wClean = onCleanup(@() warning(wState)); %#ok<NASGU>
        lastwarn('');
        try
            opts = odeset('RelTol', 1e-10, 'AbsTol', 1e-12);
            [T, Y] = ode45(@(tx, ty) double(fHandle(tx, ty)), xGrid, double(y0), opts);
            [~, warnId] = lastwarn;
            if ~isempty(T)
                if nPts == 2
                    yRef(1) = cleanRefVal(Y(1));
                    if abs(T(end) - xGrid(2)) <= 1e-7 * max(1, abs(xGrid(2)))
                        yRef(2) = cleanRefVal(Y(end));
                    else
                        refTruncated = true;
                        refStoppedAt = T(end);
                    end
                else
                    nMatched = 0;
                    maxCheck = min(numel(T), nPts);
                    for j = 1:maxCheck
                        if abs(T(j) - xGrid(j)) <= 1e-7 * max(1, abs(xGrid(j)))
                            v = cleanRefVal(Y(j));
                            yRef(j) = v;
                            if isfinite(v)
                                nMatched = j;
                            else
                                refTruncated = true;
                                refStoppedAt = T(j);
                                yRef(j:end) = NaN;
                                break;
                            end
                        else
                            refTruncated = true;
                            refStoppedAt = T(end);
                            break;
                        end
                    end
                    if nMatched < nPts || strcmp(warnId, 'MATLAB:ode45:IntegrationTolNotMet')
                        refTruncated = true;
                        if isnan(refStoppedAt)
                            refStoppedAt = T(end);
                        end
                    end
                end
            else
                refTruncated = true;
                refStoppedAt = xGrid(1);
            end
        catch
            refTruncated = true;
            refStoppedAt = xGrid(1);
        end
    end

    errE = computeErrVec(yE, yRef);
    errH = computeErrVec(yH, yRef);
    errR = computeErrVec(yR, yRef);

    [maxE, endE] = summarizeErr(errE, yE, yRef);
    [maxH, endH] = summarizeErr(errH, yH, yRef);
    [maxR, endR] = summarizeErr(errR, yR, yRef);

    Method = {'Euler hiện (6.38)'; 'Heun / Euler cải tiến (6.43)'; 'Runge-Kutta bậc 4 (6.50)'};
    Order  = {'O(h)'; 'O(h^2)'; 'O(h^4)'};
    Status = { ...
        ternaryStatus(infoE.blewUp); ...
        ternaryStatus(infoH.blewUp); ...
        ternaryStatus(infoR.blewUp)};
    YEnd   = [yE(end); yH(end); yR(end)];
    EndErr = [endE; endH; endR];
    MaxErr = [maxE; maxH; maxR];
    Steps  = [infoE.nSteps; infoH.nSteps; infoR.nSteps];
    Note   = {infoE.note; infoH.note; infoR.note};

    summaryTable = table(Method, Order, Status, YEnd, EndErr, MaxErr, Steps, Note);

    if refTruncated
        noteStr = sprintf('Đã so sánh 3 phương pháp ODE (%d bước); nghiệm chuẩn %s dừng sớm tại x ≈ %.6g do gần kỳ dị/tiệm cận.', ...
            infoR.nSteps, refSource, refStoppedAt);
    else
        noteStr = sprintf('Đã so sánh 3 phương pháp ODE (%d bước, chuẩn: %s): max|e| Euler = %.3e, Heun = %.3e, RK4 = %.3e.', ...
            infoR.nSteps, refSource, maxE, maxH, maxR);
    end

    details = struct( ...
        'exprStr', exprStr, ...
        'xGrid', xGrid, ...
        'yRef', yRef, ...
        'refSource', refSource, ...
        'refTruncated', refTruncated, ...
        'refStoppedAt', refStoppedAt, ...
        'yEuler', yE, 'yHeun', yH, 'yRK4', yR, ...
        'infoEuler', infoE, 'infoHeun', infoH, 'infoRK4', infoR, ...
        'errEuler', errE, 'errHeun', errH, 'errRK4', errR, ...
        'maxErr', [maxE, maxH, maxR], ...
        'endErr', [endE, endH, endR], ...
        'note', noteStr);
end

function v = cleanRefVal(rawVal)
    v = double(rawVal);
    if ~isreal(v) || ~isfinite(v) || abs(v) > 1e12
        v = NaN;
    end
end

function e = computeErrVec(yNum, yRef)
    e = abs(yNum - yRef);
    e(~isfinite(yNum) | ~isfinite(yRef)) = NaN;
end

function [maxE, endE] = summarizeErr(errVec, yNum, yRef)
    valid = isfinite(errVec);
    if any(valid)
        maxE = max(errVec(valid));
    else
        maxE = NaN;
    end
    if isfinite(yNum(end)) && isfinite(yRef(end))
        endE = abs(yNum(end) - yRef(end));
    else
        endE = NaN;
    end
end

function st = ternaryStatus(blewUp)
    if blewUp
        st = 'Bùng nổ';
    else
        st = 'Hoàn tất';
    end
end
