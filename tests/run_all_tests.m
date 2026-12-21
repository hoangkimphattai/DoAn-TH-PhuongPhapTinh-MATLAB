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
        'v0.2.0 Common: parseTableFile (2-col, 2-row, header, errors)',@test_v020_parseTableFile
        'v0.2.0 Common: exportTableCsv (UTF-8 BOM, RFC 4180, VN)',     @test_v020_exportTableCsv
        'v0.2.0 Common: exportTableCsv + parseTableFile round-trip',   @test_v020_csv_roundtrip
        'v0.2.0 Tab1: cattuyen (Secant) vs fzero & superlinear speed', @test_v020_cattuyen_basic
        'v0.2.0 Tab1: cattuyen edge cases (exact, same pts, div/0)',   @test_v020_cattuyen_edges
        'v0.2.0 Tab1: Cross-check 5 root methods on transcendental',   @test_v020_roots_5way
        'v0.2.0 Tab2: SplineBacBa C0/C1/C2 continuity & M1=Mn=0',      @test_v020_spline_c2
        'v0.2.0 Tab2: SplineBacBa suppresses Runge vs Lagrange (11pt)',@test_v020_spline_runge
        'v0.2.0 Tab2: SplineBacBa edges (unsorted, 2pt, extrap, dup)', @test_v020_spline_edges
        'v0.2.0 Tab2: SplineBacBa O(h^4) convergence on sin(pi*x)',    @test_v020_spline_order
        'v0.2.0 Tab3: HoiQuyDaThuc deg 2..5 exact + 2020:2025 QR',     @test_v020_polyreg_basic
        'v0.2.0 Tab3: HoiQuyDaThuc R2_adj, overfitting warn, errors',  @test_v020_polyreg_edges
        'v0.2.0 Tab3: SoSanhHoiQuy 5-model compat & 6-model ranking',  @test_v020_compare_6models
        'v0.2.0 Tab4: DaoHamRichardson O(h^4..h^8) & roundoff stop',   @test_v020_richardson
        'v0.2.0 Tab4: DaoHamCap2 function mode (all stencils + ref)',  @test_v020_deriv2_func
        'v0.2.0 Tab4: DaoHamCap2 data mode + bounds/grid validation',  @test_v020_deriv2_data
        'v0.2.0 Tab4: DaoHamCap2 small-h warning & invalid args',      @test_v020_deriv2_edges
        'v0.2.0 Tab4: Empirical order O(h), O(h^2), O(h^4) deriv',     @test_v020_deriv_orders
        'v0.2.0 Tab5: TichPhanRomberg convergence, a>b, a==b, Rtable', @test_v020_romberg_basic
        'v0.2.0 Tab5: TichPhanRomberg negative & oscillatory f(x)',    @test_v020_romberg_neg_osc
        'v0.2.0 Tab5: Gauss-Legendre 2..5 pts exact deg 2m-1',         @test_v020_gauss_exact_deg
        'v0.2.0 Tab5: Gauss-Legendre composite, a>b, a==b & orders',   @test_v020_gauss_comp_orders
        'v0.3.0 T51: parseMatrixInput square, consts, Unicode, blank', @test_v030_t51_matrix_square
        'v0.3.0 T52: parseMatrixInput rect allowRect & mismatch',      @test_v030_t52_matrix_rect
        'v0.3.0 T53: parseMatrixInput security & size bounds 2..200',  @test_v030_t53_matrix_security
        'v0.3.0 T54: parseMatrixFile CSV comma & VN semicolon BOM',    @test_v030_t54_matrix_file
        'v0.3.0 T55: GiaiGauss partial pivot when a11=0',              @test_v030_t55_gauss_pivot
        'v0.3.0 T56: GiaiGauss Preset 2 KCL 4-node circuit',           @test_v030_t56_gauss_kcl
        'v0.3.0 T57: GiaiGauss Preset 5 Hilbert 4x4 cond level 2',     @test_v030_t57_gauss_hilbert
        'v0.3.0 T58: GiaiGauss singular relative threshold',           @test_v030_t58_gauss_singular
        'v0.3.0 T59: GiaiGaussJordan unique solution & rank match',    @test_v030_t59_gj_unique
        'v0.3.0 T60: GiaiGaussJordan Preset 6 inconsistent',           @test_v030_t60_gj_inconsistent
        'v0.3.0 T61: GiaiGaussJordan Preset 4 infinite 1-param t',     @test_v030_t61_gj_inf1
        'v0.3.0 T62: GiaiGaussJordan rect 2x3 & rank-1 2-param t1,t2', @test_v030_t62_gj_rect_multi
        'v0.3.0 T63: PhanTichLU PA=LU, diag(L)=1, detA, x',            @test_v030_t63_lu_basic
        'v0.3.0 T64: PhanTichLU blocks singular matrix',               @test_v030_t64_lu_singular
        'v0.3.0 T65: Jacobi & GS Preset 1 tridiag DD rho_GS=rho_J^2',  @test_v030_t65_iter_dd
        'v0.3.0 T66: Jacobi diverges vs GS converges on Preset 3',     @test_v030_t66_iter_div_vs_conv
        'v0.3.0 T67: Jacobi/GS ZeroDiagonal & Hilbert 4x4 behavior',   @test_v030_t67_iter_zero_hilbert
        'v0.3.0 T68: SoSanhHePT 5 PP full-rank, singular, rect 2x3',   @test_v030_t68_compare_hept
        'v0.3.0 T69: parseOdeInput prefixes, implicit mul, exp(x)',    @test_v030_t69_ode_parser_valid
        'v0.3.0 T70: parseOdeInput VN aliases & unsafe block',         @test_v030_t70_ode_parser_vn_safe
        'v0.3.0 T71: OdeEuler (6.38) Preset 1 RC circuit',             @test_v030_t71_ode_euler
        'v0.3.0 T72: OdeHeun (6.43) Preset 1 & 2 slopes k1,k2,yPred',  @test_v030_t72_ode_heun
        'v0.3.0 T73: OdeRK4 (6.50) Preset 1 & 2 k1..k4 & err<2e-4',    @test_v030_t73_ode_rk4
        'v0.3.0 T74: ODE empirical convergence order Euler/Heun/RK4',  @test_v030_t74_ode_orders
        'v0.3.0 T75: ODE floating-point micro-step regression',        @test_v030_t75_ode_microstep
        'v0.3.0 T76: ODE short last step & backward integration',      @test_v030_t76_ode_short_back
        'v0.3.0 T77: ODE invalid step & TooManySteps > 1e5',           @test_v030_t77_ode_invalid_step
        'v0.3.0 T78: ODE blow-up across sqrt(5) asymptote',            @test_v030_t78_ode_blowup
        'v0.3.0 T79: ODE Preset 4 near asymptote error hierarchy',     @test_v030_t79_ode_near_asymp
        'v0.3.0 T80: SoSanhODE exactExpr (Preset 5) vs auto ode45',    @test_v030_t80_compare_ode
        'v0.3.0 T81: SoSanhODE truncated ode45 near singularity',      @test_v030_t81_ode45_trunc
        'v0.3.0 T82: exportReportHtml PNG Base64 & UTF-8 VN',          @test_v030_t82_html_basic
        'v0.3.0 T83: exportReportHtml XSS & entity escaping',          @test_v030_t83_html_escape
        'v0.3.0 T84: exportReportHtml hygiene zero version/pct/slop',  @test_v030_t84_html_hygiene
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

