-- định nghĩa derived table nhưu một bảng ảo tạo ra kết qủa của một câu lệnh select nằm trong mệnh đề from, chính vì vậy thì phải có bí danh cho bảng ảo để gọi tên
select sum(total_spent)
from (
    select student_id, sum(amount) as total_spent
    from payments
    group by student_id
    having sum(amount) > 10000000
) as report;