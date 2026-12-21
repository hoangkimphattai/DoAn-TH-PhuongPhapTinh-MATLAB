%#CALLBACK:T7PresetChanged
switch app.T7PresetDD.Value
    case 'Chéo trội 3×3 (nghiệm [1; 2; -1])'
        app.T7MatrixAEdit.Value = {'4, -1, 0'; '-1, 4, -1'; '0, -1, 4'};
        app.T7VecBEdit.Value = '2, 8, -6';
        app.T7X0Edit.Value = '0, 0, 0';
        app.T7TolEdit.Value = 1e-6;
        app.T7MaxIterEdit.Value = 200;
        app.T7MethodDD.Value = 'Khử Gauss (chọn trụ)';
        msg = 'Hệ chéo trội nghiêm ngặt 3×3 (nghiệm đúng x = [1; 2; -1], cả 5 PP hội tụ nhanh).';
    case 'Mạch điện ĐTVT 4 nút (KCL)'
        app.T7MatrixAEdit.Value = {'4, -1, -1, 0'; '-1, 2, 0, -1'; '-1, 0, 2, -1'; '0, -1, -1, 4'};
        app.T7VecBEdit.Value = '10, 0, 0, 0';
        app.T7X0Edit.Value = '0, 0, 0, 0';
        app.T7TolEdit.Value = 1e-6;
        app.T7MaxIterEdit.Value = 200;
        app.T7MethodDD.Value = 'Khử Gauss (chọn trụ)';
        msg = 'Mạch cầu điện trở 4 nút nguồn 5 V (KCL): điện áp nút V = [3.75; 2.5; 2.5; 1.25] V.';
    case 'Không chéo trội: Jacobi phân kỳ, GS hội tụ'
        app.T7MatrixAEdit.Value = {'2, -1, 1'; '2, 2, 2'; '-1, -1, 2'};
        app.T7VecBEdit.Value = '3, 6, -3';
        app.T7X0Edit.Value = '0, 0, 0';
        app.T7TolEdit.Value = 1e-6;
        app.T7MaxIterEdit.Value = 300;
        app.T7MethodDD.Value = 'Lặp Gauss-Seidel';
        msg = 'Hệ không chéo trội (x = [2; 1; 0]): ρ(B_J) ≈ 1.118 > 1 (Jacobi phân kỳ), ρ(B_GS) = 0.5 < 1 (GS hội tụ).';
    case 'Vô số nghiệm (RREF tham số hóa)'
        app.T7MatrixAEdit.Value = {'1, 2, -1'; '2, 4, -2'; '1, -1, 2'};
        app.T7VecBEdit.Value = '3, 6, 0';
        app.T7X0Edit.Value = '0, 0, 0';
        app.T7TolEdit.Value = 1e-6;
        app.T7MaxIterEdit.Value = 200;
        app.T7MethodDD.Value = 'Gauss-Jordan (RREF)';
        msg = 'Hệ hạng 2 < 3: Gauss-Jordan (RREF) tham số hóa x₁ = 1 - t, x₂ = 1 + t, x₃ = t.';
    case 'Ma trận Hilbert 4×4 (điều kiện xấu)'
        app.T7MatrixAEdit.Value = { ...
            '1, 1/2, 1/3, 1/4'; ...
            '1/2, 1/3, 1/4, 1/5'; ...
            '1/3, 1/4, 1/5, 1/6'; ...
            '1/4, 1/5, 1/6, 1/7'};
        app.T7VecBEdit.Value = '25/12, 77/60, 57/60, 319/420';
        app.T7X0Edit.Value = '0, 0, 0, 0';
        app.T7TolEdit.Value = 1e-6;
        app.T7MaxIterEdit.Value = 200;
        app.T7MethodDD.Value = 'Khử Gauss (chọn trụ)';
        msg = 'Ma trận Hilbert 4×4 (x = [1; 1; 1; 1], cond₂ ≈ 1.55e4): minh họa hệ điều kiện xấu.';
    otherwise
        app.T7MatrixAEdit.Value = {'1, 1, 1'; '2, 2, 2'; '1, -1, 2'};
        app.T7VecBEdit.Value = '3, 7, 1';
        app.T7X0Edit.Value = '0, 0, 0';
        app.T7TolEdit.Value = 1e-6;
        app.T7MaxIterEdit.Value = 200;
        app.T7MethodDD.Value = 'Gauss-Jordan (RREF)';
        msg = 'Hệ vô nghiệm (rank(A) = 2 < rank([A|b]) = 3): kiểm chứng phát hiện mâu thuẫn RREF.';