% ---------------- STAGE C.1 (v0.2.0) NEW ALGORITHM TESTS ----------------

function test_v020_parseTableFile()
    tmpDir = tempname;
    mkdir(tmpDir);
    cleaner = onCleanup(@() rmdir(tmpDir, 's')); %#ok<NASGU>

    % 2-column CSV with header
    fCol = fullfile(tmpDir, 'two_col.csv');
    fid = fopen(fCol, 'w');
    fprintf(fid, 'x_val,y_val\n0.1,0.09983\n0.2,0.19867\n0.3,0.29552\n');
    fclose(fid);
    [x1, y1, inf1] = parseTableFile(fCol);
    assertClose(x1, [0.1 0.2 0.3], 1e-12, 'parseTableFile 2-col x');
    assertClose(y1, [0.09983 0.19867 0.29552], 1e-12, 'parseTableFile 2-col y');
    assert(inf1.nPoints == 3, 'parseTableFile 2-col count');

    % 2-row CSV
    fRow = fullfile(tmpDir, 'two_row.csv');
    fid = fopen(fRow, 'w');
    fprintf(fid, '1,2,3,4\n2,4,6,8\n');
    fclose(fid);
    [x2, y2] = parseTableFile(fRow);
    assertClose(x2, [1 2 3 4], 1e-12, 'parseTableFile 2-row x');
    assertClose(y2, [2 4 6 8], 1e-12, 'parseTableFile 2-row y');

    % Error cases
    assertThrows(@() parseTableFile(fullfile(tmpDir, 'missing.csv')), 'PPT:FileNotFound', 'missing file');
    fBadExt = fullfile(tmpDir, 'bad.json');
    fid = fopen(fBadExt, 'w'); fprintf(fid, '{}'); fclose(fid);
    assertThrows(@() parseTableFile(fBadExt), 'PPT:UnsupportedFormat', 'unsupported format');
end

function test_v020_exportTableCsv()
    tmpDir = tempname;
    mkdir(tmpDir);
    cleaner = onCleanup(@() rmdir(tmpDir, 's')); %#ok<NASGU>

    fOut = fullfile(tmpDir, 'vn_table.csv');
    cols = {'Phương pháp', 'Giá trị', 'Ghi chú, đặc biệt'};
    data = {'Chia đôi', 1.17121887, 'Hội tụ "nhanh", ổn định'; 'Cát tuyến', 1.17121887, 'Không cần f''(x)'};
    exportTableCsv(fOut, cols, data);

    fid = fopen(fOut, 'rb');
    rawBytes = fread(fid, Inf, '*uint8').';
    fclose(fid);
    assert(numel(rawBytes) > 3 && isequal(rawBytes(1:3), uint8([239 187 191])), 'UTF-8 BOM present');
    txt = native2unicode(rawBytes(4:end), 'UTF-8');
    assert(contains(txt, '"Ghi chú, đặc biệt"'), 'RFC 4180 comma quoting');
    assert(contains(txt, '"Hội tụ ""nhanh"", ổn định"'), 'RFC 4180 quote escaping');
    assert(contains(txt, 'Phương pháp'), 'UTF-8 Vietnamese preserved');
end

function test_v020_csv_roundtrip()
    tmpDir = tempname;
    mkdir(tmpDir);
    cleaner = onCleanup(@() rmdir(tmpDir, 's')); %#ok<NASGU>

    fPath = fullfile(tmpDir, 'xy_rt.csv');
    xOrig = [0, 0.5, 1.25, 2.5, 4.0];
    yOrig = sin(xOrig) + 0.5 * xOrig;
    exportTableCsv(fPath, {'Hoành độ x', 'Tung độ y'}, num2cell([xOrig(:), yOrig(:)]));
    [xRead, yRead] = parseTableFile(fPath);
    assertClose(xRead, xOrig, 1e-10, 'round-trip x');
    assertClose(yRead, yOrig, 1e-10, 'round-trip y');
end

function test_v020_cattuyen_basic()
    f = @(x) x - sin(x) - 0.25;
    ref = fzero(f, [-1, 2]);
    [rSec, nSec, hSec, iSec] = cattuyen('x - sin(x) - 0.25', -1, 2, 1e-8);
    [~, nBis] = chiadoi('x - sin(x) - 0.25', -1, 2, 1e-8);
    assertClose(rSec, ref, 1e-7, 'cattuyen Lab3 2a root');
    assert(iSec.converged && size(hSec, 1) == nSec && size(hSec, 2) == 5, 'cattuyen history shape');
    assert(nSec < nBis / 2, sprintf('cattuyen (%d) should converge much faster than bisection (%d)', nSec, nBis));
end

function test_v020_cattuyen_edges()
    [r0, n0, ~, i0] = cattuyen('x^2 - 4', 2, 5, 1e-6);
    assertClose(r0, 2, 1e-14, 'cattuyen exact x0');
    assert(n0 == 0 && i0.converged, 'cattuyen n=0 exact');

    assertThrows(@() cattuyen('x^2 - 4', 2, 2, 1e-6), 'PPT:InvalidInitialPoints', 'same initial points');
    assertThrows(@() cattuyen('x^2 - 4', -1, 1, 1e-6), 'PPT:ZeroDenominator', 'symmetric horizontal secant');
end

function test_v020_roots_5way()
    expr = 'exp(x) - 3*x';
    ref = fzero(@(x) exp(x) - 3*x, [0, 1]);
    r1 = chiadoi(expr, 0, 1, 1e-7);
    r2 = lap(expr, 'exp(x)/3', 0, 1, 1e-7);
    r3 = tieptuyen(expr, 0, 1, 1e-7);
    r4 = daycung(expr, 0, 1, 1e-7, 200, 'illinois');
    r5 = cattuyen(expr, 0, 1, 1e-7);
    assertClose([r1 r2 r3 r4 r5], repmat(ref, 1, 5), 1e-6, '5 root methods agree on exp(x)-3x');
end

function test_v020_spline_c2()
    x = [0, 0.4, 1.1, 2.0, 3.2, 4.0];
    y = sin(x) + 0.2 * x.^2;
    [yAtNodes, info] = SplineBacBa(x, y, x);
    assertClose(yAtNodes, y, 1e-13, 'Spline exact at knots');
    assertClose(info.moments([1, end]), [0, 0], 1e-14, 'Natural BC M1=Mn=0');

    % Verify C0, C1, C2 continuity at every interior knot
    C = info.coeffs;
    for i = 1:(numel(x) - 2)
        hi = x(i + 1) - x(i);
        valL = C(i,1) + C(i,2)*hi + C(i,3)*hi^2 + C(i,4)*hi^3;
        valR = C(i+1,1);
        d1L = C(i,2) + 2*C(i,3)*hi + 3*C(i,4)*hi^2;
        d1R = C(i+1,2);
        d2L = 2*C(i,3) + 6*C(i,4)*hi;
        d2R = 2*C(i+1,3);
        assertClose(valL, valR, 1e-12, sprintf('Spline C0 knot %d', i+1));
        assertClose(d1L, d1R, 1e-12, sprintf('Spline C1 knot %d', i+1));
        assertClose(d2L, d2R, 1e-12, sprintf('Spline C2 knot %d', i+1));
    end
end

