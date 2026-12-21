# Tiến trình và lộ trình đồ án Phương pháp tính

Tài liệu này ghi lại các phần việc đã hoàn thành, trạng thái từng phân hệ và kế hoạch tiếp theo cho đồ án Thực hành Phương pháp tính (lớp `24DTV_DKD1`, giảng viên hướng dẫn Huỳnh Quốc Thịnh, hạn nộp `26/12/2026`). Mỗi khi mã nguồn, giao diện, bộ kiểm thử hoặc tài liệu có chỉnh sửa mới, tiến trình tại đây sẽ được cập nhật cùng lúc.

## Lộ trình tổng thể

| Giai đoạn | Nội dung chính | Mốc / Phiên bản | Trạng thái |
| :--- | :--- | :--- | :--- |
| 1 | Khởi tạo kho mã nguồn, cấu trúc thư mục và quy tắc Git | `a718b40` | Hoàn tất |
| 2 | Viết 27 hàm tính toán thuần số học và bộ kiểm thử tự động | `be35384` đến `4174d0b` | Hoàn tất |
| 3 | Đóng gói ứng dụng `DoAnPPT.mlapp` 6 tab và chụp ảnh kiểm chứng | `21cbc54` | Hoàn tất |
| 4 | Hoàn thiện `README.md`, bản quyền, cộng tác viên GitHub và phát hành thử nghiệm | `v0.1.0` (`b7bd8dc`) | Hoàn tất |
| 5 | Ổn định lỗi toán học, khóa giao diện nền sáng, mở rộng kiểm thử hồi quy | `v0.1.1` | Hoàn tất |
| 6 | Tách mô-đun giao diện, bổ sung 9 thuật toán mới và nâng cấp thao tác người dùng | `v0.2.0` | Hoàn tất |
| 7 | Bổ sung Tab 7 (hệ phương trình tuyến tính), Tab 8 (vi phân ODE), xuất HTML và giao diện Sáng/Tối | `v0.3.0` | Đang triển khai (xong Chặng 3.3A, chờ duyệt `README.md`) |
| 8 | Hoàn thiện báo cáo Word/PDF, lưu đồ thuật toán và chốt bản nộp bài | `v1.0.0` (dự kiến) | Chưa làm |

## Những phần đã hoàn thành

### 1. Bộ 50 hàm tính toán thuần số học (`functions/`)

Toàn bộ thuật toán được tách khỏi giao diện và cài đặt thuần số học trên MATLAB, không cần Symbolic Math Toolbox (`syms`):