end
updateT7Controls(app);
setNote(app, app.T7NoteLbl, ['Đã nạp ví dụ: ' msg], 'normal');

%#CALLBACK:T7MethodChanged
updateT7Controls(app);

%#CALLBACK:T7PlotModeChanged
if ~isempty(app.LastT7) && isfield(app.LastT7, 'mode')
    renderT7Axes(app);
end

%#CALLBACK:T7SolvePushed
try
    method = app.T7MethodDD.Value;
    allowRect = strcmp(method, 'Gauss-Jordan (RREF)');
    [A, b] = parseMatrixInput(app.T7MatrixAEdit.Value, app.T7VecBEdit.Value, allowRect);
    [m, n] = size(A);
    tol = app.T7TolEdit.Value;
    maxIter = round(app.T7MaxIterEdit.Value);
    x0Str = strtrim(char(app.T7X0Edit.Value));
    if isempty(x0Str)
        x0Arg = [];
    else
        x0Arg = x0Str;
    end

    switch method
        case 'Khử Gauss (chọn trụ)'
            [xSol, info] = GiaiGauss(A, b);
            app.T7KpiStatusVal.Text = sprintf('Duy nhất (%d hoán vị)', info.swaps);
            app.T7KpiResVal.Text    = sprintf('%.2e', info.resInf);
            app.T7KpiCondVal.Text   = sprintf('cond₂ = %.3g', info.condA);

            resVec = A * xSol - b;
            tblCell = cell(n, 4);
            for i = 1:n
                tblCell{i, 1} = sprintf('x_%d', i);
                tblCell{i, 2} = sprintf('%.8g', xSol(i));
                tblCell{i, 3} = sprintf('%.6g', b(i));
                tblCell{i, 4} = sprintf('%.2e', resVec(i));
            end
            app.T7Table = setTableSchema(app, app.T7Table, tblCell, ...
                {'Ẩn x_i', 'Giá trị nghiệm', 'Vế phải b_i', 'Sai số dư (Ax − b)_i'}, ...
                {78, '1x', '1x', '1x'});

            noteMode = 'ok';
            noteTxt = info.note;
            if ~isempty(info.condWarning)
                noteMode = 'warn';
                if ~contains(noteTxt, info.condWarning)
                    noteTxt = [noteTxt ' ' info.condWarning];
                end
            end
            setNote(app, app.T7NoteLbl, noteTxt, noteMode);

            app.LastT7 = struct('mode', 'unique', 'x', xSol, 'label', 'Khử Gauss (chọn trụ)', 'curves', {{}}, 'tol', tol);
            app.LastSummary.t7 = sprintf('[Hệ PT - Khử Gauss] %dx%d, ‖Ax-b‖∞ = %.2e, cond₂ = %.3g => x = [%s]', ...
                m, n, info.resInf, info.condA, fmtVectorText(app, xSol));

        case 'Gauss-Jordan (RREF)'
            [xPart, nullBasis, info] = GiaiGaussJordan(A, b);
            if strcmp(info.status, 'NGHIEM_DUY_NHAT')
                app.T7KpiStatusVal.Text = sprintf('Duy nhất (rank = %d)', info.rankA);
                app.T7KpiResVal.Text    = sprintf('%.2e', info.resInf);
                if isfinite(info.condA)
                    app.T7KpiCondVal.Text = sprintf('cond₂ = %.3g', info.condA);
                else
                    app.T7KpiCondVal.Text = sprintf('Hệ %d×%d', m, n);
                end

                resVec = A * xPart - b;
                tblCell = cell(n, 4);
                for i = 1:n
                    tblCell{i, 1} = sprintf('x_%d', i);
                    tblCell{i, 2} = sprintf('%.8g', xPart(i));
                    if i <= m
                        tblCell{i, 3} = sprintf('%.6g', b(i));
                        tblCell{i, 4} = sprintf('%.2e', resVec(i));
                    else
                        tblCell{i, 3} = '—';
                        tblCell{i, 4} = '—';
                    end
                end
                app.T7Table = setTableSchema(app, app.T7Table, tblCell, ...
                    {'Ẩn x_i', 'Giá trị nghiệm', 'Vế phải b_i', 'Sai số dư (Ax − b)_i'}, ...
                    {78, '1x', '1x', '1x'});
                setNote(app, app.T7NoteLbl, info.note, 'ok');
                app.LastT7 = struct('mode', 'unique', 'x', xPart, 'label', 'Gauss-Jordan (RREF)', 'curves', {{}}, 'tol', tol);
                app.LastSummary.t7 = sprintf('[Hệ PT - Gauss-Jordan RREF] %dx%d, Nghiệm duy nhất, ‖Ax-b‖∞ = %.2e => x = [%s]', ...
                    m, n, info.resInf, fmtVectorText(app, xPart));

            elseif strcmp(info.status, 'VO_NGHIEM')
                app.T7KpiStatusVal.Text = sprintf('Vô nghiệm (r=%d < %d)', info.rankA, info.rankAb);
                app.T7KpiResVal.Text    = 'Không tồn tại';
                app.T7KpiCondVal.Text   = sprintf('rank(A)=%d, [A|b]=%d', info.rankA, info.rankAb);

                rrefAug = info.rrefAug;
                nShowC = min(n, 6);
                colNames = cell(1, nShowC + 2);
                colNames{1} = 'Hàng RREF';
                for c = 1:nShowC
                    colNames{c + 1} = sprintf('Cột %d', c);
                end
                colNames{end} = 'Vế phải RREF';
                tblCell = cell(m, nShowC + 2);
                for r = 1:m
                    tblCell{r, 1} = sprintf('Hàng %d', r);
                    for c = 1:nShowC
                        tblCell{r, c + 1} = sprintf('%.5g', rrefAug(r, c));
                    end
                    tblCell{r, end} = sprintf('%.5g', rrefAug(r, end));
                end
                app.T7Table = setTableSchema(app, app.T7Table, tblCell, colNames, [{84}, repmat({'1x'}, 1, nShowC + 1)]);
                setNote(app, app.T7NoteLbl, info.note, 'warn');
                app.LastT7 = struct('mode', 'inconsistent', 'rankA', info.rankA, 'rankAb', info.rankAb, ...
                    'label', 'Gauss-Jordan (RREF)', 'curves', {{}}, 'tol', tol);
                app.LastSummary.t7 = sprintf('[Hệ PT - Gauss-Jordan RREF] %dx%d => Vô nghiệm (rank(A)=%d < rank([A|b])=%d).', ...
                    m, n, info.rankA, info.rankAb);

            else
                app.T7KpiStatusVal.Text = sprintf('Vô số (%d tham số)', info.nFree);
                app.T7KpiResVal.Text    = sprintf('%.2e', info.resInf);
                app.T7KpiCondVal.Text   = sprintf('rank = %d / %d ẩn', info.rankA, n);

                tblCell = cell(n, 4);
                for i = 1:n
                    tblCell{i, 1} = sprintf('x_%d', i);
                    tblCell{i, 2} = sprintf('%.6g', xPart(i));
                    tblCell{i, 3} = info.paramFormula{i};
                    if i == 1
                        tblCell{i, 4} = sprintf('t=0: %.2e; t=1: %.2e', info.resInf, info.resCheckT1);
                    else
                        tblCell{i, 4} = '—';
                    end
                end
                app.T7Table = setTableSchema(app, app.T7Table, tblCell, ...
                    {'Ẩn x_i', 'Nghiệm riêng x_p', 'Biểu thức tham số RREF', 'Kiểm tra chuẩn dư'}, ...
                    {64, 128, '1x', 194});
                setNote(app, app.T7NoteLbl, info.note, 'ok');
                app.LastT7 = struct('mode', 'infinite', 'xPart', xPart, 'nullBasis', nullBasis, ...
                    'nFree', info.nFree, 'label', 'Gauss-Jordan (RREF)', 'curves', {{}}, 'tol', tol);
                app.LastSummary.t7 = sprintf('[Hệ PT - Gauss-Jordan RREF] %dx%d => Vô số nghiệm (%d tham số): %s', ...
                    m, n, info.nFree, strjoin(info.paramFormula, '; '));
            end

        case 'Phân tích LU (PA = LU)'
            [xSol, ~, ~, ~, info] = PhanTichLU(A, b);
            app.T7KpiStatusVal.Text = sprintf('Duy nhất (det=%.4g)', info.detA);
            app.T7KpiResVal.Text    = sprintf('%.2e', info.resInf);
            app.T7KpiCondVal.Text   = sprintf('‖PA-LU‖=%.2e', info.factErr);

            resVec = A * xSol - b;
            tblCell = cell(n, 4);
            for i = 1:n
                tblCell{i, 1} = sprintf('x_%d', i);
                tblCell{i, 2} = sprintf('%.8g', xSol(i));
                tblCell{i, 3} = sprintf('%.6g', info.y(i));
                tblCell{i, 4} = sprintf('%.2e', resVec(i));
            end
            app.T7Table = setTableSchema(app, app.T7Table, tblCell, ...
                {'Ẩn x_i', 'Nghiệm x_i (Ux=y)', 'Trung gian y_i (Ly=Pb)', 'Sai số dư (Ax − b)_i'}, ...
                {72, '1x', '1x', '1x'});

            noteMode = 'ok';
            noteTxt = info.note;
            if ~isempty(info.condWarning)
                noteMode = 'warn';
                if ~contains(noteTxt, info.condWarning)
                    noteTxt = [noteTxt ' ' info.condWarning];
                end
            end
            setNote(app, app.T7NoteLbl, noteTxt, noteMode);
            app.LastT7 = struct('mode', 'unique', 'x', xSol, 'label', 'Phân tích LU (PA = LU)', 'curves', {{}}, 'tol', tol);
            app.LastSummary.t7 = sprintf('[Hệ PT - Phân tích LU] %dx%d, ‖PA-LU‖∞ = %.2e, ‖Ax-b‖∞ = %.2e, det(A) = %.6g => x = [%s]', ...
                m, n, info.factErr, info.resInf, info.detA, fmtVectorText(app, xSol));

        otherwise
            isGS = strcmp(method, 'Lặp Gauss-Seidel');
            if isGS
                [xSol, nIter, histMat, info] = LapGaussSeidel(A, b, x0Arg, tol, maxIter);
                shortLbl = 'Gauss-Seidel';
                rhoLbl = 'ρ(B_GS)';
            else
                [xSol, nIter, histMat, info] = LapJacobi(A, b, x0Arg, tol, maxIter);
                shortLbl = 'Jacobi';
                rhoLbl = 'ρ(B_J)';
            end

            if info.converged
                stStr = sprintf('Hội tụ (%d bước)', nIter);
                noteMode = 'ok';
            elseif info.diverged
                stStr = sprintf('Phân kỳ (bước %d)', nIter);
                noteMode = 'warn';
            elseif info.spectralRadius >= 1 && (~isfinite(info.resInf) || info.resInf > 10 * max(1, norm(b, inf)))
                stStr = sprintf('Phân kỳ (ρ=%.3f)', info.spectralRadius);
                noteMode = 'warn';
            else
                stStr = sprintf('Chưa đạt ε (%d bước)', nIter);
                noteMode = 'warn';
            end
            app.T7KpiStatusVal.Text = stStr;
            app.T7KpiResVal.Text    = fmtFinite(app, info.resInf, '%.2e', 'Phân kỳ');
            app.T7KpiCondVal.Text   = sprintf('%s = %.4f', rhoLbl, info.spectralRadius);

            setNote(app, app.T7NoteLbl, info.note, noteMode);

            % Bang lich su lap: gioi han toi da 6 cot x_i de on dinh hieu nang den n = 200
            nDispX = min(n, 6);
            colNames = cell(1, 3 + nDispX);
            colNames{1} = 'Bước k';
            colNames{2} = 'Sai số bước ‖Δx‖∞';
            colNames{3} = 'Chuẩn dư ‖Ax − b‖∞';
            for c = 1:nDispX
                colNames{3 + c} = sprintf('x_%d', c);
            end
            nRowsAll = size(histMat, 1);
            if nRowsAll > 300
                idxRows = unique([1:100, round(linspace(101, nRowsAll, 200)), nRowsAll]);
            else
                idxRows = 1:nRowsAll;
            end
            tblCell = cell(numel(idxRows), 3 + nDispX);
            for r = 1:numel(idxRows)
                rr = idxRows(r);
                tblCell{r, 1} = sprintf('%d', round(histMat(rr, 1)));
                tblCell{r, 2} = fmtFinite(app, histMat(rr, 2), '%.3e', 'Phân kỳ');
                tblCell{r, 3} = fmtFinite(app, histMat(rr, 3), '%.3e', 'Phân kỳ');
                for c = 1:nDispX
                    tblCell{r, 3 + c} = fmtFinite(app, histMat(rr, 3 + c), '%.6g', 'Inf');
                end
            end
            colWidths = [{56, 106, 108}, repmat({'1x'}, 1, nDispX)];
            app.T7Table = setTableSchema(app, app.T7Table, tblCell, colNames, colWidths);

            curves = {};
            if ~isempty(histMat)
                curves = {struct('name', shortLbl, 'k', histMat(:, 1), 'err', histMat(:, 2))};
            end
            app.LastT7 = struct('mode', 'unique', 'x', xSol, 'label', method, 'curves', {curves}, 'tol', tol);
            app.LastSummary.t7 = sprintf('[Hệ PT - %s] %dx%d, %s, %s = %.4f, ‖Ax-b‖∞ = %s', ...
                method, m, n, stStr, rhoLbl, info.spectralRadius, app.T7KpiResVal.Text);
    end

    renderT7Axes(app);