function test_v020_spline_runge()
    fRunge = @(t) 1 ./ (1 + 25 * t.^2);
    xNodes = linspace(-1, 1, 11);
    yNodes = fRunge(xNodes);
    xTest = linspace(-1, 1, 201);
    yTrue = fRunge(xTest);
    ySpl = SplineBacBa(xNodes, yNodes, xTest);
    yLag = Lagrange(xNodes, yNodes, xTest);
    errSpl = max(abs(ySpl - yTrue));
    errLag = max(abs(yLag - yTrue));
    assert(errSpl < 0.03 && errLag > 1.0, ...
        sprintf('Spline (err=%.4g) must suppress Runge oscillation vs Lagrange (err=%.4g)', errSpl, errLag));
end

function test_v020_spline_edges()
    % Unsorted input & 2-point linear spline
    xUnsorted = [3, 1, 2, 0];
    yUnsorted = 2 * xUnsorted - 5;
    assertClose(SplineBacBa(xUnsorted, yUnsorted, 1.5), -2, 1e-12, 'Spline unsorted linear exact');
    assertClose(SplineBacBa([0, 4], [1, 9], 2), 5, 1e-12, 'Spline 2-point linear');

    % Extrapolation warning & duplicate node error
    [~, iExt] = SplineBacBa([0 1 2], [0 1 4], 3);
    assert(iExt.isExtrapolation && ~isempty(iExt.warningMsg), 'Spline flags extrapolation');
    assertThrows(@() SplineBacBa([0 1 1 2], [0 1 2 3], 0.5), 'PPT:DuplicateNodes', 'Spline duplicate nodes');
end

function test_v020_spline_order()
    % sin(pi*x) on [0, 1] satisfies natural BC f''(0)=f''(1)=0 -> O(h^4) convergence!
    f = @(t) sin(pi * t);
    xEval = linspace(0.05, 0.95, 100);
    yTrue = f(xEval);
    e1 = max(abs(SplineBacBa(linspace(0, 1, 9),  f(linspace(0, 1, 9)),  xEval) - yTrue));
    e2 = max(abs(SplineBacBa(linspace(0, 1, 17), f(linspace(0, 1, 17)), xEval) - yTrue));
    orderEst = log2(e1 / e2);
    assert(orderEst > 3.7, sprintf('Spline empirical order %.2f expected ~4', orderEst));
end

function test_v020_polyreg_basic()
    x = linspace(-2, 3, 15);
    cTrue = [0.5, -1.5, 2.0, -3.0]; % degree 3
    y = polyval(cTrue, x);
    [cFit, r2, r2Adj, info] = HoiQuyDaThuc(x, y, 3);
    assertClose(cFit, cTrue, 1e-10, 'HoiQuyDaThuc exact cubic coeffs');
    assertClose([r2, r2Adj], [1, 1], 1e-12, 'HoiQuyDaThuc exact R2 & R2_adj');
    assertClose(info.predictFcn(1.25), polyval(cTrue, 1.25), 1e-11, 'HoiQuyDaThuc predict');
    assert(contains(info.eqStr, 'x^3') && all(double(info.eqStr) >= 32), 'HoiQuyDaThuc eqStr printable with x^3');

    % Large-scale years 2020:2025 stability via shifted QR
    xYr = 2020:2025;
    yYr = 2*(xYr - 2020).^2 - 3*(xYr - 2020) + 10;
    [~, r2Yr, ~, infoYr] = HoiQuyDaThuc(xYr, yYr, 2);
    assertClose(r2Yr, 1.0, 1e-11, 'HoiQuyDaThuc 2020:2025 R2');
    assertClose(infoYr.predictFcn(2023.5), 2*3.5^2 - 3*3.5 + 10, 1e-9, 'HoiQuyDaThuc 2020:2025 predict');
    assert((contains(infoYr.eqStr, 'x^2') || contains(infoYr.eqStr, 'u^2')) && all(double(infoYr.eqStr) >= 32), ...
        'HoiQuyDaThuc 2020:2025 eqStr printable');
end

function test_v020_polyreg_edges()
    % Overfitting deg = n - 1 -> r2Adj is NaN + warningMsg
    [~, r2, r2Adj, info] = HoiQuyDaThuc([0 1 2], [1 3 7], 2);
    assertClose(r2, 1.0, 1e-12, 'Overfit R2=1');
    assert(isnan(r2Adj) && ~isempty(info.warningMsg), 'Overfit NaN r2Adj + warning');

    % Noisy data: r2Adj < r2Orig
    x = 1:10;
    y = 2*x.^2 - 3*x + 5 + [0.4, -0.5, 0.3, -0.2, 0.6, -0.4, 0.2, -0.6, 0.5, -0.3];
    [~, r2N, r2AdjN] = HoiQuyDaThuc(x, y, 2);
    assert(r2AdjN < r2N && r2AdjN > 0.99, 'Noisy R2_adj < R2_orig');

    % Error cases
    assertThrows(@() HoiQuyDaThuc([1 2], [1 2], 2), 'PPT:InsufficientPoints', 'deg >= n rejected');
    assertThrows(@() HoiQuyDaThuc([1 1 1 1], [1 2 3 4], 2), 'PPT:DegenerateX', 'constant x rejected');
end

function test_v020_compare_6models()
    % Backward-compatible 2-arg call returns 5 models with r2Adj field
    x1 = [2.5, 3.5, 5, 6, 7.5, 10, 12.5, 15, 17.5, 20];
    y1 = [13, 11, 8.5, 8.2, 7, 6.2, 5.2, 4.8, 4.6, 4.3];
    [res5, best5] = SoSanhHoiQuy(x1, y1);
    assert(numel(res5) == 5 && isfield(res5, 'r2Adj') && isfinite(best5.r2Adj), '2-arg SoSanhHoiQuy 5 models + r2Adj');

    % 3-arg call with polyDeg=2 ranks quadratic #1 on parabola data with negative x
    x2 = -3:1:4;
    y2 = 2 * x2.^2 - 3 * x2 + 1;
    [res6, best6] = SoSanhHoiQuy(x2, y2, 2);
    assert(numel(res6) == 6 && strcmp(best6.key, 'dathuc2') && best6.r2Original > 0.999999, '6-model ranks parabola #1');
end

function test_v020_richardson()
    f = @(x) sin(x) .* exp(0.3 * x);
    x0 = 1.2;
    exact = cos(x0) * exp(0.3 * x0) + 0.3 * sin(x0) * exp(0.3 * x0);
    [dyC, ~] = DaoHamHamSo(f, x0, 0.2, 'trungtam', 'Oh2');
    [dyR, Rtbl, infoR] = DaoHamRichardson(f, x0, 0.2, 5, 1e-12);
    assertClose(dyR, exact, 1e-11, 'Richardson accuracy');
    assert(abs(dyR - exact) < 1e-5 * abs(dyC - exact), 'Richardson beats central diff by >1e5');
    assert(size(Rtbl, 1) >= 2 && isnan(Rtbl(1, 2)), 'Richardson lower triangular');
    assert(infoR.level >= 2, 'Richardson level recorded');

    % Tiny h triggers roundoff stop protection without blowing up
    [dyTiny, ~, iTiny] = DaoHamRichardson(@sin, 1.0, 1e-4, 8, 1e-15);
    assertClose(dyTiny, cos(1.0), 1e-9, 'Richardson roundoff-protected tiny h');
    assert(isfinite(iTiny.estErr), 'Richardson tiny h finite');
end

