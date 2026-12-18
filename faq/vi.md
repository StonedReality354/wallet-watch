# Wallet Watch: Câu hỏi thường gặp

## Cơ bản

### Wallet Watch là gì?
Wallet Watch là một bảng điều khiển chi tiêu riêng tư. Bạn nhập sao kê ngân hàng, và ứng dụng cho thấy tiền của bạn đi đâu: chi tiêu theo danh mục, từng tháng và từng tuần, so với thu nhập của bạn. Bạn cũng có thể theo dõi ngân sách và mục tiêu tiết kiệm.

### Tôi có cần tài khoản hay gói đăng ký không?
Không. Không cần đăng ký, không tài khoản, không gói đăng ký. Wallet Watch miễn phí và chạy hoàn toàn trên điện thoại của bạn.

### Ứng dụng có kết nối với ngân hàng của tôi không?
Không. Wallet Watch không bao giờ kết nối với ngân hàng của bạn hay bất cứ thứ gì khác. Bạn tự tải sao kê từ ngân hàng và chọn những sao kê muốn nhập.

### Ứng dụng chạy trên điện thoại nào?
Android 11 trở lên. Ứng dụng được cài từ tệp APK trên trang phát hành GitHub của dự án, và các phiên bản sau được cài dưới dạng bản cập nhật mà không mất dữ liệu của bạn.

### Dữ liệu mẫu hiển thị gì?
Cho đến khi bạn nhập sao kê của riêng mình, bảng điều khiển hiển thị các con số giả định để bạn thấy mọi thứ hoạt động ra sao. Nhãn "Dữ liệu mẫu" cạnh tiêu đề của mỗi phần nhắc bạn điều này. Khi bạn nhập sao kê của mình, dữ liệu của bạn sẽ thay thế dữ liệu mẫu.

---

## Nhập sao kê

### Tôi có thể nhập những tệp nào?
- **Sao kê ngân hàng PDF**, kể cả sao kê được bảo vệ bằng mật khẩu.
- **Tệp CSV** tải từ ngân hàng của bạn.
- **Tệp Excel** (.xlsx) tải từ ngân hàng của bạn. Tệp .xls cũ cần được lưu lại dưới dạng .xlsx hoặc CSV trước.
- **Tệp OFX, QFX và QBO**, loại tệp tải xuống mà nhiều ngân hàng cung cấp cho Quicken, QuickBooks hoặc Microsoft Money. Ngày, số tiền và việc tiền vào hay ra được đọc chính xác từ các tệp này.
- **Tệp QIF**, định dạng Quicken cũ mà nhiều ngân hàng vẫn cung cấp.

Bạn có thể chọn tối đa 12 tệp mỗi lần. Mỗi tệp có thể lớn tới 20 MB.

### Làm sao để nhập?
Chạm vào **Nhập** ở đầu bảng điều khiển và chọn tệp. Trên máy tính, bạn cũng có thể thả tệp vào bất kỳ chỗ nào trên trang. Với dữ liệu CSV, OFX hoặc QIF, bạn cũng có thể dán nội dung tệp vào ô bên dưới **Dùng dữ liệu của bạn** rồi chạm vào **Tải dữ liệu đã dán**.

### Tôi có thể xem những gì được nhập trước khi lưu không?
Có. Mỗi lần nhập sẽ mở một màn hình xem lại liệt kê các giao dịch tìm thấy, và không có gì được lưu cho đến khi bạn xác nhận. Trên màn hình đó, bạn có thể:
- bỏ chọn bất kỳ giao dịch nào bạn không muốn;
- sửa danh mục bị đoán sai;
- chọn tài khoản mà các giao dịch sẽ vào;
- chọn **Thêm vào dữ liệu của tôi** hoặc **Thay dữ liệu của tôi**.

### Điều gì xảy ra với tệp PDF có mật khẩu?
Wallet Watch sẽ hỏi mật khẩu. Chọn **Mở** để đọc tệp, hoặc **Bỏ qua tệp này** để bỏ qua nó và tiếp tục với các tệp còn lại. Mật khẩu chỉ được dùng để mở tệp. Mật khẩu không bao giờ được lưu.