| Thư mục | Số hàm | Nội dung đã cài đặt |
| :--- | :---: | :--- |
| `common/` | 9 (+1 `private/`) | Lõi dùng chung `private/parseMathCore.m` làm nguồn chuẩn hóa và danh sách định danh duy nhất cho cả `parseFunctionInput.m` và `parseOdeInput.m` (hỗ trợ tiền tố `y'=`, `y’=`, `dy/dx=`, `@(x,y)`, bí danh tiếng Việt `ln`, `lg`, `tg`, `cotg`, `arctg`, `cbrt`, nhân ngầm `2xy`, `xe^x`, `y sin(x)` và giữ nguyên `log10`/`log2`/`1e-5`); `parseNumericVector.m` nhận hằng số sơ cấp (`pi/2`, `sqrt(2)`); `parseMatrixInput.m` đọc ma trận `A` và vector `b` theo từng dòng qua `parseNumericVector` (không dùng `str2num`/`eval`, tự bỏ dòng trống đầu/cuối, giới hạn `2..200`); `parseMatrixFile.m` nhập ma trận mở rộng `[A|b]` từ `.csv`/`.txt`/`.tsv` kèm bóc UTF-8 BOM và hỗ trợ CSV phân cách `;` dấu phẩy thập phân; `formatPolynomial.m`; `parseTableFile.m`; `exportTableCsv.m` (RFC 4180 + UTF-8 BOM); `exportReportHtml.m` xuất báo cáo HTML5 UTF-8 nhúng ảnh PNG Base64, thoát ký tự HTML và định dạng in A4. |
| `nghiem/` | 5 | Gồm `chiadoi.m`, `lap.m`, `tieptuyen.m`, `daycung.m` và `cattuyen.m` (phương pháp Cát tuyến hội tụ siêu tuyến tính không cần đạo hàm). Toàn bộ kiểm tra giá trị thực, trả về cờ `converged` trung thực. Lặp đơn tính hệ số co tối ưu trên khoảng thu hẹp và xuất `phiFormula`; Tiếp tuyến dùng sai phân thích nghi biên hoàn toàn thuần số học; Dây cung hỗ trợ thêm chế độ `illinois` chống trì trệ. |
| `noisuy/` | 7 | Gồm `Lagrange.m`, `LagrangePoly.m`, `DividedDifference.m`, `NewtonForm.m`, `NewtonInterpolation.m`, `NewtonPoly.m` và `SplineBacBa.m` (Natural Cubic Spline giải hệ tam đường chéo bằng thuật toán Thomas $O(n)$, trơn $C^2$, triệt tiêu dao động Runge). Hệ số đa thức tính trực tiếp qua phép tích chập `conv`, kiểm tra trùng mốc theo sai số tương đối, bảo đảm chuỗi đa thức rút gọn của Newton và Lagrange khớp nhau hoàn toàn. |
| `hoiquy/` | 7 | Gồm `HoiQuyTuyenTinh.m` (bình phương cực tiểu tâm hóa tránh mất chữ số ở miền lớn), `HoiQuyHamMu.m`, `HoiQuyMuE.m` (dự đoán theo miền log tránh tràn số ở mốc năm 2020+), `HoiQuyLogarit.m`, `HoiQuyBaoHoa.m` (cảnh báo tiệm cận đứng nằm trong miền dữ liệu), `HoiQuyDaThuc.m` (đa thức bậc `1..6` dùng quy chuẩn trục và phân tích QR kèm $R^2$ hiệu chỉnh) và `SoSanhHoiQuy.m` hỗ trợ xếp hạng 5 hoặc 6 mô hình theo $R^2$ gốc và RMSE. |
| `daoham/` | 5 | `DaoHamHamSo.m`, `DaoHamDuLieu.m` (sai phân cấp 1 Tiến/Lùi/Trung tâm), `DaoHamNoiSuyLagrange.m` (tịnh tiến $u = x - x_0$), `DaoHamRichardson.m` (ngoại suy Richardson tăng bậc $O(h^2) \to O(h^8)$ có bảo vệ dừng sớm trước nhiễu làm tròn) và `DaoHamCap2.m` (đạo hàm cấp 2 $f''(x_0)$ cả chế độ hàm số và dữ liệu lưới đều đến $O(h^4)$). |
| `tichphan/` | 7 | Gồm `TichPhanHinhThang.m`, `TichPhanHinhThangXY.m`, `TichPhanSimpson13.m`, `TichPhanSimpson38.m`, `TichPhanSimpsonHonHop.m`, `TichPhanRomberg.m` (hình thang đệ quy kết hợp Richardson) và `TichPhanGaussLegendre.m` (cầu phương 2 đến 5 điểm dạng đơn và ghép đoạn con, chính xác tuyệt đối đa thức bậc $2m-1$). Toàn bộ hỗ trợ chuẩn $a = b$ và đảo cận $a > b$. |
| `hept/` | 6 | Gồm `GiaiGauss.m` (khử Gauss chọn trụ từng phần, ngưỡng suy biến tương đối, cảnh báo `cond_2(A)` 3 mức), `GiaiGaussJordan.m` (đưa `[A|b]` về dạng RREF cho cả hệ vuông và hệ chữ nhật, biện luận 3 trường hợp nghiệm duy nhất, vô nghiệm, vô số nghiệm tham số hóa `t`/`t_1..t_k`), `PhanTichLU.m` (phân tích Doolittle $PA = LU$, kiểm `‖PA - LU‖∞` và tính `det(A)`), `LapJacobi.m` và `LapGaussSeidel.m` (chặn đường chéo 0, tính chính xác bán kính phổ $\rho(B)$ qua `eig`, chặn phân kỳ vượt `1e12`), cùng `SoSanhHePT.m` đối chiếu độc lập cả 5 phương pháp không phát cảnh báo suy biến. |
| `ode/` | 4 | Gồm `OdeEuler.m` (Euler hiện 6.38, $O(h)$), `OdeHeun.m` (Heun / Euler cải tiến 6.43, $O(h^2)$), `OdeRK4.m` (Runge-Kutta bậc 4 6.50, $O(h^4)$) với quy ước `h > 0`, hỗ trợ tích phân lùi, khớp lưới chống lỗi vi bước dấu phẩy động, giới hạn `N <= 10^5` và ngắt an toàn khi bùng nổ vượt `1e12`, cùng `SoSanhODE.m` đối chiếu theo nghiệm đúng `y(x)` hoặc `ode45` tự động xử lý trường hợp dừng sớm gần tiệm cận. |