function test_v020_deriv2_func()
    f = @(x) exp(x) + 0.5 * x.^4;
    x0 = 1.0;
    exact = exp(1.0) + 6 * 1.0^2;
    [dF1, ~] = DaoHamCap2(f, x0, 0.01, 'tien', 'Oh');
    [dF2, ~] = DaoHamCap2(f, x0, 0.01, 'tien', 'Oh2');
    [dB1, ~] = DaoHamCap2(f, x0, 0.01, 'lui', 'Oh');
    [dB2, ~] = DaoHamCap2(f, x0, 0.01, 'lui', 'Oh2');
    [dC2, ~] = DaoHamCap2(f, x0, 0.05, 'trungtam', 'Oh2');
    [dC4, iC4] = DaoHamCap2(f, x0, 0.05, 'trungtam', 'Oh4');
    assertClose(dF1, exact, 0.2, 'd2 forward O(h)');
    assertClose(dF2, exact, 3e-3, 'd2 forward O(h^2)');
    assertClose(dB1, exact, 0.2, 'd2 backward O(h)');
    assertClose(dB2, exact, 3e-3, 'd2 backward O(h^2)');
    assertClose(dC2, exact, 4e-3, 'd2 central O(h^2)');
    assertClose(dC4, exact, 2e-6, 'd2 central O(h^4)');
    assertClose(iC4.exactDy, exact, 1e-7, 'd2 reference pure numeric');
end

function test_v020_deriv2_data()
    x = 0:0.1:1.0;
    y = x.^3 - 2*x.^2 + 5*x - 1; % f''(x) = 6x - 4
    % O(h^2) central & O(h^2) forward/backward exact on cubic!
    assertClose(DaoHamCap2(x, y, 0.5, 'trungtam', 'Oh2'), 6*0.5 - 4, 1e-10, 'd2 data central exact cubic');
    assertClose(DaoHamCap2(x, y, 0.5, 'trungtam', 'Oh4'), 6*0.5 - 4, 1e-10, 'd2 data central O(h^4) exact cubic');
    assertClose(DaoHamCap2(x, y, 0.0, 'tien', 'Oh2'),     6*0.0 - 4, 1e-10, 'd2 data forward O(h^2) exact cubic');
    assertClose(DaoHamCap2(x, y, 1.0, 'lui', 'Oh2'),      6*1.0 - 4, 1e-10, 'd2 data backward O(h^2) exact cubic');

    assertThrows(@() DaoHamCap2(x, y, 0.0, 'trungtam', 'Oh2'), 'PPT:OutOfBounds', 'd2 data left boundary');
    assertThrows(@() DaoHamCap2(x, y, 0.1, 'trungtam', 'Oh4'), 'PPT:OutOfBounds', 'd2 data Oh4 near edge');
    assertThrows(@() DaoHamCap2([0 0.1 0.3 0.4], [0 1 2 3], 0.1, 'tien', 'Oh'), 'PPT:NonUniformGrid', 'd2 data non-uniform');
    assertThrows(@() DaoHamCap2(x, y, 0.55, 'trungtam', 'Oh2'), 'PPT:PointNotFound', 'd2 data off-node');
end

function test_v020_deriv2_edges()
    [~, iWarn] = DaoHamCap2('exp(x)', 1.0, 1e-7, 'trungtam', 'Oh2');
    assert(~isempty(iWarn.warningMsg), 'd2 small-h roundoff warning');
    assertThrows(@() DaoHamCap2('exp(x)', 1.0), 'PPT:InvalidArgs', 'd2 too few args');
    assertThrows(@() DaoHamCap2('exp(x)', 1.0, 0.05, 'bad', 'Oh2'), 'PPT:InvalidMethod', 'd2 bad method');
end

function test_v020_deriv_orders()
    f = @(x) exp(x);
    x0 = 1.0;
    exact = exp(1.0);
    % First derivative O(h) vs O(h^2)
    eF1 = abs(DaoHamHamSo(f, x0, 0.04, 'tien', 'Oh') - exact);
    eF2 = abs(DaoHamHamSo(f, x0, 0.02, 'tien', 'Oh') - exact);
    eC1 = abs(DaoHamHamSo(f, x0, 0.04, 'trungtam', 'Oh2') - exact);
    eC2 = abs(DaoHamHamSo(f, x0, 0.02, 'trungtam', 'Oh2') - exact);
    assert(abs(log2(eF1 / eF2) - 1) < 0.15, 'Forward deriv empirical order ~1');
    assert(abs(log2(eC1 / eC2) - 2) < 0.15, 'Central deriv empirical order ~2');

    % Second derivative O(h^2) vs O(h^4)
    d2_1 = abs(DaoHamCap2(f, x0, 0.1,  'trungtam', 'Oh2') - exact);
    d2_2 = abs(DaoHamCap2(f, x0, 0.05, 'trungtam', 'Oh2') - exact);
    d4_1 = abs(DaoHamCap2(f, x0, 0.2,  'trungtam', 'Oh4') - exact);
    d4_2 = abs(DaoHamCap2(f, x0, 0.1,  'trungtam', 'Oh4') - exact);
    assert(abs(log2(d2_1 / d2_2) - 2) < 0.15, 'd2 central O(h^2) empirical order ~2');
    assert(abs(log2(d4_1 / d4_2) - 4) < 0.20, 'd2 central O(h^4) empirical order ~4');
end

function test_v020_romberg_basic()
    f = @(x) x.^3 .* sin(x);
    ref = integral(f, 0, 1, 'RelTol', 1e-13, 'AbsTol', 1e-14);
    [I, Rtbl, info] = TichPhanRomberg(f, 0, 1, 1e-11, 10);
    assertClose(I, ref, 1e-11, 'Romberg x^3*sin(x)');
    assert(info.converged && size(Rtbl, 1) <= 7 && isnan(Rtbl(1, 2)), 'Romberg fast convergence & triangle');

    % Reversed bounds a > b and equal bounds a == b
    [Irev, ~] = TichPhanRomberg(f, 1, 0, 1e-11, 10);
    [Ieq, ~]  = TichPhanRomberg(f, 1, 1, 1e-11, 10);
    assertClose(Irev, -ref, 1e-11, 'Romberg a>b negative sign');
    assertClose(Ieq, 0, 1e-15, 'Romberg a==b zero');
end

function test_v020_romberg_neg_osc()
    fNeg = @(x) sin(x) - 2;
    refNeg = -cos(pi) + cos(0) - 2*pi; % 2 - 2*pi
    [In, ~, iN] = TichPhanRomberg(fNeg, 0, pi, 1e-10, 10);
    assertClose(In, refNeg, 1e-10, 'Romberg negative integrand');
    assert(In < 0 && iN.converged, 'Romberg negative value');

    fOsc = @(x) cos(3*x);
    refOsc = sin(3*2) / 3;
    [Io, ~] = TichPhanRomberg(fOsc, 0, 2, 1e-10, 10);
    assertClose(Io, refOsc, 1e-10, 'Romberg oscillatory cos(3x)');
end

function test_v020_gauss_exact_deg()
    % Verify single-panel Gauss-Legendre nPts = 2..5 is EXACT for polynomials of degree 2*nPts - 1!
    for nPts = 2:5
        deg = 2 * nPts - 1;
        fPoly = @(x) x.^deg + 2*x.^(deg - 1) - 3*x + 1;
        % Analytical integral on [-1, 3]:
        exact = (3^(deg+1) - (-1)^(deg+1))/(deg+1) + 2*(3^deg - (-1)^deg)/deg - 1.5*(9 - 1) + 4;
        [Ig, info] = TichPhanGaussLegendre(fPoly, -1, 3, nPts, 1);
        assertClose(Ig, exact, 1e-11 * max(1, abs(exact)), sprintf('Gauss %d-pt exact deg %d', nPts, deg));
        assert(info.nPts == nPts && info.nSub == 1, 'Gauss info metadata');
    end
