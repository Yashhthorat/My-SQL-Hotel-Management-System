-- Q1.The accounts team wants to check payments made via UPI to measure digital adoption.
select *
from Payments
where PaymentMethod = 'UPI';

-- Q2. List all unique first names of customers for a duplicate check.
select distinct FirstName
from Customers;-

-- Q3. Delete all rooms with Capacity = 1.
delete from Rooms
where Capacity = 1;

-- Q4. Display each customer’s name and phone number together using CONCAT.
select concat(FirstName, ' ', LastName, ' - ', Phone) as CustomerContact
from Customers;

-- Q5. The booking office wants to see bookings where RoomID = 10 using a Rooms subquery.
select *
from Bookings
where RoomID = 10;

-- Q6. Identify rooms whose Capacity is greater than the average Capacity of all rooms.
select *
from Rooms
where Capacity > (
    select avg(Capacity)
    from Rooms
);

-- Q7. Create a VIEW StaffContact showing Staff FirstName, LastName, Role, and Phone.
create view StaffContact as
select FirstName, LastName, Role, Phone
from Staff;

-- Q8. The receptionist wants to offer Suite rooms under ₹7000 to business travelers.
select *
from Rooms
where RoomType = 'Suite'
and PricePerNight < 7000;

-- Q9. The admin wants to see email addresses sorted by LastName from the Customers table.
select Email
from Customers
order by LastName;

-- Q10. Show staff full names combined into one column.
select concat(FirstName, ' ', LastName) as FullName
from Staff;

-- Q11. Display all payment details in one line using CONCAT_WS.
select concat_ws(' - ', PaymentID, PaymentMethod, Amount) as PaymentDetails
from Payments;

-- Q12. The hotel wants to display the 2 most expensive rooms for VIP guests.
select *
from Rooms
order by PricePerNight desc
limit 2;

-- Q13. Show each BookingID with its CheckIn and CheckOut dates combined.
select concat_ws(' - ', BookingID, CheckInDate, CheckOutDate) as BookingDetails
from Bookings;

-- Q14. Finance wants to calculate the average Amount per PaymentMethod.
select PaymentMethod, avg(Amount) as AverageAmount
from Payments
group by PaymentMethod;

-- Q15. The analytics team wants to find the city where average CustomerID is greater than 50.
select City, avg(CustomerID) as AverageCustomerID
from Customers
group by City
having avg(CustomerID) > 50;

-- Q16. Find bookings where TotalAmount exceeds the average TotalAmount.
select *
from Bookings
where TotalAmount > (
    select avg(TotalAmount)
    from Bookings
);

-- Q17. Display the last 2 added rooms from the Rooms table.
select *
from Rooms
order by RoomID desc
limit 2;

-- Q18. The cashier wants a report of payments where Amount < ₹1500.
select *
from Payments
where Amount < 4500;

-- Q19. Management wants to list all customers who have made more than 5 bookings.
select CustomerID, count(*) as BookingCount
from Bookings
group by CustomerID
having count(*) > 5;

-- Q20. Identify customers who live in the same city using Customers self join.
select
    c1.CustomerID as Customer1ID,
    c1.FirstName as Customer1Name,
    c2.CustomerID as Customer2ID,
    c2.FirstName as Customer2Name,
    c1.City
from Customers c1
join Customers c2
    on c1.City = c2.City
    and c1.CustomerID < c2.CustomerID;
    
-- Q21. Show the total revenue handled by each StaffID.
select StaffID, sum(TotalAmount) as TotalRevenue
from Bookings
group by StaffID;

-- Q22. The manager wants to see all customers from Mumbai.
select *
from Customers
where City = 'Mumbai';

-- Q23. Display the 3 lowest booking amounts.
select *
from Bookings
order by TotalAmount asc
limit 3;

-- Q24. Insert 5 new room records with type, price, and capacity into the Rooms table.
insert into Rooms (RoomType, PricePerNight, Capacity)
values
('Single', 2000, 1),
('Double', 3000, 2),
('Deluxe', 4500, 2),
('Suite', 6500, 3),
('Family', 7500, 4);

