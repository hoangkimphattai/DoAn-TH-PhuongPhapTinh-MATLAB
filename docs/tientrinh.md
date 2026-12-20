# Tiến trình và lộ trình đồ án Phương pháp tính

Tài liệu này ghi lại các phần việc đã hoàn thành, trạng thái từng phân hệ và kế hoạch tiếp theo cho đồ án Thực hành Phương pháp tính (lớp `24DTV_DKD1`, giảng viên hướng dẫn Huỳnh Quốc Thịnh, hạn nộp `26/12/2026`). Mỗi khi mã nguồn, giao diện, bộ kiểm thử hoặc tài liệu có chỉnh sửa mới, tiến trình tại đây sẽ được cập nhật cùng lúc.

## Lộ trình tổng thể

| Giai đoạn | Nội dung chính | Mốc / Phiên bản | Trạng thái |
| :--- | :--- | :--- | :--- |
| 1 | Khởi tạo kho mã nguồn, cấu trúc thư mục và quy tắc Git | `a718b40` | Hoàn tất |
| 2 | Viết 27 hàm tính toán thuần số học và bộ kiểm thử tự động | `be35384` đến `4174d0b` | Hoàn tất |
| 3 | Đóng gói ứng dụng `DoAnPPT.mlapp` 6 tab và chụp ảnh kiểm chứng | `21cbc54` | Hoàn tất |
| 4 | Hoàn thiện `README.md`, bản quyền, cộng tác viên GitHub và phát hành thử nghiệm | `v0.1.0` (`b7bd8dc`) | Hoàn tất |
| 5 | Rà soát thực tế từng tab, chỉnh sửa giao diện hoặc bổ sung tính năng nếu cần | `v0.2.0` (dự kiến) | Đang thực hiện |
| 6 | Hoàn thiện báo cáo Word/PDF, lưu đồ thuật toán và chốt bản nộp bài | `v1.0.0` (dự kiến) | Chưa làm |

## Những phần đã hoàn thành

### 1. Bộ 27 hàm tính toán thuần số học (`functions/`)

Toàn bộ thuật toán được tách khỏi giao diện và cài đặt thuần số học trên MATLAB, không cần Symbolic Math Toolbox (`syms`):

| Thư mục | Số hàm | Nội dung đã cài đặt |
| :--- | :---: | :--- |
| `common/` | 3 | `parseFunctionInput.m` kiểm tra biểu thức theo danh sách cho phép (`x`, `pi`, `e`, hàm sơ cấp) rồi đổi `*`, `/`, `^` sang `.*`, `./`, `.^` trước khi dựng `function handle`; `parseNumericVector.m` tách mảng số linh hoạt; `formatPolynomial.m` định dạng chuỗi đa thức. |
| `nghiem/` | 4 | Gồm `chiadoi.m`, `lap.m`, `tieptuyen.m`, `daycung.m`. Lặp đơn tự tạo hàm co khi để trống `g(x)`. Tiếp tuyến kiểm tra dấu $f'$ và $f''$ trên toàn đoạn $[a, b]$ theo điều kiện Fourier và tự thu hẹp khoảng bằng chia đôi khi bên trong có cực trị. |
| `noisuy/` | 6 | Gồm `Lagrange.m`, `LagrangePoly.m`, `DividedDifference.m`, `NewtonForm.m`, `NewtonInterpolation.m`, `NewtonPoly.m`. Hệ số đa thức tính trực tiếp qua phép tích chập `conv`, xuất đồng thời giá trị $P(x^*)$, chuỗi đa thức và bảng tỷ sai phân. |
| `hoiquy/` | 6 | Gồm 3 mô hình bắt buộc (`HoiQuyTuyenTinh.m`, `HoiQuyHamMu.m`, `HoiQuyMuE.m`), 2 mô hình mở rộng (`HoiQuyLogarit.m`, `HoiQuyBaoHoa.m`) và `SoSanhHoiQuy.m`. Bảng so sánh tính lại $\hat{y}_i$ trên không gian gốc để xếp hạng 5 mô hình theo $R^2$ gốc và RMSE. |
| `daoham/` | 3 | `DaoHamHamSo.m` và `DaoHamDuLieu.m` tính sai phân Tiến, Lùi ($O(h)$, $O(h^2)$) và Trung tâm ($O(h^2)$). `DaoHamNoiSuyLagrange.m` dựng đa thức Lagrange rồi gọi `polyder` để tính $P'(x_0)$ cho lưới không đều hoặc điểm nằm ngoài mốc lưới. |
| `tichphan/` | 5 | Gồm `TichPhanHinhThang.m`, `TichPhanHinhThangXY.m`, `TichPhanSimpson13.m`, `TichPhanSimpson38.m`, `TichPhanSimpsonHonHop.m`. Hai hàm Simpson chuẩn giữ chặt điều kiện $N$ chẵn hoặc $N \bmod 3 = 0$, còn Simpson hỗn hợp ghép cặp 1/3 và 3/8 để chạy với mọi $N \ge 3$ kể cả $N$ lẻ. |