end

function test_v020_gauss_comp_orders()
    f = @(x) exp(x) .* cos(x);
    ref = integral(f, 0, 2, 'RelTol', 1e-13, 'AbsTol', 1e-14);
    [Ig, ~] = TichPhanGaussLegendre(f, 0, 2, 4, 4);
    assertClose(Ig, ref, 1e-10, 'Composite Gauss 4x4');
    assertClose(TichPhanGaussLegendre(f, 0, 2, 4, 8), ref, 1e-12, 'Composite Gauss 4x8');

    % a > b and a == b
    assertClose(TichPhanGaussLegendre(f, 2, 0, 4, 8), -ref, 1e-12, 'Gauss a>b sign');
    assertClose(TichPhanGaussLegendre(f, 2, 2, 3, 2), 0, 1e-15, 'Gauss a==b zero');

    % Empirical integration order: Trapezoid O(h^2) vs Simpson 1/3 O(h^4)
    eT1 = abs(TichPhanHinhThang(f, 0, 2, 20) - ref);
    eT2 = abs(TichPhanHinhThang(f, 0, 2, 40) - ref);
    eS1 = abs(TichPhanSimpson13(f, 0, 2, 10) - ref);
    eS2 = abs(TichPhanSimpson13(f, 0, 2, 20) - ref);
    assert(abs(log2(eT1 / eT2) - 2) < 0.15, 'Trapezoid empirical order ~2');
    assert(abs(log2(eS1 / eS2) - 4) < 0.20, 'Simpson 1/3 empirical order ~4');
end

% =========================================================================
% v0.3.0 UNIT TESTS: T51..T84 (He PT Ax=b, ODE Cauchy, Export HTML)
% =========================================================================

function test_v030_t51_matrix_square()
    aCell = {'', sprintf(' 1  1/3  %s2 ', char(8722)), ' sqrt(2)  0  3 ', ' -1  2  4 ', ''};
    bStr = '[2; 8; -6]';
    [A, b, info] = parseMatrixInput(aCell, bStr);
    assertClose(A, [1, 1/3, -2; sqrt(2), 0, 3; -1, 2, 4], 1e-13, 'T51 matrix A');
    assertClose(b, [2; 8; -6], 1e-13, 'T51 vector b');
    assert(info.m == 3 && info.n == 3 && info.isSquare, 'T51 info');

    [A2, b2] = parseMatrixInput('[4 -1 0; -1 4 -1; 0 -1 4]', '2 8 -6');
    assertClose(A2, [4 -1 0; -1 4 -1; 0 -1 4], 1e-14, 'T51 semicolon A');
    assertClose(b2, [2; 8; -6], 1e-14, 'T51 space b');
end

function test_v030_t52_matrix_rect()
    [A, b, info] = parseMatrixInput('1 2 3; 4 5 6', '7; 8', true);
    assert(isequal(size(A), [2 3]) && numel(b) == 2 && ~info.isSquare, 'T52 rect ok');
    assertThrows(@() parseMatrixInput('1 2 3; 4 5 6', '7; 8', false), 'PPT:NonSquareMatrix', 'T52 rect rejected');
    assertThrows(@() parseMatrixInput('1 2; 3 4 5', '1; 2', true), 'PPT:DimensionMismatch', 'T52 ragged rows');
    assertThrows(@() parseMatrixInput('1 2; 3 4', '1; 2; 3', true), 'PPT:DimensionMismatch', 'T52 b length mismatch');
end

function test_v030_t53_matrix_security()
    assertThrows(@() parseMatrixInput('system(''dir'') 1; 2 3', '1; 2'), 'PPT:UnsafeExpression', 'T53 block system');
    assertThrows(@() parseMatrixInput('eval(1) 2; 3 4', '1; 2'), 'PPT:UnsafeExpression', 'T53 block eval');
    assertThrows(@() parseMatrixInput('1', '1', true), 'PPT:MatrixSizeOutOfRange', 'T53 1x1 rejected');
    assertThrows(@() parseMatrixInput(eye(201), ones(201, 1)), 'PPT:MatrixSizeOutOfRange', 'T53 201x201 rejected');
end

function test_v030_t54_matrix_file()
    tmpDir = tempname;
    mkdir(tmpDir);
    cleaner = onCleanup(@() rmdir(tmpDir, 's')); %#ok<NASGU>

    % 1) Standard comma CSV with header
    f1 = fullfile(tmpDir, 'sys_comma.csv');
    fid1 = fopen(f1, 'wb');
    fwrite(fid1, unicode2native(sprintf('a1,a2,a3,b\r\n4,-1,0,2\r\n-1,4,-1,8\r\n0,-1,4,-6\r\n'), 'UTF-8'), 'uint8');
    fclose(fid1);
    [A1, b1, i1] = parseMatrixFile(f1);
    assertClose(A1, [4 -1 0; -1 4 -1; 0 -1 4], 1e-13, 'T54 comma A');
    assertClose(b1, [2; 8; -6], 1e-13, 'T54 comma b');
    assert(i1.skippedHeader && i1.m == 3 && i1.n == 3, 'T54 comma info');

    % 2) Vietnamese Excel semicolon CSV with UTF-8 BOM & decimal commas
    f2 = fullfile(tmpDir, 'sys_vn.csv');
    fid2 = fopen(f2, 'wb');
    fwrite(fid2, uint8([239 187 191]), 'uint8');
    fwrite(fid2, unicode2native(sprintf('2,5;-1,5;1\r\n1,5;3,5;5\r\n'), 'UTF-8'), 'uint8');
    fclose(fid2);
    [A2, b2] = parseMatrixFile(f2);
    assertClose(A2, [2.5, -1.5; 1.5, 3.5], 1e-13, 'T54 VN semicolon A');
    assertClose(b2, [1; 5], 1e-13, 'T54 VN semicolon b');
end

function test_v030_t55_gauss_pivot()
    A = [0 2 1; 1 -2 -3; -1 1 2];
    b = [-8; 0; 3];
    [x, info] = GiaiGauss(A, b);
    assertClose(x, A \ b, 1e-12, 'T55 pivot solution');
    assert(info.swaps >= 1 && info.resInf < 1e-12, 'T55 swaps & residual');
end

function test_v030_t56_gauss_kcl()
    A = [4 -1 -1 0; -1 2 0 -1; -1 0 2 -1; 0 -1 -1 4];
    b = [10; 0; 0; 0];
    [x, info] = GiaiGauss(A, b);
    assertClose(x, [3.75; 2.5; 2.5; 1.25], 1e-12, 'T56 KCL voltages');
    assert(abs(info.condA - 6.8541) < 0.01 && strcmp(info.condLevel, 'good'), 'T56 KCL cond good');
end

function test_v030_t57_gauss_hilbert()
    A = [1 1/2 1/3 1/4; 1/2 1/3 1/4 1/5; 1/3 1/4 1/5 1/6; 1/4 1/5 1/6 1/7];
    b = [25/12; 77/60; 57/60; 319/420];
    [x, info] = GiaiGauss(A, b);
    assertClose(x, ones(4, 1), 1e-9, 'T57 Hilbert 4x4 x=1');
    assert(info.condA > 1e4 && strcmp(info.condLevel, 'moderate') && ~isempty(info.condWarning), ...
        'T57 Hilbert moderate cond warning');