### Tôi có thể dừng việc nhập giữa chừng không?
Có. Đóng cửa sổ "Đang đọc sao kê", hoặc dùng cử chỉ quay lại trên điện thoại. Việc đọc dừng ngay lập tức và không có gì từ lần nhập đó được lưu.

### Nếu tôi nhập cùng một sao kê hai lần thì sao?
Wallet Watch nhận ra các giao dịch đã có trong dữ liệu của bạn, kể cả những giao dịch bạn đã đổi tên. Chúng được đánh dấu trên màn hình xem lại và không được chọn sẵn, nên không có gì bị thêm hai lần.

### Tại sao một số tệp PDF không đọc được?
Sao kê là ảnh quét của các trang giấy không có văn bản để Wallet Watch đọc. Thay vào đó, hãy tải sao kê từ ngân hàng dưới dạng tệp PDF, CSV, Excel, OFX hoặc QIF.

### Tệp CSV hoặc Excel cần có những gì?
Mỗi giao dịch cần có ngày, mô tả và số tiền:
- cột người bán hoặc người nhận có thể thay cho mô tả;
- cột ghi nợ có thể thay cho số tiền;
- nếu tệp có cột danh mục, Wallet Watch sẽ dùng nó; nếu không, ứng dụng đoán từng danh mục từ mô tả;
- trong tệp Excel, mọi trang tính có các cột này đều được đọc, và các dòng phía trên tên cột được bỏ qua.

### Thu nhập được tính như thế nào?
Tiền vào được phân loại thành **Lương** và **Thu nhập phụ**, hoặc vào các danh mục thu nhập do bạn tự tạo. Một số khoản tiền vào không được tính là thu nhập:
- **Chuyển khoản và thanh toán thẻ** bị loại khỏi thu nhập.
- **Hoàn tiền** cũng không phải thu nhập. Mỗi khoản hoàn tiền làm giảm chi tiêu ở danh mục của món đã mua.
- **Lãi tiết kiệm** bị loại ra. Mỗi lần nhập sẽ cho biết bao nhiêu khoản lãi đã bị bỏ qua, để bạn có thể tự thêm nếu muốn tính chúng.

### Tôi có thể thêm giao dịch thủ công không?
Có. Trong **Dùng dữ liệu của bạn**, mục **Thêm chi tiêu hoặc thu nhập** cho phép bạn nhập một khoản chi tiêu, thu nhập hoặc hoàn tiền. Bạn chọn ngày, mô tả, danh mục và số tiền, và cả tài khoản nếu bạn có nhiều tài khoản.

---

## Sử dụng bảng điều khiển

### Làm sao chọn khoảng ngày hiển thị?
Dùng các nút ở trên cùng: **30 ngày**, **3 tháng**, **6 tháng**, **12 tháng**, **Năm nay** hoặc **Tất cả**. Bạn cũng có thể tự nhập ngày bắt đầu và ngày kết thúc. Mọi phần của bảng điều khiển đều cập nhật theo.

### Làm sao ẩn hoặc hiện danh mục?
Chạm vào các nút danh mục gần đầu bảng điều khiển. Danh mục bị ẩn sẽ bị loại khỏi mọi biểu đồ và tổng cho đến khi bạn chạm lại.

### Mỗi phần hiển thị gì?

**Khoản chi lớn nhất**
Bốn danh mục chi tiêu lớn nhất trong khoảng ngày đã chọn, mỗi danh mục kèm tỷ lệ trong tổng chi tiêu và con số theo tuần. Tổng chi tiêu, mức trung bình theo tháng và theo tuần, và danh mục lớn nhất của bạn hiển thị cùng **Chi tiêu hằng tháng theo danh mục**.

**Mục tiêu**
Ngân sách chi tiêu và mục tiêu tiết kiệm của bạn, mỗi mục kèm tiến độ. Xem "Mục tiêu và ngân sách" bên dưới.

**Chi tiêu hằng tháng theo danh mục**
Biểu đồ cột chồng cho mỗi tháng:
- Di con trỏ hoặc chạm vào một tháng để xem chi tiết.
- Chạm vào một danh mục phía trên biểu đồ để ẩn hoặc hiện danh mục đó.
- Đường nét đứt màu đỏ là thu nhập của bạn. Công tắc cạnh "Thu nhập" bật hoặc tắt đường này.