### 2. Giao diện App Designer `DoAnPPT.mlapp` và kiểm thử

Giao diện và hàm xử lý sự kiện nằm trong `scripts/app_ui_spec.m` và `scripts/app_logic_template.m`, được đóng gói bằng `scripts/build_mlapp.m` qua `MLAPPSerializer`:

- Ứng dụng gồm 6 tab (5 tab giải toán và 1 tab giới thiệu nhóm) với 240 thành phần có đủ `DesignTimeProperties` và 24 hàm callback, mở bình thường ở cả Design View lẫn Code View từ MATLAB R2020b đến R2026b.
- Một số ô nhập tự khóa theo chế độ tính để tránh nhập sai quy ước, như khóa ô $h$ ở Tab 4 khi chuyển sang dữ liệu $(x, y)$, khóa bậc sai số ở $O(h^2)$ với sai phân trung tâm và khóa $a, b, N$ ở Tab 5 khi tích phân theo bảng dữ liệu.
- `DoAnPPT_Source.m` được tạo song song và giữ giống từng dòng với `DoAnPPT.mlapp` để xem diff trên Git.
- Bộ kiểm thử `tests/run_all_tests.m` hiện đạt 22/22 trường hợp kiểm thử, bao gồm nghiệm đúng, điều kiện biên, miền xác định và bắt lỗi đầu vào.
- Kịch bản `scripts/capture_report_figures.m` chạy lại các ca thử trên giao diện và xuất 23 ảnh PNG cùng tệp số liệu `report/figures/test_results.json`.

### 3. Kho GitHub và bản thử nghiệm `v0.1.0`

Kho `hoangkimphattai/DoAn-TH-PhuongPhapTinh-MATLAB` tách 5 nhánh tính năng (`feat/core-nghiem`, `feat/core-noisuy-hoiquy`, `feat/core-daoham-tichphan`, `feat/app-ui`, `feat/docs-github`) gộp về `main`, thêm hai cộng tác viên `vominhhuy3406-del` và `lehung19`, đồng thời bổ sung `LICENSE` (Copyright 2026 của cả 3 thành viên) và cập nhật `README.md`.

Tại commit `b7bd8dc`, nhóm đã tạo tag `v0.1.0` và phát hành bản `Pre-release` đầu tiên trên GitHub Releases kèm tệp nén `DoAnPPT-v0.1.0-MATLAB.zip` chứa sẵn ứng dụng, toàn bộ 27 hàm và bộ kiểm thử để tải về chạy trực tiếp.

## Nhật ký cập nhật gần đây

| Ngày | Phạm vi thay đổi | Nội dung cụ thể |
| :--- | :--- | :--- |
| 20/12/2026 | Tài liệu (`README.md`) | Đồng bộ các commit của hai cộng tác viên trên `main` và khôi phục hai dòng bị sửa nhầm trong `README.md` về đúng nội dung bản `e1e0eea`. |
| 15/12/2026 | Tài liệu (`docs/`, `README.md`) | Thay `docs/OnTapVanDap.md` bằng `docs/tientrinh.md` do đồ án không có phần demo thuyết trình trên lớp; cập nhật liên kết và cây thư mục trong `README.md`. |
| 15/12/2026 | Phát hành (`v0.1.0`) | Tạo tag `v0.1.0`, đóng gói tệp `DoAnPPT-v0.1.0-MATLAB.zip` và đăng bản `Pre-release` trên GitHub Releases. |
| 15/12/2026 | Tài liệu (`README.md`) | Bỏ tỷ lệ đóng góp khỏi trang chủ repo (giữ riêng cho báo cáo nộp giảng viên) và bổ sung khung ảnh đại diện của 3 thành viên. |
| 14/12/2026 | Lõi thuật toán, UI, kiểm thử | Hoàn thành 27 hàm trong `functions/`, đóng gói `DoAnPPT.mlapp`, chạy đạt 22/22 bài kiểm thử và xuất 23 ảnh kiểm chứng giao diện. |

## Việc cần làm tiếp trước hạn nộp (`26/12/2026`)

1. Dùng thử trực tiếp cả 6 tab của `DoAnPPT.mlapp` trên MATLAB với các bộ dữ liệu tự nhập để kiểm tra hiển thị chữ, đồ thị, thông báo lỗi và luồng thao tác.
2. Sửa các chi tiết giao diện hoặc bổ sung tính năng nhỏ phát sinh sau khi kiểm tra; nếu gộp nhiều thay đổi mới thì đóng gói bản `v0.2.0`.
3. Hoàn thiện báo cáo Word và PDF (gồm lưu đồ thuật toán, bảng kết quả đối chiếu, hình chụp ứng dụng và phân công chi tiết của nhóm).
4. Kiểm tra lại toàn bộ mã nguồn, tài liệu và phát hành bản `v1.0.0` trước ngày `26/12/2026`.