end

function test_v030_t58_gauss_singular()
    A = [1 2 3; 2 4 6; 1 1 1];
    b = [1; 2; 3];
    assertThrows(@() GiaiGauss(A, b), 'PPT:SingularMatrix', 'T58 singular blocked');
end

function test_v030_t59_gj_unique()
    A = [4 -1 0; -1 4 -1; 0 -1 4];
    b = [2; 8; -6];
    [xPart, nullB, info] = GiaiGaussJordan(A, b);
    assert(strcmp(info.status, 'NGHIEM_DUY_NHAT') && info.rankA == rank(A) && isempty(nullB), 'T59 GJ unique');
    assertClose(xPart, [1; 2; -1], 1e-12, 'T59 GJ solution');
end

function test_v030_t60_gj_inconsistent()
    A = [1 1 1; 2 2 2; 1 -1 2];
    b = [3; 7; 1];
    [xPart, nullB, info] = GiaiGaussJordan(A, b);
    assert(strcmp(info.status, 'VO_NGHIEM') && info.rankA == 2 && info.rankAb == 3, 'T60 inconsistent');
    assert(isempty(xPart) && isempty(nullB), 'T60 empty solution');
end

function test_v030_t61_gj_inf1()
    A = [1 2 -1; 2 4 -2; 1 -1 2];
    b = [3; 6; 0];
    [xPart, nullB, info] = GiaiGaussJordan(A, b);
    assert(strcmp(info.status, 'VO_SO_NGHIEM') && info.rankA == 2 && info.nFree == 1, 'T61 inf1 status');
    assertClose(xPart, [1; 1; 0], 1e-12, 'T61 xPart');
    assertClose(nullB, [-1; 1; 1], 1e-12, 'T61 nullBasis');
    assert(info.resInf < 1e-12 && info.resCheckT1 < 1e-12, 'T61 residual at t=0,1');
    assert(contains(info.paramFormula{1}, '1 - t') && contains(info.paramFormula{2}, '1 + t'), 'T61 param text');
end

function test_v030_t62_gj_rect_multi()
    % 2x3 rectangular system
    A1 = [1 2 1; 2 4 3];
    b1 = [4; 9];
    [xp1, nb1, i1] = GiaiGaussJordan(A1, b1);
    assert(strcmp(i1.status, 'VO_SO_NGHIEM') && size(nb1, 2) == 1, 'T62 rect 2x3');
    assert(norm(A1 * (xp1 + nb1 * 2.5) - b1, inf) < 1e-12, 'T62 rect 2x3 residual');

    % 3x3 rank-1 system (k = 2 free params t_1, t_2)
    A2 = [1 2 -1; 2 4 -2; -1 -2 1];
    b2 = [3; 6; -3];
    [xp2, nb2, i2] = GiaiGaussJordan(A2, b2);
    assert(strcmp(i2.status, 'VO_SO_NGHIEM') && i2.rankA == 1 && i2.nFree == 2, 'T62 rank1 2 params');
    assert(norm(A2 * xp2 - b2, inf) < 1e-12, 'T62 t=[0;0] residual');
    assert(norm(A2 * (xp2 + nb2 * [1; 1]) - b2, inf) < 1e-12, 'T62 t=[1;1] residual');
    assert(contains(i2.paramFormula{1}, 't_1') && contains(i2.paramFormula{1}, 't_2'), 'T62 t_1, t_2 labels');
end

function test_v030_t63_lu_basic()
    A = [0 2 1; 1 -2 -3; -1 1 2];
    b = [-8; 0; 3];
    [x, L, U, P, info] = PhanTichLU(A, b);
    assert(info.factErr < 1e-12 && norm(P * A - L * U, inf) < 1e-12, 'T63 PA=LU');
    assertClose(diag(L), ones(3, 1), 1e-14, 'T63 unit diag L');
    assertClose(info.detA, det(A), 1e-11, 'T63 detA');
    assertClose(x, A \ b, 1e-12, 'T63 x matches A\b');
end

function test_v030_t64_lu_singular()
    assertThrows(@() PhanTichLU([1 2; 2 4], [3; 6]), 'PPT:SingularMatrix', 'T64 LU singular');
end

function test_v030_t65_iter_dd()
    A = [4 -1 0; -1 4 -1; 0 -1 4];
    b = [2; 8; -6];
    [xJ, nJ, hJ, iJ] = LapJacobi(A, b, [], 1e-8, 200);
    [xGS, nGS, hGS, iGS] = LapGaussSeidel(A, b, [], 1e-8, 200);
    assert(iJ.converged && iGS.converged, 'T65 both converged');
    assertClose(xJ, [1; 2; -1], 1e-7, 'T65 Jacobi x');
    assertClose(xGS, [1; 2; -1], 1e-7, 'T65 GS x');
    assertClose(iJ.spectralRadius, sqrt(2)/4, 1e-6, 'T65 rho_J');
    assertClose(iGS.spectralRadius, iJ.spectralRadius^2, 1e-6, 'T65 rho_GS = rho_J^2');
    assert(nGS < nJ && size(hJ, 1) == nJ && size(hGS, 1) == nGS, 'T65 GS faster than Jacobi');
end

function test_v030_t66_iter_div_vs_conv()
    A = [2 -1 1; 2 2 2; -1 -1 2];
    b = [3; 6; -3];
    [~, ~, ~, iJ] = LapJacobi(A, b, zeros(3, 1), 1e-6, 200);
    [xGS, ~, ~, iGS] = LapGaussSeidel(A, b, zeros(3, 1), 1e-6, 200);
    assert(~iJ.converged && iJ.spectralRadius > 1.1, 'T66 Jacobi diverges rho>1.1');
    assert(iGS.converged && abs(iGS.spectralRadius - 0.5) < 1e-6, 'T66 GS converges rho=0.5');
    assertClose(xGS, [2; 1; 0], 1e-5, 'T66 GS x=[2;1;0]');
end

function test_v030_t67_iter_zero_hilbert()
    assertThrows(@() LapJacobi([0 1; 1 2], [1; 3]), 'PPT:ZeroDiagonal', 'T67 Jacobi ZeroDiagonal');
    assertThrows(@() LapGaussSeidel([0 1; 1 2], [1; 3]), 'PPT:ZeroDiagonal', 'T67 GS ZeroDiagonal');

    A = [1 1/2 1/3 1/4; 1/2 1/3 1/4 1/5; 1/3 1/4 1/5 1/6; 1/4 1/5 1/6 1/7];
    b = [25/12; 77/60; 57/60; 319/420];
    [~, ~, ~, iJ] = LapJacobi(A, b, zeros(4, 1), 1e-6, 200);
    [~, ~, ~, iGS] = LapGaussSeidel(A, b, zeros(4, 1), 1e-6, 200);
    assert(~iJ.converged && iJ.spectralRadius > 2.5, 'T67 Hilbert Jacobi diverges');
    assert(~iGS.converged && iGS.spectralRadius < 1 && iGS.spectralRadius > 0.99, ...
        'T67 Hilbert GS theoretically convergent but slow (>200 iters)');
end

