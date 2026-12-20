# Phương pháp tính: Đồ án thực hành MATLAB App Designer

![MATLAB](https://img.shields.io/badge/MATLAB-R2020b--R2026b-0076A8?logo=mathworks&logoColor=white)
![Tests](https://img.shields.io/badge/Unit%20Tests-22%2F22%20Passed-15803D)
![App%20Designer](https://img.shields.io/badge/App%20Designer-6%20Tabs%20%2B%20Bonus-1D4ED8)
![License](https://img.shields.io/badge/License-All%20Rights%20Reserved-334155)

`DoAnPPT.mlapp` là ứng dụng MATLAB App Designer giải 5 bài toán của học phần Thực hành Phương pháp tính: tìm nghiệm phương trình phi tuyến, nội suy đa thức, hồi quy thực nghiệm, đạo hàm số và tích phân số. Toàn bộ 27 hàm tính toán nằm tách riêng trong thư mục `functions/`, chạy thuần số học không cần Symbolic Math Toolbox (`syms`), kèm bộ kiểm thử tự động 22/22 test case và các tính năng điểm cộng.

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
| Hoàng Kim Phát Tài béo| Kiến trúc hệ thống và giao diện `DoAnPPT.mlapp`, quản trị Git/GitHub, Tab 1 (Tìm nghiệm) và Tab 6 (Giới thiệu nhóm), kiểm thử tích hợp và tổng hợp báo cáo |
| Võ Minh Huy | Thuật toán, lưu đồ, bộ test case và nội dung báo cáo Tab 2 (Nội suy), Tab 3 (Hồi quy); cộng tác viên kho GitHub |
| Lê Trung Hưng | Thuật toán, lưu đồ, bộ test case và nội dung báo cáo Tab 4 (Đạo hàm), Tab 5 (Tích phân), phân tích hạn chế và đề xuất; cộng tác viên kho GitHub |

## 2. Ảnh chụp giao diện thực tế (`DoAnPPT.mlapp`)

| Tab 1: Tìm nghiệm (so sánh 4 phương pháp) | Tab 2: Nội suy (Lagrange và Newton) |
| :---: | :---: |
| ![Tab 1 Tìm nghiệm](report/figures/ui_tab1_bonus_compare4.png) | ![Tab 2 Nội suy](report/figures/ui_tab2_bonus_compare.png) |

| Tab 3: Hồi quy (xếp hạng 5 mô hình theo R² gốc) | Tab 4: Đạo hàm (Lagrange lưới không đều) |
| :---: | :---: |
| ![Tab 3 Hồi quy](report/figures/ui_tab3_bonus_compare5.png) | ![Tab 4 Đạo hàm](report/figures/ui_tab4_bonus_lagrange.png) |

| Tab 5: Tích phân (so sánh 3 phương pháp, N=12) | Tab 6: Giới thiệu nhóm và phân công |
| :---: | :---: |
| ![Tab 5 Tích phân](report/figures/ui_tab5_bonus_compare12.png) | ![Tab 6 Giới thiệu](report/figures/ui_tab6_gioithieu.png) |

## 3. Chức năng theo 6 tab và các phần điểm cộng

| Tab | Chức năng bắt buộc (Rubric #7 đến #25) | Điểm cộng và chi tiết mở rộng |
| :--- | :--- | :--- |
| Tab 1: Tìm nghiệm | Nhập $f(x)$, khoảng $[a, b]$, sai số $\varepsilon$; giải bằng Chia đôi, Lặp đơn, Tiếp tuyến (Newton), Dây cung; xuất bảng tiến trình từng bước và đồ thị hàm số cùng nghiệm. | Tự tạo hàm lặp $\varphi(x)$ hội tụ khi để trống ô $g(x)$; kiểm tra điều kiện Fourier trên toàn đoạn $[a,b]$ và tự thu hẹp đoạn khi có cực trị; nút So sánh 4 phương pháp đặt tốc độ hội tụ cạnh nhau. |
| Tab 2: Nội suy | Nhập dữ liệu $(x, y)$ và điểm $x^*$; nội suy Lagrange và Newton; hiển thị biểu thức đa thức tường minh, giá trị $P(x^*)$ và đường cong nội suy. | Tính hệ số đa thức hoàn toàn bằng `conv` và `polyder` (không cần `syms`); hiển thị bảng tỷ sai phân Newton; nút So sánh Lagrange và Newton đối chiếu sai lệch hệ số ở ngưỡng sai số máy (`~10⁻¹⁴`). |
| Tab 3: Hồi quy | Nhập dữ liệu $(x, y)$ và $x^*$; hồi quy Tuyến tính, Hàm mũ ($a x^b$), Mũ $e$ ($a e^{bx}$); xuất phương trình, $\hat{y}(x^*)$, hệ số xác định $R^2$ và đồ thị. | Bổ sung 2 mô hình Logarit ($a + b\ln x$) và Bão hòa ($\frac{ax}{b+x}$); báo cáo song song $R^2$ không gian gốc, $R^2$ tuyến tính hóa và RMSE; nút So sánh 5 mô hình tự xếp hạng theo $R^2$ gốc. |
| Tab 4: Đạo hàm | Chế độ Hàm số $f(x)$ và Dữ liệu $(x, y)$; chọn sai phân Tiến, Lùi, Trung tâm và bậc sai số $O(h)$, $O(h^2)$; tự khóa ô $h$ ở chế độ dữ liệu và khóa bậc sai số khi chọn Trung tâm. | Đạo hàm nội suy Lagrange (`DaoHamNoiSuyLagrange`) tính $P'(x_0)$ tại mọi điểm $x_0$ nằm ngoài nút lưới và hỗ trợ lưới không đều, kèm đường tiếp tuyến tại $x_0$. |
| Tab 5: Tích phân | Chế độ Dữ liệu $(x, y)$ và Hàm số $f(x)$; tích phân Hình thang, Simpson 1/3, Simpson 3/8; tự khóa $a, b, N$ ở chế độ dữ liệu; kiểm tra chặt điều kiện $N$ chẵn (1/3) và $N \bmod 3 = 0$ (3/8). | Simpson hỗn hợp (`TichPhanSimpsonHonHop`) tính cho mọi $N \ge 3$ kể cả $N$ lẻ (kết hợp Simpson 1/3 và 3/8, giữ bậc sai số $O(h^4)$); nút So sánh 3 phương pháp; tô miền diện tích tích phân sạch cảnh báo trên R2026b. |
| Tab 6: Giới thiệu | Thông tin trường, khoa, lớp `24DTV_DKD1`, giảng viên Huỳnh Quốc Thịnh, thông tin thành viên nhóm, liên kết GitHub và tóm tắt bộ hàm. | Nút mở nhanh kho GitHub và bảng tóm tắt cấu trúc 27 hàm tính toán. |

## 4. Cấu trúc mã nguồn

```text
DoAn-TH-PhuongPhapTinh-MATLAB/
├── DoAnPPT.mlapp                     # Ứng dụng MATLAB App Designer chính (Design View + Code View)
├── DoAnPPT_Source.m                  # Bản mã nguồn đồng bộ 1-1 với DoAnPPT.mlapp (dễ xem diff trên Git)
├── LICENSE                           # Bản quyền và lưu ý liêm chính học thuật
├── README.md                         # Tài liệu tổng quan dự án
├── docs/
│   └── tientrinh.md                  # Tiến trình thực hiện và lộ trình phát triển đồ án
├── functions/                        # 27 hàm độc lập, thuần số học, không phụ thuộc syms
│   ├── common/
│   │   ├── formatPolynomial.m        # Định dạng chuỗi đa thức từ vector hệ số
│   │   ├── parseFunctionInput.m      # Parser biểu thức có whitelist và tự động vector hóa (.*, ./, .^)
│   │   └── parseNumericVector.m      # Đọc chuỗi mảng số ngăn cách bởi dấu phẩy, khoảng trắng hoặc ;
│   ├── nghiem/
│   │   ├── chiadoi.m                 # Phương pháp Chia đôi
│   │   ├── lap.m                     # Phương pháp Lặp đơn (g(x) nhập tay hoặc tự tạo hàm co)
│   │   ├── tieptuyen.m               # Phương pháp Tiếp tuyến (Newton + kiểm tra Fourier toàn khoảng)
│   │   └── daycung.m                 # Phương pháp Dây cung (False Position / Regula Falsi)
│   ├── noisuy/
│   │   ├── Lagrange.m                # Giá trị nội suy Lagrange tại x*
│   │   ├── LagrangePoly.m            # Hệ số và chuỗi đa thức Lagrange thuần số học
│   │   ├── DividedDifference.m       # Bảng tỷ sai phân Newton
│   │   ├── NewtonForm.m              # Tính giá trị đa thức dạng Newton theo lược đồ Horner
│   │   ├── NewtonInterpolation.m     # Nội suy Newton tổng hợp tại x*
│   │   └── NewtonPoly.m              # Hệ số và chuỗi đa thức Newton khai triển
│   ├── hoiquy/
│   │   ├── HoiQuyTuyenTinh.m         # Hồi quy tuyến tính y = a0 + a1*x
│   │   ├── HoiQuyHamMu.m             # Hồi quy hàm mũ y = a*x^b
│   │   ├── HoiQuyMuE.m               # Hồi quy hàm mũ cơ số e: y = a*e^(b*x)
│   │   ├── HoiQuyLogarit.m           # [Điểm cộng] Hồi quy logarit y = a + b*ln(x)
│   │   ├── HoiQuyBaoHoa.m            # [Điểm cộng] Hồi quy bão hòa y = a*x/(b + x)
│   │   └── SoSanhHoiQuy.m            # [Điểm cộng] Đánh giá và xếp hạng 5 mô hình theo R² gốc, RMSE
│   ├── daoham/
│   │   ├── DaoHamHamSo.m             # Đạo hàm hàm số: Tiến/Lùi O(h), O(h²) và Trung tâm O(h²)
│   │   ├── DaoHamDuLieu.m            # Đạo hàm bảng dữ liệu (x, y) lưới đều
│   │   └── DaoHamNoiSuyLagrange.m    # [Điểm cộng] Đạo hàm nội suy Lagrange cho lưới bất kỳ và ngoài nút
│   └── tichphan/
│       ├── TichPhanHinhThang.m       # Hình thang cho hàm f(x)
│       ├── TichPhanHinhThangXY.m     # Hình thang cho dữ liệu (x, y) cả lưới không đều
│       ├── TichPhanSimpson13.m       # Simpson 1/3 (kiểm tra chặt N chẵn)
│       ├── TichPhanSimpson38.m       # Simpson 3/8 (kiểm tra chặt N chia hết cho 3)
│       └── TichPhanSimpsonHonHop.m   # [Điểm cộng] Simpson hỗn hợp cho mọi N >= 3
├── scripts/
│   ├── app_ui_spec.m                 # Khai báo 240 thành phần giao diện App Designer và 24 callbacks
│   ├── app_logic_template.m          # Logic xử lý giao diện, khóa ô nhập, vẽ đồ thị và bắt lỗi
│   ├── build_mlapp.m                 # Đóng gói DoAnPPT.mlapp theo chuẩn MLAPPSerializer và kiểm định
│   └── capture_report_figures.m      # Chạy tự động 18+ test case, xuất 23 ảnh UI và test_results.json
├── tests/
│   └── run_all_tests.m               # Bộ kiểm thử đơn vị tự động (22/22 PASS)
└── report/
    └── figures/                      # 23 ảnh chụp thực tế từ DoAnPPT.mlapp, test_results.json và ảnh GitHub
```

## 5. Hướng dẫn cài đặt và chạy thử

Ứng dụng tương thích MATLAB từ R2020b trở lên (đã kiểm định chạy sạch không cảnh báo trên MATLAB R2026b) và không yêu cầu cài thêm Symbolic Math Toolbox hay bất kỳ toolbox trả phí nào.

### Mở và chạy ứng dụng

Clone kho mã nguồn, chuyển thư mục làm việc của MATLAB vào thư mục dự án rồi khởi chạy:

```matlab
cd('DoAn-TH-PhuongPhapTinh-MATLAB');
DoAnPPT
```

Bạn cũng có thể mở trực tiếp tệp `DoAnPPT.mlapp` trong App Designer để xem đầy đủ cả Design View lẫn Code View. Hàm `startupFcn` tự thêm `functions/` vào MATLAB path ngay khi ứng dụng khởi động.

### Chạy bộ kiểm thử tự động (22 unit tests)

```matlab
run('tests/run_all_tests.m')
```

Kết quả đạt chuẩn là `ALL 22 TESTS PASSED!`.

### Tái tạo `.mlapp` hoặc xuất lại ảnh kiểm chứng (tùy chọn)

```matlab
run('scripts/build_mlapp.m')            % Biên dịch lại DoAnPPT.mlapp và DoAnPPT_Source.m
run('scripts/capture_report_figures.m') % Chạy lại toàn bộ test case trên App và xuất 23 ảnh PNG + JSON
```

## 6. Thiết kế kỹ thuật đáng chú ý

### Tách riêng tầng giao diện và tầng thuật toán

Toàn bộ 27 hàm tính toán nằm độc lập trong `functions/`. Giảng viên hoặc kịch bản chấm điểm tự động có thể gọi trực tiếp từng hàm từ Command Window mà không cần bật giao diện `DoAnPPT.mlapp`.

### Phân tích biểu thức đầu vào có kiểm soát (`parseFunctionInput.m`)

Thay vì gọi `eval` trần hoặc `str2sym`, hàm lọc ký tự và định danh qua danh sách cho phép (whitelist gồm `x`, `pi`, `e` và các hàm sơ cấp như `sin`, `cos`, `exp`, `log`, `sqrt`, `abs`). Trước khi dựng `function handle`, bộ phân tích tự chuyển các toán tử `*`, `/`, `^` thành `.*`, `./`, `.^` để vẽ đồ thị trên mảng điểm mà người dùng không cần gõ dấu chấm.

### Kiểm tra định lý Fourier toàn khoảng cho Newton-Raphson (`tieptuyen.m`)

Nếu chỉ kiểm tra $f(x_0)f''(x_0) > 0$ tại hai đầu mút, phương pháp tiếp tuyến dễ nhảy khỏi đoạn $[a, b]$ khi bên trong có cực trị $f'(x) = 0$ (chẳng hạn bài $x^2 - \sin(\pi x)$ trên $[-0.5, 0.5]$). Hàm `tieptuyen.m` kiểm tra tính không đổi dấu của $f'$ và $f''$ trên lưới điểm của toàn khoảng $[a, b]$; khi điều kiện không thỏa hoặc bước nhảy vượt biên, thuật toán thu hẹp khoảng bằng chia đôi rồi mới lặp Newton tiếp.

### So sánh công bằng các mô hình hồi quy phi tuyến (`SoSanhHoiQuy.m`)

Các mô hình hàm mũ, mũ $e$ và bão hòa đều tuyến tính hóa trước khi giải bình phương tối thiểu, nên $R^2$ trên trục biến đổi không dùng trực tiếp để xếp hạng chéo với mô hình tuyến tính. Ứng dụng tính lại giá trị dự đoán trên không gian gốc $y_i$, báo cáo song song $R^2$ gốc, $R^2$ tuyến tính hóa và RMSE, rồi xếp hạng 5 mô hình theo $R^2$ gốc.

### Khóa điều khiển theo ngữ cảnh và giữ đúng điều kiện toán học

Tab 4 tự khóa ô bước $h$ khi chuyển sang chế độ dữ liệu rời rạc (vì $h$ do lưới $x$ quyết định) và khóa bậc sai số ở $O(h^2)$ khi chọn sai phân trung tâm. Tab 5 khóa các ô $a, b, N$ ở chế độ dữ liệu $(x, y)$. Với Simpson 1/3 và Simpson 3/8, chương trình giữ nguyên quy tắc $N$ chẵn hoặc $N$ chia hết cho 3, báo trạng thái `Không áp dụng` thay vì tự ý đổi số đoạn $N$ của người dùng.

## 7. Bản quyền và lưu ý liêm chính học thuật

`Copyright (c) 2026 Hoang Kim Phat Tai, Vo Minh Huy, Le Trung Hung. All Rights Reserved.`

Xem chi tiết trong tệp [LICENSE](LICENSE). Kho mã nguồn được công khai để phục vụ chấm điểm đồ án môn Thực hành Phương pháp tính tại Khoa Điện tử - Viễn thông, Trường ĐH Khoa học Tự nhiên - ĐHQG TP.HCM và lưu trữ hồ sơ học tập. Không sao chép hay nộp lại mã nguồn, hình ảnh hoặc nội dung báo cáo cho mục đích học thuật khi chưa có sự đồng ý.