**Thu nhập**
Tiền vào so với tổng chi tiêu của bạn:
- bốn ô: thu nhập, đã chi, còn lại, và phần thu nhập bạn giữ lại;
- biểu đồ tròn thể hiện tỷ lệ của từng loại thu nhập (chạm hoặc di con trỏ vào một phần hay một dòng để làm nổi bật);
- **Hiện biểu đồ**: biểu đồ thu nhập theo từng tháng;
- **Hiện giao dịch**: các khoản thu nhập của bạn, nơi bạn có thể đổi danh mục của từng khoản hoặc tạo danh mục thu nhập mới.

**Tiền đã đi đâu**
Tỷ lệ của từng danh mục trong chi tiêu của bạn. Chuyển giữa các kiểu xem **Tròn**, **Cột** và **Bản đồ cây**, và chạm vào một danh mục để xem các giao dịch của nó.

**Tóm tắt theo tuần**
Chi tiêu theo từng tuần, có đánh dấu tuần trung bình và thu nhập của bạn. Phần này cũng cho thấy mức chi trung bình cho mỗi ngày trong tuần và số tiền còn lại mỗi tuần. Tuần tính từ thứ Hai đến Chủ nhật.

**Từng tuần**
Các tuần trọn vẹn gần đây (tối đa tám tuần), mỗi tuần chia theo danh mục và so với tuần trung bình của bạn:
- tuần cao hơn mức trung bình hiện màu đỏ, kèm số tiền bạn chi nhiều hơn;
- tuần thấp hơn mức trung bình hiện màu xanh lá, kèm số tiền bạn chi ít hơn.

**Giao dịch**
Mọi giao dịch trong khoảng ngày đã chọn. Bạn có thể:
- tìm trong mô tả;
- lọc theo danh mục;
- đổi danh mục của bất kỳ giao dịch nào;
- đổi tên một giao dịch (xem bên dưới).

### Tôi có thể đổi tên giao dịch không?
Có. Đổi tên một giao dịch, hoặc đánh dấu **Đổi tên cả các giao dịch tương tự** để đổi tên mọi giao dịch có mô tả chứa đoạn văn bản bạn chọn. Ví dụ, bạn có thể đổi tên mọi lần nạp tiền vào thẻ đi lại chỉ trong một bước.

---

## Danh mục

### Có sẵn những danh mục nào?
**Chi tiêu:** Ăn uống, Đi lại, Giải trí, Đăng ký, Mua sắm, Hóa đơn, Sức khỏe, Nhà ở, Tiết kiệm, Đầu tư, Khoản vay, Thẻ tín dụng và Khác.
**Thu nhập:** Lương và Thu nhập phụ.

### Tôi có thể tạo danh mục riêng không?
Có. Bạn có thể tạo tối đa 30 danh mục, mỗi danh mục có tên, biểu tượng và màu riêng. Khi tạo, bạn chọn danh mục dành cho **chi tiêu** hay **thu nhập**. Bạn có thể thêm danh mục từ bất kỳ chỗ nào sau đây:
- **Cài đặt → Danh mục của bạn → Thêm danh mục**;
- liên kết **Thêm danh mục tùy chỉnh** bên dưới Tiền đã đi đâu;
- liên kết **Thêm danh mục thu nhập** phía trên các khoản thu nhập của bạn;
- **Danh mục thu nhập mới…** ở cuối danh sách danh mục của một khoản thu nhập. Thao tác này chuyển khoản đó sang danh mục mới.

Danh mục riêng của bạn xuất hiện trong mọi biểu đồ, danh sách và bản xuất giống như các danh mục có sẵn.

### Điều gì xảy ra nếu tôi xóa một danh mục của mình?
- Chi tiêu của danh mục đó chuyển sang **Khác**.
- Các khoản thu nhập của danh mục đó chuyển sang **Thu nhập phụ**.

Trước khi xóa, bạn sẽ được cho biết có bao nhiêu giao dịch sẽ được chuyển.

---

## Mục tiêu và ngân sách