function test_v030_t68_compare_hept()
    % 1) Full rank 3x3
    [tbl1, det1] = SoSanhHePT([4 -1 0; -1 4 -1; 0 -1 4], [2; 8; -6], [], 1e-6, 200);
    assert(height(tbl1) == 5 && all([det1.results.converged]), 'T68 full-rank all 5 converged');

    % 2) Infinite solutions (must NOT emit MATLAB singularMatrix warning!)
    lastwarn('');
    [tbl2, det2] = SoSanhHePT([1 2 -1; 2 4 -2; 1 -1 2], [3; 6; 0], [], 1e-6, 50);
    [~, wId] = lastwarn;
    assert(height(tbl2) == 5 && strcmp(det2.gjStatus, 'VO_SO_NGHIEM'), 'T68 inf status');
    assert(~strcmp(wId, 'MATLAB:singularMatrix'), 'T68 zero singularMatrix warning');

    % 3) Rectangular 2x3
    [tbl3, det3] = SoSanhHePT([1 2 1; 2 4 3], [4; 9]);
    assert(height(tbl3) == 5 && ~det3.isSquare && det3.results(2).valid && ~det3.results(1).valid, 'T68 rect 2x3');
end

function test_v030_t69_ode_parser_valid()
    [f1, ~] = parseOdeInput('y'' = 2xy + xe^x');
    assertClose(f1(1.5, 2.0), 2*1.5*2.0 + 1.5*exp(1.5), 1e-12, 'T69 2xy + xe^x');

    [f2, ~] = parseOdeInput(['y' char(8217) '= y sin(x) + exp(x)']);
    assertClose(f2(1.0, 3.0), 3.0*sin(1.0) + exp(1.0), 1e-12, 'T69 U+2019 & y sin(x) & exp(x)');

    [f3, ~] = parseOdeInput('dy/dx = (5 - y)/2');
    assertClose(f3(0, 1), 2.0, 1e-14, 'T69 dy/dx');

    [f4, ~] = parseOdeInput('@(x,y) y^2 + y/x');
    assertClose(f4(2, 4), 18.0, 1e-14, 'T69 @(x,y)');
end

function test_v030_t70_ode_parser_vn_safe()
    [f1, ~] = parseOdeInput('ln(x) + lg(y) + tg(x) + cotg(x) + arctg(y) + cbrt(y)');
    expected = log(1.2) + log10(10.0) + tan(1.2) + cot(1.2) + atan(10.0) + nthroot(10.0, 3);
    assertClose(f1(1.2, 10.0), expected, 1e-12, 'T70 VN aliases incl lg');

    assertThrows(@() parseOdeInput('system(''echo hi'')'), 'PPT:UnsafeExpression', 'T70 block system');
    assertThrows(@() parseOdeInput('feval(sin, x)'), 'PPT:UnsafeExpression', 'T70 block feval');
end

function test_v030_t71_ode_euler()
    [x, y, info] = OdeEuler('(5 - y)/2', 0, 0, 10, 0.5);
    assert(info.nSteps == 20 && numel(x) == 21 && ~info.blewUp, 'T71 Euler RC grid');
    yExact = 5 * (1 - exp(-x / 2));
    assert(max(abs(y - yExact)) < 0.35 && abs(y(end) - yExact(end)) < 0.1, 'T71 Euler RC accuracy');
end

function test_v030_t72_ode_heun()
    [x1, y1, i1] = OdeHeun('(5 - y)/2', 0, 0, 10, 0.5);
    yExact1 = 5 * (1 - exp(-x1 / 2));
    assert(max(abs(y1 - yExact1)) < 0.03 && numel(i1.k1) == 20 && numel(i1.k2) == 20 && numel(i1.yPred) == 20, ...
        'T72 Heun RC & slopes');

    [x2, y2] = OdeHeun('y - x^2 + 1', 0, 0.5, 2, 0.2);
    yExact2 = (x2 + 1).^2 - 0.5 * exp(x2);
    assert(max(abs(y2 - yExact2)) < 0.10, 'T72 Heun Preset 2');
end

function test_v030_t73_ode_rk4()
    [x1, y1, i1] = OdeRK4('(5 - y)/2', 0, 0, 10, 0.5);
    yExact1 = 5 * (1 - exp(-x1 / 2));
    assert(max(abs(y1 - yExact1)) < 2e-4 && numel(i1.k4) == 20, 'T73 RK4 RC accuracy & k1..k4');

    [x2, y2] = OdeRK4('y - x^2 + 1', 0, 0.5, 2, 0.2);
    yExact2 = (x2 + 1).^2 - 0.5 * exp(x2);
    assert(max(abs(y2 - yExact2)) < 2e-4, 'T73 RK4 Preset 2 < 2e-4');
end

function test_v030_t74_ode_orders()
    f = 'y - x^2 + 1';
    yExactEnd = (2 + 1)^2 - 0.5 * exp(2);
    [~, yE1] = OdeEuler(f, 0, 0.5, 2, 0.2); [~, yE2] = OdeEuler(f, 0, 0.5, 2, 0.1); [~, yE3] = OdeEuler(f, 0, 0.5, 2, 0.05);
    [~, yH1] = OdeHeun(f,  0, 0.5, 2, 0.2); [~, yH2] = OdeHeun(f,  0, 0.5, 2, 0.1); [~, yH3] = OdeHeun(f,  0, 0.5, 2, 0.05);
    [~, yR1] = OdeRK4(f,   0, 0.5, 2, 0.2); [~, yR2] = OdeRK4(f,   0, 0.5, 2, 0.1); [~, yR3] = OdeRK4(f,   0, 0.5, 2, 0.05);

    rE = abs(yE2(end) - yExactEnd) / abs(yE3(end) - yExactEnd);
    rH = abs(yH2(end) - yExactEnd) / abs(yH3(end) - yExactEnd);
    rR = abs(yR2(end) - yExactEnd) / abs(yR3(end) - yExactEnd);
    assert(rE >= 1.7 && rE <= 2.3 && abs(yE1(end)-yExactEnd) > abs(yE2(end)-yExactEnd), 'T74 Euler ratio ~2');
    assert(rH >= 3.5 && rH <= 4.5 && abs(yH1(end)-yExactEnd) > abs(yH2(end)-yExactEnd), 'T74 Heun ratio ~4');
    assert(rR >= 14  && rR <= 18  && abs(yR1(end)-yExactEnd) > abs(yR2(end)-yExactEnd), 'T74 RK4 ratio ~16');
end

function test_v030_t75_ode_microstep()
    [x1, ~, i1] = OdeRK4('y^2 + y/x', 2, 4, 2.2, 0.02);
    assert(i1.nSteps == 10 && numel(x1) == 11 && ~i1.hasShortLastStep && abs(x1(end) - 2.2) < 1e-15, ...
        'T75 [2,2.2] h=0.02 must have exact N=10 steps');

    [x2, ~, i2] = OdeEuler('y', 0, 1, 0.3, 0.1);
    assert(i2.nSteps == 3 && numel(x2) == 4 && ~i2.hasShortLastStep && abs(x2(end) - 0.3) < 1e-15, ...
        'T75 [0,0.3] h=0.1 must have exact N=3 steps');
end

