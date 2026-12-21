# Phương pháp tính: Đồ án thực hành MATLAB App Designer

![MATLAB](https://img.shields.io/badge/MATLAB-R2020b--R2026b-0076A8?logo=mathworks&logoColor=white)
![Functions](https://img.shields.io/badge/Functions-36%20Pure%20Numeric-0F766E)
![Tests](https://img.shields.io/badge/Tests-50%20Unit%20%2B%2010%20UI%20Passed-15803D)
![App%20Designer](https://img.shields.io/badge/App%20Designer-6%20Tabs%20%2B%20Bonus-1D4ED8)
![License](https://img.shields.io/badge/License-All%20Rights%20Reserved-334155)

`DoAnPPT.mlapp` là ứng dụng MATLAB App Designer giải 5 bài toán cốt lõi của học phần Thực hành Phương pháp tính: tìm nghiệm phương trình phi tuyến, nội suy đa thức và spline, hồi quy thực nghiệm, đạo hàm số và tích phân số. Toàn bộ 36 hàm tính toán nằm tách riêng trong thư mục `functions/`, chạy thuần số học không cần Symbolic Math Toolbox (`syms`), đi kèm bộ kiểm thử tự động gồm 50 bài kiểm thử đơn vị, 10 bài kiểm thử giao diện và các tiện ích xuất nhập dữ liệu.

## 1. Thông tin học phần và nhóm thực hiện

| Thông tin | Chi tiết |
| :--- | :--- |
| Đơn vị | Trường Đại học Khoa học Tự nhiên - ĐHQG TP.HCM, Khoa Điện tử - Viễn thông |
| Học phần | Thực hành Phương pháp tính, lớp `24DTV_DKD1` |
| Giảng viên hướng dẫn | Huỳnh Quốc Thịnh |
| Hạn nộp đồ án | 26/12/2026 |
| Kho mã nguồn | [hoangkimphattai/DoAn-TH-PhuongPhapTinh-MATLAB](https://github.com/hoangkimphattai/DoAn-TH-PhuongPhapTinh-MATLAB) |
| Tiến trình đồ án | [docs/tientrinh.md](docs/tientrinh.md) |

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
| Hoàng Kim Phát Tài | Kiến trúc hệ thống và giao diện `DoAnPPT.mlapp`, quản trị Git/GitHub, Tab 1 (Tìm nghiệm) và Tab 6 (Giới thiệu nhóm), kiểm thử tích hợp và tổng hợp báo cáo |
| Võ Minh Huy | Thuật toán, lưu đồ, bộ test case và nội dung báo cáo Tab 2 (Nội suy), Tab 3 (Hồi quy); cộng tác viên kho GitHub |
| Lê Trung Hưng | Thuật toán, lưu đồ, bộ test case và nội dung báo cáo Tab 4 (Đạo hàm), Tab 5 (Tích phân), phân tích hạn chế và đề xuất; cộng tác viên kho GitHub |

## 2. Ảnh chụp giao diện thực tế (`DoAnPPT.mlapp`)

| Tab 1: Tìm nghiệm (6 phương pháp & tốc độ hội tụ) | Tab 2: Nội suy (Spline bậc 3 chống dao động Runge) |
| :---: | :---: |
| ![Tab 1 Tìm nghiệm](report/figures/ui_tab1_v020_convergence.png) | ![Tab 2 Nội suy](report/figures/ui_tab2_v020_runge_spline.png) |

| Tab 3: Hồi quy (xếp hạng 6 mô hình theo R² gốc & R² h.chỉnh) | Tab 3: Hồi quy đa thức chuẩn hóa QR (2020-2025) |
| :---: | :---: |
| ![Tab 3 So sánh 6 mô hình](report/figures/ui_tab3_bonus_compare5.png) | ![Tab 3 Đa thức QR](report/figures/ui_tab3_v020_poly_qr2020.png) |

| Tab 4: Đạo hàm (so sánh sai phân & ngoại suy Richardson) | Tab 4: Đạo hàm cấp 2 kèm parabol mật tiếp |
| :---: | :---: |
| ![Tab 4 Ngoại suy Richardson](report/figures/ui_tab4_v020_richardson_cmp.png) | ![Tab 4 Đạo hàm cấp 2](report/figures/ui_tab4_v020_cap2_parabol.png) |

| Tab 5: Tích phân (so sánh 6 phương pháp, Romberg & Gauss) | Tab 6: Giới thiệu nhóm và cấu trúc bộ hàm |
| :---: | :---: |
| ![Tab 5 Tích phân 6 phương pháp](report/figures/ui_tab5_v020_romberg_gauss.png) | ![Tab 6 Giới thiệu](report/figures/ui_tab6_gioithieu.png) |

## 3. Chức năng theo 6 tab và các phần điểm cộng

| Tab | Chức năng bắt buộc (Rubric #7 đến #25) | Điểm cộng và tính năng mở rộng |
| :--- | :--- | :--- |
| Tab 1: Tìm nghiệm | Nhập $f(x)$, khoảng $[a, b]$, sai số $\varepsilon$; giải bằng Chia đôi, Lặp đơn, Tiếp tuyến (Newton), Dây cung; xuất bảng tiến trình từng bước và đồ thị hàm số cùng nghiệm. | Bổ sung Cát tuyến (`cattuyen.m`) và Dây cung biến thể Illinois chống trì trệ; tự tạo hàm co $\varphi(x)$ kèm công thức khi để trống ô nhập; kiểm tra điều kiện Fourier toàn đoạn $[a,b]$; nút So sánh 6 phương pháp vẽ kèm đồ thị hội tụ $\log_{10}|e_k|$. |
| Tab 2: Nội suy | Nhập dữ liệu $(x, y)$ và điểm $x^*$; nội suy Lagrange và Newton; hiển thị đa thức tường minh, giá trị $P(x^*)$ và đường cong nội suy. | Bổ sung Natural Cubic Spline (`SplineBacBa.m`) giải hệ tam đường chéo bằng thuật toán Thomas $O(n)$, trơn $C^2$, chống dao động Runge; tính hệ số đa thức bằng `conv` (không dùng `syms`); bảng tỷ sai phân Newton và so sánh 3 phương pháp (Lagrange, Newton, Spline). |
| Tab 3: Hồi quy | Nhập dữ liệu $(x, y)$ và $x^*$; hồi quy Tuyến tính, Hàm mũ ($a x^b$), Mũ $e$ ($a e^{bx}$); xuất phương trình, $\hat{y}(x^*)$, hệ số xác định $R^2$ và đồ thị. | Bổ sung Logarit ($a + b\ln x$), Bão hòa ($\frac{ax}{b+x}$) và Đa thức bậc `2..6` (`HoiQuyDaThuc.m`) dùng chuẩn hóa trục $u=(x-\mu)/\sigma$ kết hợp phân tích QR chống tràn số; báo song song $R^2$ gốc, $R^2$ hiệu chỉnh, $R^2$ tuyến tính và RMSE; xếp hạng đồng thời 6 mô hình. |
| Tab 4: Đạo hàm | Chế độ Hàm số $f(x)$ và Dữ liệu $(x, y)$; chọn sai phân Tiến, Lùi, Trung tâm và bậc sai số $O(h)$, $O(h^2)$; tự khóa $h$ ở chế độ dữ liệu và khóa bậc sai số khi chọn Trung tâm. | Bổ sung Đạo hàm nội suy Lagrange (`DaoHamNoiSuyLagrange.m`) cho lưới bất kỳ; Ngoại suy Richardson (`DaoHamRichardson.m`) nâng bậc $O(h^2) \to O(h^8)$ có bảo vệ dừng sớm trước nhiễu làm tròn; Đạo hàm cấp 2 (`DaoHamCap2.m`) đến $O(h^4)$ kèm parabol mật tiếp và nút So sánh phương pháp. |
| Tab 5: Tích phân | Chế độ Dữ liệu $(x, y)$ và Hàm số $f(x)$; tích phân Hình thang, Simpson 1/3, Simpson 3/8; tự khóa $a, b, N$ ở chế độ dữ liệu; kiểm tra chặt $N$ chẵn (1/3) và $N \bmod 3 = 0$ (3/8). | Bổ sung Simpson hỗn hợp (`TichPhanSimpsonHonHop.m`) cho mọi $N \ge 3$, Tích phân Romberg (`TichPhanRomberg.m`) và cầu phương Gauss-Legendre 2 đến 5 điểm (`TichPhanGaussLegendre.m`) dạng đơn hoặc ghép đoạn con; hỗ trợ đảo cận $a > b$ và so sánh 6 phương pháp trên cùng một bảng. |
| Tab 6: Giới thiệu | Thông tin trường, khoa, lớp `24DTV_DKD1`, giảng viên Huỳnh Quốc Thịnh, thành viên nhóm, liên kết GitHub và tóm tắt cấu trúc bộ hàm. | Nút mở nhanh kho GitHub và bảng tra cứu 36 hàm tính toán cùng tính năng mở rộng theo từng phân hệ. |

Ngoài chức năng chuyên biệt từng tab, ứng dụng tích hợp sẵn bộ ví dụ mẫu nhanh trên cả 5 tab giải toán, phím tắt `Ctrl+Enter` tính ngay trên tab đang mở, nhập bảng dữ liệu $(x, y)$ từ tệp `.csv`/`.txt`/`.tsv`/`.xlsx` (Tab 2 đến Tab 5) và thanh xuất kết quả đồng nhất gồm xuất đồ thị PNG 300 DPI, xuất bảng CSV chuẩn UTF-8 BOM cho Excel Windows và sao chép tóm tắt kết quả vào clipboard.

## 4. Cấu trúc mã nguồn

```text
DoAn-TH-PhuongPhapTinh-MATLAB/
├── DoAnPPT.mlapp                     # Ứng dụng MATLAB App Designer chính (Design View + Code View)
├── DoAnPPT_Source.m                  # Bản mã nguồn đồng bộ 1-1 với DoAnPPT.mlapp (dễ xem diff trên Git)
├── LICENSE                           # Bản quyền và lưu ý liêm chính học thuật
├── README.md                         # Tài liệu tổng quan dự án
├── docs/
│   └── tientrinh.md                  # Tiến trình thực hiện và lộ trình phát triển đồ án
├── functions/                        # 36 hàm độc lập, thuần số học, không phụ thuộc syms
│   ├── common/
│   │   ├── exportTableCsv.m          # Xuất bảng kết quả CSV chuẩn RFC 4180 kèm UTF-8 BOM
│   │   ├── formatPolynomial.m        # Định dạng chuỗi đa thức từ vector hệ số, lọc nhiễu dấu phẩy động
│   │   ├── parseFunctionInput.m      # Parser biểu thức có whitelist, hỗ trợ dấu =, Unicode và bí danh Việt
│   │   ├── parseNumericVector.m      # Đọc mảng số và hằng số sơ cấp (pi/2, sqrt(2)), giới hạn kích thước
│   │   └── parseTableFile.m          # Nhập cặp dữ liệu (x, y) từ .csv, .txt, .tsv, .xlsx, .xls
│   ├── nghiem/
│   │   ├── cattuyen.m                # [Điểm cộng] Phương pháp Cát tuyến (Secant) không cần đạo hàm
│   │   ├── chiadoi.m                 # Phương pháp Chia đôi (Bisection)
│   │   ├── daycung.m                 # Phương pháp Dây cung (False Position) và biến thể Illinois
│   │   ├── lap.m                     # Phương pháp Lặp đơn (g(x) nhập tay hoặc tự tạo hàm co tối ưu)
│   │   └── tieptuyen.m               # Phương pháp Tiếp tuyến (Newton + kiểm tra Fourier toàn khoảng)
│   ├── noisuy/
│   │   ├── DividedDifference.m       # Bảng tỷ sai phân Newton
│   │   ├── Lagrange.m                # Giá trị nội suy Lagrange tại x*
│   │   ├── LagrangePoly.m            # Hệ số và chuỗi đa thức Lagrange thuần số học (conv)
│   │   ├── NewtonForm.m              # Tính giá trị đa thức dạng Newton theo lược đồ Horner
│   │   ├── NewtonInterpolation.m     # Nội suy Newton tổng hợp tại x*
│   │   ├── NewtonPoly.m              # Hệ số và chuỗi đa thức Newton khai triển
│   │   └── SplineBacBa.m             # [Điểm cộng] Natural Cubic Spline (Thomas O(n), trơn C²)
│   ├── hoiquy/
│   │   ├── HoiQuyBaoHoa.m            # [Điểm cộng] Hồi quy bão hòa y = a*x/(b + x) có kiểm tra tiệm cận
│   │   ├── HoiQuyDaThuc.m            # [Điểm cộng] Hồi quy đa thức bậc 1..6 (chuẩn hóa trục + QR + R²_adj)
│   │   ├── HoiQuyHamMu.m             # Hồi quy hàm mũ y = a*x^b
│   │   ├── HoiQuyLogarit.m           # [Điểm cộng] Hồi quy logarit y = a + b*ln(x)
│   │   ├── HoiQuyMuE.m               # Hồi quy hàm mũ cơ số e: y = a*e^(b*x) (chống tràn số miền lớn)
│   │   ├── HoiQuyTuyenTinh.m         # Hồi quy tuyến tính y = a0 + a1*x (tâm hóa OLS)
│   │   └── SoSanhHoiQuy.m            # [Điểm cộng] Đánh giá và xếp hạng 5 hoặc 6 mô hình theo R² gốc, RMSE
│   ├── daoham/
│   │   ├── DaoHamCap2.m              # [Điểm cộng] Đạo hàm cấp 2 f''(x0) cho hàm số và bảng dữ liệu đến O(h⁴)
│   │   ├── DaoHamDuLieu.m            # Đạo hàm bảng dữ liệu (x, y) lưới đều
│   │   ├── DaoHamHamSo.m             # Đạo hàm hàm số: Tiến/Lùi O(h), O(h²) và Trung tâm O(h²)
│   │   ├── DaoHamNoiSuyLagrange.m    # [Điểm cộng] Đạo hàm nội suy Lagrange (tịnh tiến u = x - x0)
│   │   └── DaoHamRichardson.m        # [Điểm cộng] Ngoại suy Richardson O(h²) -> O(h⁸) chống nhiễu làm tròn
│   └── tichphan/
│       ├── TichPhanGaussLegendre.m   # [Điểm cộng] Cầu phương Gauss-Legendre 2..5 điểm (đơn và ghép đoạn)
│       ├── TichPhanHinhThang.m       # Hình thang cho hàm f(x)
│       ├── TichPhanHinhThangXY.m     # Hình thang cho dữ liệu (x, y) cả lưới không đều
│       ├── TichPhanRomberg.m         # [Điểm cộng] Tích phân Romberg (hình thang đệ quy + Richardson)
│       ├── TichPhanSimpson13.m       # Simpson 1/3 (kiểm tra chặt N chẵn)
│       ├── TichPhanSimpson38.m       # Simpson 3/8 (kiểm tra chặt N chia hết cho 3)
│       └── TichPhanSimpsonHonHop.m   # [Điểm cộng] Simpson hỗn hợp cho mọi N >= 3, hỗ trợ đảo cận
├── scripts/
│   ├── app_ui_spec.m                 # Điều phối xây dựng 282 thành phần App Designer và 50 callbacks
│   ├── build_mlapp.m                 # Đóng gói DoAnPPT.mlapp theo chuẩn MLAPPSerializer và kiểm định 0 cảnh báo
│   ├── capture_report_figures.m      # Tự động chạy toàn bộ kịch bản, xuất 29 ảnh UI và test_results.json
│   ├── ui/                           # 8 mô-đun giao diện (ui_palette, ui_kit và 6 tệp dựng Tab 1..Tab 6)
│   └── logic/                        # 7 mô-đun xử lý sự kiện (common_logic và 6 tệp callback Tab 1..Tab 6)
├── tests/
│   ├── run_all_tests.m               # Bộ kiểm thử đơn vị tự động (50/50 PASS)
│   └── run_ui_tests.m                # Bộ kiểm thử giao diện tự động (10/10 PASS)
└── report/
    └── figures/                      # 29 ảnh chụp thực tế từ DoAnPPT.mlapp, test_results.json và ảnh GitHub
```

## 5. Hướng dẫn cài đặt và chạy thử

Ứng dụng tương thích MATLAB từ R2020b trở lên (đã kiểm định chạy sạch 0 cảnh báo trên MATLAB R2026b) và không yêu cầu Symbolic Math Toolbox hay bất kỳ toolbox trả phí nào.

### Mở và chạy ứng dụng

Clone kho mã nguồn, chuyển thư mục làm việc của MATLAB vào thư mục dự án rồi khởi chạy:

```matlab
cd('DoAn-TH-PhuongPhapTinh-MATLAB');
DoAnPPT
```

Bạn cũng có thể mở trực tiếp tệp `DoAnPPT.mlapp` trong App Designer để xem đầy đủ cả Design View lẫn Code View. Hàm `startupFcn` tự thêm `functions/` vào MATLAB path và khóa bảng màu sáng trên MATLAB R2025a+ ngay khi ứng dụng khởi động.

### Chạy bộ kiểm thử tự động (50 unit tests + 10 UI tests)

```matlab
run('tests/run_all_tests.m')
run('tests/run_ui_tests.m')
```

Kết quả đạt chuẩn là `SUMMARY: 50 PASSED, 0 FAILED (TOTAL 50)` và `KET QUA KIEM THU UI: 10 PASSED, 0 FAILED (TONG 10)`.

### Tái tạo `.mlapp` hoặc xuất lại ảnh kiểm chứng (tùy chọn)

```matlab
run('scripts/build_mlapp.m')            % Biên dịch lại DoAnPPT.mlapp và DoAnPPT_Source.m
run('scripts/capture_report_figures.m') % Chạy lại toàn bộ kịch bản trên App và xuất 29 ảnh PNG + JSON
```

## 6. Thiết kế kỹ thuật đáng chú ý

### Tách riêng tầng giao diện mô-đun và tầng thuật toán

Toàn bộ 36 hàm tính toán nằm độc lập trong `functions/`. Giảng viên hoặc kịch bản chấm điểm tự động có thể gọi trực tiếp từng hàm từ Command Window mà không cần bật `DoAnPPT.mlapp`. Ở tầng ứng dụng, mã dựng giao diện và mã callback được tách riêng thành `scripts/ui/` (8 tệp) và `scripts/logic/` (7 tệp) rồi ghép biên dịch qua `scripts/build_mlapp.m`, giữ bản đối chiếu `DoAnPPT_Source.m` khớp từng dòng với `.mlapp`.

### Phân tích biểu thức đầu vào có kiểm soát (`parseFunctionInput.m`)

Thay vì dùng `eval` trần hoặc `str2sym`, hàm lọc ký tự và định danh qua danh sách cho phép (`x`, `pi`, `e` cùng các hàm sơ cấp như `sin`, `cos`, `exp`, `log`, `sqrt`, `abs`, đồng thời nhận các ký hiệu toán Unicode và bí danh tiếng Việt `tg`, `cotg`, `arctg`, `cbrt`). Bộ phân tích phân biệt chế độ phương trình `f(x) = g(x)` (chuyển vế `f(x) - g(x)`) với chế độ hàm lặp `x = phi(x)`, rồi tự vector hóa `*`, `/`, `^` thành `.*`, `./`, `.^` trước khi dựng `function handle`.

### Kiểm tra định lý Fourier toàn khoảng cho Newton-Raphson (`tieptuyen.m`)

Nếu chỉ kiểm tra $f(x_0)f''(x_0) > 0$ tại hai đầu mút, phương pháp tiếp tuyến dễ nhảy khỏi đoạn $[a, b]$ khi bên trong có cực trị $f'(x) = 0$ (như bài $x^2 - \sin(\pi x)$ trên $[-0.5, 0.5]$). Hàm `tieptuyen.m` kiểm tra tính không đổi dấu của $f'$ và $f''$ trên lưới điểm toàn khoảng bằng sai phân thích nghi biên; khi điều kiện không thỏa hoặc bước nhảy vượt biên, thuật toán thu hẹp khoảng bằng chia đôi trước khi lặp Newton tiếp.

### Ổn định số và so sánh công bằng các mô hình hồi quy (`HoiQuyDaThuc.m`, `SoSanhHoiQuy.m`)

Khi chuỗi đầu vào có biên độ lớn như mốc năm `2020..2025`, ma trận Vandermonde thô bị điều kiện xấu nghiêm trọng và hồi quy mũ $a e^{bx}$ dễ tràn số nếu tính rời $e^{a_0} \cdot e^{a_1 x}$. `HoiQuyDaThuc.m` chuẩn hóa trục về $u = (x - \mu)/\sigma$ rồi giải bằng phân tích QR và trả kèm $R^2$ hiệu chỉnh để tránh quá khớp; `HoiQuyMuE.m` dự đoán trực tiếp trong miền logarit; `SoSanhHoiQuy.m` quy toàn bộ 6 mô hình về không gian gốc $y_i$ để báo song song $R^2$ gốc, $R^2$ hiệu chỉnh, $R^2$ tuyến tính và RMSE trước khi xếp hạng.

### Tăng bậc chính xác thuần số học cho đạo hàm và tích phân

Thay vì dừng ở sai phân cố định $O(h^2)$, `DaoHamRichardson.m` xây bảng ngoại suy Richardson nâng bậc từ $O(h^2)$ lên đến $O(h^8)$ và tự dừng trước khi nhiễu làm tròn chi phối; `DaoHamCap2.m` tính $f''(x_0)$ đến $O(h^4)$ cho cả hàm số lẫn dữ liệu rời rạc. Ở Tab 5, `TichPhanRomberg.m` kết hợp hình thang đệ quy với ngoại suy Richardson và `TichPhanGaussLegendre.m` dùng nút và trọng số Gauss 2 đến 5 điểm dạng đơn hoặc ghép đoạn con, cho kết quả chính xác tới sai số máy với đa thức bậc $2m-1$.

### Khóa điều khiển theo ngữ cảnh và đồng bộ giao diện đa phiên bản

Tab 4 tự khóa $h$ khi chuyển sang chế độ dữ liệu rời rạc (tự cập nhật lại $h$ ngay khi sửa mảng $x$) và khóa bậc sai số đúng theo phương pháp đang chọn. Tab 5 tự khóa $a, b, N$ ở chế độ dữ liệu và giữ chặt điều kiện chia đoạn của Simpson 1/3 ($N$ chẵn) và Simpson 3/8 ($N \bmod 3 = 0$), báo rõ trạng thái `Không áp dụng` thay vì tự ý đổi $N$ của người dùng. Ứng dụng khóa nền sáng trên MATLAB R2025a+, vẽ đồ thị tách tiệm cận và đồng bộ lại bảng `UITable` khi chuyển đổi số cột giữa các chế độ tính.

## 7. Bản quyền và lưu ý liêm chính học thuật

`Copyright (c) 2026 Hoang Kim Phat Tai, Vo Minh Huy, Le Trung Hung. All Rights Reserved.`

Xem chi tiết trong tệp [LICENSE](LICENSE). Kho mã nguồn được công khai để phục vụ chấm điểm đồ án môn Thực hành Phương pháp tính tại Khoa Điện tử - Viễn thông, Trường ĐH Khoa học Tự nhiên - ĐHQG TP.HCM và lưu trữ hồ sơ học tập. Không sao chép hay nộp lại mã nguồn, hình ảnh hoặc nội dung báo cáo cho mục đích học thuật khi chưa có sự đồng ý.