### Tôi có thể đặt những loại mục tiêu nào?
Chạm vào **Đặt mục tiêu** để thêm một trong hai loại:
- **Ngân sách chi tiêu:** giới hạn theo tuần, tháng hoặc năm cho một danh mục, mỗi danh mục một ngân sách. Ngân sách được so với tuần, tháng hoặc năm chứa ngày cuối của khoảng ngày bạn chọn.
- **Mục tiêu tiết kiệm:** một số tiền mục tiêu có tên, với ngày bắt đầu và ngày kết thúc tùy chọn. Bạn có thể có tối đa ba mục tiêu. Tiền bỏ vào tiết kiệm trong khoảng ngày đó được tính vào mục tiêu. Nếu có nhiều mục tiêu tiết kiệm, mục tiêu cũ nhất được lấp đầy trước.

Thanh tiến độ của mỗi mục tiêu có một vạch mảnh cho thấy bạn sẽ ở đâu nếu đi với tốc độ đều. Bạn có thể sửa hoặc xóa mục tiêu bất cứ lúc nào.

---

## Tài khoản

### Tôi có thể tách riêng các tài khoản ngân hàng khác nhau không?
Có. Bạn có thể có tối đa 12 tài khoản:
- thêm tài khoản bằng nút **+** ở trên cùng;
- chọn tài khoản khi nhập, để sao kê của tài khoản đó ở yên trong đó;
- đặt tên cho từng tài khoản trong Cài đặt.

### Tôi có thể xem tất cả tài khoản cùng lúc không?
Có. **Gộp tài khoản** hiển thị chúng như một tài khoản, và **Tách tài khoản** tách chúng ra lại. Bạn cũng có thể hiện hoặc ẩn từng tài khoản. Nếu các tài khoản dùng tiền tệ khác nhau, khi gộp ứng dụng sẽ hỏi tỷ giá cho từng tài khoản và hiển thị mọi thứ theo một tiền tệ với các tỷ giá đó. Dữ liệu đã lưu trong từng tài khoản không thay đổi, và **Đổi tỷ giá** cho phép bạn cập nhật tỷ giá. Để xem một tài khoản bằng tiền tệ khác, dùng nút có hình hai đồng xu và mũi tên cạnh tên tài khoản (**Bản sao bằng tiền tệ khác**): chọn tiền tệ, nhập tỷ giá, và một bản sao của tài khoản được tạo với mọi số tiền đã quy đổi. Tài khoản gốc vẫn giữ nguyên.

### Điều gì xảy ra nếu tôi xóa một tài khoản?
Các giao dịch của tài khoản đó cũng bị xóa theo. Bạn sẽ được yêu cầu xác nhận trước.

---

## Tùy chỉnh theo ý bạn (Cài đặt)

### Tôi có thể thay đổi gì trong Cài đặt?
Mở Cài đặt bằng nút bánh răng trong menu (ba chấm) ở đầu bảng điều khiển.

| Cài đặt | Bạn có thể thay đổi gì |
|---|---|
| **Ngôn ngữ** | Bất kỳ ngôn ngữ nào của ứng dụng, mỗi ngôn ngữ hiển thị bằng chính ngôn ngữ đó kèm lá cờ, hoặc **Tự động** để theo điện thoại của bạn. Các ngôn ngữ viết từ phải sang trái như tiếng Ả Rập được bố trí từ phải sang trái. Ngày và số tiền theo ngôn ngữ. |
| **Bảng màu** | **Đêm** (nền mận sẫm với màu sắc rực rỡ) hoặc **Ngày** (nền sáng dịu, dễ đọc dưới ánh sáng ban ngày). |
| **Cỡ giao diện** | Chữ, biểu đồ và nút ở cỡ Nhỏ, Mặc định, Lớn hoặc Rất lớn. |
| **Bố cục bảng điều khiển** | Di chuyển các phần lên hoặc xuống, ẩn những phần bạn không dùng, hoặc **Đặt lại thứ tự**. Bạn cũng có thể sắp xếp lại các phần ngay trên bảng điều khiển bằng nút **Sắp xếp các phần**. |
| **Dấu danh mục** | Hiển thị danh mục bằng màu, biểu tượng hoặc cả hai trên các nút, chú giải, chú thích và danh sách giao dịch. Biểu đồ luôn dùng màu. |
| **Danh mục của bạn** | Thêm, sửa hoặc xóa danh mục riêng của bạn. |
| **Màu danh mục** | Đặt màu mới cho bất kỳ danh mục nào từ các mẫu màu, bánh xe màu hoặc mã màu. Thay đổi áp dụng ở mọi nơi, trong cả hai bảng màu. Bạn sẽ được cảnh báo nếu hai danh mục trở nên khó phân biệt. **Đặt lại tất cả màu** khôi phục màu mặc định. |
| **Tài khoản** | Đổi tên hoặc xóa tài khoản. |
| **Logo ứng dụng** | Bốn logo: Ví cảnh giác, Mặt số tiền, Nhịp WW và Kính chi tiêu. Trên điện thoại, logo bạn chọn cũng là biểu tượng trên màn hình chính. Mỗi logo có bản màu và bản đơn sắc. Biểu tượng trên màn hình chính sẽ đổi khi bạn rời ứng dụng. |
| **Khóa ứng dụng** | Cách bạn mở khóa ứng dụng (xem "Bảo mật" bên dưới). |
| **Dữ liệu của bạn** | **Xóa toàn bộ dữ liệu của tôi** (xem bên dưới). |
| **Đặt lại ứng dụng** | Đưa mọi cài đặt về mặc định và xóa các danh mục bạn đã thêm (nội dung của chúng chuyển về danh mục có sẵn). Giao dịch, tài khoản và mục tiêu của bạn vẫn được giữ. |

