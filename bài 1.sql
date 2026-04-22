create database session_07;
use session_07;
-- bài 1
-- khi sử dụng toán tử '=' khi Subquery và ông A có nhiều khóa học gây sập vì 
-- DB sẽ không thể biết được phải lấy dữ liệu giá từ khóa học nào nên gây ra lỗi
-- "Subquery returns more than 1 row".
-- câu lệnh hoàn chỉnh
select title ,price
from Courses
where price in (select price from Courses where intructor_id=5);