-- Q25. Show all unique CustomerIDs from bookings.
select distinct CustomerID
from Bookings;

-- Q26. Create a trigger to automatically delete a payment when its corresponding booking is deleted.
delimiter $$

create trigger DeletePaymentAfterBooking
after delete on Bookings
for each row
begin
    delete from Payments
    where BookingID = OLD.BookingID;
end $$

delimiter ;

-- Q27. The marketing team wants to update the FirstName of CustomerID = 30 to 'Rahul'.
update Customers
set FirstName = 'Rahul'
where CustomerID = 3;

-- Q28. List all bookings ordered by CheckInDate.
select *
from Bookings
order by CheckInDate;

-- Q29. Show all rooms where capacity is greater than 2.
select *
from Rooms
where Capacity > 2;

-- Q30. List staff emails ordered by their roles.
select Email
from Staff
order by Role;
 
-- Q31. Display each customer’s full name and city using CONCAT_WS.
select concat_ws(' ', FirstName, LastName) as FullName,
       City;

-- Q32. Show the first 4 customers’ full names only.
select concat(FirstName, ' ', LastName) as FullName
from Customers
limit 4;

-- Q33. Show each staff’s role with their full name.
select Role,
       concat(FirstName, ' ', LastName) as FullName
from Staff;

-- Q34. Management wants to find the average StaffID per role.
select Role, avg(StaffID) as AverageStaffID
from Staff
group by Role;

-- Q35. List all bookings handled by StaffID = 2.
select *
from Bookings
where StaffID = 2;

-- Q36. Display the first 3 staff alphabetically by their first names.
select *
from Staff
order by FirstName asc
limit 3;

-- Q37. The front desk manager wants to see customers where FirstName = 'Amit' AND City = 'Nagpur'.
select *
from Customers
where FirstName = 'Amit'
and City = 'Nagpur';

-- Q38. Show all unique payment methods in descending order.
select distinct PaymentMethod
from Payments
order by PaymentMethod desc;

-- Q39. Insert 5 staff members into the Staff table with their role, phone, and email.
insert into Staff (FirstName, LastName, Role, Phone, Email)
values
('Rahul', 'Sharma', 'Manager', '9876543210', 'rahul@hotel.in'),
('Priya', 'Patil', 'Receptionist', '9876543211', 'priya@hotel.in'),
('Amit', 'Joshi', 'Chef', '9876543212', 'amit@hotel.in'),
('Sneha', 'More', 'Waiter', '9876543213', 'sneha@hotel.in'),
('Rohan', 'Kale', 'Manager', '9876543214', 'rohan@hotel.in');

-- Q40. The hotel manager wants to review bookings where CheckInDate is after '2024-01-01'.
select *
from Bookings
where CheckInDate > '2024-01-01';

-- Q41. List all customers whose FirstName is 'Rahul'.
select *
from Customers
where FirstName = 'Rahul';

-- Q42. Show all unique room types offered by the hotel.
select distinct RoomType
from Rooms;

-- Q43. Identify customers who spent more than 50,000 in total.
select CustomerID, sum(TotalAmount) as TotalSpent
from Bookings
group by CustomerID
having sum(TotalAmount) > 10000;

-- Q44. Delete all customers from the city 'TestCity'.
delete from Customers
where City = 'TestCity';

-- Q45. Find rooms that have the same PricePerNight using Rooms self join.
select
    r1.RoomID as Room1,
    r2.RoomID as Room2,
    r1.PricePerNight
from Rooms r1
join Rooms r2
    on r1.PricePerNight = r2.PricePerNight
    and r1.RoomID < r2.RoomID;
    
-- Q46. The manager wants to see staff whose Email ends with '@tcs.in'.
select *
from Staff
where Email like '%@tcs.in';

