function summary = run_all_tests()
% RUN_ALL_TESTS Bo kiem thu tu dong kiem chung 100% ham trong functions/ (tieu chi #7-#25).
%   Chay: matlab -batch "run('tests/run_all_tests.m')"

    scriptDir = fileparts(mfilename('fullpath'));
    rootDir = fileparts(scriptDir);
    addpath(genpath(fullfile(rootDir, 'functions')));

    passed = 0;
    failed = 0;
    failures = {};

    fprintf('=============================================================\n');
    fprintf('  DO AN TH PHUONG PHAP TINH - AUTOMATED UNIT TEST SUITE\n');
    fprintf('=============================================================\n');

    tests = {
        'Common: parseFunctionInput (ln, e^x, 1e-5, implicit, const)', @test_parseFunctionInput
        'Common: parseFunctionInput blocks unsafe keywords',           @test_parseFunctionUnsafe
        'Common: parseNumericVector & formatPolynomial',               @test_parseVectorAndPoly
        'Tab1 #7-#9: Root finding Lab3 Bai2a vs fzero (4 methods)',    @test_roots_lab3_2a
        'Tab1 #9: Newton Fourier prevents Lab3 Bai2c escape bug',      @test_newton_fourier_2c
        'Tab1 #9: Newton inflection-point bisection fallback',         @test_newton_inflection
        'Tab1 Edge: Bisection same-sign & Fixed-point divergence',     @test_roots_edge_errors
        'Tab2 #11-#14: Lagrange & Newton Lab5 sin(x) + pure conv poly',@test_interp_lab5
        'Tab2 #11,#13: Exact cubic polynomial recovery (zero syms)',   @test_interp_exact_poly
        'Tab2 Edge: Duplicate nodes & length mismatch',                @test_interp_errors
        'Tab3 #15: Linear regression vs polyfit',                      @test_reg_linear
        'Tab3 #16: Power regression a*x^b (Lab6 Bai2 + exact)',        @test_reg_power
        'Tab3 #17: Exponential e regression a*e^(bx)',                 @test_reg_mue
        'Tab3 Wireframe+Bonus: Logarit, BaoHoa & SoSanhHoiQuy ranker', @test_reg_log_sat_compare
        'Tab3 Edge: Domain validation (x<=0, y<=0)',                   @test_reg_domain_errors
        'Tab4 #19-#20: Derivative from f(x) (Forward/Backward/Central)',@test_deriv_func
        'Tab4 #18,#20: Derivative from (x,y) + boundary/grid checks',  @test_deriv_data
        'Tab4 Bonus: Lagrange derivative on non-uniform off-node x0',  @test_deriv_lagrange
        'Tab5 #21-#22: Trapezoidal (x,y) non-uniform & f(x)',          @test_integ_trapezoid
        'Tab5 #23: Simpson 1/3 exact cubic + strict odd-N error',      @test_integ_simpson13
        'Tab5 #24: Simpson 3/8 exact cubic + strict non-mult3 error',  @test_integ_simpson38
        'Tab5 Bonus: Simpson mixed (1/3 + 3/8) exact cubic for odd N', @test_integ_simpson_mixed
        'v0.1.1 Reg: Parser eq/fixedpoint, Unicode, VN aliases, safety', @test_v011_parser
        'v0.1.1 Reg: Vector constants, formatPolynomial midpoint snap', @test_v011_vector_poly
        'v0.1.1 Reg: Roots complex/maxIter/Illinois/linear Newton/lap', @test_v011_roots
        'v0.1.1 Reg: Interp/Deriv large-scale shift & small-h grid',   @test_v011_interp_deriv
        'v0.1.1 Reg: Centered OLS 1e9, MuE 2020+, safe domain, pole',  @test_v011_regression
        'v0.1.1 Reg: Integral a>b sign flip, a==b, dup nodes, N cap',  @test_v011_integration
    };

    for k = 1:size(tests, 1)
        name = tests{k, 1};
        fn = tests{k, 2};
        try
            fn();
            passed = passed + 1;
            fprintf('[PASS] (%02d/%02d) %s\n', k, size(tests, 1), name);
        catch ME
            failed = failed + 1;
            failures{end+1} = sprintf('%s -> %s', name, ME.message); %#ok<AGROW>
            fprintf('[FAIL] (%02d/%02d) %s\n       %s\n', k, size(tests, 1), name, ME.message);
        end
    end

    fprintf('=============================================================\n');
    fprintf('  SUMMARY: %d PASSED, %d FAILED (TOTAL %d)\n', passed, failed, passed + failed);
    fprintf('=============================================================\n');

    summary = struct('passed', passed, 'failed', failed, 'failures', {failures});
    if failed > 0
        error('PPT:TestsFailed', '%d/%d unit tests failed.', failed, passed + failed);
    end
end

function assertClose(actual, expected, tol, label)
    if ~isequal(size(actual), size(expected))
        error('AssertCloseFailed (%s): size mismatch [%s] vs [%s]', ...
            label, num2str(size(actual)), num2str(size(expected)));
    end
    if ~isreal(actual) || ~all(isfinite(actual(:))) || max(abs(actual(:) - expected(:))) > tol
        error('AssertCloseFailed (%s): expected %.10g, got %.10g (diff=%.3e > tol=%.3e)', ...
            label, expected(1), real(actual(1)), max(abs(actual(:) - expected(:))), tol);
    end
end

function assertThrows(fn, expectedId, label)
    didThrow = false;
    actualId = '';
    try
        fn();
    catch ME
        didThrow = true;
        actualId = ME.identifier;
    end
    if ~didThrow
        error('AssertThrowsFailed (%s): expected error %s but succeeded.', label, expectedId);
    end
    if ~isempty(expectedId) && ~strcmp(actualId, expectedId)
        error('AssertThrowsFailed (%s): expected %s, got %s.', label, expectedId, actualId);
    end
end

% ---------------- TEST IMPLEMENTATIONS ----------------

function test_parseFunctionInput()
    [fh, ~] = parseFunctionInput('2x^2 - 3sin(x) + ln(x) - e^x + 1e-5');
    xs = [1.0, 2.0, 3.0];
    expected = 2*xs.^2 - 3*sin(xs) + log(xs) - exp(xs) + 1e-5;
    assertClose(fh(xs), expected, 1e-12, 'parse mixed expression');

    % Constant function must preserve vector shape
    fc = parseFunctionInput('5');
    yc = fc([1 2 3 4]);
    assert(isequal(size(yc), [1 4]) && all(yc == 5), 'Constant function vector shape mismatch');

    % Leading "y =" and "f(x) =" stripping
    f2 = parseFunctionInput('f(x) = 2(x + 1)(x - 1)');
    assertClose(f2(3), 16, 1e-12, 'implicit paren mult');
end

function test_parseFunctionUnsafe()
    assertThrows(@() parseFunctionInput('system(''dir'')'), 'PPT:UnsafeExpression', 'block system');
    assertThrows(@() parseFunctionInput('eval(''x'')'), 'PPT:UnsafeExpression', 'block eval');
    assertThrows(@() parseFunctionInput('   '), 'PPT:EmptyExpression', 'empty expr');
end

function test_parseVectorAndPoly()
    v1 = parseNumericVector('[0, 0.2, 0.4, 0.6]', 'x');
    assertClose(v1, [0 0.2 0.4 0.6], 1e-12, 'comma vector');
    v2 = parseNumericVector('0:0.25:1', 'x');
    assertClose(v2, [0 0.25 0.5 0.75 1], 1e-12, 'colon vector');
    assertThrows(@() parseNumericVector('1, abc, 3', 'x'), 'PPT:InvalidVector', 'invalid token');

    s = formatPolynomial([2, 0, -1, 3.5], 'x', 5);
    assert(contains(s, '2*x^3') && contains(s, '- x') && contains(s, '+ 3.5'), 'formatPolynomial mismatch');
end

function test_roots_lab3_2a()
    f = @(x) x - sin(x) - 0.25;
    ref = fzero(f, [0, 2]);
    epsTol = 5e-5;

    [r1, n1, h1] = chiadoi(f, -1, 2, epsTol);
    assertClose(r1, ref, 1e-4, 'chiadoi 2a');
    assert(n1 > 0 && size(h1, 1) == n1, 'chiadoi history');

    % Explicit phi(x) = sin(x) + 0.25
    [r2, n2] = lap(f, @(x) sin(x) + 0.25, -1, 2, epsTol);
    assertClose(r2, ref, 2e-4, 'lap explicit 2a');
    assert(n2 > 0, 'lap iter');

    % Auto-generated relaxation phi(x)
    [r2b, n2b, ~, info2b] = lap(f, '', -1, 2, epsTol);
    assertClose(r2b, ref, 5e-4, 'lap auto 2a');
    assert(info2b.autoGenerated && n2b > 0, 'lap auto metadata');

    [r3, n3] = tieptuyen(f, -1, 2, epsTol);
    assertClose(r3, ref, 1e-6, 'tieptuyen 2a');
    assert(n3 <= 10, 'newton fast convergence');

    [r4, n4] = daycung(f, -1, 2, epsTol);
    assertClose(r4, ref, 5e-4, 'daycung 2a');
    assert(n4 > 0, 'daycung iter');
end

function test_newton_fourier_2c()
    % Lab3 Bai2c: x^2 - sin(pi*x) = 0 on [-0.5, 0.5] has root at 0
    % Naive x0=b=0.5 escapes to ~0.7872; Fourier must stay inside [-0.5, 0.5] and find 0
    [r, ~, ~, info] = tieptuyen('x^2 - sin(pi*x)', -0.5, 0.5, 5e-5);
    assertClose(r, 0, 1e-4, 'Newton Fourier 2c root near 0');
    assert(r >= -0.5 && r <= 0.5, sprintf('Newton escaped bracket: %g (%s)', r, info.note));
end

function test_newton_inflection()
    % x^3 - x - 0.1 on [-0.5, 0.5] has inflection point at x=0
    f = @(x) x.^3 - x - 0.1;
    ref = fzero(f, [-0.5, 0.5]);
    [r, ~] = tieptuyen(f, -0.5, 0.5, 1e-6);
    assertClose(r, ref, 1e-5, 'Newton inflection fallback');
end

function test_roots_edge_errors()
    assertThrows(@() chiadoi(@(x) x.^2 + 1, -1, 1, 1e-4), 'PPT:NoSignChange', 'same sign');
    assertThrows(@() chiadoi(@(x) x, 2, 1, 1e-4), 'PPT:InvalidInterval', 'a >= b');
    assertThrows(@() lap(@(x) x - 1, @(x) 10.*x, 0, 2, 1e-4), 'PPT:Diverged', 'divergent phi');
end

function test_interp_lab5()
    xa = [0.1, 0.2, 0.3, 0.4];
    ya = [0.09983, 0.19867, 0.29552, 0.38942];
    xq = [0.14, 0.25, 0.36];

    yL = Lagrange(xa, ya, xq);
    [yN, da, tbl] = NewtonInterpolation(xa, ya, xq);
    assertClose(yL, yN, 1e-12, 'Lagrange vs Newton value');
    assert(numel(da) == 4 && all(size(tbl) == [4 4]), 'DD table size');

    [cL, sL] = LagrangePoly(xa, ya);
    [cN, sN, nStr] = NewtonPoly(xa, ya);
    cRef = polyfit(xa, ya, 3);
    assertClose(cL, cRef, 1e-10, 'LagrangePoly coeffs vs polyfit');
    assertClose(cN, cRef, 1e-10, 'NewtonPoly coeffs vs polyfit');
    assertClose(polyval(cL, xq), yL, 1e-12, 'polyval matches Lagrange');
    assert(~isempty(sL) && ~isempty(sN) && ~isempty(nStr), 'poly strings nonempty');
end

function test_interp_exact_poly()
    xa = [-1, 0, 2, 3];
    cTrue = [2, -3, 1, -5];
    ya = polyval(cTrue, xa);
    cL = LagrangePoly(xa, ya);
    cN = NewtonPoly(xa, ya);
    assertClose(cL, cTrue, 1e-11, 'Lagrange exact cubic');
    assertClose(cN, cTrue, 1e-11, 'Newton exact cubic');
end

function test_interp_errors()
    assertThrows(@() Lagrange([1 1 2], [1 2 3], 1.5), 'PPT:DuplicateNodes', 'duplicate xa');
    assertThrows(@() DividedDifference([1 2], [1 2 3]), 'PPT:LengthMismatch', 'len mismatch');
end

function test_reg_linear()
    x = [1 2 3 4 5 6 7];
    y = [0.5 2.5 2.0 4.0 3.5 6.0 5.5];
    [a1, a0, r2, info] = HoiQuyTuyenTinh(x, y);
    p = polyfit(x, y, 1);
    assertClose(a1, p(1), 1e-12, 'linear slope');
    assertClose(a0, p(2), 1e-12, 'linear intercept');
    assert(r2 > 0.85 && r2 <= 1, 'linear r2 range');
    assertClose(info.predictFcn(4), a0 + 4*a1, 1e-12, 'linear predict');
end

function test_reg_power()
    % Exact power law recovery
    x = [1 2 4 8 16];
    y = 2.5 * (x .^ 1.3);
    [a, b, r2, info] = HoiQuyHamMu(x, y);
    assertClose(a, 2.5, 1e-11, 'power a');
    assertClose(b, 1.3, 1e-11, 'power b');
    assertClose(r2, 1.0, 1e-11, 'power r2');
    assertClose(info.r2Original, 1.0, 1e-11, 'power r2Orig');

    % Lab6 Bai2 dataset
    xLab = [2.5 3.5 5 6 7.5 10 12.5 15 17.5 20];
    yLab = [13 11 8.5 8.2 7 6.2 5.2 4.8 4.6 4.3];
    [aL, bL, r2L] = HoiQuyHamMu(xLab, yLab);
    assert(aL > 20 && bL < -0.4 && r2L > 0.98, 'Lab6 Bai2 power fit');
end

function test_reg_mue()
    x = [0 1 2 3 4 5];
    y = 3.2 * exp(0.45 * x);
    [a, b, r2, info] = HoiQuyMuE(x, y);
    assertClose(a, 3.2, 1e-11, 'mue a');
    assertClose(b, 0.45, 1e-11, 'mue b');
    assertClose(r2, 1.0, 1e-11, 'mue r2');
    assertClose(info.predictFcn(2.5), 3.2*exp(0.45*2.5), 1e-10, 'mue predict');
end

function test_reg_log_sat_compare()
    x = [1 2 3 5 8 12];
    yLog = 1.5 + 2.7 * log(x);
    [aL, bL, r2L] = HoiQuyLogarit(x, yLog);
    assertClose(aL, 1.5, 1e-11, 'log a');
    assertClose(bL, 2.7, 1e-11, 'log b');
    assertClose(r2L, 1.0, 1e-11, 'log r2');

    ySat = (10 .* x) ./ (2.5 + x);
    [aS, bS, r2S] = HoiQuyBaoHoa(x, ySat);
    assertClose(aS, 10, 1e-10, 'sat a');
    assertClose(bS, 2.5, 1e-10, 'sat b');
    assertClose(r2S, 1.0, 1e-10, 'sat r2');

    % Ranker picks mue #1 on exponential data
    yExp = 2.0 * exp(0.5 * x);
    [res, best] = SoSanhHoiQuy(x, yExp);
    assert(strcmp(best.key, 'mue') && res(1).r2Original > 0.999999, 'ranker selects mue');

    % Ranker gracefully handles negative x (skips hammu/logarit)
    [resNeg, bestNeg] = SoSanhHoiQuy([-2 -1 0 1 2], [1 3 5 7 9]);
    assert(strcmp(bestNeg.key, 'tuyentinh') && sum([resNeg.valid]) >= 2, 'ranker handles negative x');
end

function test_reg_domain_errors()
    assertThrows(@() HoiQuyHamMu([-1 2 3], [1 2 3]), 'PPT:DomainError', 'power x<=0');
    assertThrows(@() HoiQuyMuE([1 2 3], [1 -2 3]), 'PPT:DomainError', 'mue y<=0');
    assertThrows(@() HoiQuyLogarit([0 1 2], [1 2 3]), 'PPT:DomainError', 'log x<=0');
    assertThrows(@() HoiQuyBaoHoa([0 1 2], [1 2 3]), 'PPT:DomainError', 'sat x==0');
end

function test_deriv_func()
    f = @(x) exp(x);
    x0 = 1.0; h = 0.05; exact = exp(1);

    [dF1, iF1] = DaoHamHamSo(f, x0, h, 'tien', 'Oh');
    [dF2, ~]   = DaoHamHamSo(f, x0, h, 'tien', 'Oh2');
    [dB1, ~]   = DaoHamHamSo(f, x0, h, 'lui', 'Oh');
    [dB2, ~]   = DaoHamHamSo(f, x0, h, 'lui', 'Oh2');
    [dC2, iC2] = DaoHamHamSo(f, x0, h, 'trungtam', 'Oh2');

    eF1 = abs(dF1 - exact); eF2 = abs(dF2 - exact);
    eB1 = abs(dB1 - exact); eB2 = abs(dB2 - exact);
    eC2 = abs(dC2 - exact);

    assert(eF1 < 0.08 && eF2 < 0.005 && eF2 < 0.1 * eF1, 'Forward O(h2) much better than O(h)');
    assert(eB1 < 0.08 && eB2 < 0.005 && eB2 < 0.1 * eB1, 'Backward O(h2) much better than O(h)');
    assert(eC2 < 0.002, 'Central O(h2) accuracy');
    assertClose(iF1.exactDy, exact, 1e-8, 'reference exactDy');
    assert(strcmp(iC2.orderLabel, 'O(h²)'), 'central order label');
end

function test_deriv_data()
    x = 0:0.1:1.0;
    y = sin(x);
    exact = cos(0.5);

    [dC, infoC] = DaoHamDuLieu(x, y, 0.5, 'trungtam', 'Oh2');
    assertClose(dC, exact, 2e-3, 'data central derivative');
    assertClose(infoC.h, 0.1, 1e-12, 'auto-inferred h');

    [dF2, ~] = DaoHamDuLieu(x, y, 0.0, 'tien', 'Oh2');
    assertClose(dF2, cos(0.0), 5e-3, 'data forward O(h2) at left boundary');

    [dB2, ~] = DaoHamDuLieu(x, y, 1.0, 'lui', 'Oh2');
    assertClose(dB2, cos(1.0), 5e-3, 'data backward O(h2) at right boundary');

    % Boundary error: backward at left edge
    assertThrows(@() DaoHamDuLieu(x, y, 0.0, 'lui', 'Oh'), 'PPT:BoundaryError', 'left boundary backward');
    % Non-uniform grid error
    assertThrows(@() DaoHamDuLieu([0 0.1 0.35 0.6], [0 1 2 3], 0.1, 'tien', 'Oh'), 'PPT:NonUniformGrid', 'non-uniform');
end

function test_deriv_lagrange()
    % Exact cubic 3x^3 - 2x^2 + 5x - 1 on non-uniform grid, evaluated at off-node x0 = 0.85
    x = [0, 0.3, 1.1, 2.5];
    y = 3*x.^3 - 2*x.^2 + 5*x - 1;
    x0 = 0.85;
    exact = 9*x0^2 - 4*x0 + 5;
    [dy, ~] = DaoHamNoiSuyLagrange(x, y, x0);
    assertClose(dy, exact, 1e-10, 'Lagrange exact cubic derivative off-node');
end

function test_integ_trapezoid()
    % Non-uniform grid linear function y = 2x + 1 on [0, 4] -> exact = 20
    x = [0, 0.5, 1.7, 3.1, 4.0];
    y = 2*x + 1;
    [Ixy, infoXY] = TichPhanHinhThangXY(x, y);
    assertClose(Ixy, 20.0, 1e-12, 'trapezoid non-uniform exact linear');
    assert(~infoXY.isUniform, 'detect non-uniform grid');

    % Function mode: Lab7 int_0^1 x^3*sin(x) dx
    f = @(t) t.^3 .* sin(t);
    ref = integral(f, 0, 1);
    [If, infoF] = TichPhanHinhThang(f, 0, 1, 20);
    assertClose(If, ref, 2e-3, 'trapezoid function');
    assertClose(infoF.exactI, ref, 1e-10, 'trapezoid exact ref');
end

function test_integ_simpson13()
    % Exact on cubic polynomial 4x^3 - 2x^2 + 3x + 1 on [0, 2]:
    % antideriv = x^4 - (2/3)x^3 + 1.5x^2 + x -> at 2: 16 - 16/3 + 6 + 2 = 56/3
    f = @(t) 4*t.^3 - 2*t.^2 + 3*t + 1;
    exact = 56 / 3;

    [I1, ~] = TichPhanSimpson13(f, 0, 2, 4);
    assertClose(I1, exact, 1e-12, 'Simpson 1/3 function exact cubic');

    x = linspace(0, 2, 7); % N = 6 (even)
    [I2, ~] = TichPhanSimpson13(x, f(x));
    assertClose(I2, exact, 1e-12, 'Simpson 1/3 (x,y) exact cubic');

    % Strictly reject odd N
    assertThrows(@() TichPhanSimpson13(f, 0, 2, 5), 'PPT:InvalidSimpson13N', 'S13 odd N rejected');
    assertThrows(@() TichPhanSimpson13(linspace(0, 2, 6), f(linspace(0, 2, 6))), 'PPT:InvalidSimpson13N', 'S13 (x,y) odd N rejected');
end

function test_integ_simpson38()
    f = @(t) 4*t.^3 - 2*t.^2 + 3*t + 1;
    exact = 56 / 3;

    [I1, ~] = TichPhanSimpson38(f, 0, 2, 6);
    assertClose(I1, exact, 1e-12, 'Simpson 3/8 function exact cubic');

    x = linspace(0, 2, 7); % N = 6 (divisible by 3)
    [I2, ~] = TichPhanSimpson38(x, f(x));
    assertClose(I2, exact, 1e-12, 'Simpson 3/8 (x,y) exact cubic');

    % Strictly reject N not divisible by 3
    assertThrows(@() TichPhanSimpson38(f, 0, 2, 5), 'PPT:InvalidSimpson38N', 'S38 N=5 rejected');
    assertThrows(@() TichPhanSimpson38(f, 0, 2, 4), 'PPT:InvalidSimpson38N', 'S38 N=4 rejected');
end

function test_integ_simpson_mixed()
    f = @(t) 4*t.^3 - 2*t.^2 + 3*t + 1;
    exact = 56 / 3;

    % Odd N = 5 and N = 7 must still be exact on cubic!
    [I5, ~] = TichPhanSimpsonHonHop(f, 0, 2, 5);
    [I7, ~] = TichPhanSimpsonHonHop(f, 0, 2, 7);
    assertClose(I5, exact, 1e-12, 'Simpson mixed N=5 exact cubic');
    assertClose(I7, exact, 1e-12, 'Simpson mixed N=7 exact cubic');

    x5 = linspace(0, 2, 6); % N = 5
    [Ixy5, ~] = TichPhanSimpsonHonHop(x5, f(x5));
    assertClose(Ixy5, exact, 1e-12, 'Simpson mixed (x,y) N=5 exact cubic');
end

% ---------------- STAGE A (v0.1.1) REGRESSION TESTS ----------------

function test_v011_parser()
    % Equation 'x = cos(x)' in default expr mode becomes (x) - (cos(x))
    fEq = parseFunctionInput('x = cos(x)');
    assertClose(fEq(0), -1, 1e-12, 'expr mode equation x = cos(x) at 0');
    assertClose(fEq(1), 1 - cos(1), 1e-12, 'expr mode equation x = cos(x) at 1');

    % Fixed-point mode strips leading 'x =' or 'phi(x) ='
    fPhi1 = parseFunctionInput('x = cos(x)', 'fixedpoint');
    fPhi2 = parseFunctionInput('phi(x) = sin(x) + 0.25', 'fixedpoint');
    assertClose(fPhi1(0), 1, 1e-12, 'fixedpoint mode strips x =');
    assertClose(fPhi2(0), 0.25, 1e-12, 'fixedpoint mode strips phi(x) =');

    % Unicode operators & Vietnamese aliases & cbrt & xe^x
    fUni = parseFunctionInput('2x² − 3×x + tg(0) + cbrt(x) + xe^x');
    assertClose(fUni(-8), 2*64 + 24 + 0 - 2 + (-8)*exp(-8), 1e-11, 'unicode + VN alias + cbrt + xe^x');
    fArctg = parseFunctionInput('arctg(x) + cotg(pi/4) + 2e');
    assertClose(fArctg(1), pi/4 + 1 + 2*exp(1), 1e-12, 'arctg + cotg + 2e');

    % Strict whitelist blocks reflection / function handles
    assertThrows(@() parseFunctionInput('arrayfun(@sin, x)'), 'PPT:UnsafeExpression', 'block arrayfun');
    assertThrows(@() parseFunctionInput('str2func(''sin'')'), 'PPT:UnsafeExpression', 'block str2func');
    assertThrows(@() parseFunctionInput('class(x)'), 'PPT:UnsafeExpression', 'block class');
end

function test_v011_vector_poly()
    % Scalar constant expressions & colon ranges with pi
    v = parseNumericVector('0, pi/2, pi, sqrt(4)', 'x');
    assertClose(v, [0, pi/2, pi, 2], 1e-12, 'vector with constants');
    vr = parseNumericVector('0:pi/2:pi', 'x');
    assertClose(vr, [0, pi/2, pi], 1e-12, 'colon range with pi');
    assertThrows(@() parseNumericVector('5:1:1', 'x'), 'PPT:InvalidVector', 'reversed colon range');

    % formatPolynomial Inf/NaN guard & midpoint snap consistency
    assertThrows(@() formatPolynomial([1 NaN 2]), 'PPT:InvalidPoly', 'NaN poly rejected');
    assertThrows(@() formatPolynomial([Inf 1]), 'PPT:InvalidPoly', 'Inf poly rejected');

    % LagrangePoly and NewtonPoly must produce identical formatted strings on Lab 5 sin(x)
    xa = [0.1, 0.2, 0.3, 0.4];
    ya = [0.09983, 0.19867, 0.29552, 0.38942];
    [~, sL] = LagrangePoly(xa, ya);
    [~, sN] = NewtonPoly(xa, ya);
    assert(strcmp(sL, sN), sprintf('Poly string mismatch: [%s] vs [%s]', sL, sN));
end

function test_v011_roots()
    % Complex output sqrt(x) on [-1, 1] must throw PPT:NonFiniteValue
    assertThrows(@() chiadoi('sqrt(x)', -1, 1, 1e-4), 'PPT:NonFiniteValue', 'chiadoi complex sqrt');
    assertThrows(@() daycung('sqrt(x)', -1, 1, 1e-4), 'PPT:NonFiniteValue', 'daycung complex sqrt');

    % Exact endpoint root & truthful info.converged when maxIter hit
    [rEnd, nEnd, ~, iEnd] = chiadoi('x - 1', 1, 3, 1e-6);
    assertClose(rEnd, 1, 1e-14, 'chiadoi exact endpoint');
    assert(nEnd == 0 && iEnd.converged, 'chiadoi endpoint converged');
    [~, ~, ~, iUnc] = chiadoi('x - sin(x) - 0.25', -1, 2, 1e-12, 2);
    assert(~iUnc.converged, 'chiadoi reports converged=false when maxIter reached');

    % Day cung Illinois accelerates strongly convex x^10 - 1 vs standard false position
    [rStd, nStd, hStd] = daycung('x^10 - 1', 0, 1.5, 1e-6, 500, 'standard');
    [rIll, nIll, hIll] = daycung('x^10 - 1', 0, 1.5, 1e-6, 500, 'illinois');
    assertClose(rIll, 1, 1e-5, 'daycung illinois root');
    assert(nIll < nStd && nIll < 30, sprintf('illinois (%d) should beat standard (%d)', nIll, nStd));
    assert(all(hStd(:, 1) > 0) && all(hIll(:, 1) > 0), 'no trailing zero row in daycung history');
    assert(isfinite(rStd), 'standard daycung finite');

    % Lap with fixedpoint equation 'x = sin(x) + 0.25' and auto-phi exposes phiFormula
    [rLap1, ~, ~, iLap1] = lap('x - sin(x) - 0.25', 'x = sin(x) + 0.25', -1, 2, 5e-5);
    [rLap2, ~, ~, iLap2] = lap('x - sin(x) - 0.25', '', -1, 2, 5e-5);
    ref = fzero(@(x) x - sin(x) - 0.25, [0, 2]);
    assertClose(rLap1, ref, 2e-4, 'lap fixedpoint x = ...');
    assertClose(rLap2, ref, 5e-4, 'lap auto phi');
    assert(isfield(iLap2, 'phiFormula') && ~isempty(iLap2.phiFormula), 'lap returns phiFormula');
    assert(iLap1.converged && iLap2.converged, 'lap converged flags');

    % Newton on linear function f(x) = 2x - 6 (f'' == 0) & pure numeric derivMode
    [rLin, ~, ~, iLin] = tieptuyen('2*x - 6', 0, 5, 1e-10);
    assertClose(rLin, 3, 1e-10, 'Newton linear function');
    assert(iLin.converged && ~contains(iLin.derivMode, 'Symbolic'), 'Newton pure numeric');
end

function test_v011_interp_deriv()
    % Large-scale years 2020:2025 shifted Lagrange derivative avoids Vandermonde ill-conditioning
    xYr = 2020:2025;
    yYr = 3*(xYr - 2020).^2 - 2*(xYr - 2020) + 5;
    [dyYr, ~] = DaoHamNoiSuyLagrange(xYr, yYr, 2023.5);
    assertClose(dyYr, 6*(2023.5 - 2020) - 2, 1e-8, 'shifted Lagrange deriv on 2020:2025');

    % Small-h non-uniform grid MUST be rejected (not masked by max(1, h))
    xSmall = [0, 1e-6, 3.5e-6, 6e-6];
    ySmall = xSmall .^ 2;
    assertThrows(@() DaoHamDuLieu(xSmall, ySmall, 1e-6, 'tien', 'Oh'), 'PPT:NonUniformGrid', 'small-h non-uniform deriv');

    % DaoHamHamSo near domain boundary x0 = 0.05 for sqrt(x) (one-sided ref FD)
    [dySqrt, iSqrt] = DaoHamHamSo('sqrt(x)', 0.05, 5e-4, 'trungtam', 'Oh2');
    assertClose(dySqrt, 0.5 / sqrt(0.05), 1e-4, 'sqrt deriv near 0');
    assertClose(iSqrt.exactDy, 0.5 / sqrt(0.05), 1e-6, 'sqrt exactDy pure numeric');
    assert(~contains(iSqrt.exactSource, 'Symbolic'), 'DaoHamHamSo pure numeric');
end

function test_v011_regression()
    % Centered OLS at x ~ 1e9 avoids catastrophic cancellation
    xBig = 1e9 + [0, 1, 2, 3, 4];
    yBig = 5 + 2.5 * (xBig - 1e9);
    [a1, ~, r2, infoLin] = HoiQuyTuyenTinh(xBig, yBig);
    assertClose(a1, 2.5, 1e-10, 'centered OLS slope at 1e9');
    assertClose(r2, 1.0, 1e-10, 'centered OLS r2 at 1e9');
    assertClose(infoLin.predictFcn(1e9 + 2.5), 5 + 2.5 * 2.5, 1e-10, 'centered OLS predict at 1e9');

    % HoiQuyMuE on x = 2020:2025 avoids exp(lnA) underflow to 0 * Inf = NaN
    xYr = 2020:2025;
    yYr = 4.0 * exp(0.5 * (xYr - 2020));
    [~, bExp, r2Exp, infoExp] = HoiQuyMuE(xYr, yYr);
    assertClose(bExp, 0.5, 1e-10, 'MuE slope on 2020:2025');
    assertClose(r2Exp, 1.0, 1e-10, 'MuE r2 on 2020:2025');
    assertClose(infoExp.predictFcn(2022.5), 4.0 * exp(0.5 * 2.5), 1e-9, 'MuE overflow-safe predict');

    % Power and Log predictFcn return NaN (not complex) at xq <= 0
    [~, ~, ~, iPow] = HoiQuyHamMu([1 2 4], [2 8 32]);
    [~, ~, ~, iLog] = HoiQuyLogarit([1 2 4], [1 2 3]);
    assert(isnan(iPow.predictFcn(-2)) && isreal(iPow.predictFcn(-2)), 'Power xq<=0 NaN');
    assert(isnan(iLog.predictFcn(0)) && isreal(iLog.predictFcn(0)), 'Log xq<=0 NaN');

    % BaoHoa detects vertical asymptote pole inside data range
    xP = [-2, -1, 1, 2];
    yP = (4 .* xP) ./ (0.5 + xP); % pole at x = -0.5 inside [-2, 2]
    [~, ~, ~, iBH] = HoiQuyBaoHoa(xP, yP);
    assert(iBH.hasPoleInRange && ~isempty(iBH.warningMsg), 'BaoHoa flags pole in range');
    assert(isnan(iBH.predictFcn(-0.5)), 'BaoHoa NaN at pole');

    % SoSanhHoiQuy validates length mismatch upfront
    assertThrows(@() SoSanhHoiQuy([1 2 3], [1 2]), 'PPT:LengthMismatch', 'SoSanhHoiQuy len mismatch');
end

function test_v011_integration()
    f = @(t) 4*t.^3 - 2*t.^2 + 3*t + 1;
    exact = 56 / 3;

    % Reversed bounds a > b MUST flip sign (int_2^0 = -int_0^2) for ALL rules including mixed!
    assertClose(TichPhanHinhThang(f, 2, 0, 20), -TichPhanHinhThang(f, 0, 2, 20), 1e-12, 'Trapezoid a>b sign');
    assertClose(TichPhanSimpson13(f, 2, 0, 6), -exact, 1e-12, 'Simpson 1/3 a>b sign');
    assertClose(TichPhanSimpson38(f, 2, 0, 6), -exact, 1e-12, 'Simpson 3/8 a>b sign');
    assertClose(TichPhanSimpsonHonHop(f, 2, 0, 6), -exact, 1e-12, 'Simpson mixed even a>b sign');
    assertClose(TichPhanSimpsonHonHop(f, 2, 0, 5), -exact, 1e-12, 'Simpson mixed odd N=5 a>b sign');
    assertClose(TichPhanSimpsonHonHop(f, 2, 0, 7), -exact, 1e-12, 'Simpson mixed odd N=7 a>b sign');

    % Equal bounds a == b returns 0 cleanly
    assertClose(TichPhanHinhThang(f, 1, 1, 4), 0, 1e-15, 'Trap a==b');
    assertClose(TichPhanSimpson13(f, 1, 1, 4), 0, 1e-15, 'S13 a==b');
    assertClose(TichPhanSimpson38(f, 1, 1, 6), 0, 1e-15, 'S38 a==b');
    assertClose(TichPhanSimpsonHonHop(f, 1, 1, 5), 0, 1e-15, 'Mixed a==b');

    % Data-mode duplicate nodes & small-h non-uniform grid & N > 1e6 OOM cap
    assertThrows(@() TichPhanSimpson13([0 0 1], [1 2 3]), 'PPT:DuplicateNodes', 'S13 dup nodes');
    assertThrows(@() TichPhanSimpson38([0 0 1 2], [1 2 3 4]), 'PPT:DuplicateNodes', 'S38 dup nodes');
    assertThrows(@() TichPhanSimpsonHonHop([0 0 1 2], [1 2 3 4]), 'PPT:DuplicateNodes', 'Mixed dup nodes');
    assertThrows(@() TichPhanSimpson13([0 1e-6 3.5e-6], [1 2 3]), 'PPT:NonUniformGrid', 'S13 small-h non-uniform');
    assertThrows(@() TichPhanHinhThang(f, 0, 1, 2e6), 'PPT:TooManyIntervals', 'Trap N>1e6 cap');
    assertThrows(@() TichPhanSimpson13(f, 0, 1, 2e6), 'PPT:TooManyIntervals', 'S13 N>1e6 cap');
end