Có thể dùng bất kỳ tiền tệ nào trên thế giới. Khi nhập, ứng dụng tự đặt tiền tệ nếu tệp cho biết nó dùng tiền tệ nào (tệp OFX, cột tiền tệ, tiền tệ trong tên cột hoặc định dạng số, hoặc ký hiệu như € hay ₹ cạnh số tiền). Bạn cũng có thể chọn **Tiền tệ** trong **Dùng dữ liệu của bạn** trên bảng điều khiển. Nếu một lần nhập có sao kê bằng nhiều tiền tệ, hoặc bằng tiền tệ khác với dữ liệu của bạn, màn hình xem lại sẽ đề nghị quy đổi: chọn tiền tệ sẽ dùng và nhập tỷ giá cho từng tiền tệ còn lại, ví dụ tỷ giá ngân hàng của bạn đã áp dụng. Tỷ giá không được tra cứu trực tuyến. Quy đổi dữ liệu sang tiền tệ mới cũng quy đổi ngân sách và mục tiêu của bạn, và tỷ giá bạn dùng lần cuối sẽ được gợi ý vào lần sau. Nếu bạn chọn **Không quy đổi**, số tiền bằng mỗi tiền tệ khác sẽ vào tài khoản riêng của nó bằng chính tiền tệ đó, nên các tiền tệ khác nhau không bao giờ bị cộng chung. Ngân sách và mục tiêu vẫn ở tiền tệ chính của bạn.

### Tại sao màu danh mục lại như vậy?
Các màu mặc định được chọn bằng tìm kiếm trên máy tính để mỗi danh mục trông khác các danh mục còn lại nhiều nhất có thể, trong cả hai bảng màu. Điều này tính cả những người mù màu đỏ-xanh lá. Danh mục cũng có biểu tượng và tên, nên bạn không bao giờ phải chỉ dựa vào màu.

---

## Xuất dữ liệu

### Tôi có thể lấy dữ liệu ra khỏi Wallet Watch không?
Có. Chạm vào **Chia sẻ hoặc xuất** và chọn:
- **Nội dung đưa vào:** giao dịch, biểu đồ và mục tiêu;
- **Định dạng:** báo cáo PDF, hình ảnh (PNG), tệp CSV, sổ làm việc Excel hoặc bảng tính OpenDocument.

Trên điện thoại, Android sẽ hỏi nơi lưu tệp. Để gửi thẳng tới ứng dụng khác, như email hay ứng dụng nhắn tin, hãy chạm vào **Chia sẻ tới ứng dụng**.

### Tệp đã xuất có được bảo vệ không?
**Không.** Tệp đã xuất là tệp bình thường ở bất cứ nơi nào bạn lưu. Tệp không được mã hóa và không nằm dưới khóa ứng dụng. Hãy coi nó như một bản sao kê ngân hàng giấy: cất ở nơi an toàn, và xóa khi không còn cần. Tệp bạn chia sẻ cũng vậy: ứng dụng nhận sẽ có một bản sao thông thường.

