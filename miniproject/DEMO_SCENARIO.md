# HỆ THỐNG QUẢN LÝ FLASH SALE & INVENTORY

## 📋 CÁC CHỨC NĂNG CHÍNH

### 1. **Quản lý Users (User Management)**
- Thêm, sửa, xóa người dùng
- Xem danh sách các user trong hệ thống
- Gán role cho user (admin, user)

### 2. **Quản lý Products (Product Management)**
- Thêm sản phẩm mới với giá và tồn kho
- Cập nhật thông tin sản phẩm (tên, giá)
- Xóa sản phẩm khỏi hệ thống
- Xem danh sách sản phẩm
- Cập nhật tồn kho (stock)

### 3. **Đặt Hàng Flash Sale (Order Placement)**
- Người dùng đặt hàng với nhiều sản phẩm
- Tự động kiểm tra tồn kho trước khi đặt hàng
- Hỗ trợ giao dịch đa tiền tệ (transaction support)
- Rollback tự động nếu có lỗi trong quá trình đặt hàng

### 4. **Báo Cáo & Thống Kê (Reports & Statistics)**
- Xem danh sách toàn bộ đơn hàng
- Xem doanh thu theo sản phẩm
- Thống kê người dùng và đơn hàng

### 5. **Xử Lý Đồng Thời (Concurrent Processing)**
- Hỗ trợ nhiều luồng đặt hàng cùng lúc
- Kiểm soát stock an toàn trong môi trường đa luồng
- Đảm bảo tính nhất quán dữ liệu (Data Consistency)

---

## 🎬 KỊ BẢN DEMO

### **PHẦN 1: QUẢN LÝ USERS**

**Demo 1.1: Thêm người dùng mới**
- Admin thêm 3 người dùng mới: "john_doe", "jane_smith", "mike_johnson" vào hệ thống. Mỗi user được gán mật khẩu và role tương ứng (user hoặc admin).

**Demo 1.2: Xem danh sách người dùng**
- Hệ thống hiển thị toàn bộ user_id, username, role và thời gian tạo tài khoản. Dữ liệu được sắp xếp theo thứ tự ID tăng dần.

**Demo 1.3: Sửa thông tin người dùng**
- Admin cập nhật role của "john_doe" từ "user" thành "admin". Hệ thống ghi nhận thay đổi và cập nhật trong database.

🔄 **Expected Result**: Toàn bộ thông tin user được quản lý linh hoạt, sẵn sàng cho quá trình đặt hàng.

---

### **PHẦN 2: QUẢN LÝ SẢN PHẨM**

**Demo 2.1: Thêm sản phẩm (Flash Sale items)**
- Quản trị viên thêm 4 sản phẩm chạy Flash Sale:
  - "Laptop Gaming" - Giá: 15,000,000 VNĐ - Stock: 10 cái
  - "iPhone 15 Pro" - Giá: 25,000,000 VNĐ - Stock: 5 cái
  - "iPad Air" - Giá: 12,000,000 VNĐ - Stock: 15 cái
  - "Apple Watch" - Giá: 8,000,000 VNĐ - Stock: 20 cái

**Demo 2.2: Xem danh sách sản phẩm**
- Hệ thống hiển thị tất cả sản phẩm với thông tin product_id, product_name, price, stock, và ngày tạo. Người dùng có thể kiểm tra hàng có sẵn trước khi đặt hàng.

**Demo 2.3: Cập nhật tồn kho sản phẩm**
- Sau khi nhập hàng thêm, quản lý cập nhật stock cho "Laptop Gaming" từ 10 lên 20 cái. Hệ thống ghi nhận thay đổi tức thì.

**Demo 2.4: Sửa giá sản phẩm**
- Admin giảm giá "iPhone 15 Pro" từ 25,000,000 xuống 22,000,000 VNĐ để khuyến khích bán hàng. Giá mới được áp dụng cho các đơn hàng tiếp theo.

🔄 **Expected Result**: Danh sách sản phẩm được cập nhật đầy đủ, tồn kho chính xác, sẵn sàng cho Flash Sale.

---

### **PHẦN 3: FLASH SALE - ĐẶT HÀNG BÌNH THƯỜNG**

**Demo 3.1: Đặt hàng đơn giản - User 1**
- Người dùng "john_doe" (user_id=1) muốn mua 2 chiếc "Laptop Gaming" (product_id=1).
- Hệ thống kiểm tra: Stock hiện tại là 20 cái, đủ cho đơn hàng 2 cái ✓
- Tính tổng tiền: 2 × 15,000,000 = 30,000,000 VNĐ
- Tạo order_id, lưu thông tin order_details, cập nhật stock xuống 18 cái
- Thông báo: "Đặt hàng thành công! ID = 1"

**Demo 3.2: Đặt hàng đơn giản - User 2**
- Người dùng "jane_smith" (user_id=2) mua 1 chiếc "iPhone 15 Pro" (product_id=2) và 2 chiếc "Apple Watch" (product_id=4).
- Hệ thống kiểm tra stock cho cả 2 sản phẩm: đủ hàng ✓
- Tính tổng tiền: 1 × 22,000,000 + 2 × 8,000,000 = 38,000,000 VNĐ
- Tạo order_id=2 và cập nhật stock tương ứng
- Thông báo thành công với chi tiết đơn hàng

🔄 **Expected Result**: Các đơn hàng được tạo thành công, stock được cập nhật chính xác, doanh số bán hàng tăng lên.

---

### **PHẦN 4: FLASH SALE - TỌA ĐỘ CẬP NHẬT CÁC ERROR**