catch ME
    showErr(app, 'Lỗi giải hệ Ax = b', ME.message, app.T7NoteLbl);
end

%#CALLBACK:T7ComparePushed
try
    [A, b] = parseMatrixInput(app.T7MatrixAEdit.Value, app.T7VecBEdit.Value, true);
    tol = app.T7TolEdit.Value;
    maxIter = round(app.T7MaxIterEdit.Value);
    x0Str = strtrim(char(app.T7X0Edit.Value));
    if isempty(x0Str)
        x0Arg = [];
    else
        x0Arg = x0Str;
    end

    [~, details] = SoSanhHePT(A, b, x0Arg, tol, maxIter);
    res = details.results;
    nM = numel(res);
    tblCell = cell(nM, 7);
    for k = 1:nM
        tblCell{k, 1} = res(k).name;
        tblCell{k, 2} = res(k).status;
        tblCell{k, 3} = fmtFinite(app, res(k).nIter, '%.0f', '—');
        tblCell{k, 4} = fmtFinite(app, res(k).resInf, '%.2e', '—');
        tblCell{k, 5} = fmtFinite(app, res(k).errVsRef, '%.2e', '—');
        tblCell{k, 6} = strrep(res(k).metricLabel, '‖PA-LU‖∞ = ', '‖PA-LU‖=');
        if ~res(k).valid
            tblCell{k, 7} = res(k).note;
        elseif strcmp(res(k).key, 'gauss')
            if isfield(res(k).info, 'condWarning') && ~isempty(res(k).info.condWarning)
                tblCell{k, 7} = 'Điều kiện xấu (cond lớn)';
            else
                tblCell{k, 7} = 'Trực tiếp · chọn trụ';
            end
        elseif strcmp(res(k).key, 'gaussjordan')
            if strcmp(res(k).status, 'Vô nghiệm')
                tblCell{k, 7} = 'rank(A) < rank([A|b])';
            elseif contains(res(k).status, 'Vô số')
                tblCell{k, 7} = 'Tham số hóa RREF';
            else
                tblCell{k, 7} = 'Khử RREF toàn phần';
            end
        elseif strcmp(res(k).key, 'lu')
            tblCell{k, 7} = 'Phân tích PA = LU';
        elseif strcmp(res(k).key, 'jacobi')
            if res(k).converged
                tblCell{k, 7} = sprintf('Hội tụ (%d bước)', res(k).nIter);
            elseif isfield(res(k).info, 'diverged') && res(k).info.diverged
                tblCell{k, 7} = 'Phân kỳ (ρ ≥ 1)';
            else
                tblCell{k, 7} = 'Chưa đạt ngưỡng ε';
            end
        else
            if res(k).converged
                tblCell{k, 7} = sprintf('Hội tụ nhanh (%d bước)', res(k).nIter);
            elseif isfield(res(k).info, 'diverged') && res(k).info.diverged
                tblCell{k, 7} = 'Phân kỳ (ρ ≥ 1)';
            else
                tblCell{k, 7} = 'Chưa đạt ngưỡng ε';
            end
        end
    end
    app.T7Table = setTableSchema(app, app.T7Table, tblCell, ...
        {'Phương pháp', 'Trạng thái', 'Bước', 'Chuẩn dư', 'Lệch chuẩn', 'Chỉ số (cond / ρ)', 'Ghi chú'}, ...
        {142, 108, 44, 74, 78, 122, '1x'});

    curves = {};
    if ~isempty(res(4).history)
        curves{end+1} = struct('name', 'Lặp Jacobi', 'k', res(4).history(:, 1), 'err', res(4).history(:, 2)); %#ok<AGROW>
    end
    if ~isempty(res(5).history)
        curves{end+1} = struct('name', 'Lặp Gauss-Seidel', 'k', res(5).history(:, 1), 'err', res(5).history(:, 2)); %#ok<AGROW>
    end

    if strcmp(details.gjStatus, 'VO_NGHIEM')
        app.T7KpiStatusVal.Text = sprintf('Vô nghiệm (r=%d<%d)', details.rankA, details.rankAb);
        app.T7KpiResVal.Text    = 'Không tồn tại';
        app.T7KpiCondVal.Text   = sprintf('rank(A)=%d', details.rankA);
        app.LastT7 = struct('mode', 'inconsistent', 'rankA', details.rankA, 'rankAb', details.rankAb, ...
            'label', 'So sánh 5 PP', 'curves', {curves}, 'tol', tol);
        setNote(app, app.T7NoteLbl, [details.note ' Hệ vô nghiệm theo Gauss-Jordan (RREF).'], 'warn');
    elseif strcmp(details.gjStatus, 'VO_SO_NGHIEM')
        app.T7KpiStatusVal.Text = sprintf('Vô số (%d tham số)', details.infoGJ.nFree);
        app.T7KpiResVal.Text    = sprintf('%.2e', details.infoGJ.resInf);
        app.T7KpiCondVal.Text   = sprintf('rank = %d / %d ẩn', details.rankA, details.n);
        app.LastT7 = struct('mode', 'infinite', 'xPart', details.xPartGJ, 'nullBasis', details.nullBasisGJ, ...
            'nFree', details.infoGJ.nFree, 'label', 'So sánh 5 PP', 'curves', {curves}, 'tol', tol);
        setNote(app, app.T7NoteLbl, [details.note ' Hệ có vô số nghiệm (RREF tham số hóa).'], 'ok');
    else
        xBest = details.xRef;
        if isempty(xBest)
            xBest = details.xPartGJ;
        end
        resBest = norm(A * xBest - b, inf);
        app.T7KpiStatusVal.Text = sprintf('Nghiệm duy nhất (r=%d)', details.rankA);
        app.T7KpiResVal.Text    = sprintf('%.2e', resBest);
        if isfinite(details.condA)
            app.T7KpiCondVal.Text = sprintf('cond₂ = %.3g', details.condA);
        else
            app.T7KpiCondVal.Text = sprintf('Hệ %d×%d', details.m, details.n);
        end
        app.LastT7 = struct('mode', 'unique', 'x', xBest, 'label', 'So sánh 5 PP', 'curves', {curves}, 'tol', tol);
        noteMode = 'ok';
        if isfinite(details.condA) && details.condA >= 1e3
            noteMode = 'warn';
        end
        setNote(app, app.T7NoteLbl, details.note, noteMode);
    end

    app.LastSummary.t7 = sprintf('[So sánh 5 PP Hệ PT] %dx%d, trạng thái: %s, chuẩn: %s', ...
        details.m, details.n, app.T7KpiStatusVal.Text, details.refSource);
    renderT7Axes(app);