---

## Lưu trữ dữ liệu và quyền riêng tư

### Dữ liệu của tôi được lưu ở đâu?
Chỉ trên điện thoại của bạn, trong vùng lưu trữ riêng của Wallet Watch mà các ứng dụng khác không đọc được. Wallet Watch không có máy chủ, và không có gì được tải lên.

### Wallet Watch có thể gửi dữ liệu của tôi đi đâu không?
Không. Ứng dụng không có quyền truy cập internet của Android, nên chính Android chặn mọi kết nối mà ứng dụng cố tạo. Để bảo vệ thêm một lớp, chính sách bảo mật của trang bên trong ứng dụng cũng chặn các yêu cầu mạng. Ứng dụng dùng phông chữ có sẵn của điện thoại, còn trình đọc PDF và cờ ngôn ngữ được tích hợp sẵn trong ứng dụng, nên không có gì được tải xuống khi bạn dùng.

### Dữ liệu của tôi có được đưa vào bản sao lưu điện thoại không?
Không. Sao lưu đám mây và chuyển dữ liệu giữa các điện thoại được tắt cho Wallet Watch, nên dữ liệu của bạn không thể rời khỏi điện thoại qua bản sao lưu.

**Lưu ý:** vì không có sao lưu, dữ liệu của bạn không được sao chép đi đâu cả. Nếu điện thoại bị mất hoặc bị đặt lại, dữ liệu sẽ mất. Nếu bạn muốn có bản sao, hãy xuất dữ liệu, và giữ bản xuất an toàn (xem "Tệp đã xuất có được bảo vệ không?").

### Wallet Watch lưu những dữ liệu nào?
- **Dữ liệu đã nhập:** giao dịch, tài khoản, danh mục, ngân sách và mục tiêu của bạn.
- **Cài đặt hiển thị:** ngôn ngữ, bảng màu, cỡ, bố cục, dấu và màu.

Cả hai đều được lưu ở dạng mã hóa (xem phần tiếp theo).

Bản thân các tệp sao kê không được lưu. Wallet Watch đọc giao dịch từ chúng, và tệp gốc vẫn ở nơi bạn đã chọn.

### Wallet Watch có thu thập dữ liệu phân tích hay hiển thị quảng cáo không?
Không. Không theo dõi, không phân tích, không quảng cáo và không báo cáo sự cố.

---

## Mã hóa

### Dữ liệu của tôi có được mã hóa không?
Có. Mọi thứ Wallet Watch lưu đều được mã hóa trước khi ghi vào bộ nhớ: giao dịch, tài khoản, danh mục, ngân sách, mục tiêu và cài đặt của bạn.

### Dữ liệu được mã hóa như thế nào?
- **Thuật toán mã hóa:** AES-256-GCM, một tiêu chuẩn được dùng rộng rãi. AES-256 giữ bí mật dữ liệu. GCM còn phát hiện tệp đã lưu có bị can thiệp hay không, nên dữ liệu bị thay đổi sẽ bị từ chối thay vì được tải.
- **Khóa:** một khóa dữ liệu ngẫu nhiên 256 bit, được tạo trên điện thoại khi bạn thiết lập khóa ứng dụng.
  - Khóa này không bao giờ được lưu nguyên dạng. Nó được khóa bằng mã hoặc hình mở khóa của bạn và bằng khóa màn hình điện thoại, và chỉ nằm trong bộ nhớ khi ứng dụng đang mở khóa.
  - Các lớp khóa đó dùng khóa lưu trong Android Keystore, vốn trên hầu hết điện thoại được bảo vệ bởi phần cứng an toàn tách biệt với phần còn lại của hệ thống.
  - Khóa bằng mã chỉ hoạt động khi điện thoại đang mở khóa. Khi điện thoại bị khóa, dữ liệu không thể giải mã, kể cả bởi Wallet Watch.
- **Ngẫu nhiên mới cho mỗi lần lưu:** mỗi lần lưu được mã hóa với một giá trị ngẫu nhiên mới, nên lưu cùng dữ liệu hai lần không bao giờ tạo ra cùng một tệp mã hóa.

