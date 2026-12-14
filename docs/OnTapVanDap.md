# Tài liệu Ôn tập Vấn đáp — Đồ án Thực hành Phương pháp tính

- **Học phần:** Thực hành Phương pháp tính — Lớp `24DTV_DKD1`
- **Giảng viên hướng dẫn:** Huỳnh Quốc Thịnh
- **Đơn vị:** Khoa Điện tử – Viễn thông, Trường ĐH Khoa học Tự nhiên – ĐHQG TP.HCM
- **Tỷ lệ đóng góp:** Hoàng Kim Phát Tài (`24207039`, **34%**) · Võ Minh Huy (`24207017`, **33%**) · Lê Trung Hưng (`24207053`, **33%**)

> Tài liệu gồm 2 phần: **Phần A** đi sâu toàn bộ kiến trúc mã nguồn, chi tiết toán học và câu hỏi phản biện khó dành cho Nhóm trưởng (Hoàng Kim Phát Tài). **Phần B** tóm gọn thành 1 trang trọng tâm cho 2 thành viên (Võ Minh Huy & Lê Trung Hưng) kèm kịch bản trình bày 3 phút trên lớp.

---

## PHẦN A — CHUYÊN SÂU DÀNH CHO NHÓM TRƯỞNG (HOÀNG KIM PHÁT TÀI)

### 1. Kiến trúc hệ thống & Quy trình xây dựng `DoAnPPT.mlapp`

- **Tách lớp 2 tầng (UI vs Core):**
  - Tầng lõi (`functions/`): 27 file `.m` độc lập chia theo 6 gói (`common`, `nghiem`, `noisuy`, `hoiquy`, `daoham`, `tichphan`). Toàn bộ thuật toán thuần số học, **không cần Symbolic Math Toolbox (`syms`)**, chạy được trên MATLAB bản chuẩn từ R2020b đến R2026b.
  - Tầng giao diện (`DoAnPPT.mlapp` & `DoAnPPT_Source.m`): 6 tab (240 thành phần UI, 24 hàm callback), mở được cả **Design View** lẫn **Code View** trong App Designer. Khi khởi chạy (`startupFcn`), ứng dụng tự động thêm `functions/` vào MATLAB path nên chạy được từ bất kỳ thư mục hiện hành nào.
- **Quy trình kiểm soát phiên bản cho file nhị phân `.mlapp`:**
  - Vì `.mlapp` là tệp nén OPC/ZIP nên Git không thể hiện `diff` trực tiếp. Nhóm dùng quy trình một nguồn chân lý (`scripts/app_ui_spec.m` + `scripts/app_logic_template.m` -> `scripts/build_mlapp.m` qua `MLAPPSerializer`) để xuất song song `DoAnPPT.mlapp` và `DoAnPPT_Source.m` giống nhau từng dòng mã, đồng thời kiểm định qua `MLAPPDeserializer`, `MLAPPReleaseValidator` và `MLAPPTypeValidator` (0 cảnh báo).
- **Kiểm thử tự động (`tests/run_all_tests.m`):** 22 kịch bản kiểm thử bao phủ nghiệm đúng, điều kiện biên, bắt lỗi đầu vào không hợp lệ, so sánh sai số với nghiệm giải tích và nghiệm đa thức chính xác.

### 2. Giải thích kỹ thuật cốt lõi theo từng module

#### A. Bộ phân tích biểu thức an toàn (`functions/common/parseFunctionInput.m`)
- **Tại sao không dùng `eval` trực tiếp hoặc `str2sym`?**
  - `eval` mở lỗ hổng thực thi lệnh hệ thống bất kỳ; `str2sym` đòi hỏi Symbolic Math Toolbox và chậm khi gọi trong vòng lặp.
  - `parseFunctionInput.m` kiểm tra danh sách ký tự & tên định danh cho phép (whitelist: biến `x`, hằng `pi`, `e`, hàm sơ cấp `sin`, `cos`, `tan`, `exp`, `log`, `log10`, `sqrt`, `abs`, ...), chặn từ khóa nguy hiểm, sau đó tự động chuyển `*`, `/`, `^` thành toán tử từng phần tử `.*`, `./`, `.^` trước khi tạo function handle `@(x) ...`.