**Demo 4.1: Lỗi - Stock không đủ**
- Người dùng "mike_johnson" (user_id=3) cố gắng mua 25 chiếc "iPad Air" (product_id=3).
- Hệ thống kiểm tra: Stock hiện tại = 15 cái, yêu cầu = 25 cái ✗
- Lỗi được phát hiện: "Không đủ hàng cho product_id: 3"
- Giao dịch bị rollback, stock vẫn giữ nguyên 15 cái
- Thông báo lỗi: "Đặt hàng thất bại: Không đủ hàng cho product_id: 3"

**Demo 4.2: Lỗi - Sản phẩm không tồn tại**
- Người dùng cố gắng mua sản phẩm với product_id=99 (không tồn tại).
- Hệ thống kiểm tra database: không tìm thấy sản phẩm ✗
- Lỗi được phát hiện: "Sản phẩm không tồn tại: 99"
- Giao dịch bị rollback, không tạo order mới
- Thông báo lỗi rõ ràng cho người dùng

🔄 **Expected Result**: Hệ thống kiểm soát lỗi tốt, không để tình trạng stock âm hoặc đơn hàng lỏng lẽo xảy ra.

---

### **PHẦN 5: FLASH SALE - ĐỘI THỤ ĐA LUỒNG (Concurrent Test)**

**Demo 5.1: Mô phỏng Flash Sale với 50 người dùng cùng lúc**
- Tạo 50 luồng (threads), mỗi luồng đại diện cho 1 người dùng.
- Tất cả 50 người dùng cùng thời điểm muốn mua "Laptop Gaming" (product_id=1), mỗi người mua 1 cái.
- Stock ban đầu của "Laptop Gaming" = 20 cái ✓

**Demo 5.2: Xử lý đồng thời và rollback lỗi**
- 20 luồng đầu tiên đặt hàng thành công → stock giảm từ 20 → 0.
- 30 luồng tiếp theo phát hiện stock = 0 → gặp lỗi "Không đủ hàng".
- Mỗi luồng lỗi sẽ rollback giao dịch của nó, đảm bảo không có dữ liệu không nhất quán.
- Hệ thống không bao giờ để stock "âm" (< 0) xảy ra.

**Demo 5.3: Kiểm tra kết quả sau Flash Sale**
- Query: `SELECT COUNT(*) FROM orders;` → Kết quả = 20 (đơn hàng thành công).
- Query: `SELECT stock FROM products WHERE product_id = 1;` → Kết quả = 0 (hết hàng).
- Tất cả 50 luồng đã hoàn thành (latch.await() xong), executor shutdown.
- Thông báo: "TEST DONE!"

🔄 **Expected Result**: 
- ✓ 20 order tạo thành công
- ✓ 30 order thất bại do stock không đủ
- ✓ Stock bằng 0 (không bao giờ âm)
- ✓ Tính nhất quán dữ liệu được bảo vệ trong môi trường đa luồng

---

### **PHẦN 6: BÁO CÁO & THỐNG KÊ**

**Demo 6.1: Xem lịch sử tất cả đơn hàng**
- Hệ thống liệt kê tất cả các order với thông tin: order_id, username của user, total tiền, order_date.
- Cho phép lọc theo ngày hoặc người dùng nếu cần.

**Demo 6.2: Tính doanh thu theo sản phẩm**
- Sử dụng stored procedure `CalculateProductRevenue(product_id)` để tính tổng doanh thu.
- Ví dụ: `CalculateProductRevenue(1)` → Tính tổng doanh thu từ "Laptop Gaming" (product_id=1).
- Kết quả: Doanh thu = 30,000,000 + 30,000,000 + ... (tổng tất cả bán được)

**Demo 6.3: Thống kê đơn hàng theo user**
- Xem user "john_doe" đã đặt mấy đơn hàng, tổng tiền đã chi tiêu.
- Dữ liệu giúp đánh giá độ trung thành của khách hàng.

🔄 **Expected Result**: Các báo cáo được tạo chính xác, hỗ trợ quyết định kinh doanh.

---

## 📊 TÓRA TẮT QUY TRÌNH DEMO

```
[Database Setup]
    ↓
[PHẦN 1: User Management] → Tạo users
    ↓
[PHẦN 2: Product Management] → Thêm 4 sản phẩm Flash Sale
    ↓
[PHẦN 3: Normal Orders] → User 1, 2 đặt hàng thành công
    ↓
[PHẦN 4: Error Handling] → Mô phỏng lỗi (stock không đủ, product không tồn tại)
    ↓
[PHẦN 5: Concurrent Test] → 50 threads cái hàng cùng lúc
    ↓
[PHẦN 6: Reports] → Xem báo cáo doanh số
    ↓
[Verify Results] ✓ 20 orders created, Stock = 0, No negative stock
```

---

## 🎯 MỤC ĐÍCH DEMO

✅ Chứng minh hệ thống quản lý inventory đúng cách  
✅ Xác thực transaction rollback hoạt động trong trường hợp lỗi  
✅ Kiểm tra đồng thời (concurrency) an toàn với Flash Sale  
✅ Đảm bảo dữ liệu luôn nhất quán ngay cả trong môi trường đa luồng  
✅ Minh họa báo cáo & thống kê hoạt động đầy đủ  

---

## 🛠️ CÔNG NGHỆ SỬ DỤNG

- **Language**: Java
- **Database**: MySQL (Flash_Sale)
- **Pattern**: DAO (Data Access Object)
- **Concurrency**: ExecutorService, CountDownLatch
- **Transaction**: ACID Compliance
- **Connection Pool**: DatabaseConnectionManager
