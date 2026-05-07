CREATE DATABASE ss07_ex02;
USE ss07_ex02;

SELECT SUM(total_spent)
FROM (
    SELECT student_id, SUM(amount) AS total_spent
    FROM Payments
    GROUP BY student_id
    HAVING SUM(amount) > 10000000
) AS Vip_Students; -- thêm alias  