-- Q47. The analytics team wants to list all cities where maximum CustomerID is more than 100.
select City, max(CustomerID) as MaximumCustomerID
from Customers
group by City
having max(CustomerID) > 100;

-- Q48. Show all unique capacities in descending order.
select distinct Capacity
from Rooms
order by Capacity desc;

-- Q49. List staff working as Managers.
select *
from Staff
where Role = 'Manager';

-- Q50. Display each payment’s ID, Method, Amount in one line.
select concat_ws(' - ', PaymentID, PaymentMethod, Amount) as PaymentDetails
from Payments;

-- Q51. First 4 payments
select *
from Payments
limit 4;

-- Q52. Rooms between ₹2000 and ₹4000
select *
from Rooms
where PricePerNight between 2000 and 4000;

-- Q53. Bookings ordered by CheckInDate
select *
from Bookings
order by CheckInDate;

-- Q54. Unique CustomerIDs from bookings
select distinct CustomerID
from Bookings;

-- Q55. Insert 5 customers
insert into Customers (FirstName, LastName, City, Phone, Email)
values
('Aarav', 'Shah', 'Mumbai', '9811111111', 'aarav@gmail.com'),
('Neha', 'Patil', 'Pune', '9822222222', 'neha@gmail.com'),
('Vikas', 'Joshi', 'Delhi', '9833333333', 'vikas@gmail.com'),
('Pooja', 'Kale', 'Chennai', '9844444444', 'pooja@gmail.com'),
('Karan', 'More', 'Nagpur', '9855555555', 'karan@gmail.com');

-- Q56. Last 2 staff hired
select *
from Staff
order by StaffID desc
limit 2;

-- Q57. Rooms priced higher than maximum price of capacity-2 rooms
select *
from Rooms
where PricePerNight > (
    select max(PricePerNight)
    from Rooms
    where Capacity = 2
);

-- Q58. Staff whose role is not Chef
select *
from Staff
where Role <> 'Chef';

-- Q59. Unique cities descending
select distinct City
from Customers
order by City desc;

-- Q60. Phone number of Waiter
select Phone
from Staff
where Role = 'Waiter';
 
-- Q61. Last 2 bookings
select *
from Bookings
order by BookingID desc
limit 2;

-- Q62. Customers from Delhi or Chennai
select *
from Customers
where City in ('Delhi', 'Chennai');

-- Q63. Rooms where RoomType is not Family
select *
from Rooms
where RoomType <> 'Family';

-- Q64. Staff emails ordered by role
select Email
from Staff
order by Role;

-- Q65. Unique payment methods
select distinct PaymentMethod
from Payments;

-- Q66.Phone starts with 98
select *
from Customers
where Phone like '98%';

-- Q67. Three cheapest rooms
select *
from Rooms
order by PricePerNight asc
limit 3;

-- Q68. Last 2 payments
select *
from Payments
order by PaymentID desc
limit 2;

-- Q69. Unique customer cities
select distinct City
from Customers;

-- Q70. Bookings where TotalAmount > 5000
select *
from Bookings
where TotalAmount > 5000;

-- Q71. Staff role and email in one column
select concat_ws(' - ', Role, Email) as StaffDetails
from Staff;

-- Q72. First 4 staff full names
select concat(FirstName, ' ', LastName) as FullName
from Staff
limit 4;

-- Q73. Bookings greater than all bookings of CustomerID 10
select *
from Bookings
where TotalAmount > all (
    select TotalAmount
    from Bookings
    where CustomerID = 5
);

-- Q74. Rooms with capacity >= 3
select *
from Rooms
where Capacity >= 3;

-- Q75. RoomType and Price of Suite rooms
select RoomType, PricePerNight
from Rooms
where RoomType = 'Suite';

-- Q76. Payments between ₹2000 and ₹7000
select *
from Payments
where Amount between 2000 and 7000;

