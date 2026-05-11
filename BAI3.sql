/*
Input :
	status: Trạng thái 
    trust_score: Điểm tín nhiệm 
    distance_km: Khoảng cách thực tế từ tài xế đến nhà hàng
    min_trust_score: Tham số động từ hệ thống 
Output:
	Danh sách tài xế thỏa mãn điều kiện, bao gồm các thông tin nhận diện::
    driver_id, name, distance_km, trust_score
    
    2. Phân rã luồng thực thi của Database Engine
		Mệnh đề WHERE :
		Database engine sẽ thực hiện lọc theo cơ chế Short-circuit evaluation. Khi ta dùng toán tử AND, tất cả các điều kiện phải trả về TRUE.
		Đầu tiên, nó quét các tài xế có status = 'AVAILABLE'.
		Sau đó, trong tập hợp đó, nó tiếp tục lọc những người có trust_score thỏa mãn điều kiện.
        
        Mệnh đề ORDER BY (Cơ chế Tie-breaker)
		Đây là kỹ thuật sắp xếp đa tầng (Multi-level sorting):
		Tầng 1 (Primary Sort): distance_km ASC. Đây là ưu tiên hàng đầu để đảm bảo đồ ăn còn nóng.
		Tầng 2 (Tie-breaker): Khi Tầng 1 có hai giá trị bằng nhau, database engine sẽ nhìn vào cột tiếp theo là trust_score DESC. Tài xế uy tín hơn sẽ được ưu tiên nhận đơn.

-Trong SQL, cách an toàn nhất là kết hợp logic:
trust_score >= 80 AND trust_score >= @min_trust_score
*/

SELECT 
    driver_id, 
    driver_name, 
    distance_km, 
    trust_score
FROM Drivers
WHERE status = 'AVAILABLE'
  AND trust_score >= 80 
  AND trust_score >= @min_trust_score
ORDER BY 
    distance_km ASC,     
    trust_score DESC;