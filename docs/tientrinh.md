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
| 7 | Bổ sung Tab 7 (hệ phương trình tuyến tính) và Tab 8 (phương trình vi phân ODE) | `v0.3.0` (dự kiến) | Chưa làm |
| 8 | Hoàn thiện báo cáo Word/PDF, lưu đồ thuật toán và chốt bản nộp bài | `v1.0.0` (dự kiến) | Chưa làm |

## Những phần đã hoàn thành

### 1. Bộ 36 hàm tính toán thuần số học (`functions/`)

Toàn bộ thuật toán được tách khỏi giao diện và cài đặt thuần số học trên MATLAB, không cần Symbolic Math Toolbox (`syms`):

| Thư mục | Số hàm | Nội dung đã cài đặt |
| :--- | :---: | :--- |
| `common/` | 5 | `parseFunctionInput.m` kiểm tra danh sách định danh cho phép, hỗ trợ phương trình có dấu `=` (phân biệt chế độ biểu thức và hàm lặp `x = phi(x)`), ký hiệu Unicode, bí danh tiếng Việt (`tg`, `cotg`, `arctg`, `cbrt`); `parseNumericVector.m` nhận hằng số sơ cấp (`pi/2`, `sqrt(2)`) và giới hạn kích thước tránh tràn bộ nhớ; `formatPolynomial.m` làm tròn nhiễu dấu phẩy động ở mức 12 chữ số có nghĩa; `parseTableFile.m` nhập cặp `(x, y)` từ `.csv`/`.txt`/`.xlsx`; `exportTableCsv.m` xuất bảng CSV chuẩn RFC 4180 kèm UTF-8 BOM hiển thị chuẩn dấu tiếng Việt trên Excel Windows. |
| `nghiem/` | 5 | Gồm `chiadoi.m`, `lap.m`, `tieptuyen.m`, `daycung.m` và `cattuyen.m` (phương pháp Cát tuyến hội tụ siêu tuyến tính không cần đạo hàm). Toàn bộ kiểm tra giá trị thực, trả về cờ `converged` trung thực. Lặp đơn tính hệ số co tối ưu trên khoảng thu hẹp và xuất `phiFormula`; Tiếp tuyến dùng sai phân thích nghi biên hoàn toàn thuần số học; Dây cung hỗ trợ thêm chế độ `illinois` chống trì trệ. |
| `noisuy/` | 7 | Gồm `Lagrange.m`, `LagrangePoly.m`, `DividedDifference.m`, `NewtonForm.m`, `NewtonInterpolation.m`, `NewtonPoly.m` và `SplineBacBa.m` (Natural Cubic Spline giải hệ tam đường chéo bằng thuật toán Thomas $O(n)$, trơn $C^2$, triệt tiêu dao động Runge). Hệ số đa thức tính trực tiếp qua phép tích chập `conv`, kiểm tra trùng mốc theo sai số tương đối, bảo đảm chuỗi đa thức rút gọn của Newton và Lagrange khớp nhau hoàn toàn. |
| `hoiquy/` | 7 | Gồm `HoiQuyTuyenTinh.m` (bình phương cực tiểu tâm hóa tránh mất chữ số ở miền lớn), `HoiQuyHamMu.m`, `HoiQuyMuE.m` (dự đoán theo miền log tránh tràn số ở mốc năm 2020+), `HoiQuyLogarit.m`, `HoiQuyBaoHoa.m` (cảnh báo tiệm cận đứng nằm trong miền dữ liệu), `HoiQuyDaThuc.m` (đa thức bậc `1..6` dùng quy chuẩn trục và phân tích QR kèm $R^2$ hiệu chỉnh) và `SoSanhHoiQuy.m` hỗ trợ xếp hạng 5 hoặc 6 mô hình theo $R^2$ gốc và RMSE. |
| `daoham/` | 5 | `DaoHamHamSo.m`, `DaoHamDuLieu.m` (sai phân cấp 1 Tiến/Lùi/Trung tâm), `DaoHamNoiSuyLagrange.m` (tịnh tiến $u = x - x_0$), `DaoHamRichardson.m` (ngoại suy Richardson tăng bậc $O(h^2) \to O(h^8)$ có bảo vệ dừng sớm trước nhiễu làm tròn) và `DaoHamCap2.m` (đạo hàm cấp 2 $f''(x_0)$ cả chế độ hàm số và dữ liệu lưới đều đến $O(h^4)$). |
| `tichphan/` | 7 | Gồm `TichPhanHinhThang.m`, `TichPhanHinhThangXY.m`, `TichPhanSimpson13.m`, `TichPhanSimpson38.m`, `TichPhanSimpsonHonHop.m`, `TichPhanRomberg.m` (hình thang đệ quy kết hợp Richardson) và `TichPhanGaussLegendre.m` (cầu phương 2 đến 5 điểm dạng đơn và ghép đoạn con, chính xác tuyệt đối đa thức bậc $2m-1$). Toàn bộ hỗ trợ chuẩn $a = b$ và đảo cận $a > b$. |

### 2. Giao diện App Designer `DoAnPPT.mlapp` và kiểm thử

Giao diện và hàm xử lý sự kiện được tổ chức theo kiến trúc mô-đun trong `scripts/ui/` (`ui_palette.m`, `ui_kit.m` và 6 tệp dựng tab) cùng `scripts/logic/` (`common_logic.m` và 6 tệp callback theo tab), điều phối qua `scripts/app_ui_spec.m` và đóng gói bằng `scripts/build_mlapp.m` qua `MLAPPSerializer`:

- Ứng dụng gồm 6 tab (5 tab giải toán và 1 tab giới thiệu nhóm) ở kích thước cửa sổ `1180 x 710` px với 282 thành phần có đủ `DesignTimeProperties` và 50 hàm callback, kiểm định `MLAPPDeserializer` đạt 0 cảnh báo trước và sau bước nhúng ảnh xem trước, mở bình thường từ MATLAB R2020b đến R2026b.
- Khóa giao diện nền sáng trên MATLAB R2025a+, giữ thanh tiêu đề và Tab 6 gọn sạch không gắn nhãn phiên bản, khai báo màu chữ và màu nền rõ ràng trên mọi thành phần, bọc dòng tự động cho thanh trạng thái, loại bỏ dấu `|` khỏi tiêu đề bảng, tái tạo `UITable` sạch khi chuyển đổi số cột giữa các chế độ tính, bổ sung vẽ đồ thị chống tiệm cận, phím tắt `Ctrl+Enter` tính nhanh trên tab đang mở và nút mở nhanh kho GitHub ở Tab 6.
- Bổ sung bộ ví dụ mẫu nhanh trên cả 5 tab, chú giải tiếng Việt cho các nút thao tác, thanh xuất kết quả đồng nhất dưới đồ thị (xuất ảnh PNG 300 DPI, xuất bảng CSV kèm UTF-8 BOM, sao chép tóm tắt vào bộ nhớ tạm) và nút nhập cặp dữ liệu `(x, y)` từ tệp `.csv`/`.txt`/`.xlsx` trên Tab 2 đến Tab 5.
- Tích hợp trọn vẹn 9 thuật toán mới lên giao diện: 6 phương pháp tìm nghiệm, hiển thị công thức `phi(x)` tự động và đồ thị hội tụ `log10|e_k|` ở Tab 1; Spline bậc 3 cùng bảng so sánh 3 phương pháp chống dao động Runge ở Tab 2; hồi quy đa thức bậc `1..6`, chỉ số $R^2$ hiệu chỉnh và bảng xếp hạng 6 mô hình ở Tab 3; ngoại suy Richardson, đạo hàm cấp 2 kèm parabol mật tiếp và bảng so sánh ở Tab 4; tích phân Romberg, cầu phương Gauss-Legendre 2 đến 5 điểm và so sánh 6 phương pháp ở Tab 5.
- Cập nhật tức thì các ô bị khóa theo chế độ tính: sửa mảng $x$ ở Tab 4 tự cập nhật $h$, sửa mảng $x$ ở Tab 5 tự cập nhật $a, b, N$, tách riêng sự kiện đổi chế độ và đổi phương pháp ở Tab 4 và Tab 5 để không bị kẹt khóa khi chuyển đổi.
- `DoAnPPT_Source.m` được tạo song song và giữ giống từng dòng với `DoAnPPT.mlapp` để theo dõi thay đổi trên Git.
- Bộ kiểm thử tự động gồm `tests/run_all_tests.m` đạt 50/50 bài kiểm thử đơn vị (22 bài gốc theo rubric, 6 nhóm bài hồi quy `v0.1.1` và 22 bài cho 9 thuật toán mới cùng bậc hội tụ thực nghiệm) và `tests/run_ui_tests.m` đạt 10/10 bài kiểm thử giao diện tự động (khóa nền sáng, phím tắt, ví dụ mẫu, chống kẹt khóa chế độ, thuật toán mới, quy trình xuất nhập PNG/CSV và vệ sinh tiêu đề bảng).

### 3. Kho GitHub và các bản phát hành

Kho `hoangkimphattai/DoAn-TH-PhuongPhapTinh-MATLAB` quản lý mã nguồn theo nhánh tính năng gộp về `main`, thêm hai cộng tác viên `vominhhuy3406-del` và `lehung19`, kèm `LICENSE` (Copyright 2026 của cả 3 thành viên) và `README.md`.

Tại commit `b7bd8dc`, nhóm đã tạo tag `v0.1.0` và phát hành bản `Pre-release` đầu tiên trên GitHub Releases kèm tệp nén `DoAnPPT-v0.1.0-MATLAB.zip`. Bản `v0.1.1` hoàn tất đợt rà soát sửa lỗi toán học và giao diện. Bản `v0.2.0` gộp trọn gói kiến trúc mô-đun, 36 hàm thuần số học, giao diện 6 tab nâng cấp, 60 bài kiểm thử tự động (50 unit + 10 UI) cùng 29 ảnh minh họa kiểm chứng vào `main` và phát hành kèm tệp nén `DoAnPPT-v0.2.0-MATLAB.zip`.

## Nhật ký cập nhật gần đây

| Ngày | Phạm vi thay đổi | Nội dung cụ thể |
| :--- | :--- | :--- |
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

1. Triển khai bản `v0.3.0`: bổ sung Tab 7 (hệ phương trình tuyến tính $Ax = b$) và Tab 8 (phương trình vi phân thường Cauchy ODE) theo giáo trình môn học.
2. Hoàn thiện báo cáo Word và PDF (gồm lưu đồ thuật toán, bảng kết quả đối chiếu, hình chụp ứng dụng và phân công chi tiết của nhóm) rồi phát hành bản `v1.0.0` trước ngày `26/12/2026`.
