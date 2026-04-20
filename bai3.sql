

CREATE TABLE Drivers (
    id INT PRIMARY KEY,
    status VARCHAR(20),
    trust_score INT,
    distance_km DECIMAL(4,2)
);
INSERT INTO Drivers (id, status, trust_score, distance_km) VALUES
(1, 'AVAILABLE', 85, 1.50),
(2, 'AVAILABLE', 90, 1.50),
(3, 'BUSY', 95, 0.80),
(4, 'AVAILABLE', 70, 1.20),
(5, 'AVAILABLE', 88, 0.90),
(6, 'OFFLINE', 92, 0.70),
(7, 'AVAILABLE', 80, 2.00),
(8, 'AVAILABLE', 82, 0.90),
(9, 'AVAILABLE', 60, 1.00),
(10, 'AVAILABLE', 95, 1.20);


SELECT * FROM Drivers
WHERE 
	status = 'AVAILABLE'
    AND  trust_score >= 80 
ORDER BY 
	 distance_km ASC,
    trust_score DESC;
    
    /*
    Đầu tiên ta sẽ kiểm tra trạng thía status nếu là available thì ra tiếp tục kiểm trả trust_score và phải lớn hơn 80 
    
    sau đểu nếu mà thỏa mãn điều kiện ta sẽ đi sắp xếp với quãng đường là ngắn nhất và điểm số cao nhất nếu 2 quãng đường bằng nhau 
    
    */