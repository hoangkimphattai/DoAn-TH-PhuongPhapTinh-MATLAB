# Tài liệu ôn tập vấn đáp: Đồ án Thực hành Phương pháp tính

- Học phần: Thực hành Phương pháp tính, lớp `24DTV_DKD1`
- Giảng viên hướng dẫn: Huỳnh Quốc Thịnh
- Đơn vị: Khoa Điện tử - Viễn thông, Trường ĐH Khoa học Tự nhiên - ĐHQG TP.HCM
- Phân công và tỷ lệ đóng góp: Hoàng Kim Phát Tài (`24207039`, 34%), Võ Minh Huy (`24207017`, 33%), Lê Trung Hưng (`24207053`, 33%)

Tài liệu chia làm 2 phần. Phần A trình bày sâu kiến trúc mã nguồn, cơ sở toán học và 10 câu hỏi phản biện khó dành cho nhóm trưởng Hoàng Kim Phát Tài. Phần B cô đọng thành 1 trang ý chính cho hai thành viên Võ Minh Huy và Lê Trung Hưng kèm kịch bản demo 3 phút trên lớp.

## Phần A: Chuyên sâu dành cho nhóm trưởng (Hoàng Kim Phát Tài)

### 1. Kiến trúc hệ thống và quy trình đóng gói `DoAnPPT.mlapp`

Ứng dụng tách rõ 2 tầng: tầng lõi tính toán (`functions/`) và tầng giao diện (`DoAnPPT.mlapp`). Tầng lõi gồm 27 tệp `.m` độc lập chia theo 6 thư mục (`common`, `nghiem`, `noisuy`, `hoiquy`, `daoham`, `tichphan`), chạy thuần số học không cần Symbolic Math Toolbox (`syms`), tương thích MATLAB từ R2020b đến R2026b. Tầng giao diện có 6 tab với 240 thành phần UI và 24 hàm callback, mở bình thường ở cả Design View lẫn Code View trong App Designer. Khi khởi chạy (`startupFcn`), ứng dụng tự thêm thư mục `functions/` vào MATLAB path để chạy được từ mọi thư mục làm việc.

Vì `.mlapp` là tệp nén nhị phân OPC/ZIP nên Git không hiện trực tiếp phần thay đổi dòng mã. Nhóm quản lý nguồn giao diện tại `scripts/app_ui_spec.m` và `scripts/app_logic_template.m`, sau đó chạy `scripts/build_mlapp.m` (dùng `MLAPPSerializer`) để xuất song song `DoAnPPT.mlapp` và bản đối chiếu `DoAnPPT_Source.m` giống nhau từng dòng. Sau khi đóng gói, tệp `.mlapp` đi qua kiểm định `MLAPPDeserializer`, `MLAPPReleaseValidator` và `MLAPPTypeValidator` với 0 cảnh báo.

Phần lõi được kiểm chứng tự động qua `tests/run_all_tests.m` gồm 22 kịch bản: nghiệm đúng, trường hợp biên, bắt lỗi đầu vào và đối chiếu với giá trị giải tích hoặc đa thức chính xác.

### 2. Giải thích kỹ thuật theo từng module

#### A. Bộ phân tích biểu thức (`functions/common/parseFunctionInput.m`)

Gọi `eval` trực tiếp mở rủi ro chạy lệnh hệ thống bất kỳ, còn `str2sym` bắt buộc có Symbolic Math Toolbox và chậm khi lặp nhiều lần. Hàm `parseFunctionInput.m` kiểm tra chuỗi nhập theo danh sách ký tự và tên hàm cho phép (biến `x`, hằng `pi`, `e` và các hàm sơ cấp như `sin`, `cos`, `tan`, `exp`, `log`, `log10`, `sqrt`, `abs`), chặn từ khóa lạ rồi tự chuyển `*`, `/`, `^` sang `.*`, `./`, `.^` trước khi tạo `function handle` `@(x) ...`.

#### B. Tab 1: Tìm nghiệm phương trình (`chiadoi`, `lap`, `tieptuyen`, `daycung`)

Phương pháp Chia đôi (`chiadoi.m`) yêu cầu $f(a)f(b) < 0$. Mỗi bước lặp giảm nửa độ dài khoảng, sai số thỏa $|x_k - x^*| \le \frac{b-a}{2^k}$. Thuật toán luôn hội tụ nhưng cần nhiều bước (16 bước cho $x - \sin(x) - 0.25$ trên $[-1, 2]$ với $\varepsilon = 5\times 10^{-5}$).