#### B. Tab 1 — Tìm nghiệm phương trình (`chiadoi`, `lap`, `tieptuyen`, `daycung`)
- **Chia đôi (`chiadoi.m`):** Yêu cầu $f(a)f(b) < 0$. Tốc độ hội tụ tuyến tính (mỗi bước giảm nửa độ dài khoảng, sai số $|x_k - x^*| \le \frac{b-a}{2^k}$), luôn bảo đảm hội tụ nhưng số bước lớn (16 bước cho $x - \sin(x) - 0.25$ trên $[-1, 2]$ với $\varepsilon = 5\times 10^{-5}$).
- **Lặp đơn (`lap.m`):** Giải $x = g(x)$ hội tụ khi $|g'(x)| \le q < 1$ trên $[a, b]$.
  - *Điểm cộng:* Khi người dùng không nhập $g(x)$, hàm tự ước lượng $M = \max_{x \in [a,b]} |f'(x)|$ và tạo phép lặp thư giãn $\varphi(x) = x - \lambda f(x)$ (với dấu $\lambda$ chọn sao cho $\varphi'(x) = 1 - \lambda f'(x) \in (0, 1)$) để đảm bảo co trên khoảng khảo sát.
- **Tiếp tuyến / Newton-Raphson (`tieptuyen.m`):** Công thức $x_{k+1} = x_k - \frac{f(x_k)}{f'(x_k)}$, hội tụ bậc hai (chỉ cần 5 bước, $|f(x)| = 8.02 \times 10^{-14}$ trên $x - \sin x - 0.25$).
  - *Điểm ăn điểm khi thầy hỏi sâu:* Định lý hội tụ **Fourier** đòi hỏi 3 điều kiện trên toàn đoạn $[a, b]$: (1) $f(a)f(b) < 0$, (2) $f'(x)$ không đổi dấu và khác $0$, (3) $f''(x)$ không đổi dấu; sau đó mới chọn điểm đầu $x_0 \in \{a, b\}$ thỏa $f(x_0)f''(x_0) > 0$. Nếu chỉ kiểm tra $f(x_0)f''(x_0) > 0$ tại biên mà bỏ qua điều kiện (2)–(3), bài $f(x) = x^2 - \sin(\pi x)$ trên $[-0.5, 0.5]$ có cực trị bên trong sẽ khiến tiếp tuyến nhảy văng ra ngoài khoảng. Trong `tieptuyen.m`, hàm `isMonotoneConvex` kiểm tra đầy đủ dấu $f', f''$ trên lưới điểm của $[a, b]$; nếu vi phạm hoặc bước Newton nhảy khỏi $[a, b]$, thuật toán tự thu hẹp khoảng bằng chia đôi trước khi tiếp tục Newton. Đạo hàm $f'(x)$ tính bằng sai phân trung tâm độ chính xác $O(h^2)$ (hoặc dùng biểu thức người dùng nhập nếu có).
- **Dây cung (`daycung.m`):** Luôn giữ hai đầu mút trái dấu $f(a_k)f(b_k) < 0$, giao điểm dây cung $c_k = \frac{a_k f(b_k) - b_k f(a_k)}{f(b_k) - f(a_k)}$. An toàn hơn Newton vì không vượt khỏi khoảng phân ly và không cần đạo hàm, nhưng khi hàm cong mạnh một phía có thể rơi vào tình trạng một đầu mút đứng yên (14 bước trên ví dụ chuẩn).

#### C. Tab 2 — Nội suy đa thức (`LagrangePoly`, `NewtonPoly`, `DividedDifference`)
- **Tính duy nhất của đa thức nội suy:** Qua $n+1$ điểm phân biệt $(x_i, y_i)$ chỉ tồn tại **duy nhất** một đa thức bậc tối đa $n$. Vì vậy đa thức khai triển từ Lagrange và từ Newton (tỷ sai phân) phải trùng nhau tuyệt đối về mặt toán học. Trên dữ liệu Lab 5 ($\sin x$, $x^* = 0.14$), ứng dụng kiểm chứng được sai khác giá trị là `0.00e+00` và sai khác lớn nhất giữa các hệ số là `1.72e-14` (ngưỡng làm tròn dấu phẩy động IEEE 754 `double`).
- **Xây dựng hệ số không dùng `syms`:** Dùng phép nhân đa thức bằng tích chập `conv(p, [1, -x(j)])` cho từng cơ sở $L_i(x)$ (Lagrange) và từng tích $\prod_{j=0}^{k-1}(x - x_j)$ (Newton), rồi cộng theo đúng bậc.
- **Lợi thế của Newton so với Lagrange:** Khi thêm một mốc dữ liệu mới $(x_{n+1}, y_{n+1})$, Newton chỉ cần tính thêm 1 đường chéo trong bảng tỷ sai phân và cộng thêm 1 số hạng bậc $n+1$, không phải tính lại toàn bộ như Lagrange.

#### D. Tab 3 — Hồi quy thực nghiệm (`HoiQuy*`, `SoSanhHoiQuy`)
- **Tuyến tính hóa mô hình phi tuyến:**
  - Hàm mũ $y = a x^b \implies \ln y = \ln a + b \ln x$ (điều kiện $x > 0, y > 0$).
  - Mũ cơ số $e$: $y = a e^{bx} \implies \ln y = \ln a + b x$ (điều kiện $y > 0$).
  - Logarit: $y = a + b \ln x$ (tuyến tính trực tiếp theo $u = \ln x$, điều kiện $x > 0$).
  - Bão hòa (tăng trưởng bão hòa): $y = \frac{a x}{b + x} \implies \frac{1}{y} = \frac{1}{a} + \frac{b}{a}\cdot\frac{1}{x}$ (điều kiện $x \neq 0, y \neq 0$).
- **Tại sao tách riêng $R^2$ không gian gốc và $R^2$ tuyến tính hóa?**
  - Khi hồi quy trên $Y = \ln y$ hoặc $Y = 1/y$, phương pháp bình phương tối thiểu cực tiểu hóa sai số trên $Y$, không phải trên $y$ gốc. Nếu lấy $R^2$ của biến đã biến đổi để so sánh giữa mô hình Tuyến tính, Hàm mũ và Bão hòa sẽ **khập khiễng** vì mẫu số $S_t$ nằm trên các thang đo khác nhau.
  - `SoSanhHoiQuy.m` tính lại giá trị dự đoán $\hat{y}_i$ trên không gian gốc, từ đó tính $R^2_{\text{gốc}} = 1 - \frac{\sum (y_i - \hat{y}_i)^2}{\sum (y_i - \bar{y})^2}$ và $\text{RMSE} = \sqrt{\frac{1}{n}\sum (y_i - \hat{y}_i)^2}$ để xếp hạng công bằng cả 5 mô hình (ví dụ Lab 6 Bài 2: Hàm mũ đứng #1 với $R^2_{\text{gốc}} = 0.99566$, RMSE $= 0.18252$).

#### E. Tab 4 — Đạo hàm số (`DaoHamHamSo`, `DaoHamDuLieu`, `DaoHamNoiSuyLagrange`)
- **Hệ công thức sai phân hữu hạn:**
  - Tiến $O(h)$: $\frac{f(x_0+h)-f(x_0)}{h}$ · Tiến $O(h^2)$: $\frac{-f(x_0+2h)+4f(x_0+h)-3f(x_0)}{2h}$.
  - Lùi $O(h)$: $\frac{f(x_0)-f(x_0-h)}{h}$ · Lùi $O(h^2)$: $\frac{3f(x_0)-4f(x_0-h)+f(x_0-2h)}{2h}$.
  - Trung tâm $O(h^2)$: $\frac{f(x_0+h)-f(x_0-h)}{2h}$ (chỉ có bậc $O(h^2)$ nên UI tự khóa dropdown bậc sai số).
- **Lý do khóa ô $h$ ở chế độ dữ liệu $(x, y)$:** Với bảng số liệu rời rạc, bước $h = x_{i+1} - x_i$ đã cố định bởi mảng $x$, không thể tự ý nhập $h$ khác. Ứng dụng tự tính, kiểm tra lưới đều, hiển thị giá trị $h$ thực và khóa ô chỉnh sửa.
- **Điểm cộng Đạo hàm nội suy Lagrange (`DaoHamNoiSuyLagrange.m`):** Khắc phục 2 giới hạn của sai phân truyền thống là đòi hỏi lưới đều và $x_0$ phải trùng một mốc dữ liệu. Thuật toán lập đa thức nội suy $P(x)$ bằng `LagrangePoly`, lấy đạo hàm giải tích của vector hệ số bằng `polyder(coeffs)` và tính `polyval(dcoeffs, x0)` — đạt giá trị chính xác tuyệt đối `8.1025` tại $x_0 = 0.85$ (ngoài nút lưới không đều) cho hàm bậc 3.

#### F. Tab 5 — Tích phân số (`TichPhanHinhThang*`, `TichPhanSimpson*`)
- **Sai số lý thuyết & điều kiện chia đoạn:**
  - Hình thang: sai số $O(h^2)$, dùng được cho mọi $N \ge 1$ và cả bảng dữ liệu $(x, y)$ không đều (`TichPhanHinhThangXY.m`, UI tự khóa các ô $a, b, N$).
  - Simpson 1/3: khớp parabol bậc 2 từng cặp đoạn, sai số $O(h^4)$, bắt buộc **$N$ chẵn** ($N \ge 2$).
  - Simpson 3/8: khớp đa thức bậc 3 từng bộ 3 đoạn, sai số $O(h^4)$, bắt buộc **$N$ chia hết cho 3** ($N \ge 3$).
  - *Nguyên tắc thiết kế:* Không âm thầm sửa $N$ của người dùng khi vi phạm điều kiện chia hết, mà báo rõ lỗi / trạng thái `Không áp dụng` để đúng bản chất toán học.
- **Điểm cộng Simpson hỗn hợp (`TichPhanSimpsonHonHop.m`):** Với $N \ge 3$ bất kỳ: nếu $N$ chẵn dùng Simpson 1/3; nếu $N$ chia hết cho 3 dùng Simpson 3/8; nếu $N$ lẻ và không chia hết cho 3 (như $N = 7$), tách $N - 3$ đoạn đầu (luôn là số chẵn) tính bằng Simpson 1/3 và 3 đoạn cuối tính bằng Simpson 3/8. Nhờ cả hai phần đều bậc chính xác 3 (sai số $O(h^4)$), kết quả trên đa thức bậc 3 $4x^3 - 2x^2 + 3x + 1$ với $N = 7$ đạt sai số `3.55e-15` (chính xác máy).

---

### 3. Bộ 10 câu hỏi phản biện "khó" thường gặp & Hướng trả lời

| # | Câu hỏi giảng viên có thể đặt | Trả lời ngắn gọn, trúng trọng tâm |
| :---: | :--- | :--- |
| 1 | **Tại sao chọn $h$ càng nhỏ (vd $10^{-10}$) thì đạo hàm số càng sai?** | Do đánh đổi giữa **sai số cắt cụt** $O(h^p)$ và **sai số làm tròn / triệt tiêu số học** (*catastrophic cancellation*) khi trừ hai số gần bằng nhau $f(x_0+h) - f(x_0)$ rồi chia cho $h$ rất nhỏ. Bước tối ưu cho sai phân bậc 1 khoảng $h \approx \sqrt{\varepsilon_{\text{mach}}} \approx 10^{-8}$, sai phân trung tâm khoảng $\varepsilon_{\text{mach}}^{1/3} \approx 6\times 10^{-6}$. |
| 2 | **Nội suy đa thức bậc càng cao (vd 20 điểm) có luôn chính xác hơn không?** | Không. Với lưới cách đều và bậc cao sẽ xảy ra **hiện tượng Runge**: đa thức dao động dữ dội ở hai đầu khoảng (điển hình $f(x) = \frac{1}{1+25x^2}$). Cách khắc phục là dùng nút Chebyshev hoặc nội suy từng đoạn (Cubic Spline). |
| 3 | **Tại sao Newton trong app của nhóm không bị văng ra ngoài ở bài $x^2 - \sin(\pi x)$ trên $[-0.5, 0.5]$?** | Vì `tieptuyen.m` kiểm tra đầy đủ dấu $f'(x)$ và $f''(x)$ trên toàn đoạn theo định lý Fourier chứ không chỉ kiểm tra tại hai đầu mút; khi phát hiện $f'$ đổi dấu (có điểm cực trị), hàm thu hẹp khoảng phân ly bằng chia đôi trước khi chạy Newton. |
| 4 | **Nếu người dùng nhập $f(x)$ không có nghiệm hoặc không đổi dấu trên $[a, b]$ thì sao?** | `chiadoi.m` và `daycung.m` kiểm tra $f(a)f(b) < 0$ ngay đầu vào (nếu $f(a)=0$ hoặc $f(b)=0$ trả về nghiệm biên ngay; nếu $f(a)f(b) > 0$ báo lỗi rõ ràng trên UI, không chạy vô hạn). |
| 5 | **Khác biệt bản chất giữa Nội suy (Tab 2) và Hồi quy (Tab 3) là gì?** | Nội suy bắt buộc đường cong đi qua **chính xác 100%** mọi điểm dữ liệu (dùng cho bảng số liệu chính xác, không nhiễu). Hồi quy tìm đường cong khớp **xu hướng tổng thể** bằng tối thiểu hóa tổng bình phương sai số SSE (dùng cho dữ liệu đo đạc thực nghiệm có nhiễu). |
| 6 | **Vì sao ở Tab 3, $R^2$ tuyến tính hóa và $R^2$ gốc của mô hình Hàm mũ lại hơi khác nhau (`0.99514` vs `0.99566`)?** | Vì $R^2$ tuyến tính hóa đo độ khớp trên trục $\ln y$, còn $R^2$ gốc đo độ khớp trên trục $y$ thực sau khi lấy hàm ngược $y = a x^b$. Khi so sánh nhiều mô hình khác nhau, phải dùng $R^2$ gốc (và RMSE) trên cùng đại lượng $y$. |
| 7 | **Nếu dữ liệu hồi quy có $x \le 0$ hoặc $y \le 0$ khi chạy hàm mũ / logarit thì app xử lý ra sao?** | Mỗi hàm hồi quy phi tuyến kiểm tra miền xác định trước khi lấy $\ln$ hoặc nghịch đảo $1/x, 1/y$. Trong `SoSanhHoiQuy`, mô hình không hợp lệ được đánh dấu `Không áp dụng` kèm lý do, các mô hình hợp lệ còn lại vẫn tính và xếp hạng bình thường. |
| 8 | **Trong `DoAnPPT.mlapp`, tại sao nhóm không dùng `syms` để lấy đạo hàm cho Newton hoặc xuất đa thức nội suy?** | Để ứng dụng chạy độc lập hoàn toàn trên bản MATLAB cơ bản (không đòi hỏi Symbolic Math Toolbox), tăng tốc độ thực thi hàng chục lần và rèn đúng tư duy tính toán số (`conv`, `polyder`, sai phân trung tâm). |
| 9 | **Simpson 1/3 có sai số $O(h^4)$ và Simpson 3/8 cũng $O(h^4)$, vậy tại sao cùng $N=12$ kết quả trên $x^3\sin x$ hơi khác nhau?** | Cả hai cùng bậc 4 nhưng hằng số sai số khác nhau: Simpson 1/3 có hệ số $-\frac{b-a}{180}h^4 f^{(4)}(\xi)$, còn Simpson 3/8 có $-\frac{b-a}{80}h^4 f^{(4)}(\xi)$ (hệ số lớn hơn khoảng $2.25$ lần nên với cùng $N=12$, Simpson 1/3 thường chính xác hơn một chút: sai số `0.00102%` so với `0.00231%`). |
| 10 | **App có mở được trên Design View để sửa giao diện hay chỉ viết code tay?** | Mở trọn vẹn cả **Design View** và **Code View** vì đóng gói đúng chuẩn `MLAPPSerializer` với đầy đủ `DesignTimeProperties` cho 240 thành phần và 24 callbacks, đã kiểm định 0 cảnh báo trên `MLAPPDeserializer`. |

---

## PHẦN B — BẢN TÓM TẮT 1 TRANG DÀNH CHO THÀNH VIÊN (HUY & HƯNG)

### B1. Võ Minh Huy (`24207017` — 33%) · Phụ trách Tab 2 (Nội suy) & Tab 3 (Hồi quy)

**5 ý cốt lõi cần nhớ:**
1. **Tab 2 — Nội suy:** Đường cong đi qua **đúng tất cả các điểm** $(x_i, y_i)$. Nhóm cài cả 2 phương pháp **Lagrange** và **Newton (tỷ sai phân)** bằng vector hệ số thuần số học (`conv`), không cần `syms`.
2. **Kiểm chứng duy nhất:** Hai đa thức Lagrange và Newton cho cùng một bộ điểm luôn trùng nhau — trên ví dụ Lab 5 ($\sin x$, $x^* = 0.14$), cả hai đều ra `0.13954336`, sai lệch hệ số chỉ `1.72e-14`.
3. **Tab 3 — Hồi quy:** Tìm hàm khớp xu hướng dữ liệu có nhiễu theo bình phương tối thiểu (cực tiểu hóa $\sum(y_i - \hat{y}_i)^2$). Gồm 3 mô hình bắt buộc (**Tuyến tính**, **Hàm mũ $ax^b$**, **Mũ $e$ $ae^{bx}$**) và 2 mô hình điểm cộng (**Logarit**, **Bão hòa**).
4. **Tuyến tính hóa:** Lấy $\ln$ hai vế để đưa Hàm mũ và Mũ $e$ về đường thẳng $Y = A + BX$, giải hồi quy tuyến tính rồi đổi ngược $a = e^A$.
5. **Điểm cộng so sánh 5 mô hình:** Tính lại **$R^2$ trên không gian gốc** và **RMSE** để xếp hạng công bằng. Ví dụ Lab 6 Bài 2: mô hình Hàm mũ $y = 21.146 x^{-0.54029}$ đạt hạng #1 ($R^2 = 0.99566$, $\hat{y}(9) = 6.451453$).

**4 câu hỏi nhanh có thể bị hỏi:**
- *Hỏi:* Khi nào dùng Newton thay vì Lagrange? -> *Đáp:* Khi cần thêm điểm dữ liệu mới, Newton chỉ tính thêm 1 đường chéo tỷ sai phân mà không phải tính lại từ đầu.
- *Hỏi:* Nội suy khác hồi quy ở điểm nào? -> *Đáp:* Nội suy đi qua chính xác mọi điểm dữ liệu; hồi quy đi gần xu hướng chung để lọc nhiễu đo đạc.
- *Hỏi:* Hệ số $R^2$ càng gần bao nhiêu thì càng tốt? -> *Đáp:* Càng gần `1` càng tốt (nghĩa là mô hình giải thích được gần hết phương sai của dữ liệu $y$).
- *Hỏi:* Tại sao hồi quy hàm mũ yêu cầu $x > 0, y > 0$? -> *Đáp:* Vì bước tuyến tính hóa cần tính $\ln(x)$ và $\ln(y)$, chỉ xác định khi dương.

---

### B2. Lê Trung Hưng (`24207053` — 33%) · Phụ trách Tab 4 (Đạo hàm) & Tab 5 (Tích phân)

**5 ý cốt lõi cần nhớ:**
1. **Tab 4 — Đạo hàm:** Hỗ trợ 2 chế độ **Hàm số $f(x)$** và **Dữ liệu $(x, y)$** với sai phân **Tiến**, **Lùi** ($O(h)$ & $O(h^2)$) và **Trung tâm** ($O(h^2)$). Ví dụ $e^x$ tại $x_0 = 1, h = 0.05$ (đúng `2.71828183`): Tiến $O(h)$ sai `2.54%`, Trung tâm $O(h^2)$ chỉ sai `0.042%`.
2. **Khóa ô nhập thông minh Tab 4:** Khi chọn chế độ dữ liệu $(x, y)$, app tự tính bước lưới $h$ từ mảng $x$ và **khóa ô $h$**; khi chọn sai phân Trung tâm, app **khóa dropdown bậc sai số** về $O(h^2)$.
3. **Điểm cộng Tab 4:** **Đạo hàm nội suy Lagrange** lập đa thức qua lưới điểm **bất kỳ (kể cả không đều)** rồi lấy đạo hàm `polyder`, tính được tại $x_0$ không trùng mốc lưới (ví dụ $x_0 = 0.85$ ra đúng `8.1025`).
4. **Tab 5 — Tích phân:** Hỗ trợ **Dữ liệu $(x, y)$** (Hình thang, tự **khóa $a, b, N$**) và **Hàm số $f(x)$** (**Hình thang**, **Simpson 1/3** yêu cầu $N$ chẵn, **Simpson 3/8** yêu cầu $N \bmod 3 = 0$). Ví dụ $\int_0^1 x^3\sin x\,dx$ với $N=12$: Hình thang sai `1.00%`, Simpson 1/3 chỉ sai `0.001%`.
5. **Điểm cộng Tab 5:** **Simpson hỗn hợp** tính được cho mọi $N \ge 3$ kể cả $N$ lẻ (tách $N-3$ đoạn đầu dùng Simpson 1/3 + 3 đoạn cuối dùng Simpson 3/8). Với $N = 7$ trên $4x^3 - 2x^2 + 3x + 1$, kết quả đúng tuyệt đối `18.66666667`.

**4 câu hỏi nhanh có thể bị hỏi:**
- *Hỏi:* Tại sao Tab 4 khóa ô $h$ khi nhập bảng $(x, y)$? -> *Đáp:* Vì khoảng cách lưới $h$ đã cố định bởi mảng $x$ người dùng nhập, cho sửa sẽ gây mâu thuẫn dữ liệu.
- *Hỏi:* Sai phân Trung tâm có ưu điểm gì so với Tiến/Lùi $O(h)$? -> *Đáp:* Đều chỉ dùng 2 điểm lân cận nhưng Trung tâm đạt độ chính xác bậc 2 $O(h^2)$ do triệt tiêu số hạng bậc hai trong khai triển Taylor.
- *Hỏi:* Nếu nhập $N = 7$ rồi chọn Simpson 1/3 thì app xử lý sao? -> *Đáp:* App giữ đúng nguyên tắc toán học, báo yêu cầu $N$ phải chẵn (và gợi ý dùng **Simpson hỗn hợp** cho $N$ lẻ).
- *Hỏi:* Tại sao Tab 5 khóa $a, b, N$ ở chế độ dữ liệu $(x, y)$? -> *Đáp:* Vì cận tích phân $[a, b]$ là $[x_1, x_{\text{cuối}}]$ và số đoạn là $N = \text{length}(x) - 1$, lấy trực tiếp từ bảng dữ liệu.

---

### B3. Kịch bản Demo 3 phút trên lớp

1. **Phút 0:00 – 1:00 (Tài):** Mở `DoAnPPT.mlapp`, giới thiệu cấu trúc 6 tab & Tab 6 (phân công nhóm + repo GitHub). Demo **Tab 1**: bấm **So sánh 4 phương pháp** trên $x - \sin x - 0.25$ (chỉ rõ Newton 5 bước vs Chia đôi 16 bước), sau đó chạy bài Fourier $x^2 - \sin(\pi x)$.
2. **Phút 1:00 – 2:00 (Huy):** Demo **Tab 2**: bấm **So sánh Lagrange vs Newton** trên dữ liệu $\sin x$ (chỉ rõ sai khác `0.00e+00`). Chuyển **Tab 3**: bấm **So sánh 5 mô hình** trên Lab 6 Bài 2 (Hàm mũ đứng #1 với $R^2_{\text{gốc}} = 0.99566$).
3. **Phút 2:00 – 3:00 (Hưng):** Demo **Tab 4**: chuyển qua lại chế độ Hàm số / Dữ liệu để thấy **khóa ô $h$**, sau đó bật **Đạo hàm nội suy Lagrange** trên lưới không đều. Chuyển **Tab 5**: bấm **So sánh 3 phương pháp** ($N=12$) và demo **Simpson hỗn hợp** với $N = 7$ lẻ. Chốt bằng chạy nhanh `tests/run_all_tests.m` (`22/22 PASS`).