-- Q77. Insert 5 bookings
insert into Bookings
(CustomerID, RoomID, StaffID, CheckInDate, CheckOutDate, TotalAmount)
values
(1, 1, 1, '2024-06-01', '2024-06-03', 5000),
(2, 2, 2, '2024-06-05', '2024-06-07', 7000),
(3, 3, 3, '2024-06-10', '2024-06-12', 9000),
(4, 4, 4, '2024-06-15', '2024-06-18', 15000),
(5, 5, 5, '2024-06-20', '2024-06-22', 12000);

-- Q78. Three lowest payments
select *
from Payments
order by Amount asc
limit 3;

-- Q79. BookingID and TotalAmount using CONCAT
select concat('Booking ID: ', BookingID, ', Amount: ', TotalAmount) as BookingDetails
from Bookings;

-- Q80. Unique RoomIDs descending
select distinct RoomID
from Bookings
order by RoomID desc;

-- Q81. RoomType and Price using CONCAT_WS
select concat_ws(' - ', RoomType, PricePerNight) as RoomDetails
from Rooms;

-- Q82. Delete bookings handled by StaffID 3
delete from Bookings
where StaffID = 3;

-- Q83. First names longer than 5 characters
select *
from Customers
where length(FirstName) > 5;

-- Q84. Unique staff roles
select distinct Role
from Staff;

-- Q85. Rooms with capacity > 2
select *
from Rooms
where Capacity > 2;

-- Q86. PaymentID with Amount
select concat(PaymentID, ' - ', Amount) as PaymentDetails
from Payments;

-- Q87. Card payments
select *
from Payments
where PaymentMethod = 'Card';

-- Q88. Delete customers whose email ends @test.com
delete from Customers
where Email like '%@test.com';

-- Q89. Bookings with CheckOutDate before 2023-12-31
select *
from Bookings
where CheckOutDate < '2023-12-31';

-- Q90. Rooms with capacity = 2
select *
from Rooms
where Capacity = 2;
 
-- Q91. Unique capacities descending
select distinct Capacity
from Rooms
order by Capacity desc;

-- Q92. Minimum TotalAmount
select min(TotalAmount) as MinimumTotalAmount
from Bookings;

-- Q93. Rooms ordered by capacity ascending
select *
from Rooms
order by Capacity asc;

-- Q94. BookingID and TotalAmount
select concat(BookingID, ' - ', TotalAmount) as BookingDetails
from Bookings;

-- Q95. Capacity = 4 and price > ₹6000
select *
from Rooms
where Capacity = 4
and PricePerNight > 6000;

-- Q96. Staff full names
select concat(FirstName, ' ', LastName) as FullName
from Staff;

-- Q97. Bookings above ₹10,000
select *
from Bookings
where TotalAmount > 10000;

-- Q98. Unique payment methods descending
select distinct PaymentMethod
from Payments
order by PaymentMethod desc;

-- Q99. Staff sharing same role — Self Join
select
    s1.StaffID as Staff1ID,
    concat(s1.FirstName, ' ', s1.LastName) as Staff1Name,
    s2.StaffID as Staff2ID,
    concat(s2.FirstName, ' ', s2.LastName) as Staff2Name,
    s1.Role
from Staff s1
join Staff s2
    on s1.Role = s2.Role
    and s1.StaffID < s2.StaffID;
    
-- Q100. Customer name and booking TotalAmount using JOIN
select
    concat(c.FirstName, ' ', c.LastName) as CustomerName,
    b.TotalAmount
from Customers c
join Bookings b
    on c.CustomerID = b.CustomerID;
    
-- Q101. First 4 bookings
select *
from Bookings
limit 4;

-- Q102. Unique staff first names
select distinct FirstName
from Staff;

-- Q103. Insert 5 rooms
insert into Rooms (RoomType, PricePerNight, Capacity)
values
('Single', 2200, 1),
('Double', 3200, 2),
('Deluxe', 4800, 2),
('Suite', 6800, 3),
('Family', 7800, 4);

-- Q104. Customer full name and city
select concat_ws(' ', FirstName, LastName, City) as CustomerDetails
from Customers;