Phương pháp Lặp đơn (`lap.m`) giải dạng $x = g(x)$ và hội tụ khi $|g'(x)| \le q < 1$ trên $[a, b]$. Khi người dùng bỏ trống ô $g(x)$, hàm tự ước lượng $M = \max_{x \in [a,b]} |f'(x)|$ rồi lập phép lặp thư giãn $\varphi(x) = x - \lambda f(x)$ sao cho $\varphi'(x) = 1 - \lambda f'(x) \in (0, 1)$ để giữ tính co trên đoạn khảo sát.

Phương pháp Tiếp tuyến (`tieptuyen.m`) lặp theo $x_{k+1} = x_k - \frac{f(x_k)}{f'(x_k)}$, tốc độ hội tụ bậc hai (chỉ tốn 5 bước với $|f(x)| = 8.02 \times 10^{-14}$ trên $x - \sin x - 0.25$). Điểm cần lưu ý khi trả lời giảng viên là định lý Fourier đòi hỏi đủ 3 điều kiện trên toàn đoạn $[a, b]$: $f(a)f(b) < 0$, $f'(x)$ không đổi dấu và khác 0, $f''(x)$ không đổi dấu, sau đó mới chọn $x_0 \in \{a, b\}$ thỏa $f(x_0)f''(x_0) > 0$. Nếu chỉ kiểm tra $f(x_0)f''(x_0) > 0$ ở hai đầu mút, bài $f(x) = x^2 - \sin(\pi x)$ trên $[-0.5, 0.5]$ có cực trị bên trong sẽ làm bước tiếp tuyến văng ra ngoài khoảng. Trong `tieptuyen.m`, hàm `isMonotoneConvex` kiểm tra dấu $f'$ và $f''$ trên lưới điểm của $[a, b]$; khi điều kiện không đạt hoặc $x_{k+1}$ vượt khỏi $[a, b]$, thuật toán thu hẹp khoảng bằng chia đôi trước khi lặp Newton tiếp. Đạo hàm $f'(x)$ tính bằng sai phân trung tâm $O(h^2)$ nếu người dùng không nhập biểu thức đạo hàm.

Phương pháp Dây cung (`daycung.m`) luôn giữ hai đầu mút trái dấu $f(a_k)f(b_k) < 0$, tính giao điểm $c_k = \frac{a_k f(b_k) - b_k f(a_k)}{f(b_k) - f(a_k)}$. Cách này không cần đạo hàm và không nhảy khỏi đoạn phân ly, nhưng nếu đồ thị cong một phía mạnh thì một đầu mút dễ đứng yên (14 bước trên ví dụ chuẩn).

#### C. Tab 2: Nội suy đa thức (`LagrangePoly`, `NewtonPoly`, `DividedDifference`)

Qua $n+1$ điểm có hoành độ phân biệt $(x_i, y_i)$, chỉ tồn tại duy nhất một đa thức bậc tối đa $n$. Vì vậy đa thức khai triển theo Lagrange và theo Newton phải trùng nhau về mặt toán học. Trên dữ liệu Lab 5 ($\sin x$, $x^* = 0.14$), cả hai đều ra `0.13954336`, sai lệch giá trị bằng `0.00e+00`, còn sai lệch lớn nhất giữa các hệ số là `1.72e-14` (ngưỡng làm tròn IEEE 754 `double`).

Để tính hệ số đa thức mà không dùng `syms`, nhóm nhân đa thức bằng phép tích chập `conv(p, [1, -x(j)])` cho từng đa thức cơ sở $L_i(x)$ (Lagrange) và từng tích $\prod_{j=0}^{k-1}(x - x_j)$ (Newton), rồi cộng theo đúng bậc. Ưu thế chính của Newton so với Lagrange xuất hiện khi bổ sung thêm một điểm mới $(x_{n+1}, y_{n+1})$: Newton chỉ cần tính thêm một đường chéo trong bảng tỷ sai phân và cộng thêm một số hạng bậc $n+1$, thay vì tính lại toàn bộ từ đầu.

#### D. Tab 3: Hồi quy thực nghiệm (`HoiQuy*`, `SoSanhHoiQuy`)

Các mô hình phi tuyến được đưa về dạng tuyến tính trước khi giải bình phương tối thiểu:
- Hàm mũ $y = a x^b \implies \ln y = \ln a + b \ln x$ (yêu cầu $x > 0, y > 0$).
- Mũ cơ số $e$: $y = a e^{bx} \implies \ln y = \ln a + b x$ (yêu cầu $y > 0$).
- Logarit: $y = a + b \ln x$ (tuyến tính theo $u = \ln x$, yêu cầu $x > 0$).
- Bão hòa: $y = \frac{a x}{b + x} \implies \frac{1}{y} = \frac{1}{a} + \frac{b}{a}\cdot\frac{1}{x}$ (yêu cầu $x \neq 0, y \neq 0$).

Khi hồi quy trên biến đã biến đổi $Y = \ln y$ hoặc $Y = 1/y$, thuật toán cực tiểu hóa sai số trên $Y$ chứ không phải trên $y$ gốc. Nếu đem $R^2$ tuyến tính hóa đi so sánh giữa các mô hình khác nhau sẽ sai lệch vì mẫu số $S_t$ nằm trên các thang đo khác nhau. Do đó `SoSanhHoiQuy.m` tính lại giá trị dự đoán $\hat{y}_i$ trên không gian gốc để lấy $R^2_{\text{gốc}} = 1 - \frac{\sum (y_i - \hat{y}_i)^2}{\sum (y_i - \bar{y})^2}$ và $\text{RMSE} = \sqrt{\frac{1}{n}\sum (y_i - \hat{y}_i)^2}$, rồi xếp hạng cả 5 mô hình. Trên bài Lab 6 Bài 2, mô hình Hàm mũ đứng thứ nhất với $R^2_{\text{gốc}} = 0.99566$ và RMSE $= 0.18252$.

#### E. Tab 4: Đạo hàm số (`DaoHamHamSo`, `DaoHamDuLieu`, `DaoHamNoiSuyLagrange`)

Ứng dụng cài 5 công thức sai phân hữu hạn:
- Tiến $O(h)$: $\frac{f(x_0+h)-f(x_0)}{h}$; Tiến $O(h^2)$: $\frac{-f(x_0+2h)+4f(x_0+h)-3f(x_0)}{2h}$.
- Lùi $O(h)$: $\frac{f(x_0)-f(x_0-h)}{h}$; Lùi $O(h^2)$: $\frac{3f(x_0)-4f(x_0-h)+f(x_0-2h)}{2h}$.
- Trung tâm $O(h^2)$: $\frac{f(x_0+h)-f(x_0-h)}{2h}$ (chỉ có một bậc nên giao diện khóa dropdown bậc sai số).

Ở chế độ dữ liệu $(x, y)$, bước lưới $h = x_{i+1} - x_i$ đã cố định theo mảng $x$ người dùng nhập. Ứng dụng kiểm tra lưới đều, tự điền giá trị $h$ thực và khóa ô chỉnh sửa để tránh nhập mâu thuẫn. Phần điểm cộng `DaoHamNoiSuyLagrange.m` xử lý trường hợp lưới không đều và $x_0$ nằm ngoài các nút dữ liệu bằng cách dựng đa thức nội suy $P(x)$ từ `LagrangePoly`, lấy đạo hàm giải tích qua `polyder(coeffs)` và tính `polyval(dcoeffs, x0)`. Trên bài kiểm thử đa thức bậc 3 tại $x_0 = 0.85$ (ngoài nút lưới không đều), hàm cho giá trị chính xác `8.1025`.

#### F. Tab 5: Tích phân số (`TichPhanHinhThang*`, `TichPhanSimpson*`)

Phương pháp Hình thang có sai số $O(h^2)$, dùng cho mọi $N \ge 1$ và cả bảng dữ liệu $(x, y)$ không đều (`TichPhanHinhThangXY.m`, giao diện tự khóa các ô $a, b, N$). Simpson 1/3 khớp parabol từng cặp đoạn, sai số $O(h^4)$, bắt buộc $N$ chẵn ($N \ge 2$). Simpson 3/8 khớp đa thức bậc 3 từng bộ 3 đoạn, sai số $O(h^4)$, bắt buộc $N$ chia hết cho 3 ($N \ge 3$). Khi người dùng nhập $N$ vi phạm điều kiện chia hết, chương trình báo lỗi hoặc ghi `Không áp dụng` thay vì tự đổi $N$.

Phần điểm cộng `TichPhanSimpsonHonHop.m` tính cho mọi $N \ge 3$: dùng Simpson 1/3 nếu $N$ chẵn, dùng Simpson 3/8 nếu $N$ chia hết cho 3; còn khi $N$ lẻ và không chia hết cho 3 (ví dụ $N = 7$), hàm tách $N - 3$ đoạn đầu (luôn chẵn) tính bằng Simpson 1/3 và 3 đoạn cuối tính bằng Simpson 3/8. Vì cả hai đoạn đều chính xác với đa thức bậc 3 (sai số $O(h^4)$), tích phân hàm $4x^3 - 2x^2 + 3x + 1$ với $N = 7$ đạt sai số `3.55e-15`.

### 3. Mười câu hỏi phản biện khó và hướng trả lời

| # | Câu hỏi giảng viên có thể đặt | Hướng trả lời ngắn gọn |
| :---: | :--- | :--- |
| 1 | Tại sao chọn $h$ quá nhỏ (ví dụ $10^{-10}$) thì đạo hàm số lại sai lớn hơn? | Do đánh đổi giữa sai số cắt cụt $O(h^p)$ và sai số triệt tiêu số học (catastrophic cancellation) khi trừ hai số gần nhau $f(x_0+h) - f(x_0)$ rồi chia cho $h$ rất nhỏ. Bước tối ưu cho sai phân bậc 1 quanh $h \approx \sqrt{\varepsilon_{\text{mach}}} \approx 10^{-8}$, còn sai phân trung tâm quanh $\varepsilon_{\text{mach}}^{1/3} \approx 6\times 10^{-6}$. |
| 2 | Nội suy đa thức bậc càng cao (ví dụ 20 điểm) có luôn chính xác hơn không? | Không. Với lưới đều và bậc cao sẽ xuất hiện hiện tượng Runge, đa thức dao động mạnh ở hai đầu khoảng (điển hình $f(x) = \frac{1}{1+25x^2}$). Cách xử lý là dùng nút Chebyshev hoặc nội suy từng đoạn (Cubic Spline). |
| 3 | Tại sao Newton trong ứng dụng không văng ra ngoài ở bài $x^2 - \sin(\pi x)$ trên $[-0.5, 0.5]$? | `tieptuyen.m` kiểm tra dấu $f'(x)$ và $f''(x)$ trên toàn đoạn theo định lý Fourier chứ không chỉ ở biên. Khi thấy $f'$ đổi dấu (có cực trị), hàm thu hẹp khoảng phân ly bằng chia đôi rồi mới lặp Newton. |
| 4 | Nếu người dùng nhập $f(x)$ không đổi dấu trên $[a, b]$ thì chương trình làm gì? | `chiadoi.m` và `daycung.m` kiểm tra $f(a)f(b) < 0$ ngay đầu hàm. Nếu $f(a)=0$ hoặc $f(b)=0$ thì trả về nghiệm biên ngay; nếu $f(a)f(b) > 0$ thì báo lỗi rõ trên giao diện, không lặp vô hạn. |
| 5 | Nội suy (Tab 2) và Hồi quy (Tab 3) khác nhau bản chất ở đâu? | Nội suy buộc đường cong đi qua chính xác mọi điểm dữ liệu (dùng cho bảng số liệu sạch, không nhiễu). Hồi quy tìm đường cong theo xu hướng chung bằng cực tiểu hóa tổng bình phương sai số SSE (dùng cho dữ liệu đo đạc có nhiễu). |
| 6 | Vì sao ở Tab 3, $R^2$ tuyến tính hóa (`0.99514`) và $R^2$ gốc (`0.99566`) của mô hình Hàm mũ lại khác nhau? | $R^2$ tuyến tính hóa đo độ khớp trên trục $\ln y$, còn $R^2$ gốc đo độ khớp trên giá trị $y$ thực sau khi biến đổi ngược $y = a x^b$. Khi so sánh nhiều mô hình với nhau phải dùng $R^2$ gốc và RMSE trên cùng đại lượng $y$. |
| 7 | Nếu dữ liệu hồi quy có $x \le 0$ hoặc $y \le 0$ khi chạy hàm mũ hoặc logarit thì sao? | Từng hàm phi tuyến tự kiểm tra miền xác định trước khi lấy $\ln$ hoặc nghịch đảo $1/x, 1/y$. Trong `SoSanhHoiQuy`, mô hình vi phạm ghi trạng thái `Không áp dụng` kèm lý do, các mô hình hợp lệ khác vẫn tính và xếp hạng bình thường. |
| 8 | Tại sao nhóm không dùng `syms` cho đạo hàm Newton hay biểu thức đa thức nội suy? | Để ứng dụng chạy độc lập trên bản MATLAB chuẩn không cần Symbolic Math Toolbox, chạy nhanh hơn nhiều trong vòng lặp và đúng tinh thần tính toán số (`conv`, `polyder`, sai phân trung tâm). |
| 9 | Simpson 1/3 và Simpson 3/8 đều có bậc sai số $O(h^4)$, sao cùng $N=12$ kết quả trên $x^3\sin x$ lại chênh nhau? | Hai công thức khác hằng số sai số: Simpson 1/3 có hệ số $-\frac{b-a}{180}h^4 f^{(4)}(\xi)$, còn Simpson 3/8 có $-\frac{b-a}{80}h^4 f^{(4)}(\xi)$ (lớn hơn khoảng 2,25 lần). Vì vậy cùng $N=12$, Simpson 1/3 cho sai số `0.00102%`, nhỏ hơn `0.00231%` của Simpson 3/8. |
| 10 | Tệp `DoAnPPT.mlapp` có mở sửa được trong Design View không? | Có. Tệp đóng gói bằng `MLAPPSerializer` đầy đủ `DesignTimeProperties` cho 240 thành phần và 24 callbacks, đã kiểm định 0 cảnh báo trên `MLAPPDeserializer`, mở được cả Design View lẫn Code View. |

## Phần B: Bản tóm tắt 1 trang cho hai thành viên (Huy và Hưng)

### B1. Võ Minh Huy (`24207017`, 33%): Tab 2 (Nội suy) và Tab 3 (Hồi quy)

Năm ý cần nắm vững:
1. Ở Tab 2 (Nội suy), đường cong đi qua đúng mọi điểm $(x_i, y_i)$. Nhóm cài cả Lagrange và Newton (tỷ sai phân) bằng vector hệ số thuần số học (`conv`), không cần `syms`.
2. Hai đa thức Lagrange và Newton dựng từ cùng bộ điểm luôn trùng nhau. Trên bài Lab 5 ($\sin x$, $x^* = 0.14$), cả hai đều ra `0.13954336` và sai lệch hệ số chỉ `1.72e-14`.
3. Ở Tab 3 (Hồi quy), mục tiêu là tìm đường cong khớp xu hướng dữ liệu có nhiễu theo bình phương tối thiểu $\min \sum(y_i - \hat{y}_i)^2$. App có 3 mô hình bắt buộc (Tuyến tính, Hàm mũ $ax^b$, Mũ $e$ $ae^{bx}$) và 2 mô hình điểm cộng (Logarit, Bão hòa).
4. Với Hàm mũ và Mũ $e$, thuật toán lấy $\ln$ hai vế để đưa về dạng đường thẳng $Y = A + BX$, giải hồi quy tuyến tính rồi đổi ngược $a = e^A$.
5. Nút so sánh 5 mô hình tính lại $R^2$ trên không gian gốc và RMSE để xếp hạng công bằng. Trên bài Lab 6 Bài 2, mô hình Hàm mũ $y = 21.146 x^{-0.54029}$ đứng hạng #1 ($R^2 = 0.99566$, $\hat{y}(9) = 6.451453$).

Bốn câu hỏi ngắn hay gặp:
- Khi nào chọn Newton thay vì Lagrange? Khi cần thêm điểm dữ liệu mới, Newton chỉ phải tính thêm một đường chéo bảng tỷ sai phân, không phải tính lại từ đầu.
- Nội suy khác hồi quy ở điểm nào? Nội suy đi qua chính xác mọi điểm dữ liệu; hồi quy đi gần xu hướng chung để giảm ảnh hưởng nhiễu đo đạc.
- Hệ số $R^2$ càng gần giá trị nào thì mô hình khớp càng tốt? Càng gần `1` càng tốt vì mô hình giải thích được phần lớn biến thiên của dữ liệu $y$.
- Tại sao hồi quy hàm mũ yêu cầu $x > 0$ và $y > 0$? Vì bước tuyến tính hóa cần tính $\ln(x)$ và $\ln(y)$, chỉ xác định trên miền dương.

### B2. Lê Trung Hưng (`24207053`, 33%): Tab 4 (Đạo hàm) và Tab 5 (Tích phân)

Năm ý cần nắm vững:
1. Tab 4 (Đạo hàm) hỗ trợ chế độ Hàm số $f(x)$ và Dữ liệu $(x, y)$ với sai phân Tiến, Lùi ($O(h)$, $O(h^2)$) và Trung tâm ($O(h^2)$). Ví dụ $e^x$ tại $x_0 = 1, h = 0.05$ (đúng `2.71828183`): Tiến $O(h)$ sai `2.54%`, Trung tâm $O(h^2)$ chỉ sai `0.042%`.
2. Cơ chế khóa ô nhập ở Tab 4: khi chuyển sang Dữ liệu $(x, y)$, ứng dụng tự tính $h$ từ mảng $x$ và khóa ô $h$; khi chọn sai phân Trung tâm, ứng dụng khóa bậc sai số về $O(h^2)$.
3. Điểm cộng Tab 4 là Đạo hàm nội suy Lagrange: dựng đa thức qua lưới bất kỳ (kể cả không đều), lấy đạo hàm bằng `polyder` rồi tính tại điểm $x_0$ bất kỳ nằm ngoài mốc lưới (ví dụ $x_0 = 0.85$ ra đúng `8.1025`).
4. Tab 5 (Tích phân) hỗ trợ Dữ liệu $(x, y)$ bằng Hình thang (tự khóa $a, b, N$) và Hàm số $f(x)$ bằng Hình thang, Simpson 1/3 ($N$ chẵn), Simpson 3/8 ($N \bmod 3 = 0$). Với $\int_0^1 x^3\sin x\,dx$ và $N=12$, Hình thang sai `1.00%` còn Simpson 1/3 chỉ sai `0.001%`.
5. Điểm cộng Tab 5 là Simpson hỗn hợp cho mọi $N \ge 3$, kể cả $N$ lẻ (tách $N-3$ đoạn đầu dùng Simpson 1/3 và 3 đoạn cuối dùng Simpson 3/8). Với $N = 7$ trên $4x^3 - 2x^2 + 3x + 1$, kết quả đạt chính xác `18.66666667`.

Bốn câu hỏi ngắn hay gặp:
- Tại sao Tab 4 khóa ô $h$ khi nhập bảng $(x, y)$? Khoảng cách lưới $h$ đã cố định theo mảng $x$ đầu vào; cho phép sửa sẽ gây mâu thuẫn dữ liệu.
- Sai phân Trung tâm hơn Tiến/Lùi $O(h)$ ở chỗ nào? Cùng dùng 2 điểm lân cận nhưng sai phân Trung tâm triệt tiêu được số hạng bậc hai trong khai triển Taylor nên đạt bậc sai số $O(h^2)$.
- Nếu nhập $N = 7$ rồi chọn Simpson 1/3 thì app xử lý ra sao? Chương trình giữ đúng điều kiện toán học, thông báo yêu cầu $N$ chẵn và gợi ý chuyển sang Simpson hỗn hợp cho $N$ lẻ.
- Tại sao Tab 5 khóa $a, b, N$ ở chế độ dữ liệu $(x, y)$? Vì cận $[a, b]$ là $[x_1, x_{\text{cuối}}]$ và số đoạn là $N = \text{length}(x) - 1$, lấy thẳng từ bảng dữ liệu.

### B3. Kịch bản demo 3 phút trên lớp

1. Phút 0:00 đến 1:00 (Tài): mở `DoAnPPT.mlapp`, giới thiệu bố cục 6 tab và Tab 6 (phân công nhóm, kho GitHub). Ở Tab 1, bấm So sánh 4 phương pháp trên $x - \sin x - 0.25$ (chỉ rõ Newton 5 bước so với Chia đôi 16 bước), sau đó chạy bài Fourier $x^2 - \sin(\pi x)$.
2. Phút 1:00 đến 2:00 (Huy): ở Tab 2, bấm So sánh Lagrange và Newton trên dữ liệu $\sin x$ (sai khác `0.00e+00`). Sang Tab 3, bấm So sánh 5 mô hình trên Lab 6 Bài 2 (Hàm mũ đứng hạng #1 với $R^2_{\text{gốc}} = 0.99566$).
3. Phút 2:00 đến 3:00 (Hưng): ở Tab 4, chuyển qua lại chế độ Hàm số và Dữ liệu để thấy cơ chế khóa ô $h$, rồi chạy Đạo hàm nội suy Lagrange trên lưới không đều. Sang Tab 5, bấm So sánh 3 phương pháp ($N=12$) và demo Simpson hỗn hợp với $N = 7$. Kết thúc bằng lệnh `run('tests/run_all_tests.m')` hiển thị `22/22 PASS`.