### 2. Giao diện App Designer `DoAnPPT.mlapp` và kiểm thử

Giao diện và hàm xử lý sự kiện được tổ chức theo kiến trúc mô-đun trong `scripts/ui/` (`ui_palette.m`, `ui_kit.m` và 8 tệp dựng tab) cùng `scripts/logic/` (`common_logic.m` và 8 tệp callback theo tab), điều phối qua `scripts/app_ui_spec.m` và đóng gói bằng `scripts/build_mlapp.m` qua `MLAPPSerializer`:

- Ứng dụng gồm 8 tab (7 tab giải toán và 1 tab giới thiệu nhóm) ở kích thước cửa sổ `1180 x 710` px với 388 thành phần có đủ `DesignTimeProperties` và 77 hàm callback, kiểm định `MLAPPDeserializer` đạt 0 cảnh báo trước và sau bước nhúng ảnh xem trước, mở bình thường từ MATLAB R2020b đến R2026b.
- Hỗ trợ chuyển đổi giao diện Sáng/Tối qua nút `Chế độ: Sáng` / `Chế độ: Tối` trên thanh tiêu đề (mặc định mở nền sáng trên MATLAB R2025a+, gắn thẻ `Tag` theo vai trò cho từng thành phần, đổi màu trục và chuỗi đồ thị hai chiều giữ nguyên độ tương phản, vẫn giữ thanh tiêu đề và Tab 6 gọn sạch không gắn nhãn phiên bản).
- Khai báo màu chữ và màu nền rõ ràng trên mọi thành phần, bọc dòng tự động cho thanh trạng thái, loại bỏ dấu `|` khỏi tiêu đề bảng, tái tạo `UITable` sạch mỗi khi đổi lược đồ tiêu đề hoặc số cột giữa các chế độ tính (giữ nguyên màu giao diện hiện hành), bổ sung vẽ đồ thị chống tiệm cận, phím tắt `Ctrl+Enter` tính nhanh trên cả 7 tab giải toán và nút mở nhanh kho GitHub ở Tab 6.
- Trang bị bộ ví dụ mẫu nhanh trên cả 7 tab giải toán, chú giải tiếng Việt cho các nút thao tác, thanh xuất kết quả 5 cột đồng nhất dưới đồ thị (xuất báo cáo HTML5 nhúng ảnh nền sáng Base64, xuất ảnh PNG nền sáng 300 DPI ngay cả khi đang bật chế độ Tối, xuất bảng CSV kèm UTF-8 BOM, sao chép tóm tắt vào bộ nhớ tạm) cùng nút nhập dữ liệu từ tệp `.csv`/`.txt`/`.xlsx` trên Tab 2 đến Tab 5 và nhập ma trận mở rộng `[A|b]` trên Tab 7.
- Tích hợp trọn vẹn 50 hàm thuần số học lên 7 tab giải toán: 6 phương pháp tìm nghiệm cùng đồ thị hội tụ `log10|e_k|` ở Tab 1; Spline bậc 3 và so sánh 3 phương pháp chống dao động Runge ở Tab 2; hồi quy đa thức bậc `1..6`, chỉ số $R^2$ hiệu chỉnh và bảng xếp hạng 6 mô hình ở Tab 3; ngoại suy Richardson, đạo hàm cấp 2 kèm parabol mật tiếp ở Tab 4; tích phân Romberg, cầu phương Gauss-Legendre 2 đến 5 điểm và so sánh 6 phương pháp ở Tab 5; giải hệ phương trình tuyến tính 5 phương pháp, kiểm tra `cond_2(A)`, bán kính phổ $\rho(B)$, tham số hóa RREF và đồ thị hội tụ `log10||Δx_k||∞` ở Tab 7; giải bài toán Cauchy bằng Euler (6.38), Heun (6.43), RK4 (6.50), đối chiếu `y(x)` hoặc `ode45` và đồ thị sai số `log10|e(x)|` ở Tab 8.
- Cập nhật tức thì các ô bị khóa theo chế độ tính: sửa mảng $x$ ở Tab 4 tự cập nhật $h$, sửa mảng $x$ ở Tab 5 tự cập nhật $a, b, N$, đổi phương pháp trực tiếp sang lặp ở Tab 7 tự mở khóa ô nghiệm ban đầu $x^{(0)}$, tách riêng sự kiện đổi chế độ và đổi phương pháp ở Tab 4 và Tab 5 để không bị kẹt khóa khi chuyển đổi.
- `DoAnPPT_Source.m` được tạo song song và giữ giống từng dòng với `DoAnPPT.mlapp` để theo dõi thay đổi trên Git.
- Bộ kiểm thử tự động đạt tổng cộng 100/100 bài: `tests/run_all_tests.m` đạt 84/84 bài kiểm thử đơn vị (`T01..T84`) và `tests/run_ui_tests.m` đạt 16/16 bài kiểm thử giao diện (`UI-01..UI-16`), bao quát cả tương tác Tab 7, Tab 8, phím tắt `Ctrl+Enter`, nhập/xuất tệp thật, xuất HTML5 từ chế độ Tối, chu trình đổi Sáng/Tối, kiểm tra ký tự điều khiển và vệ sinh giao diện toàn cục. Toàn bộ 37 ảnh minh họa trong `report/figures/` (gồm cả chế độ Sáng và chế độ Tối) kèm tệp đối chiếu `test_results.json` đã được chụp lại và rà soát sạch lỗi hiển thị.

