# Phương pháp tính: Đồ án thực hành MATLAB App Designer

![MATLAB](https://img.shields.io/badge/MATLAB-R2020b--R2026b-0076A8?logo=mathworks&logoColor=white)
![Functions](https://img.shields.io/badge/Functions-50%20Pure%20Numeric-0F766E)
![Tests](https://img.shields.io/badge/Tests-84%20Unit%20%2B%2016%20UI%20Passed-15803D)
![App%20Designer](https://img.shields.io/badge/App%20Designer-8%20Tabs%20%2B%20Light%2FDark-1D4ED8)
![License](https://img.shields.io/badge/License-All%20Rights%20Reserved-334155)

`DoAnPPT.mlapp` là ứng dụng MATLAB App Designer phục vụ học phần Thực hành Phương pháp tính, gồm 7 tab giải toán và 1 tab giới thiệu. Ứng dụng phủ trọn 5 bài toán cốt lõi (tìm nghiệm phương trình phi tuyến, nội suy đa thức và spline, hồi quy thực nghiệm, đạo hàm số, tích phân số) cùng 2 phân hệ mở rộng theo giáo trình là hệ phương trình tuyến tính $Ax = b$ (Chương 9) và phương trình vi phân thường bài toán Cauchy (Chương 11-12).

Toàn bộ 50 hàm công khai nằm độc lập trong `functions/`, chạy thuần số học không dùng Symbolic Math Toolbox (`syms`), kiểm chứng qua 84 bài kiểm thử đơn vị và 16 bài kiểm thử giao diện. Giao diện hỗ trợ chuyển nhanh chế độ Sáng/Tối, nhập bảng số liệu hoặc ma trận từ tệp CSV/Excel và xuất kết quả sang HTML5 in A4, PNG 300 DPI, CSV chuẩn UTF-8 BOM.

## 1. Thông tin học phần và nhóm thực hiện

| Thông tin | Chi tiết |
| :--- | :--- |
| Đơn vị | Trường Đại học Khoa học Tự nhiên - ĐHQG TP.HCM, Khoa Điện tử - Viễn thông |
| Học phần | Thực hành Phương pháp tính, lớp `24DTV_DKD1` |
| Giảng viên hướng dẫn | Huỳnh Quốc Thịnh |
| Hạn nộp đồ án | 26/12/2026 |
| Kho mã nguồn | [hoangkimphattai/DoAn-TH-PhuongPhapTinh-MATLAB](https://github.com/hoangkimphattai/DoAn-TH-PhuongPhapTinh-MATLAB) |
| Bản phát hành | [GitHub Releases](https://github.com/hoangkimphattai/DoAn-TH-PhuongPhapTinh-MATLAB/releases) (gói cài đặt mới nhất kèm mã nguồn và báo cáo) |
| Tiến trình đồ án | [docs/tientrinh.md](docs/tientrinh.md) |
| Báo cáo nộp bài | [Báo cáo Word (.docx)](docs/BaoCao_DoAn_TH_PPT_24207039_24207017_24207053.docx) · [Bản PDF (.pdf)](docs/BaoCao_DoAn_TH_PPT_24207039_24207017_24207053.pdf) |

### Thành viên nhóm thực hiện

<table>
  <tr>
    <td align="center" width="33%">
      <a href="https://github.com/hoangkimphattai">
        <img src="https://github.com/hoangkimphattai.png?size=120" width="76" height="76" alt="Hoàng Kim Phát Tài"><br>
        <sub><b>Hoàng Kim Phát Tài</b></sub>
      </a><br>
      <sub><code>24207039</code> · Nhóm trưởng</sub><br>
      <sub><a href="https://github.com/hoangkimphattai">@hoangkimphattai</a></sub>
    </td>
    <td align="center" width="33%">
      <a href="https://github.com/vominhhuy3406-del">
        <img src="https://github.com/vominhhuy3406-del.png?size=120" width="76" height="76" alt="Võ Minh Huy"><br>
        <sub><b>Võ Minh Huy</b></sub>
      </a><br>
      <sub><code>24207017</code> · Thành viên</sub><br>
      <sub><a href="https://github.com/vominhhuy3406-del">@vominhhuy3406-del</a></sub>
    </td>
    <td align="center" width="33%">
      <a href="https://github.com/lehung19">
        <img src="https://github.com/lehung19.png?size=120" width="76" height="76" alt="Lê Trung Hưng"><br>
        <sub><b>Lê Trung Hưng</b></sub>
      </a><br>
      <sub><code>24207053</code> · Thành viên</sub><br>
      <sub><a href="https://github.com/lehung19">@lehung19</a></sub>
    </td>
  </tr>
</table>

| Thành viên | Phần phụ trách chính |
| :--- | :--- |
| Hoàng Kim Phát Tài | Kiến trúc hệ thống và giao diện 8 tab `DoAnPPT.mlapp`, quản trị Git/GitHub, Tab 1 (Tìm nghiệm), Tab 6 (Giới thiệu), Tab 7 (Hệ phương trình $Ax = b$), giao diện Sáng/Tối, xuất báo cáo HTML5, kiểm thử tích hợp và tổng hợp báo cáo |
| Võ Minh Huy | Thuật toán, lưu đồ, bộ test case và nội dung báo cáo Tab 2 (Nội suy), Tab 3 (Hồi quy); cộng tác viên kho GitHub |
| Lê Trung Hưng | Thuật toán, lưu đồ, bộ test case và nội dung báo cáo Tab 4 (Đạo hàm), Tab 5 (Tích phân), Tab 8 (Vi phân ODE), phân tích hạn chế và đề xuất; cộng tác viên kho GitHub |

## 2. Ảnh chụp giao diện thực tế (`DoAnPPT.mlapp`)

| Tab 1: Tìm nghiệm (so sánh 6 phương pháp và tốc độ hội tụ) | Tab 2: Nội suy (Spline bậc 3 chống dao động Runge) |
| :---: | :---: |
| ![Tab 1 Tìm nghiệm](docs/figures/ui_tab1_v020_convergence.png) | ![Tab 2 Nội suy](docs/figures/ui_tab2_v020_runge_spline.png) |

| Tab 3: Hồi quy (xếp hạng 6 mô hình theo R² gốc và R² hiệu chỉnh) | Tab 4: Đạo hàm (so sánh sai phân và ngoại suy Richardson) |
| :---: | :---: |
| ![Tab 3 Hồi quy](docs/figures/ui_tab3_bonus_compare5.png) | ![Tab 4 Đạo hàm](docs/figures/ui_tab4_v020_richardson_cmp.png) |

| Tab 5: Tích phân (so sánh 6 phương pháp, Romberg và Gauss) | Tab 6: Giới thiệu nhóm và cấu trúc 50 hàm |
| :---: | :---: |
| ![Tab 5 Tích phân](docs/figures/ui_tab5_v020_romberg_gauss.png) | ![Tab 6 Giới thiệu](docs/figures/ui_tab6_gioithieu.png) |

| Tab 7: Hệ PT (so sánh 5 phương pháp và đường hội tụ lặp) | Tab 7: Hệ PT (Gauss-Jordan RREF tham số hóa vô số nghiệm) |
| :---: | :---: |
| ![Tab 7 So sánh 5 phương pháp](docs/figures/ui_tab7_compare_iter.png) | ![Tab 7 RREF vô số nghiệm](docs/figures/ui_tab7_gaussjordan_rref.png) |

| Tab 8: Vi phân ODE (so sánh Euler, Heun và RK4) | Giao diện chế độ Tối (Tab 7 giải mạch điện KCL 4 nút) |
| :---: | :---: |
| ![Tab 8 So sánh ODE](docs/figures/ui_tab8_compare_ode.png) | ![Chế độ Tối Tab 7 KCL](docs/figures/ui_dark_tab7_kcl.png) |

Toàn bộ 37 ảnh kiểm chứng cho 8 tab ở cả hai chế độ Sáng/Tối cùng tệp số liệu đối chiếu nằm trong thư mục `docs/figures/`.

## 3. Chức năng theo 8 tab và các phần mở rộng

| Tab | Chức năng chính | Mở rộng và tính năng bổ sung |
| :--- | :--- | :--- |
| Tab 1: Tìm nghiệm | Nhập $f(x)$, khoảng $[a, b]$, sai số $\varepsilon$; giải bằng Chia đôi, Lặp đơn, Tiếp tuyến (Newton) và Dây cung; xuất bảng tiến trình từng bước kèm đồ thị nghiệm. | Thêm Cát tuyến (`cattuyen.m`) và Dây cung Illinois chống trì trệ; tự lập hàm co $\varphi(x)$ kèm công thức khi bỏ trống ô nhập; kiểm tra điều kiện Fourier toàn khoảng $[a, b]$; so sánh 6 phương pháp kèm đồ thị hội tụ $`\log_{10}\lvert e_k \rvert`$. |
| Tab 2: Nội suy | Nhập cặp dữ liệu $(x, y)$ và $x^{\ast}$; nội suy Lagrange và Newton; xuất đa thức tường minh, giá trị $P(x^{\ast})$ và đường cong nội suy. | Thêm Natural Cubic Spline (`SplineBacBa.m`) giải hệ tam đường chéo bằng thuật toán Thomas $O(n)$, trơn $C^2$, tránh dao động Runge; tính hệ số đa thức bằng `conv` thay cho `syms`; bảng tỷ sai phân Newton và so sánh 3 phương pháp. |
| Tab 3: Hồi quy | Nhập dữ liệu $(x, y)$ và $x^{\ast}$; hồi quy Tuyến tính, Hàm mũ ($ax^b$), Mũ $e$ ($ae^{bx}$); báo phương trình, $\hat{y}(x^{\ast})$, hệ số $R^2$ và đồ thị. | Thêm Logarit ($a + b\ln x$), Bão hòa ($\frac{ax}{b+x}$) và Đa thức bậc `2..6` (`HoiQuyDaThuc.m`) chuẩn hóa trục $u=(x-\mu)/\sigma$ kết hợp phân tích QR chống tràn số; báo song song $R^2$ gốc, $R^2$ hiệu chỉnh, $R^2$ tuyến tính, RMSE và xếp hạng 6 mô hình. |
| Tab 4: Đạo hàm | Hỗ trợ chế độ Hàm số $f(x)$ và Dữ liệu $(x, y)$; sai phân Tiến, Lùi, Trung tâm với $O(h)$, $O(h^2)$; tự khóa $h$ ở chế độ dữ liệu và khóa bậc khi chọn Trung tâm. | Thêm Đạo hàm nội suy Lagrange (`DaoHamNoiSuyLagrange.m`) cho lưới bất kỳ; Ngoại suy Richardson (`DaoHamRichardson.m`) nâng bậc $O(h^2) \to O(h^8)$ có bảo vệ dừng sớm trước nhiễu làm tròn; Đạo hàm cấp 2 (`DaoHamCap2.m`) đến $O(h^4)$ vẽ kèm parabol mật tiếp. |
| Tab 5: Tích phân | Hỗ trợ chế độ Dữ liệu $(x, y)$ và Hàm số $f(x)$; Hình thang, Simpson 1/3 và Simpson 3/8; tự khóa $a, b, N$ ở chế độ dữ liệu; kiểm tra chặt $N$ chẵn (1/3) và $N \bmod 3 = 0$ (3/8). | Thêm Simpson hỗn hợp (`TichPhanSimpsonHonHop.m`) cho mọi $N \ge 3$, Tích phân Romberg (`TichPhanRomberg.m`) và cầu phương Gauss-Legendre 2 đến 5 điểm (`TichPhanGaussLegendre.m`) dạng đơn hoặc ghép đoạn con; hỗ trợ đảo cận $a > b$ và so sánh 6 phương pháp. |
| Tab 6: Giới thiệu | Hiển thị thông tin trường, khoa, lớp `24DTV_DKD1`, giảng viên Huỳnh Quốc Thịnh, thành viên nhóm, liên kết GitHub và tóm tắt cấu trúc ứng dụng. | Nút mở nhanh kho GitHub từ ứng dụng và bảng tra cứu 50 hàm thuần số học theo từng phân hệ. |
| Tab 7: Hệ PT ($Ax = b$) | Giải hệ phương trình tuyến tính bằng Khử Gauss chọn trụ từng phần, Gauss-Jordan (RREF), Phân tích LU ($PA = LU$), Lặp Jacobi và Lặp Gauss-Seidel. | Biện luận đủ 3 trường hợp RREF (duy nhất, vô nghiệm, vô số nghiệm tham số hóa $`t_1 \dots t_k`$ kể cả hệ chữ nhật); cảnh báo số điều kiện $`\mathrm{cond}_2(A)`$ 3 mức (gồm mẫu Hilbert); tính bán kính phổ $\rho(B)$ và chặn phân kỳ; nhập ma trận mở rộng `[A\|b]` từ CSV; so sánh 5 phương pháp và vẽ đường hội tụ $`\log_{10}\lVert \Delta x_k \rVert_{\infty}`$. |
| Tab 8: Vi phân (ODE) | Giải bài toán Cauchy $`y' = f(x, y),\ y(x_0) = y_0`$ theo giáo trình bằng Euler hiện (6.38), Heun / Euler cải tiến (6.43) và Runge-Kutta bậc 4 (6.50). | Hỗ trợ cả tích phân tiến và tích phân lùi với bước $h > 0$, ngắt an toàn khi nghiệm bùng nổ vượt $10^{12}$ gần tiệm cận; đối chiếu theo nghiệm đúng $y(x)$ hoặc tự động gọi `ode45` khi bỏ trống; so sánh 3 phương pháp kèm đồ thị sai số $`\log_{10}\lvert e(x) \rvert`$. |

Cả 7 tab giải toán dùng chung bộ ví dụ mẫu chọn nhanh, phím tắt `Ctrl+Enter`, công tắc giao diện Sáng/Tối trên thanh tiêu đề và thanh xuất kết quả 5 cột dưới đồ thị gồm:

- Xuất báo cáo HTML5 tự chứa (nhúng ảnh đồ thị PNG nền sáng mã hóa Base64, bảng số liệu và tóm tắt định dạng sẵn khổ A4).
- Xuất ảnh đồ thị PNG độ phân giải 300 DPI (tự đổi sang nền sáng khi xuất nếu ứng dụng đang mở chế độ Tối).
- Xuất bảng kết quả sang CSV chuẩn RFC 4180 kèm UTF-8 BOM để mở thẳng trên Excel Windows không lỗi font tiếng Việt.
- Sao chép chuỗi tóm tắt kết quả vào clipboard.
- Nhập bảng dữ liệu $(x, y)$ từ `.csv`/`.txt`/`.tsv`/`.xlsx` trên Tab 2 đến Tab 5 và ma trận mở rộng `[A|b]` trên Tab 7.

## 4. Cấu trúc mã nguồn

```text
DoAn-TH-PhuongPhapTinh-MATLAB/
├── DoAnPPT.mlapp                     # Ứng dụng MATLAB App Designer 8 tab (Design View + Code View)
├── DoAnPPT_Source.m                  # Bản mã nguồn đồng bộ 1-1 với DoAnPPT.mlapp để xem diff trên Git
├── LICENSE                           # Bản quyền và lưu ý liêm chính học thuật
├── README.md                         # Tài liệu tổng quan kho mã nguồn
├── docs/
│   ├── BaoCao_DoAn_TH_PPT_24207039_24207017_24207053.docx  # Báo cáo hoàn chỉnh 7 tiêu chí (59 trang)
│   ├── BaoCao_DoAn_TH_PPT_24207039_24207017_24207053.pdf   # Bản xuất PDF 59 trang kiểm chứng dàn trang
│   ├── tientrinh.md                  # Tiến trình thực hiện và lộ trình phát triển đồ án
│   ├── figures/                      # 37 ảnh chụp thực tế (Sáng + Tối), test_results.json và 5 ảnh GitHub
│   └── flowcharts/                   # 20 lưu đồ thuật toán và 1 sơ đồ kiến trúc 300 DPI
├── functions/                        # 50 hàm công khai (+1 private) thuần số học, không phụ thuộc syms
│   ├── common/
│   │   ├── private/
│   │   │   └── parseMathCore.m       # Lõi chuẩn hóa biểu thức, kiểm duyệt định danh và vector hóa dùng chung
│   │   ├── exportReportHtml.m        # Xuất báo cáo HTML5 UTF-8 nhúng ảnh Base64 và định dạng in A4
│   │   ├── exportTableCsv.m          # Xuất bảng kết quả CSV chuẩn RFC 4180 kèm UTF-8 BOM
│   │   ├── formatPolynomial.m        # Định dạng chuỗi đa thức từ vector hệ số, lọc nhiễu dấu phẩy động
│   │   ├── parseFunctionInput.m      # Parser hàm 1 biến f(x) hỗ trợ dấu =, Unicode và bí danh Việt
│   │   ├── parseMatrixFile.m         # Nhập ma trận mở rộng [A|b] từ .csv, .txt, .tsv (hỗ trợ BOM, dấu ;)
│   │   ├── parseMatrixInput.m        # Đọc ma trận A và vector b theo từng dòng, giới hạn 2..200
│   │   ├── parseNumericVector.m      # Đọc mảng số và hằng số sơ cấp (pi/2, sqrt(2)), giới hạn kích thước
│   │   ├── parseOdeInput.m           # Parser vế phải ODE f(x, y), hỗ trợ tiền tố y'=, dy/dx= và nhân ngầm
│   │   └── parseTableFile.m          # Nhập cặp dữ liệu (x, y) từ .csv, .txt, .tsv, .xlsx, .xls
│   ├── nghiem/
│   │   ├── cattuyen.m                # Cát tuyến (Secant) không cần đạo hàm
│   │   ├── chiadoi.m                 # Chia đôi (Bisection)
│   │   ├── daycung.m                 # Dây cung (False Position) và biến thể Illinois
│   │   ├── lap.m                     # Lặp đơn (g(x) nhập tay hoặc tự lập hàm co tối ưu)
│   │   └── tieptuyen.m               # Tiếp tuyến (Newton + kiểm tra điều kiện Fourier toàn khoảng)
│   ├── noisuy/
│   │   ├── DividedDifference.m       # Bảng tỷ sai phân Newton
│   │   ├── Lagrange.m                # Giá trị nội suy Lagrange tại x*
│   │   ├── LagrangePoly.m            # Hệ số và chuỗi đa thức Lagrange thuần số học (conv)
│   │   ├── NewtonForm.m              # Tính giá trị đa thức Newton theo lược đồ Horner
│   │   ├── NewtonInterpolation.m     # Nội suy Newton tổng hợp tại x*
│   │   ├── NewtonPoly.m              # Hệ số và chuỗi đa thức Newton khai triển
│   │   └── SplineBacBa.m             # Natural Cubic Spline (thuật toán Thomas O(n), trơn C²)
│   ├── hoiquy/
│   │   ├── HoiQuyBaoHoa.m            # Hồi quy bão hòa y = a*x/(b + x) có kiểm tra tiệm cận
│   │   ├── HoiQuyDaThuc.m            # Hồi quy đa thức bậc 1..6 (chuẩn hóa trục + QR + R² hiệu chỉnh)
│   │   ├── HoiQuyHamMu.m             # Hồi quy hàm mũ y = a*x^b
│   │   ├── HoiQuyLogarit.m           # Hồi quy logarit y = a + b*ln(x)
│   │   ├── HoiQuyMuE.m               # Hồi quy mũ cơ số e: y = a*e^(b*x) (chống tràn số miền lớn)
│   │   ├── HoiQuyTuyenTinh.m         # Hồi quy tuyến tính y = a0 + a1*x (tâm hóa OLS)
│   │   └── SoSanhHoiQuy.m            # Đánh giá và xếp hạng 5 hoặc 6 mô hình theo R² gốc, RMSE
│   ├── daoham/
│   │   ├── DaoHamCap2.m              # Đạo hàm cấp 2 f''(x0) cho hàm số và bảng dữ liệu đến O(h⁴)
│   │   ├── DaoHamDuLieu.m            # Đạo hàm bảng dữ liệu (x, y) lưới đều
│   │   ├── DaoHamHamSo.m             # Đạo hàm hàm số: Tiến/Lùi O(h), O(h²) và Trung tâm O(h²)
│   │   ├── DaoHamNoiSuyLagrange.m    # Đạo hàm nội suy Lagrange (tịnh tiến u = x - x0)
│   │   └── DaoHamRichardson.m        # Ngoại suy Richardson O(h²) -> O(h⁸) chống nhiễu làm tròn
│   ├── tichphan/
│   │   ├── TichPhanGaussLegendre.m   # Cầu phương Gauss-Legendre 2..5 điểm (đơn và ghép đoạn con)
│   │   ├── TichPhanHinhThang.m       # Hình thang cho hàm f(x)
│   │   ├── TichPhanHinhThangXY.m     # Hình thang cho dữ liệu (x, y) cả lưới không đều
│   │   ├── TichPhanRomberg.m         # Tích phân Romberg (hình thang đệ quy + Richardson)
│   │   ├── TichPhanSimpson13.m       # Simpson 1/3 (kiểm tra chặt N chẵn)
│   │   ├── TichPhanSimpson38.m       # Simpson 3/8 (kiểm tra chặt N chia hết cho 3)
│   │   └── TichPhanSimpsonHonHop.m   # Simpson hỗn hợp cho mọi N >= 3, hỗ trợ đảo cận
│   ├── hept/
│   │   ├── GiaiGauss.m               # Khử Gauss chọn trụ từng phần, cảnh báo cond_2(A) 3 mức
│   │   ├── GiaiGaussJordan.m         # RREF toàn phần (duy nhất, vô nghiệm, vô số nghiệm tham số)
│   │   ├── LapGaussSeidel.m          # Lặp Gauss-Seidel (tính bán kính phổ rho, chặn phân kỳ)
│   │   ├── LapJacobi.m               # Lặp Jacobi (tính bán kính phổ rho, chặn phân kỳ)
│   │   ├── PhanTichLU.m              # Phân tích Doolittle PA = LU, kiểm ||PA - LU||_inf và det(A)
│   │   └── SoSanhHePT.m              # Đối chiếu độc lập cả 5 phương pháp giải hệ Ax = b
│   └── ode/
│       ├── OdeEuler.m                # Phương pháp Euler hiện (6.38), bậc O(h)
│       ├── OdeHeun.m                 # Phương pháp Heun / Euler cải tiến (6.43), bậc O(h²)
│       ├── OdeRK4.m                  # Phương pháp Runge-Kutta bậc 4 (6.50), bậc O(h⁴)
│       └── SoSanhODE.m               # So sánh 3 phương pháp đối chiếu y(x) hoặc ode45
├── scripts/
│   ├── app_ui_spec.m                 # Điều phối xây dựng 388 thành phần App Designer và 77 callback
│   ├── build_mlapp.m                 # Đóng gói DoAnPPT.mlapp theo chuẩn MLAPPSerializer (0 cảnh báo)
│   ├── capture_report_figures.m      # Chạy tự động toàn bộ kịch bản, xuất 37 ảnh UI và test_results.json
│   ├── ui/                           # 10 mô-đun giao diện (ui_palette, ui_kit và 8 tệp dựng Tab 1..Tab 8)
│   └── logic/                        # 9 mô-đun xử lý sự kiện (common_logic và 8 tệp callback Tab 1..Tab 8)
└── tests/
    ├── run_all_tests.m               # Bộ kiểm thử đơn vị tự động (84/84 PASS)
    └── run_ui_tests.m                # Bộ kiểm thử giao diện tự động (16/16 PASS)
```

## 5. Cài đặt và chạy thử

Ứng dụng tương thích MATLAB từ R2020b trở lên (đã kiểm định chạy 0 cảnh báo trên MATLAB R2026b) và không yêu cầu Symbolic Math Toolbox hay bất kỳ toolbox trả phí nào.

### Khởi chạy ứng dụng

Clone kho mã nguồn, chuyển thư mục làm việc của MATLAB vào thư mục dự án rồi mở ứng dụng:

```matlab
cd('DoAn-TH-PhuongPhapTinh-MATLAB');
DoAnPPT
```

Bạn có thể mở thẳng `DoAnPPT.mlapp` trong App Designer để xem đầy đủ cả Design View lẫn Code View. Hàm `startupFcn` tự thêm `functions/` vào MATLAB path và thiết lập giao diện nền sáng ổn định ngay khi khởi động trên MATLAB R2025a+.

Lưu ý khi dùng trên MATLAB R2025a/R2025b hoặc phiên bản cũ hơn: gọi trực tiếp lệnh `DoAnPPT` trong Command Window sẽ chạy ngay mã lớp nhúng bên trong tệp. Nếu mở `DoAnPPT.mlapp` trong App Designer gặp cảnh báo tệp được lưu từ bản R2026b, chỉ cần chạy một lần `run('scripts/build_mlapp.m')` ngay trên máy đó để đóng gói lại tệp `.mlapp` tương thích nguyên bản với phiên bản MATLAB đang cài.

### Chạy bộ kiểm thử tự động (84 unit tests + 16 UI tests)

```matlab
run('tests/run_all_tests.m')
run('tests/run_ui_tests.m')
```

Kết quả đạt chuẩn là `SUMMARY: 84 PASSED, 0 FAILED (TOTAL 84)` và `KET QUA KIEM THU UI: 16 PASSED, 0 FAILED (TONG 16)`.

### Tái tạo tệp `.mlapp` và ảnh kiểm chứng (tùy chọn)

```matlab
run('scripts/build_mlapp.m')            % Biên dịch lại DoAnPPT.mlapp và DoAnPPT_Source.m
run('scripts/capture_report_figures.m') % Chạy lại toàn bộ kịch bản và xuất 37 ảnh PNG + JSON
```

## 6. Ghi chú kỹ thuật chính

### Kiến trúc mô-đun tách biệt giao diện và thuật toán

Tầng tính toán gồm 50 hàm nằm riêng trong `functions/` để giảng viên hoặc kịch bản kiểm thử gọi thẳng từ Command Window mà không cần bật `DoAnPPT.mlapp`. Tầng ứng dụng tách thành 10 tệp dựng giao diện trong `scripts/ui/` và 9 tệp xử lý sự kiện trong `scripts/logic/`, sau đó ghép và đóng gói qua `scripts/build_mlapp.m` bằng `MLAPPSerializer`. `DoAnPPT_Source.m` luôn khớp từng dòng với mã bên trong `DoAnPPT.mlapp`.

### Lõi phân tích biểu thức dùng chung (`parseMathCore.m`)

Cả `parseFunctionInput.m` (1 biến $x$) và `parseOdeInput.m` (2 biến $x, y$) đều dùng chung lõi `functions/common/private/parseMathCore.m` thay vì gọi `eval` trần hay `str2sym`. Bộ phân tích duyệt định danh theo danh sách cho phép (nhận ký hiệu toán Unicode, bí danh tiếng Việt `ln`, `lg`, `tg`, `cotg`, `arctg`, `cbrt`, tiền tố `y'=`, `dy/dx=` và phép nhân ngầm như `2xy`, `xe^x`), giữ nguyên `log10`, `log2`, ký pháp khoa học `1e-5`, rồi tự vector hóa `*`, `/`, `^` thành `.*`, `./`, `.^`. Với đầu vào ma trận, `parseMatrixInput.m` và `parseMatrixFile.m` đọc từng dòng qua `parseNumericVector.m` để loại bỏ hoàn toàn `str2num`.

### Ổn định số trên bài toán khó

- Tìm nghiệm (`tieptuyen.m`): kiểm tra tính không đổi dấu của $f'$ và $f''$ trên lưới điểm toàn khoảng $[a, b]$ bằng sai phân thích nghi biên; khi điều kiện Fourier không thỏa hoặc bước Newton vượt biên, hàm tự thu hẹp khoảng bằng chia đôi trước khi lặp tiếp.
- Nội suy và hồi quy (`SplineBacBa.m`, `HoiQuyDaThuc.m`, `HoiQuyMuE.m`): spline bậc 3 giải hệ tam đường chéo bằng thuật toán Thomas $O(n)$ tránh dao động Runge; hồi quy đa thức chuẩn hóa trục về $u=(x-\mu)/\sigma$ rồi giải QR kèm $R^2$ hiệu chỉnh để tránh ma trận Vandermonde điều kiện xấu ở mốc năm `2020-2025`; hồi quy mũ $e$ tính trực tiếp trên miền log để tránh tràn số.
- Hệ phương trình và ODE (`GiaiGauss.m`, `GiaiGaussJordan.m`, `LapJacobi.m`, `OdeRK4.m`, `SoSanhODE.m`): kiểm tra suy biến theo chuẩn ma trận tương đối, cảnh báo $`\mathrm{cond}_2(A)`$ ba mức với ma trận điều kiện xấu như Hilbert, tính bán kính phổ $\rho(B)$ bằng `eig` và ngắt phân kỳ vượt $10^{12}$. Các hàm ODE hỗ trợ cả tích phân lùi với $h > 0$, khử sai số vi bước dấu phẩy động ở điểm cuối và xử lý an toàn khi `ode45` dừng sớm gần tiệm cận đứng.

### Đồng bộ giao diện và xuất báo cáo chuẩn in

Tab 4 và Tab 5 tự khóa các ô không hợp lệ theo chế độ Hàm số hoặc Dữ liệu rời rạc, giữ chặt điều kiện $N$ của Simpson 1/3 và 3/8 thay vì tự sửa dữ liệu đầu vào. Khi đổi giữa chế độ Sáng và Tối, ứng dụng tô màu theo thẻ `Tag` của từng thành phần, khôi phục nhãn trục sau mỗi lần `cla('reset')` và tái tạo `UITable` khi đổi lược đồ cột để tránh lỗi giữ nguyên độ rộng cũ trên MATLAB R2026b. Nút `Xuất PNG` và `Xuất HTML` tự chuyển đồ thị về nền sáng trước khi xuất rồi khôi phục lại giao diện đang dùng, đảm bảo hình in trên giấy A4 luôn rõ nét.

## 7. Bản quyền và lưu ý liêm chính học thuật

`Copyright (c) 2026 Hoang Kim Phat Tai, Vo Minh Huy, Le Trung Hung. All Rights Reserved.`

Xem chi tiết trong tệp [LICENSE](LICENSE). Kho mã nguồn được công khai để phục vụ chấm điểm đồ án môn Thực hành Phương pháp tính tại Khoa Điện tử - Viễn thông, Trường ĐH Khoa học Tự nhiên - ĐHQG TP.HCM và lưu trữ hồ sơ học tập. Không sao chép hay nộp lại mã nguồn, hình ảnh hoặc nội dung báo cáo cho mục đích học thuật khi chưa có sự đồng ý.