-- Q105. Unique cities descending
select distinct City
from Customers
order by City desc;

-- Q106. Cities where maximum CustomerID > 100
select City, max(CustomerID) as MaximumCustomerID
from Customers
group by City
having max(CustomerID) > 5;

-- Q107. Staff named Priya
select *
from Staff
where FirstName = 'Priya';

-- Q108. Last 2 staff members
select *
from Staff
order by StaffID desc
limit 2;

-- Q109. Create BookingSummary VIEW
create view BookingSummary as
select BookingID, CustomerID, RoomID, TotalAmount
from Bookings;

-- Q110. Unique RoomIDs descending
select distinct RoomID
from Bookings
order by RoomID desc;

-- Q111. Staff role with full name
select Role,
       concat(FirstName, ' ', LastName) as FullName
from Staff;

-- Q112. Suite rooms under ₹7000
select *
from Rooms
where RoomType = 'Suite'
and PricePerNight < 7000;

-- Q113. First 3 staff alphabetically
select *
from Staff
order by FirstName asc
limit 3;

-- Q114. Bookings ordered by CheckInDate
select *
from Bookings
order by CheckInDate;

-- Q115. Unique StaffIDs from bookings
select distinct StaffID
from Bookings;

-- Q116. First 4 customer full names
select concat(FirstName, ' ', LastName) as FullName
from Customers
limit 4;

-- Q117. Unique room types
select distinct RoomType
from Rooms;

-- Q118. Phone number of Waiter
select Phone
from Staff
where Role = 'Waiter';

-- Q119. Bookings > ₹5000
select *
from Bookings
where TotalAmount > 5000;

-- Q120. Change StaffID 12 to Senior Manager
update Staff
set Role = 'Senior Manager'
where StaffID = 12;
 
-- Q121. Staff working as Managers
select *
from Staff
where Role = 'Manager';

-- Q122. Last 2 registered customers
select *
from Customers
order by CustomerID desc
limit 2;

-- Q123. BookingID and TotalAmount
select concat(BookingID, ' - ', TotalAmount) as BookingDetails
from Bookings;

-- Q124. Insert 5 staff
insert into Staff (FirstName, LastName, Role, Phone, Email)
values
('Aditya', 'Shinde', 'Manager', '9866666661', 'aditya@hotel.in'),
('Kavya', 'Deshmukh', 'Receptionist', '9866666662', 'kavya@hotel.in'),
('Nikhil', 'Jadhav', 'Chef', '9866666663', 'nikhil@hotel.in'),
('Riya', 'Kulkarni', 'Waiter', '9866666664', 'riya@hotel.in'),
('Sahil', 'Pawar', 'Manager', '9866666665', 'sahil@hotel.in');

-- Q125. Suite RoomType and Price
select RoomType, PricePerNight
from Rooms
where RoomType = 'Suite';

-- Q126. Delete payments for BookingID 15
delete from Payments
where BookingID = 15;

-- Q127. Unique capacities descending
select distinct Capacity
from Rooms
order by Capacity desc;

-- Q128. First 4 rooms alphabetically by RoomType
select *
from Rooms
order by RoomType asc
limit 4;

-- Q129. Payments below ₹1500
select *
from Payments
where Amount < 1500;

-- Q130. BookingID and TotalAmount
select concat(BookingID, ' - ', TotalAmount) as BookingDetails
from Bookings;

-- Q131. Last 2 rooms
select *
from Rooms
order by RoomID desc
limit 2;

-- Q132. Amit from Nagpur
select *
from Customers
where FirstName = 'Amit'
and City = 'Nagpur';

-- Q133. Insert 5 customers
insert into Customers (FirstName, LastName, City, Phone, Email)
values
('Rohit', 'Sharma', 'Mumbai', '9861111111', 'rohit@gmail.com'),
('Anjali', 'Patil', 'Pune', '9862222222', 'anjali@gmail.com'),
('Suresh', 'Kale', 'Delhi', '9863333333', 'suresh@gmail.com'),
('Meera', 'Joshi', 'Chennai', '9864444444', 'meera@gmail.com'),
('Akash', 'More', 'Nagpur', '9865555555', 'akash@gmail.com');

