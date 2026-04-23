-- Đề Bài: Hiện trạng & Nỗi đau: Bảng USERS của hệ thống hiện đang có 2 triệu bản ghi. Cột Phone ban đầu được thiết kế với kiểu dữ liệu là INT. 
-- Tuy nhiên, kiểu INT sẽ tự động cắt bỏ số 0 ở đầu (ví dụ 098 biến thành 98). Khách hàng liên tục phàn nàn vì không thể đăng nhập. Sếp yêu 
-- cầu bạn phải đổi kiểu dữ liệu của cột này sang VARCHAR(15).

-- Phân tích & Đề xuất: Đưa ra 2 giải pháp DDL để xử lý bài toán này
-- Giải pháp 1: Tạo ra một bảng mới với các cột phone được chỉnh đúng kiểu dữ liệu varchar sau đó truy vấn bản cũng và dùng insert điền 
-- vào bảng mới
-- Giải pháp 2: Dùng lệnh DDL alter đề modify lại kiểu dữ liệu của cột phone

-- So sánh và lựa chọn:
-- Ở giải pháp 1 sẽ tốn bộ nhớ và thời gian xử lý hơn khi phải đọc hết bảng cũ lấy ra và điền lại vào bảng mới nhưng giữ được toàn vẹn dữ
-- liệu còn ở giải pháp 2 thì sẽ có thể sửa lại kiểu dữ liệu không ảnh hưởng nhiều đến hiệu suất
-- => Lựa chọn giải pháp 2

-- Thực thi:

create database Users_DB;
use Users_DB;

create table users (
	user_id int primary key,
    phone int not null,
    pass_word varchar(20)
);

alter table users
modify phone varchar(15) not null unique;