### 3. Kho GitHub và các bản phát hành

Kho `hoangkimphattai/DoAn-TH-PhuongPhapTinh-MATLAB` quản lý mã nguồn theo nhánh tính năng gộp về `main`, thêm hai cộng tác viên `vominhhuy3406-del` và `lehung19`, kèm `LICENSE` (Copyright 2026 của cả 3 thành viên) và `README.md`.

Tại commit `b7bd8dc`, nhóm đã tạo tag `v0.1.0` và phát hành bản `Pre-release` đầu tiên trên GitHub Releases kèm tệp nén `DoAnPPT-v0.1.0-MATLAB.zip`. Bản `v0.1.1` hoàn tất đợt rà soát sửa lỗi toán học và giao diện. Bản `v0.2.0` gộp trọn gói kiến trúc mô-đun, 36 hàm thuần số học, giao diện 6 tab nâng cấp, 60 bài kiểm thử tự động (50 unit + 10 UI) cùng 29 ảnh minh họa kiểm chứng vào `main` và phát hành kèm tệp nén `DoAnPPT-v0.2.0-MATLAB.zip`.

## Nhật ký cập nhật gần đây

| Ngày | Phạm vi thay đổi | Nội dung cụ thể |
| :--- | :--- | :--- |
| 21/12/2026 | Kiểm chứng hình ảnh & hoàn thiện UI (`v0.3.0` phần 3A) | Mở rộng `scripts/capture_report_figures.m` chụp đủ 37 ảnh PNG (29 ảnh Tab 1 đến Tab 6, 4 ảnh Tab 7, 2 ảnh Tab 8 và 2 ảnh chế độ Tối) kèm `test_results.json`; sửa lỗi định dạng `info.order` làm phát sinh ký tự điều khiển trong nhãn KPI Tab 8 và thêm kiểm tra ký tự điều khiển vào `UI-16`; cập nhật `setTableSchema` tái tạo `UITable` khi thay đổi lược đồ cột trên MATLAB R2026b; tinh chỉnh bề rộng bảng so sánh Tab 7, Tab 8 và bảng RREF, bỏ lặp cảnh báo Hilbert cùng tiền tố nội suy, dịch vị trí chú giải đồ thị tránh che đường cong trên Tab 2, Tab 5 và Tab 7; xác nhận 37/37 ảnh đạt kiểm tra hiển thị cùng 100/100 bài kiểm thử. |
| 21/12/2026 | Giao diện 8 tab, xuất HTML & kiểm thử UI (`v0.3.0` phần 2) | Bổ sung Tab 7 (`7. Hệ PT (Ax=b)` với 6 ví dụ mẫu, 5 phương pháp, so sánh 5 PP, nhập CSV `[A|b]`, 2 chế độ đồ thị) và Tab 8 (`8. Vi phân (ODE)` với 5 ví dụ mẫu, Euler/Heun/RK4, so sánh 3 PP đối chiếu `y(x)` hoặc `ode45`, đồ thị sai số `log10|e(x)|`); nâng thanh xuất 7 tab lên 5 cột có `Xuất HTML`; thêm công tắc chuyển chế độ Sáng/Tối kèm bảo toàn nền sáng khi xuất PNG/HTML; đóng gói `DoAnPPT.mlapp` đạt `388/388` thành phần DTP, `77/77` callback, 0 cảnh báo và vượt qua 100/100 bài kiểm thử (`84` đơn vị + `16` giao diện `UI-01..UI-16`). |
| 21/12/2026 | Lõi thuật toán & kiểm thử (`v0.3.0` phần 1) | Mở rộng `functions/` từ 36 lên 50 hàm công khai kèm `private/parseMathCore.m` (tách lõi dùng chung với `parseFunctionInput`, bổ sung `parseOdeInput`, `parseMatrixInput`, `parseMatrixFile`, `exportReportHtml`, 6 hàm hệ PTTT Chương 9 trong `functions/hept/` và 4 hàm ODE Cauchy Chương 11-12 trong `functions/ode/`); mở rộng `tests/run_all_tests.m` đạt 84/84 bài kiểm thử đơn vị (`T01..T84`). |
| 21/12/2026 | Kiểm chứng hình ảnh, tài liệu & phát hành (`v0.2.0`) | Sửa lỗi truyền tham số `formatPolynomial` trong `HoiQuyDaThuc.m`, sửa triệt để đồng bộ tiêu đề bảng `UITable` khi đổi số cột trên MATLAB R2026b trong `common_logic.m`, bỏ nhãn phiên bản khỏi thanh tiêu đề và Tab 6, xuất đủ 29 ảnh minh họa giao diện cùng `test_results.json`, cập nhật `README.md`, gộp về `main` và phát hành bản `Pre-release` `v0.2.0` kèm `DoAnPPT-v0.2.0-MATLAB.zip`. |
| 21/12/2026 | Giao diện & kiểm thử UI (`v0.2.0` phần 2) | Nâng cấp 6 tab trong `scripts/ui/` và `scripts/logic/` (`282/282` thành phần DTP, `50/50` callback, 0 cảnh báo `MLAPPDeserializer`): thêm bộ ví dụ mẫu nhanh, phím tắt `Ctrl+Enter`, nhập CSV/Excel, xuất PNG 300 DPI, xuất CSV UTF-8 BOM, sao chép tóm tắt, đồ thị hội tụ `log10|e_k|`, tích hợp đủ 9 thuật toán mới và bổ sung `tests/run_ui_tests.m` đạt 10/10 bài kiểm thử giao diện. |
| 21/12/2026 | Lõi thuật toán & kiểm thử (`v0.2.0` phần 1) | Bổ sung 9 hàm thuần số học mới (`27 -> 36` hàm: `parseTableFile`, `exportTableCsv`, `cattuyen`, `SplineBacBa`, `HoiQuyDaThuc`, `DaoHamRichardson`, `DaoHamCap2`, `TichPhanRomberg`, `TichPhanGaussLegendre`), mở rộng `SoSanhHoiQuy` hỗ trợ 6 mô hình và $R^2$ hiệu chỉnh, nâng bộ kiểm thử tự động lên 50/50 bài đạt. |
| 21/12/2026 | Kiến trúc mô-đun (`scripts/`) | Tách `scripts/app_ui_spec.m` và `scripts/app_logic_template.m` sang `scripts/ui/` (8 tệp) và `scripts/logic/` (7 tệp) giữ nguyên toàn bộ hành vi (`241/241` thành phần, `27/27` callback, 0 cảnh báo, `DoAnPPT_Source.m` trùng khớp từng dòng, 28/28 bài kiểm thử đạt). |
| 21/12/2026 | Lõi thuật toán, UI, kiểm thử (`v0.1.1`) | Sửa toàn bộ lỗi biên trên 27 hàm (đảo cận Simpson hỗn hợp, tràn số hồi quy mũ, tâm hóa OLS, tịnh tiến Lagrange, bộ phân tích cú pháp hỗ trợ `=` và Unicode); khóa nền sáng R2025a+, sửa tiêu đề bảng, gỡ kẹt Tab 4 Lagrange, thêm nút GitHub ở Tab 6, nâng kiểm thử lên 28/28 và gắn tag `v0.1.1`. |
| 20/12/2026 | Tài liệu (`README.md`) | Đồng bộ các commit của hai cộng tác viên trên `main` và khôi phục hai dòng bị sửa nhầm trong `README.md` về đúng nội dung bản `e1e0eea`. |
| 15/12/2026 | Tài liệu (`docs/`, `README.md`) | Chuyển sang nhật ký tiến trình `docs/tientrinh.md` để theo dõi lộ trình đồ án; cập nhật liên kết và cây thư mục trong `README.md`. |
| 15/12/2026 | Phát hành (`v0.1.0`) | Tạo tag `v0.1.0`, đóng gói tệp `DoAnPPT-v0.1.0-MATLAB.zip` và đăng bản `Pre-release` trên GitHub Releases. |
| 15/12/2026 | Tài liệu (`README.md`) | Bỏ tỷ lệ đóng góp khỏi trang chủ repo (giữ riêng cho báo cáo nộp giảng viên) và bổ sung khung ảnh đại diện của 3 thành viên. |
| 14/12/2026 | Lõi thuật toán, UI, kiểm thử | Hoàn thành 27 hàm trong `functions/`, đóng gói `DoAnPPT.mlapp`, chạy đạt 22/22 bài kiểm thử và xuất 23 ảnh kiểm chứng giao diện. |

## Việc cần làm tiếp trước hạn nộp (`26/12/2026`)

1. Hoàn thiện Chặng 3.3B của bản `v0.3.0`: viết lại `README.md` cho bản 8 tab và 50 hàm sau khi duyệt, gộp về `main`, gắn tag `v0.3.0` và phát hành `Pre-release` kèm tệp nén.
2. Hoàn thiện báo cáo Word và PDF (gồm lưu đồ thuật toán, bảng kết quả đối chiếu, hình chụp ứng dụng và phân công chi tiết của nhóm) rồi phát hành bản `v1.0.0` trước ngày `26/12/2026`.