-- Q134. Staff full names
select FirstName, ' ', LastName as FullName
from Staff;

-- Q135. Room details separated by commas
select RoomID, RoomType, PricePerNight, Capacity as RoomDetails
from Rooms;

-- Q136. Customer name and phone using CONCAT
select FirstName, ' ', LastName, ' - ', Phone as CustomerDetails
from Customers;

-- Q137. Payment details using CONCAT_WS
select  PaymentID, PaymentMethod, Amount as PaymentDetails
from Payments;

-- Q138. Last 2 bookings
select *
from Bookings
order by BookingID desc
limit 2;

-- Q139. Payments ordered by PaymentDate
select *
from Payments
order by PaymentDate;

-- Q140. Two highest payments
select *
from Payments
order by Amount desc
limit 2;

-- Q141. Customers named Rahul
select *
from Customers
where FirstName = 'Rahul';

-- Q142. PaymentID with payment method
select PaymentID, ' - ', PaymentMethod as PaymentDetails
from Payments;

-- Q143. Payment methods used more than 5 times
select PaymentMethod, count(*) as PaymentCount
from Payments
group by PaymentMethod
having count(*) > 3;

-- Q144. Two most expensive rooms
select *
from Rooms
order by PricePerNight desc
limit 2;

-- Q145. RoomType and Price using CONCAT_WS
select RoomType, PricePerNight as RoomDetails
from Rooms;

-- Q146. First 3 staff alphabetically
select *
from Staff
order by FirstName asc
limit 3;

-- Q147. Bookings handled by StaffID 2
select *
from Bookings
where StaffID = 2;

-- Q148. City where average CustomerID > 50
select City, avg(CustomerID) as AverageCustomerID
from Customers
group by City
having avg(CustomerID) > 50;

-- Q149. Two most expensive rooms
select *
from Rooms
order by PricePerNight desc
limit 2;

-- Q150. Unique customer first names
select distinct FirstName
from Customers;

-- Q151. Unique roles descending
select distinct Role
from Staff
order by Role desc;

-- Q152. Rooms above average capacity
select *
from Rooms
where Capacity > (
    select avg(Capacity)
    from Rooms
);

-- Q153. Rooms by capacity ascending
select *
from Rooms
order by Capacity asc;

-- Q154. First 4 payments
select *
from Payments
limit 4;

-- Q155. Payment ID, Method, Amount
select PaymentID, PaymentMethod, Amount as PaymentDetails
from Payments;

-- Q156. Bookings > ₹5000
select *
from Bookings
where TotalAmount > 5000;

-- Q157. Customers whose CustomerID is above average
select *
from Customers
where CustomerID > (
    select avg(CustomerID)
    from Customers
);

-- Q158. Staff whose role is not Chef
select *
from Staff
where Role <> 'Chef';

-- Q159. Bookings above ₹10,000
select *
from Bookings
where TotalAmount > 10000;

-- Q160. Staff role with full name
select Role,
       concat(FirstName, ' ', LastName) as FullName
from Staff;

-- Q161. Staff sharing same role
select
    s1.StaffID as Staff1ID,
    concat(s1.FirstName, ' ', s1.LastName) as Staff1Name,
    s2.StaffID as Staff2ID,
    concat(s2.FirstName, ' ', s2.LastName) as Staff2Name,
    s1.Role
from Staff s1
join Staff s2
    on s1.Role = s2.Role
    and s1.StaffID < s2.StaffID;

-- Q162. Customer Name and Payment Amount using 3-table JOIN
select
    c.FirstName, ' ', c.LastName as CustomerName,
    p.Amount
from Customers c
join Bookings b
    on c.CustomerID = b.CustomerID
join Payments p
    on b.BookingID = p.BookingID;

-- Q163. Bookings > ₹5000
select *
from Bookings
where TotalAmount > 5000;

