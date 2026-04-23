-- =============================================
-- BÀI 5: MODULE GIỎ HÀNG ĐIỆN TỬ (DML)
-- =============================================

-- 1. Xóa bảng cũ nếu có để làm mới
DROP TABLE IF EXISTS CART_ITEMS;

-- 2. Tạo bảng với các ràng buộc an toàn (Bẫy dữ liệu)
CREATE TABLE CART_ITEMS (
    CartItemID INT PRIMARY KEY AUTO_INCREMENT,
    UserID INT NOT NULL,
    ProductID INT NOT NULL,
    Quantity INT NOT NULL CHECK (Quantity > 0), -- Chốt chặn: Không cho phép số lượng âm hoặc bằng 0
    AddedDate DATETIME DEFAULT CURRENT_TIMESTAMP,
    -- Tạo khóa duy nhất kết hợp giữa User và Product để phục vụ việc cộng dồn
    UNIQUE KEY unique_user_product (UserID, ProductID)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 3. Tắt chế độ Safe Update để thao tác linh hoạt
SET SQL_SAFE_UPDATES = 0;

-- -------------------------------------------------------------
-- THỰC THI CÁC TÍNH NĂNG TRÊN APP
-- -------------------------------------------------------------

-- Tính năng 1: Add to cart (Thêm mới hoặc cộng dồn nếu đã có sẵn)
-- Ví dụ: Người dùng ID = 1 mua Sản phẩm ID = 101
INSERT INTO CART_ITEMS (UserID, ProductID, Quantity)
VALUES (1, 101, 1)
ON DUPLICATE KEY UPDATE Quantity = Quantity + 1;

-- Tính năng 2: View cart (Xem giỏ hàng của chính mình)
SELECT ProductID, Quantity, AddedDate 
FROM CART_ITEMS 
WHERE UserID = 1;

-- Tính năng 3: Update quantity (Thay đổi số lượng thành 5 món)
UPDATE CART_ITEMS 
SET Quantity = 5 
WHERE UserID = 1 AND ProductID = 101;

-- Tính năng 4: Remove item (Xóa món đồ khỏi giỏ hàng)
DELETE FROM CART_ITEMS 
WHERE UserID = 1 AND ProductID = 101;

-- -------------------------------------------------------------
-- 4. KIỂM TRA LẠI DỮ LIỆU CUỐI CÙNG
-- -------------------------------------------------------------
SELECT * FROM CART_ITEMS;

-- Bật lại chế độ Safe Update
SET SQL_SAFE_UPDATES = 1;