catch ME
    showErr(app, 'Lỗi so sánh 5 phương pháp', ME.message, app.T7NoteLbl);
end

%#CALLBACK:T7ImportCsvPushed
importMatrixFromFile(app, app.T7MatrixAEdit, app.T7VecBEdit, app.T7X0Edit, app.T7NoteLbl);

%#CALLBACK:T7ClearPushed
app.T7KpiStatusVal.Text = '—';
app.T7KpiResVal.Text    = '—';
app.T7KpiCondVal.Text   = '—';
app.T7Table.Data = {};
app.LastT7 = struct();
app.LastSummary.t7 = '';
cla(app.T7Axes, 'reset');
styleAxes(app, app.T7Axes, 'Biểu đồ nghiệm x_i của hệ Ax = b', 'Chỉ số ẩn i', 'Giá trị x_i');
setNote(app, app.T7NoteLbl, 'Đã xóa kết quả Tab 7.', 'normal');

%#CALLBACK:T7ExportHtmlPushed
matPreview = strjoin(cellstr(app.T7MatrixAEdit.Value), ' ; ');
meta = struct( ...
    'title', 'Báo cáo kết quả - Hệ phương trình tuyến tính Ax = b', ...
    'tabName', '7. Hệ PT (Ax=b)', ...
    'methodName', char(app.T7MethodDD.Value), ...
    'inputs', {{ ...
        'Ma trận A', matPreview; ...
        'Vector b', char(app.T7VecBEdit.Value); ...
        'Sai số ε & Max lặp', sprintf('ε = %.6g, Max = %d', app.T7TolEdit.Value, round(app.T7MaxIterEdit.Value)); ...
        'Phương pháp chọn', char(app.T7MethodDD.Value)}}, ...
    'kpis', {{ ...
        char(app.T7KpiStatusTitle.Text), char(app.T7KpiStatusVal.Text); ...
        char(app.T7KpiResTitle.Text),    char(app.T7KpiResVal.Text); ...
        char(app.T7KpiCondTitle.Text),   char(app.T7KpiCondVal.Text)}});
exportTabHtml(app, app.T7Axes, app.T7Table, 'baocao_tab7_he_pt.html', meta, app.T7NoteLbl);

%#CALLBACK:T7ExportPngPushed
exportAxesPng(app, app.T7Axes, 'tab7_he_pt.png', app.T7NoteLbl);

%#CALLBACK:T7ExportCsvPushed
exportTableDataCsv(app, app.T7Table, 'tab7_he_pt.csv', app.T7NoteLbl);

%#CALLBACK:T7CopyPushed
copySummaryText(app, 't7', app.T7NoteLbl);