-- Q164. Customers whose phone starts with 98
select *
from Customers
where Phone like '98%';

-- Q165. Customers living in same city
select
    c1.CustomerID as Customer1ID,
    c2.CustomerID as Customer2ID,
    c1.City
from Customers c1
join Customers c2
    on c1.City = c2.City
    and c1.CustomerID < c2.CustomerID;

-- Q166. Bookings with Checkout before 2023-12-31
select *
from Bookings
where CheckOutDate < '2023-12-31';

-- Q167. Unique StaffIDs from bookings
select distinct StaffID
from Bookings;

-- Q168. Create OnlinePayments VIEW
create view OnlinePayments as
select *
from Payments
where PaymentMethod = 'Online';

-- Q169. Unique payment methods descending
select distinct PaymentMethod
from Payments
order by PaymentMethod desc;

-- Q170. Payment ID with Amount
select PaymentID, Amount as PaymentDetails
from Payments;

-- Q171. Unique RoomIDs descending
select distinct RoomID
from Bookings
order by RoomID desc;

-- Q172. Cities where maximum CustomerID > 100
select City, max(CustomerID) as MaximumCustomerID
from Customers
group by City
having max(CustomerID) > 8;

-- Q173. Staff emails ordered by role
select Email
from Staff
order by Role;

-- Q174. Bookings above average TotalAmount
select *
from Bookings
where TotalAmount > (
    select avg(TotalAmount)
    from Bookings
);

-- Q175. Rooms with PricePerNight > ₹5000
select *
from Rooms
where PricePerNight > 5000;

-- Q176. Unique capacities descending
select distinct Capacity
from Rooms
order by Capacity desc;

-- Q177. First 4 rooms alphabetically
select *
from Rooms
order by RoomType asc
limit 4;

-- Q178. Unique staff first names
select distinct FirstName
from Staff;

-- Q179. Rooms priced higher than maximum price of capacity-2 rooms
select *
from Rooms
where PricePerNight > (
    select max(PricePerNight)
    from Rooms
    where Capacity = 2
);

-- Q180. Unique cities descending
select distinct City
from Customers
order by City desc;

-- Q181. Bookings where TotalAmount > 5000
select *
from Bookings
where TotalAmount > 5000;

-- Q182. PaymentID, Customer Name and BookingID for Credit Card
select
    p.PaymentID, c.FirstName, ' ', c.LastName as CustomerName,
    b.BookingID
from Payments p
join Bookings b
    on p.BookingID = b.BookingID
join Customers c
    on b.CustomerID = c.CustomerID
where p.PaymentMethod = 'Credit Card';

-- Q183. BookingID with TotalAmount
select BookingID, TotalAmount as BookingDetails
from Bookings;

-- Q184. Bookings handled by StaffID 2
select *
from Bookings
where StaffID = 2;

-- Q185. Last 2 added rooms
select *
from Rooms
order by RoomID desc
limit 2;

-- Q186. Rooms with capacity > 2
select *
from Rooms
where Capacity > 2;

-- Q187. Last 2 staff members
select *
from Staff
order by StaffID desc
limit 2;

-- Q188. Unique roles
select distinct Role
from Staff;

-- Q189. Last 2 payments
select *
from Payments
order by PaymentID desc
limit 2;

-- Q190. Bookings for CustomerID 2, 4, 6, 8
select *
from Bookings
where CustomerID in (2, 4, 6, 8);

-- Q191. Unique customer first names
select distinct FirstName
from Customers;

-- Q192. Bookings > ₹5000
select *
from Bookings
where TotalAmount > 5000;

-- Q193. Delete payments below ₹1000
delete from Payments
where Amount < 1000;

-- Q194. Unique RoomIDs descending
select distinct RoomID
from Bookings
order by RoomID desc;

-- Q195. Customers with more than 5 bookings
select CustomerID, count(*) as BookingCount
from Bookings
group by CustomerID
having count(*) > 5;