### Nếu ai đó sao chép tệp từ điện thoại của tôi, họ có đọc được dữ liệu không?
Không. Họ chỉ có được dữ liệu đã mã hóa. Không có mã, hình mở khóa hay khóa màn hình của bạn, và không có những khóa không thể lấy ra khỏi Keystore của điện thoại, thì không thể giải mã.

### Mã hoặc hình mở khóa ứng dụng của tôi có được lưu không?
Không bao giờ. Thay vào đó, chính nó khóa khóa dữ liệu:
- mã hoặc hình mở khóa trước tiên được đưa qua PBKDF2-SHA256 với một muối ngẫu nhiên, được chỉnh để mỗi lần thử mất khoảng 0,7 giây trên điện thoại của bạn, khiến việc đoán trở nên chậm;
- sau đó kết quả được niêm phong bằng HMAC-SHA256, dùng một khóa thứ hai nằm trong Android Keystore và không thể xuất ra.

Khóa dữ liệu được khóa bằng kết quả đó. Vì vậy việc đoán chỉ có thể diễn ra trên điện thoại của bạn, từng lần thử chậm một, và nếu không có đúng mã hoặc hình mở khóa thì không thể khôi phục khóa dữ liệu, kể cả với người kiểm soát hoàn toàn điện thoại.

### Mở khóa bằng vân tay hoặc khuôn mặt được giữ an toàn như thế nào?
Phần cứng an toàn của điện thoại tự kiểm tra vân tay, khuôn mặt hoặc khóa màn hình của bạn, rồi mới cấp khóa mở dữ liệu, nên giả mạo thông báo "thành công" trên điện thoại bị can thiệp là không đủ. Điện thoại cũng giới hạn các lần thử sai lặp lại. Nếu bạn mở khóa bằng vân tay và gỡ khóa màn hình của điện thoại, Android sẽ xóa khóa đó và dữ liệu không thể mở lại được nữa.

### Điều gì xảy ra với mã hóa khi tôi xóa dữ liệu?
Việc xóa dữ liệu có hai bước:
1. Mọi bản sao của các tệp đã mã hóa được ghi đè bằng các byte ngẫu nhiên, rồi bị xóa.
2. Khóa dữ liệu được thay bằng một khóa mới.

Bộ nhớ điện thoại đôi khi vẫn giữ các mảnh cũ ngay cả sau khi tệp đã bị ghi đè. Nhưng khi khóa đã mất, không mảnh còn sót nào có thể được giải mã. Nếu bạn chọn giữ cài đặt, chúng sẽ được lưu lại bằng một khóa hoàn toàn mới.

---

## Bảo mật

### Làm sao khóa ứng dụng?
Wallet Watch luôn mở ở trạng thái khóa. Lần đầu sử dụng, bạn chọn cách mở khóa:
- **vân tay hoặc khuôn mặt**, với khóa màn hình điện thoại làm phương án dự phòng;
- **một mã** chỉ dành cho Wallet Watch, gồm 6 đến 8 chữ số (mã dễ đoán như 123456 không được chấp nhận);
- **một hình mở khóa** chỉ dành cho Wallet Watch, nối ít nhất 6 điểm.

Bạn có thể đổi lựa chọn này sau trong **Cài đặt → Khóa ứng dụng**. Bạn sẽ được yêu cầu xác nhận danh tính trước.

### Khi nào ứng dụng khóa lại?
Ngay khi bạn rời ứng dụng: chuyển sang ứng dụng khác, về màn hình chính hoặc tắt màn hình. Ứng dụng giữ trạng thái mở khóa trong chốc lát khi bạn đang chọn tệp để nhập hoặc chọn nơi lưu bản xuất. Điều này cũng áp dụng khi danh sách chia sẻ đang mở. Khi dùng nút quay lại trên bảng điều khiển, bạn sẽ được hỏi muốn **Thoát** ứng dụng hay **Khóa** nó, tức là giữ ứng dụng mở sau lớp khóa.