function test_v030_t76_ode_short_back()
    [x1, y1, i1] = OdeRK4('y', 0, 1, 1, 0.3);
    assert(i1.nSteps == 4 && i1.hasShortLastStep && abs(x1(end) - 1) < 1e-15 && abs(i1.hLast - 0.1) < 1e-14, ...
        'T76 short last step');
    assertClose(y1(end), exp(1), 5e-4, 'T76 short last step value');

    % Backward integration x0=2 -> xEnd=0 with h=0.2 (>0)
    [x2, y2, i2] = OdeRK4('-y', 2, exp(-2), 0, 0.2);
    assert(i2.dir == -1 && i2.nSteps == 10 && abs(x2(end) - 0) < 1e-15, 'T76 backward grid');
    assertClose(y2(end), 1.0, 1e-4, 'T76 backward RK4 value');
end

function test_v030_t77_ode_invalid_step()
    assertThrows(@() OdeEuler('y', 0, 1, 1, 0), 'PPT:InvalidStep', 'T77 h=0');
    assertThrows(@() OdeHeun('y', 0, 1, 1, -0.1), 'PPT:InvalidStep', 'T77 h<0');
    assertThrows(@() OdeRK4('y', 1, 1, 1, 0.1), 'PPT:InvalidStep', 'T77 xEnd==x0');
    assertThrows(@() OdeEuler('y', 0, 1, 200, 1e-3), 'PPT:TooManySteps', 'T77 N>1e5');
end

function test_v030_t78_ode_blowup()
    [~, yE, iE] = OdeEuler('y^2 + y/x', 2, 4, 2.5, 0.02);
    [~, yH, iH] = OdeHeun('y^2 + y/x',  2, 4, 2.5, 0.02);
    [~, yR, iR] = OdeRK4('y^2 + y/x',   2, 4, 2.5, 0.02);
    assert(iE.blewUp && iH.blewUp && iR.blewUp, 'T78 all 3 detect blow-up');
    assert(isfinite(yE(1)) && isnan(yE(end)) && isnan(yH(end)) && isnan(yR(end)), 'T78 NaN tail after blow-up');
end

function test_v030_t79_ode_near_asymp()
    [tbl, det] = SoSanhODE('y^2 + y/x', 2, 4, 2.2, 0.02, '2*x/(5 - x^2)');
    assert(height(tbl) == 3, 'T79 3 methods');
    eE = det.maxErr(1); eH = det.maxErr(2); eR = det.maxErr(3);
    assert(eR < 0.05 && eH < 2.5 && eH > 1.0 && eE > 10 && eR < eH && eH < eE, ...
        sprintf('T79 error order RK4(%.4g) << Heun(%.4g) << Euler(%.4g)', eR, eH, eE));
end

function test_v030_t80_compare_ode()
    [tbl1, d1] = SoSanhODE('cos(x) - y', 0, 0, 6, 0.25, '0.5*(sin(x) + cos(x) - exp(-x))');
    [tbl2, d2] = SoSanhODE('cos(x) - y', 0, 0, 6, 0.25, '');
    assert(height(tbl1) == 3 && height(tbl2) == 3 && ~d2.refTruncated, 'T80 both valid');
    assertClose(d1.yRef, d2.yRef, 1e-8, 'T80 ode45 matches exact y(x)');
end

function test_v030_t81_ode45_trunc()
    [tbl, det] = SoSanhODE('y^2 + y/x', 2, 4, 2.5, 0.02, '');
    assert(height(tbl) == 3 && det.refTruncated && isfinite(det.refStoppedAt), 'T81 ode45 truncated gracefully');
    assert(numel(det.yRef) == numel(det.xGrid) && isnan(det.yRef(end)), 'T81 NaN tail matches xGrid');
end

function test_v030_t82_html_basic()
    tmpDir = tempname;
    mkdir(tmpDir);
    cleaner = onCleanup(@() rmdir(tmpDir, 's')); %#ok<NASGU>

    pngPath = fullfile(tmpDir, 'sample.png');
    imwrite(uint8(255 * ones(20, 30, 3)), pngPath);
    htmlPath = fullfile(tmpDir, 'report.html');

    rd = struct( ...
        'title', 'Hệ phương trình tuyến tính', ...
        'tabName', '7. Hệ PT (Ax=b)', ...
        'methodName', 'Khử Gauss', ...
        'inputs', {{'Ma trận A', '[4 -1; -1 4]'; 'Vector b', '[2; 8]'}}, ...
        'kpis', {{'Trạng thái', 'Hoàn tất'; 'Chuẩn dư', '0'; 'cond₂(A)', '1.67'}}, ...
        'note', 'Kết quả kiểm chứng tiếng Việt có dấu.', ...
        'colNames', {{'Ẩn', 'Giá trị'}}, ...
        'tableData', {{'x_1', 1; 'x_2', 2}}, ...
        'pngPath', pngPath);
    exportReportHtml(htmlPath, rd);

    assert(isfile(pngPath), 'T82 caller pngPath not deleted');
    fid = fopen(htmlPath, 'rb');
    txt = native2unicode(fread(fid, Inf, '*uint8').', 'UTF-8');
    fclose(fid);
    assert(contains(txt, '<!DOCTYPE html>') && contains(txt, 'data:image/png;base64,'), 'T82 HTML5 + Base64');
    assert(contains(txt, 'Phương pháp tính') && contains(txt, 'tiếng Việt có dấu'), 'T82 UTF-8 VN preserved');
end

function test_v030_t83_html_escape()
    tmpDir = tempname;
    mkdir(tmpDir);
    cleaner = onCleanup(@() rmdir(tmpDir, 's')); %#ok<NASGU>

    htmlPath = fullfile(tmpDir, 'xss.html');
    rd = struct( ...
        'title', '<script>alert(1)</script>', ...
        'note', 'Kiểm tra "ngoặc kép" & ''nháy đơn'' <tag>', ...
        'colNames', {{'Cột <1>'}}, ...
        'tableData', {{'<img src=x onerror=alert(1)>'}});
    exportReportHtml(htmlPath, rd);

    fid = fopen(htmlPath, 'rb');
    txt = native2unicode(fread(fid, Inf, '*uint8').', 'UTF-8');
    fclose(fid);
    assert(~contains(txt, '<script>alert(1)</script>'), 'T83 script tag escaped');
    assert(contains(txt, '&lt;script&gt;alert(1)&lt;/script&gt;'), 'T83 escaped entity present');
    assert(contains(txt, '&quot;ngoặc kép&quot;') && contains(txt, '&amp;') && contains(txt, '&#39;nháy đơn&#39;'), ...
        'T83 quotes & ampersand escaped');
end

function test_v030_t84_html_hygiene()
    tmpDir = tempname;
    mkdir(tmpDir);
    cleaner = onCleanup(@() rmdir(tmpDir, 's')); %#ok<NASGU>

    htmlPath = fullfile(tmpDir, 'hygiene.html');
    rd = struct('title', 'Kiểm tra vệ sinh', 'note', 'Hoàn tất bình thường.');
    exportReportHtml(htmlPath, rd);

    fid = fopen(htmlPath, 'rb');
    txt = native2unicode(fread(fid, Inf, '*uint8').', 'UTF-8');
    fclose(fid);
    assert(isempty(regexp(txt, 'v0\.\d|v1\.0', 'once')), 'T84 zero version string');
    assert(isempty(regexp(txt, '\b3[34]\s*%', 'once')), 'T84 zero 33%/34% split (allows CSS 100%)');
    assert(contains(txt, 'width:100%') || contains(txt, 'width: 100%'), 'T84 CSS 100% allowed');
    assert(~contains(txt, 'Studio') && ~contains(txt, 'OnTapVanDap'), 'T84 zero Studio/OnTapVanDap');
end
