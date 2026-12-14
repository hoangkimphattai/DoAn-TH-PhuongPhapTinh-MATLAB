# Phương pháp tính — Đồ án Thực hành MATLAB App Designer

![MATLAB](https://img.shields.io/badge/MATLAB-R2020b--R2026b-0076A8?logo=mathworks&logoColor=white)
![Tests](https://img.shields.io/badge/Unit%20Tests-22%2F22%20Passed-15803D)
![App%20Designer](https://img.shields.io/badge/App%20Designer-6%20Tabs%20%2B%20Bonus-1D4ED8)
![License](https://img.shields.io/badge/License-All%20Rights%20Reserved-334155)

Ứng dụng **MATLAB App Designer (`DoAnPPT.mlapp`)** giải trọn bộ 5 bài toán cốt lõi của môn **Thực hành Phương pháp tính**: Tìm nghiệm phương trình phi tuyến, Nội suy đa thức, Hồi quy thực nghiệm, Đạo hàm số và Tích phân số — thiết kế theo kiến trúc mô-đun độc lập, không phụ thuộc Symbolic Math Toolbox (`syms`), kiểm chứng tự động 22/22 test case và đi kèm đầy đủ các tính năng điểm cộng.

---

## 1. Thông tin học phần & Nhóm thực hiện

| Thông tin | Chi tiết |
| :--- | :--- |
| **Đơn vị** | Trường Đại học Khoa học Tự nhiên – ĐHQG TP.HCM, Khoa Điện tử – Viễn thông |
| **Học phần** | Thực hành Phương pháp tính — Lớp **24DTV_DKD1** |
| **Giảng viên hướng dẫn** | **Huỳnh Quốc Thịnh** |
| **Hạn nộp đồ án** | **26/12/2026** |
| **Kho lưu trữ** | [hoangkimphattai/DoAn-TH-PhuongPhapTinh-MATLAB](https://github.com/hoangkimphattai/DoAn-TH-PhuongPhapTinh-MATLAB) |

### Phân công công việc & Tỷ lệ đóng góp

| STT | Họ và tên | MSSV | Vai trò | GitHub | Phần phụ trách chính | Tỷ lệ |
| :---: | :--- | :---: | :--- | :--- | :--- | :---: |
| 1 | **Hoàng Kim Phát Tài** | `24207039` | Nhóm trưởng | [@hoangkimphattai](https://github.com/hoangkimphattai) | Kiến trúc hệ thống & giao diện `DoAnPPT.mlapp`, quản trị Git/GitHub, Tab 1 (Tìm nghiệm) & Tab 6 (Giới thiệu nhóm), kiểm thử tích hợp & tổng hợp báo cáo | **34%** |
| 2 | **Võ Minh Huy** | `24207017` | Thành viên | [@vominhhuy3406-del](https://github.com/vominhhuy3406-del) | Thuật toán, lưu đồ, bộ test case & nội dung báo cáo Tab 2 (Nội suy) và Tab 3 (Hồi quy); cộng tác viên kho GitHub | **33%** |
| 3 | **Lê Trung Hưng** | `24207053` | Thành viên | [@lehung19](https://github.com/lehung19) | Thuật toán, lưu đồ, bộ test case & nội dung báo cáo Tab 4 (Đạo hàm) và Tab 5 (Tích phân), phân tích hạn chế & đề xuất; cộng tác viên kho GitHub | **33%** |

---

## 2. Xem nhanh giao diện ứng dụng (`DoAnPPT.mlapp`)

| Tab 1 — Tìm nghiệm (So sánh 4 phương pháp) | Tab 2 — Nội suy (Lagrange vs Newton) |
| :---: | :---: |
| ![Tab 1 Tìm nghiệm](report/figures/ui_tab1_bonus_compare4.png) | ![Tab 2 Nội suy](report/figures/ui_tab2_bonus_compare.png) |

| Tab 3 — Hồi quy (Xếp hạng 5 mô hình theo R² gốc) | Tab 4 — Đạo hàm (Điểm cộng Lagrange lưới không đều) |
| :---: | :---: |
| ![Tab 3 Hồi quy](report/figures/ui_tab3_bonus_compare5.png) | ![Tab 4 Đạo hàm](report/figures/ui_tab4_bonus_lagrange.png) |

| Tab 5 — Tích phân (So sánh 3 phương pháp, N=12) | Tab 6 — Giới thiệu nhóm & Phân công |
| :---: | :---: |
| ![Tab 5 Tích phân](report/figures/ui_tab5_bonus_compare12.png) | ![Tab 6 Giới thiệu](report/figures/ui_tab6_gioithieu.png) |

---

## 3. Tính năng theo 6 Tab & Các điểm cộng đã hoàn thiện

| Tab | Chức năng bắt buộc (Rubric #7–#25) | Tính năng điểm cộng & Hoàn thiện kỹ thuật |
| :--- | :--- | :--- |
| **Tab 1: Tìm nghiệm** | Nhập $f(x)$, khoảng $[a, b]$, sai số $\varepsilon$; giải bằng **Chia đôi**, **Lặp đơn**, **Tiếp tuyến (Newton)**, **Dây cung**; bảng tiến trình từng bước và đồ thị hàm số + nghiệm. | Tự tạo hàm lặp $\varphi(x)$ hội tụ khi để trống; kiểm tra đầy đủ điều kiện hội tụ **Fourier** trên toàn đoạn $[a,b]$ và tự thu hẹp đoạn khi cần; nút **So sánh 4 phương pháp** đặt tốc độ hội tụ cạnh nhau. |
| **Tab 2: Nội suy** | Nhập dữ liệu $(x, y)$ và điểm $x^*$; nội suy **Lagrange** & **Newton**; hiển thị biểu thức đa thức tường minh, giá trị $P(x^*)$ và đồ thị đường cong nội suy. | Tách trọn bộ hàm thuần số học `conv`/`polyder` (**không cần `syms`**); hiển thị bảng tỷ sai phân Newton; nút **So sánh Lagrange vs Newton** kiểm chứng sai lệch hệ số ở mức sai số máy (`~10⁻¹⁴`). |
| **Tab 3: Hồi quy** | Nhập dữ liệu $(x, y)$ và $x^*$; hồi quy **Tuyến tính**, **Hàm mũ** ($a x^b$), **Mũ $e$** ($a e^{bx}$); xuất phương trình, $\hat{y}(x^*)$, hệ số xác định $R^2$ và đồ thị hồi quy. | Mở rộng thêm 2 mô hình **Logarit** ($a + b\ln x$) và **Bão hòa** ($\frac{ax}{b+x}$); hiển thị song song **$R^2$ không gian gốc**, **$R^2$ tuyến tính hóa** và **RMSE**; nút **So sánh 5 mô hình** tự động xếp hạng mô hình tối ưu. |
| **Tab 4: Đạo hàm** | Hai chế độ **Hàm số $f(x)$** và **Dữ liệu $(x, y)$**; chọn sai phân **Tiến**, **Lùi**, **Trung tâm** và bậc sai số **$O(h)$ / $O(h^2)$**; **khóa ô nhập thông minh** (khóa $h$ ở chế độ dữ liệu; khóa bậc sai số khi chọn Trung tâm). | **Đạo hàm nội suy Lagrange (`DaoHamNoiSuyLagrange`)** tính $P'(x_0)$ chính xác tại mọi điểm $x_0$ nằm ngoài nút lưới và hỗ trợ lưới **không đều**; vẽ tiếp tuyến trực quan tại $x_0$. |
| **Tab 5: Tích phân** | Hai chế độ **Dữ liệu $(x, y)$** và **Hàm số $f(x)$**; tích phân **Hình thang**, **Simpson 1/3**, **Simpson 3/8**; **khóa $a, b, N$** ở chế độ dữ liệu; kiểm tra ràng buộc chặt $N$ chẵn (1/3) và $N \bmod 3 = 0$ (3/8). | **Simpson hỗn hợp (`TichPhanSimpsonHonHop`)** xử lý mọi $N \ge 3$ kể cả $N$ lẻ (kết hợp Simpson 1/3 + 3/8 giữ độ chính xác $O(h^4)$); nút **So sánh 3 phương pháp**; tô miền diện tích tích phân sạch cảnh báo trên MATLAB R2026b. |
| **Tab 6: Giới thiệu** | Thông tin trường/khoa, lớp `24DTV_DKD1`, GVHD Huỳnh Quốc Thịnh, bảng phân công thành viên (`34% / 33% / 33%`), liên kết GitHub và tóm tắt bộ hàm. | Tích hợp nút mở nhanh kho GitHub và tóm tắt cấu trúc 27 hàm mô-đun. |

---

## 4. Cấu trúc mã nguồn

```text
DoAn-TH-PhuongPhapTinh-MATLAB/
├── DoAnPPT.mlapp                     # Ứng dụng MATLAB App Designer chính (Design View + Code View)
├── DoAnPPT_Source.m                  # Bản mã nguồn đồng bộ 1-1 với DoAnPPT.mlapp (dễ đọc diff trên Git)
├── LICENSE                           # Bản quyền & Lưu ý liêm chính học thuật
├── README.md                         # Tài liệu tổng quan dự án
├── docs/
│   └── OnTapVanDap.md                # Tài liệu ôn tập vấn đáp (Phần A: Nhóm trưởng, Phần B: Thành viên)
├── functions/                        # 27 hàm độc lập, chuẩn hóa đầu vào/đầu ra, không phụ thuộc syms
│   ├── common/
│   │   ├── formatPolynomial.m        # Định dạng chuỗi đa thức đẹp từ vector hệ số
│   │   ├── parseFunctionInput.m      # Parser biểu thức an toàn + tự động vector hóa (.*, ./, .^)
│   │   └── parseNumericVector.m      # Phân tích chuỗi mảng số linh hoạt (dấu phẩy, khoảng trắng, ;)
│   ├── nghiem/
│   │   ├── chiadoi.m                 # Phương pháp Chia đôi
│   │   ├── lap.m                     # Phương pháp Lặp đơn (hỗ trợ g(x) nhập tay & tự động)
│   │   ├── tieptuyen.m               # Phương pháp Tiếp tuyến (Newton + kiểm tra Fourier toàn khoảng)
│   │   └── daycung.m                 # Phương pháp Dây cung (False Position / Regula Falsi)
│   ├── noisuy/
│   │   ├── Lagrange.m                # Giá trị nội suy Lagrange tại x*
│   │   ├── LagrangePoly.m            # Hệ số & chuỗi đa thức Lagrange thuần số học
│   │   ├── DividedDifference.m       # Bảng tỷ sai phân Newton
│   │   ├── NewtonForm.m              # Tính giá trị đa thức dạng Newton theo lược đồ Horner
│   │   ├── NewtonInterpolation.m     # Nội suy Newton tổng hợp tại x*
│   │   └── NewtonPoly.m              # Hệ số & chuỗi đa thức Newton khai triển
│   ├── hoiquy/
│   │   ├── HoiQuyTuyenTinh.m         # Hồi quy tuyến tính y = a0 + a1*x
│   │   ├── HoiQuyHamMu.m             # Hồi quy hàm mũ y = a*x^b
│   │   ├── HoiQuyMuE.m               # Hồi quy hàm mũ cơ số e: y = a*e^(b*x)
│   │   ├── HoiQuyLogarit.m           # [Điểm cộng] Hồi quy logarit y = a + b*ln(x)
│   │   ├── HoiQuyBaoHoa.m            # [Điểm cộng] Hồi quy bão hòa y = a*x/(b + x)
│   │   └── SoSanhHoiQuy.m            # [Điểm cộng] Chấm điểm & xếp hạng 5 mô hình theo R² gốc + RMSE
│   ├── daoham/
│   │   ├── DaoHamHamSo.m             # Đạo hàm hàm số: Tiến/Lùi O(h), O(h²) & Trung tâm O(h²)
│   │   ├── DaoHamDuLieu.m            # Đạo hàm bảng dữ liệu (x, y) lưới đều
│   │   └── DaoHamNoiSuyLagrange.m    # [Điểm cộng] Đạo hàm nội suy Lagrange cho lưới bất kỳ & ngoài nút
│   └── tichphan/
│       ├── TichPhanHinhThang.m       # Hình thang cho hàm f(x)
│       ├── TichPhanHinhThangXY.m     # Hình thang cho dữ liệu (x, y) cả lưới không đều
│       ├── TichPhanSimpson13.m       # Simpson 1/3 (kiểm tra chặt N chẵn)
│       ├── TichPhanSimpson38.m       # Simpson 3/8 (kiểm tra chặt N chia hết cho 3)
│       └── TichPhanSimpsonHonHop.m   # [Điểm cộng] Simpson hỗn hợp cho mọi N >= 3
├── scripts/
│   ├── app_ui_spec.m                 # Khai báo 240 thành phần giao diện App Designer & 24 callbacks
│   ├── app_logic_template.m          # Logic xử lý giao diện, khóa ô nhập, vẽ đồ thị & kiểm tra lỗi
│   ├── build_mlapp.m                 # Trình đóng gói DoAnPPT.mlapp chuẩn MLAPPSerializer + kiểm định
│   └── capture_report_figures.m      # Tự động chạy 18+ test case, xuất 23 ảnh UI & test_results.json
├── tests/
│   └── run_all_tests.m               # Bộ kiểm thử đơn vị tự động (22/22 PASS)
└── report/
    └── figures/                      # 23 ảnh chụp thực tế từ DoAnPPT.mlapp, test_results.json & ảnh GitHub
```

---

## 5. Hướng dẫn cài đặt và chạy thử

### Yêu cầu hệ thống
- **MATLAB R2020b trở lên** (đã kiểm định chạy sạch không cảnh báo trên **MATLAB R2026b**).
- **Không yêu cầu** cài thêm Symbolic Math Toolbox hay bất kỳ toolbox trả phí nào.

### 1) Mở và chạy ứng dụng
1. Clone kho mã nguồn và mở thư mục dự án trong MATLAB:
   ```matlab
   cd('DoAn-TH-PhuongPhapTinh-MATLAB');
   ```
2. Khởi chạy trực tiếp ứng dụng:
   ```matlab
   DoAnPPT
   ```
   Hoặc mở file `DoAnPPT.mlapp` trong **App Designer** để xem đầy đủ cả **Design View** và **Code View** (hàm tự động thêm thư mục `functions/` vào MATLAB path khi khởi động).

### 2) Chạy bộ kiểm thử tự động (22 unit tests)
```matlab
run('tests/run_all_tests.m')
```
Kết quả kỳ vọng: `ALL 22 TESTS PASSED!`.

### 3) Tái tạo `DoAnPPT.mlapp` hoặc xuất lại ảnh kiểm chứng (tuỳ chọn)
```matlab
run('scripts/build_mlapp.m')            % Biên dịch lại DoAnPPT.mlapp + DoAnPPT_Source.m từ nguồn
run('scripts/capture_report_figures.m') % Chạy lại toàn bộ test case trên App và xuất 23 ảnh PNG + JSON
```

---

## 6. Điểm nhấn kỹ thuật

1. **Tách biệt hoàn toàn giao diện và thuật toán:** Toàn bộ 27 hàm tính toán nằm độc lập trong `functions/`, có thể gọi trực tiếp từ Command Window hoặc gắn vào các kịch bản chấm điểm tự động mà không cần mở giao diện.
2. **An toàn biểu thức đầu vào (`parseFunctionInput.m`):** Lọc ký tự và tên hàm theo danh sách cho phép (whitelist các hàm toán học `sin`, `cos`, `exp`, `log`, `sqrt`, `abs`, `pi`, ...) trước khi tạo function handle; tự động chuyển đổi toán tử mảng (`*`, `/`, `^` sang `.*`, `./`, `.^`) để hỗ trợ vẽ đồ thị mượt mà mà không cần người dùng gõ dấu chấm.
3. **Ổn định hội tụ cho Newton-Raphson (`tieptuyen.m`):** Thay vì chỉ kiểm tra $f(x_0)f''(x_0) > 0$ tại hai đầu mút (dễ phân kỳ hoặc nhảy khỏi đoạn $[a,b]$ khi có điểm cực trị $f'(x)=0$ bên trong như bài $x^2 - \sin(\pi x)$ trên $[-0.5, 0.5]$), thuật toán lấy mẫu kiểm tra điều kiện đơn điệu & lồi theo định lý Fourier trên toàn khoảng và tự động thu hẹp bằng chia đôi khi cần.
4. **Đánh giá công bằng các mô hình hồi quy phi tuyến (`SoSanhHoiQuy.m`):** Mọi mô hình phi tuyến đều tính và báo cáo đồng thời $R^2$ trên không gian dữ liệu gốc $y_i$, $R^2$ trên không gian tuyến tính hóa và $\text{RMSE}$, bảo đảm phép so sánh 5 mô hình không bị sai lệch do biến đổi logarit hay nghịch đảo.
5. **Khóa điều khiển theo ngữ cảnh & chống sai số thao tác:** Tab 4 tự động khóa ô bước $h$ khi dùng dữ liệu rời rạc và khóa bậc sai số khi chọn sai phân trung tâm; Tab 5 khóa $a, b, N$ khi tích phân bảng dữ liệu $(x, y)$ và thông báo rõ điều kiện chẵn / chia hết cho 3 cho Simpson 1/3 và 3/8 thay vì âm thầm thay đổi số đoạn $N$ của người dùng.

---

## 7. Bản quyền & Lưu ý liêm chính học thuật

`Copyright (c) 2026 Hoang Kim Phat Tai, Vo Minh Huy, Le Trung Hung. All Rights Reserved.`

Xem chi tiết tại tệp [LICENSE](LICENSE). Kho mã nguồn này được công khai nhằm phục vụ việc chấm điểm đồ án môn **Thực hành Phương pháp tính** tại Khoa Điện tử – Viễn thông, Trường ĐH Khoa học Tự nhiên – ĐHQG TP.HCM và giới thiệu năng lực cá nhân. Nghiêm cấm sao chép hoặc nộp lại dưới mọi hình thức cho mục đích học thuật khi chưa có sự đồng ý bằng văn bản của các tác giả.