### Nếu ai đó cứ đoán mã hoặc hình mở khóa của tôi thì sao?
Sau 5 lần thử sai, mỗi lần thử sai tiếp theo sẽ phải chờ. Lần chờ đầu là 30 giây, và mỗi lần sau đó tăng gấp đôi, lên tới khoảng 32 phút. Thay đổi đồng hồ điện thoại không rút ngắn thời gian chờ. Mỗi lần thử cũng cần thêm công việc có chủ đích, nên việc đoán vẫn chậm ngay cả với người vượt qua được thời gian chờ.

### Tôi quên mã hoặc hình mở khóa. Giờ phải làm sao?
Chạm vào **Quên mã?** hoặc **Quên hình mở khóa?** trên màn hình khóa:
- **Nếu điện thoại của bạn có khóa màn hình:** xác nhận bằng khóa màn hình, rồi chọn cách mở khóa mới. Dữ liệu của bạn vẫn còn.
- **Nếu điện thoại của bạn không có khóa màn hình:** cách duy nhất để vào lại là xóa dữ liệu chi tiêu và bắt đầu lại từ đầu. Thao tác này không thể hoàn tác.

### Ai đó có thể chụp màn hình thông tin tài chính của tôi không?
Không. Chụp màn hình và quay màn hình bị chặn trong Wallet Watch, và ứng dụng hiện trống trong màn hình ứng dụng gần đây. Wallet Watch cũng ẩn cửa sổ nổi của các ứng dụng khác khi đang mở, nên chúng không thể được vẽ đè lên để lừa bạn chạm vào thứ gì đó.

### Ứng dụng hoặc trang web khác có thể xâm nhập Wallet Watch không?
Không. Chỉ trang tích hợp sẵn của chính Wallet Watch mới chạy được bên trong ứng dụng. Liên kết đến các trang khác và quyền truy cập vào các tệp khác đều bị chặn. Các tệp bạn chọn để nhập chỉ được mã của chính ứng dụng đọc.

### Làm sao xóa mọi thứ?
Vào **Cài đặt → Dữ liệu của bạn → Xóa toàn bộ dữ liệu của tôi**. Thao tác này xóa vĩnh viễn và an toàn các giao dịch, tài khoản, danh mục và mục tiêu của bạn, như mô tả trong "Điều gì xảy ra với mã hóa khi tôi xóa dữ liệu?". Bạn cũng có thể đánh dấu **Đặt lại cả cài đặt của tôi** để xóa cả bảng màu, cỡ, bố cục, dấu và màu danh mục. Thao tác này không thể hoàn tác.

Gỡ cài đặt Wallet Watch cũng xóa toàn bộ dữ liệu và khóa của ứng dụng.

---

## Phiên bản web

### Có phiên bản chạy trên trình duyệt web không?
Wallet Watch khởi đầu là một trang web, và phiên bản đó vẫn chạy được trên trình duyệt. Tuy nhiên, các biện pháp bảo vệ của ứng dụng điện thoại không áp dụng ở đó:
- không có khóa ứng dụng;
- không có mã hóa Keystore;
- không chặn chụp màn hình.

Trên trình duyệt, dữ liệu của bạn ở lại trong vùng lưu trữ riêng của trình duyệt đó trên máy tính và không được gửi đi đâu, nhưng không được mã hóa. Hãy dùng ứng dụng Android cho dữ liệu tài chính thật.

---

## Nhận trợ giúp

### Tôi có thể xem những thay đổi trong từng phiên bản ở đâu?
Số phiên bản nằm ở cuối Cài đặt. Nhật ký thay đổi (changelog) trên trang GitHub của dự án liệt kê mọi thay đổi trong từng phiên bản.

### Mã nguồn của Wallet Watch có công khai không?
Có. Toàn bộ mã nguồn có trên GitHub theo giấy phép PolyForm Noncommercial License 1.0.0. Bạn được tự do sử dụng, chỉnh sửa và chia sẻ cho mục đích cá nhân, nghiên cứu và các mục đích phi thương mại khác, nhưng không được bán hay kiếm tiền từ nó bằng bất kỳ cách nào khác. Ứng dụng dùng hai thư viện bên thứ ba, cả hai đều được tích hợp sẵn và giữ giấy phép riêng: pdf.js của Mozilla (Apache License 2.0) để đọc PDF, và flag-icons (MIT License) cho cờ ngôn ngữ.
