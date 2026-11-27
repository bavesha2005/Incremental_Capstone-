
USE master;
GO

IF DB_ID('BankSphereDB') IS NOT NULL
BEGIN
    ALTER DATABASE BankSphereDB SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE BankSphereDB;
END
GO

CREATE DATABASE BankSphereDB;
GO

USE BankSphereDB;
GO

CREATE TABLE Customer (
    CustomerID INT IDENTITY(1,1) PRIMARY KEY,
    FirstName NVARCHAR(50) NOT NULL,
    LastName NVARCHAR(50) NOT NULL,
    Email NVARCHAR(100) NOT NULL UNIQUE,
    NationalID NVARCHAR(30) NOT NULL UNIQUE
);

CREATE TABLE Branch (
    BranchID INT IDENTITY(1,1) PRIMARY KEY,
    BranchName NVARCHAR(100) NOT NULL,
    City NVARCHAR(50) NOT NULL
);

CREATE TABLE Account (
    AccountID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID INT NOT NULL FOREIGN KEY REFERENCES Customer(CustomerID),
    AccountType NVARCHAR(20) NOT NULL,
    Balance DECIMAL(15,2) NOT NULL CHECK (Balance >= 0),
    OpenedDate DATE NOT NULL,
    Status NVARCHAR(20) NOT NULL DEFAULT 'Active'
);

CREATE TABLE [Transaction] (
    TransactionID INT IDENTITY(1,1) PRIMARY KEY,
    AccountID INT NOT NULL FOREIGN KEY REFERENCES Account(AccountID),
    TransactionType NVARCHAR(20) NOT NULL,
    Amount DECIMAL(15,2) NOT NULL CHECK (Amount > 0),
    TransactionDate DATETIME2 NOT NULL,
    RelatedAccountID INT NULL
);

CREATE TABLE Card (
    CardID INT IDENTITY(1,1) PRIMARY KEY,
    AccountID INT NOT NULL FOREIGN KEY REFERENCES Account(AccountID),
    CardNumberMasked NVARCHAR(20) NOT NULL,
    ExpiryDate DATE NOT NULL,
    Status NVARCHAR(20) NOT NULL
);

CREATE TABLE FraudFlag (
    FlagID INT IDENTITY(1,1) PRIMARY KEY,
    TransactionID INT NOT NULL FOREIGN KEY REFERENCES [Transaction](TransactionID),
    Reason NVARCHAR(200) NOT NULL,
    FlaggedOn DATETIME2 NOT NULL,
    Reviewed BIT NOT NULL DEFAULT 0
);
GO

INSERT INTO Customer (FirstName, LastName, Email, NationalID) VALUES
('Arjun', 'Mehta', 'arjun.mehta@mail.com', 'NID-100001'),
('Priya', 'Raman', 'priya.raman@mail.com', 'NID-100002'),
('Karthik', 'Singh', 'karthik.singh@mail.com', 'NID-100003'),
('Divya', 'Venkatesh', 'divya.venkatesh@mail.com', 'NID-100004'),
('Rohan', 'Menon', 'rohan.menon@mail.com', 'NID-100005'),
('Ananya', 'Joshi', 'ananya.joshi@mail.com', 'NID-100006'),
('Vikram', 'Chandran', 'vikram.chandran@mail.com', 'NID-100007'),
('Meera', 'Agarwal', 'meera.agarwal@mail.com', 'NID-100008'),
('Sanjay', 'Natarajan', 'sanjay.natarajan@mail.com', 'NID-100009'),
('Lakshmi', 'Chopra', 'lakshmi.chopra@mail.com', 'NID-100010'),
('Aditya', 'Ganesan', 'aditya.ganesan@mail.com', 'NID-100011'),
('Kavya', 'Kulkarni', 'kavya.kulkarni@mail.com', 'NID-100012'),
('Naveen', 'Annamalai', 'naveen.annamalai@mail.com', 'NID-100013'),
('Pooja', 'Bose', 'pooja.bose@mail.com', 'NID-100014'),
('Suresh', 'Jayaraman', 'suresh.jayaraman@mail.com', 'NID-100015'),
('Nisha', 'Mohan', 'nisha.mohan@mail.com', 'NID-100016'),
('Rahul', 'Sethi', 'rahul.sethi@mail.com', 'NID-100017'),
('Swathi', 'Nair', 'swathi.nair@mail.com', 'NID-100018'),
('Manoj', 'Kapoor', 'manoj.kapoor@mail.com', 'NID-100019'),
('Deepa', 'Krishnan', 'deepa.krishnan@mail.com', 'NID-100020'),
('Harish', 'Sharma', 'harish.sharma@mail.com', 'NID-100021'),
('Sneha', 'Gupta', 'sneha.gupta@mail.com', 'NID-100022'),
('Vignesh', 'Rao', 'vignesh.rao@mail.com', 'NID-100023'),
('Ishita', 'Desai', 'ishita.desai@mail.com', 'NID-100024'),
('Gokul', 'Balaji', 'gokul.balaji@mail.com', 'NID-100025'),
('Radhika', 'Verma', 'radhika.verma@mail.com', 'NID-100026'),
('Ashwin', 'Murthy', 'ashwin.murthy@mail.com', 'NID-100027'),
('Tanvi', 'Malhotra', 'tanvi.malhotra@mail.com', 'NID-100028'),
('Prakash', 'Ramesh', 'prakash.ramesh@mail.com', 'NID-100029'),
('Jaya', 'Saxena', 'jaya.saxena@mail.com', 'NID-100030'),
('Sathish', 'Selvam', 'sathish.selvam@mail.com', 'NID-100031'),
('Pallavi', 'Shetty', 'pallavi.shetty@mail.com', 'NID-100032'),
('Dinesh', 'Hegde', 'dinesh.hegde@mail.com', 'NID-100033'),
('Aarti', 'Pandian', 'aarti.pandian@mail.com', 'NID-100034'),
('Ramesh', 'Subramanian', 'ramesh.subramanian@mail.com', 'NID-100035'),
('Shruti', 'Iyer', 'shruti.iyer@mail.com', 'NID-100036'),
('Mohan', 'Patel', 'mohan.patel@mail.com', 'NID-100037'),
('Bhavana', 'Reddy', 'bhavana.reddy@mail.com', 'NID-100038'),
('Kiran', 'Pillai', 'kiran.pillai@mail.com', 'NID-100039'),
('Neha', 'Bhat', 'neha.bhat@mail.com', 'NID-100040'),
('Senthil', 'Kumar', 'senthil.kumar@mail.com', 'NID-100041'),
('Rekha', 'Mukherjee', 'rekha.mukherjee@mail.com', 'NID-100042'),
('Abhishek', 'Srinivasan', 'abhishek.srinivasan@mail.com', 'NID-100043'),
('Sowmya', 'Banerjee', 'sowmya.banerjee@mail.com', 'NID-100044'),
('Varun', 'Sundaram', 'varun.sundaram@mail.com', 'NID-100045'),
('Anitha', 'Thakur', 'anitha.thakur@mail.com', 'NID-100046'),
('Tarun', 'Prabhu', 'tarun.prabhu@mail.com', 'NID-100047'),
('Geetha', 'Khanna', 'geetha.khanna@mail.com', 'NID-100048'),
('Yash', 'Arora', 'yash.arora@mail.com', 'NID-100049'),
('Madhavi', 'Narayan', 'madhavi.narayan@mail.com', 'NID-100050');

INSERT INTO Branch (BranchName, City) VALUES
('Anna Nagar Branch', 'Chennai'),
('T Nagar Branch', 'Chennai'),
('Adyar Branch', 'Chennai'),
('Velachery Branch', 'Chennai'),
('Tambaram Branch', 'Chennai'),
('Koramangala Branch', 'Bengaluru'),
('Indiranagar Branch', 'Bengaluru'),
('Whitefield Branch', 'Bengaluru'),
('Jayanagar Branch', 'Bengaluru'),
('Hebbal Branch', 'Bengaluru'),
('Bandra Branch', 'Mumbai'),
('Andheri Branch', 'Mumbai'),
('Powai Branch', 'Mumbai'),
('Dadar Branch', 'Mumbai'),
('Borivali Branch', 'Mumbai'),
('Connaught Place Branch', 'New Delhi'),
('Dwarka Branch', 'New Delhi'),
('Saket Branch', 'New Delhi'),
('Karol Bagh Branch', 'New Delhi'),
('Rohini Branch', 'New Delhi'),
('Salt Lake Branch', 'Kolkata'),
('Park Street Branch', 'Kolkata'),
('Howrah Branch', 'Kolkata'),
('Dum Dum Branch', 'Kolkata'),
('Behala Branch', 'Kolkata'),
('Banjara Hills Branch', 'Hyderabad'),
('Madhapur Branch', 'Hyderabad'),
('Secunderabad Branch', 'Hyderabad'),
('Gachibowli Branch', 'Hyderabad'),
('Kukatpally Branch', 'Hyderabad'),
('Race Course Branch', 'Coimbatore'),
('RS Puram Branch', 'Coimbatore'),
('Gandhipuram Branch', 'Coimbatore'),
('Peelamedu Branch', 'Coimbatore'),
('Saibaba Colony Branch', 'Coimbatore'),
('Kothrud Branch', 'Pune'),
('Hinjewadi Branch', 'Pune'),
('Viman Nagar Branch', 'Pune'),
('Camp Branch', 'Pune'),
('Baner Branch', 'Pune'),
('Navrangpura Branch', 'Ahmedabad'),
('Satellite Branch', 'Ahmedabad'),
('Maninagar Branch', 'Ahmedabad'),
('Vastrapur Branch', 'Ahmedabad'),
('Bopal Branch', 'Ahmedabad'),
('Edappally Branch', 'Kochi'),
('Marine Drive Branch', 'Kochi'),
('Kakkanad Branch', 'Kochi'),
('Fort Kochi Branch', 'Kochi'),
('Aluva Branch', 'Kochi');

INSERT INTO Account (CustomerID, AccountType, Balance, OpenedDate, Status) VALUES
(1, 'Savings', 160036.99, '2018-04-13', 'Active'),
(2, 'Checking', 44518.87, '2020-09-30', 'Active'),
(3, 'Savings', 56191.08, '2026-04-05', 'Active'),
(4, 'Checking', 6239.46, '2026-04-22', 'Active'),
(5, 'Savings', 223098.80, '2018-12-23', 'Active'),
(6, 'Checking', 35470.50, '2018-05-11', 'Frozen'),
(7, 'Savings', 7934.41, '2020-06-14', 'Active'),
(8, 'Checking', 14036.39, '2024-10-01', 'Active'),
(9, 'Savings', 0.00, '2018-04-19', 'Closed'),
(10, 'Checking', 33718.58, '2026-01-11', 'Active'),
(11, 'Savings', 162646.17, '2024-02-11', 'Active'),
(12, 'Checking', 25229.24, '2023-01-14', 'Active'),
(13, 'Savings', 147521.79, '2018-01-27', 'Active'),
(14, 'Checking', 45552.56, '2019-10-16', 'Active'),
(15, 'Savings', 174685.78, '2021-10-25', 'Active'),
(16, 'Checking', 16744.49, '2020-05-31', 'Active'),
(17, 'Savings', 239324.66, '2021-10-10', 'Frozen'),
(18, 'Checking', 6222.40, '2022-04-06', 'Active'),
(19, 'Savings', 24630.74, '2021-11-09', 'Active'),
(20, 'Checking', 36263.19, '2018-06-27', 'Active'),
(21, 'Savings', 182568.08, '2024-01-06', 'Active'),
(22, 'Checking', 7577.09, '2022-03-31', 'Active'),
(23, 'Savings', 20160.65, '2021-04-15', 'Active'),
(24, 'Checking', 49781.34, '2024-12-08', 'Active'),
(25, 'Savings', 0.00, '2022-01-21', 'Closed'),
(26, 'Checking', 34683.39, '2025-11-25', 'Active'),
(27, 'Savings', 17854.01, '2025-06-01', 'Active'),
(28, 'Checking', 13751.11, '2021-03-31', 'Frozen'),
(29, 'Savings', 246312.77, '2020-08-11', 'Active'),
(30, 'Checking', 52002.37, '2022-04-06', 'Active'),
(31, 'Savings', 69854.41, '2025-02-16', 'Active'),
(32, 'Checking', 50063.21, '2019-10-29', 'Active'),
(33, 'Savings', 92860.15, '2020-05-08', 'Active'),
(34, 'Checking', 40243.49, '2025-11-14', 'Active'),
(35, 'Savings', 234195.32, '2025-04-08', 'Active'),
(36, 'Checking', 4377.01, '2025-02-13', 'Active'),
(37, 'Savings', 43199.09, '2026-03-06', 'Active'),
(38, 'Checking', 14764.17, '2023-03-09', 'Active'),
(39, 'Savings', 95174.13, '2025-03-06', 'Frozen'),
(40, 'Checking', 41320.90, '2020-06-18', 'Active'),
(41, 'Savings', 171311.26, '2018-08-18', 'Active'),
(42, 'Checking', 13819.98, '2018-05-12', 'Active'),
(43, 'Savings', 201358.93, '2022-07-02', 'Active'),
(44, 'Checking', 0.00, '2021-01-01', 'Closed'),
(45, 'Savings', 17014.06, '2024-05-12', 'Active'),
(1, 'Checking', 52594.42, '2021-07-12', 'Active'),
(2, 'Savings', 53550.32, '2023-08-07', 'Active'),
(3, 'Checking', 23798.35, '2025-03-18', 'Frozen'),
(4, 'Savings', 114983.54, '2020-12-20', 'Active'),
(5, 'Checking', 0.00, '2019-07-26', 'Closed');

INSERT INTO [Transaction] (AccountID, TransactionType, Amount, TransactionDate, RelatedAccountID) VALUES
(40, 'Withdrawal', 12864.41, '2026-06-05 02:01:36', NULL),
(3, 'Withdrawal', 2996.05, '2026-06-09 02:56:11', NULL),
(5, 'Withdrawal', 4078.51, '2026-06-10 19:45:31', NULL),
(4, 'Transfer', 2613.68, '2026-06-12 01:04:40', 37),
(16, 'Deposit', 23976.83, '2026-06-12 02:24:34', NULL),
(33, 'Withdrawal', 2441.72, '2026-06-12 18:28:31', NULL),
(41, 'Deposit', 9635.98, '2026-06-14 08:35:26', NULL),
(24, 'Deposit', 244.71, '2026-06-15 05:25:10', NULL),
(23, 'Deposit', 478.04, '2026-06-17 15:10:26', NULL),
(31, 'Withdrawal', 39913.82, '2026-06-18 15:40:06', NULL),
(37, 'Deposit', 4894.33, '2026-06-25 22:20:51', NULL),
(32, 'Withdrawal', 2510.52, '2026-07-02 23:15:52', NULL),
(41, 'Deposit', 4851.18, '2026-07-03 07:03:57', NULL),
(41, 'Withdrawal', 9036.96, '2026-07-05 16:11:10', NULL),
(31, 'Transfer', 4042.84, '2026-07-07 22:26:15', 26),
(36, 'Transfer', 35535.16, '2026-07-12 03:03:04', 13),
(45, 'Transfer', 3024.51, '2026-07-15 10:56:45', 18),
(37, 'Deposit', 30317.34, '2026-07-18 04:26:57', NULL),
(41, 'Withdrawal', 11422.08, '2026-07-19 12:10:56', NULL),
(46, 'Deposit', 19672.87, '2026-07-21 15:15:22', NULL),
(11, 'Withdrawal', 754.06, '2026-07-23 21:14:04', NULL),
(5, 'Deposit', 4326.25, '2026-07-25 01:47:53', NULL),
(30, 'Deposit', 14282.11, '2026-07-26 09:21:27', NULL),
(33, 'Transfer', 3376.98, '2026-07-28 14:45:31', 43),
(23, 'Deposit', 28101.16, '2026-08-03 17:48:41', NULL),
(3, 'Withdrawal', 33580.53, '2026-08-07 21:31:34', NULL),
(36, 'Withdrawal', 8392.58, '2026-08-08 19:08:46', NULL),
(23, 'Withdrawal', 4515.11, '2026-08-09 11:30:42', NULL),
(40, 'Deposit', 3074.93, '2026-08-10 11:36:46', NULL),
(15, 'Withdrawal', 413.06, '2026-08-10 17:23:42', NULL),
(12, 'Deposit', 4350.11, '2026-08-20 01:25:52', NULL),
(41, 'Transfer', 18964.73, '2026-08-25 01:41:39', 15),
(16, 'Transfer', 18852.50, '2026-08-28 18:49:15', 26),
(22, 'Transfer', 12125.91, '2026-09-07 03:22:36', 16),
(49, 'Transfer', 1154.77, '2026-09-13 17:41:18', 46),
(1, 'Deposit', 561.17, '2026-09-14 22:38:06', NULL),
(5, 'Withdrawal', 39864.25, '2026-09-16 10:13:10', NULL),
(20, 'Deposit', 24308.81, '2026-09-17 22:00:55', NULL),
(24, 'Withdrawal', 22899.81, '2026-09-20 23:05:42', NULL),
(19, 'Withdrawal', 775.46, '2026-09-21 09:57:30', NULL),
(19, 'Transfer', 31145.48, '2026-09-22 07:27:37', 43),
(4, 'Deposit', 10599.37, '2026-09-24 19:28:03', NULL),
(19, 'Withdrawal', 20336.46, '2026-09-27 18:37:29', NULL),
(16, 'Transfer', 17378.75, '2026-09-29 12:29:32', 20),
(37, 'Withdrawal', 4545.62, '2026-10-02 03:58:47', NULL),
(33, 'Withdrawal', 411.62, '2026-10-02 17:09:48', NULL),
(8, 'Transfer', 500.00, '2026-10-07 10:00:00', 10),
(8, 'Transfer', 500.00, '2026-10-07 10:00:20', 10),
(8, 'Transfer', 500.00, '2026-10-07 10:00:40', 10),
(8, 'Transfer', 500.00, '2026-10-07 10:01:00', 10),
(8, 'Transfer', 500.00, '2026-10-07 10:01:20', 10),
(38, 'Deposit', 4286.44, '2026-10-10 02:43:06', NULL),
(21, 'Deposit', 14769.37, '2026-10-10 22:47:02', NULL),
(26, 'Deposit', 1608.80, '2026-10-19 05:11:34', NULL),
(45, 'Withdrawal', 25879.99, '2026-10-20 11:15:57', NULL),
(1, 'Transfer', 23793.96, '2026-10-28 05:55:46', 11),
(2, 'Deposit', 16626.49, '2026-11-03 18:41:12', NULL),
(20, 'Transfer', 8724.38, '2026-11-11 10:27:48', 14),
(19, 'Withdrawal', 29544.74, '2026-11-17 08:35:30', NULL),
(40, 'Deposit', 3405.74, '2026-11-18 12:22:05', NULL);

INSERT INTO Card (AccountID, CardNumberMasked, ExpiryDate, Status) VALUES
(1, '**** **** **** 7906', '2030-05-31', 'Active'),
(2, '**** **** **** 8705', '2028-12-31', 'Active'),
(3, '**** **** **** 9837', '2026-05-31', 'Expired'),
(4, '**** **** **** 6733', '2026-09-30', 'Expired'),
(5, '**** **** **** 1659', '2028-09-30', 'Active'),
(6, '**** **** **** 5051', '2026-07-31', 'Blocked'),
(7, '**** **** **** 3496', '2028-05-31', 'Active'),
(8, '**** **** **** 2874', '2028-11-30', 'Active'),
(9, '**** **** **** 4571', '2032-06-30', 'Blocked'),
(10, '**** **** **** 7043', '2031-05-31', 'Active'),
(11, '**** **** **** 2876', '2028-01-31', 'Active'),
(12, '**** **** **** 2771', '2027-12-31', 'Active'),
(13, '**** **** **** 6111', '2032-08-31', 'Blocked'),
(14, '**** **** **** 7149', '2032-08-31', 'Active'),
(15, '**** **** **** 4249', '2030-08-31', 'Active'),
(16, '**** **** **** 4978', '2027-01-31', 'Active'),
(17, '**** **** **** 5941', '2027-04-30', 'Blocked'),
(18, '**** **** **** 1672', '2032-11-30', 'Active'),
(19, '**** **** **** 7071', '2030-01-31', 'Active'),
(20, '**** **** **** 6590', '2026-12-31', 'Active'),
(21, '**** **** **** 7882', '2026-04-30', 'Expired'),
(22, '**** **** **** 6934', '2031-08-31', 'Blocked'),
(23, '**** **** **** 8135', '2031-04-30', 'Active'),
(24, '**** **** **** 5425', '2028-02-29', 'Active'),
(25, '**** **** **** 8921', '2032-03-31', 'Blocked'),
(26, '**** **** **** 5397', '2031-05-31', 'Active'),
(27, '**** **** **** 2419', '2029-10-31', 'Active'),
(28, '**** **** **** 8385', '2029-04-30', 'Blocked'),
(29, '**** **** **** 7209', '2028-11-30', 'Active'),
(30, '**** **** **** 6325', '2029-12-31', 'Blocked'),
(31, '**** **** **** 6813', '2028-03-31', 'Active'),
(32, '**** **** **** 5526', '2029-01-31', 'Active'),
(33, '**** **** **** 4130', '2032-05-31', 'Blocked'),
(34, '**** **** **** 7658', '2027-02-28', 'Active'),
(35, '**** **** **** 4937', '2031-08-31', 'Active'),
(36, '**** **** **** 9041', '2031-07-31', 'Active'),
(37, '**** **** **** 2524', '2031-03-31', 'Active'),
(38, '**** **** **** 4986', '2029-06-30', 'Active'),
(39, '**** **** **** 7046', '2029-08-31', 'Blocked'),
(40, '**** **** **** 6632', '2031-06-30', 'Active'),
(41, '**** **** **** 6419', '2030-12-31', 'Active'),
(42, '**** **** **** 5438', '2030-02-28', 'Active'),
(43, '**** **** **** 2976', '2029-08-31', 'Active'),
(44, '**** **** **** 6169', '2028-04-30', 'Blocked'),
(45, '**** **** **** 4033', '2027-07-31', 'Active'),
(1, '**** **** **** 8933', '2028-04-30', 'Active'),
(2, '**** **** **** 9595', '2029-04-30', 'Active'),
(3, '**** **** **** 2647', '2032-11-30', 'Active'),
(4, '**** **** **** 6912', '2028-05-31', 'Active'),
(5, '**** **** **** 9751', '2028-03-31', 'Active');

INSERT INTO FraudFlag (TransactionID, Reason, FlaggedOn, Reviewed) VALUES
(1, 'Unusual withdrawal pattern', '2026-06-05 02:04:36', 1),
(3, 'Unusual withdrawal pattern', '2026-06-10 19:52:31', 1),
(5, 'Deposit inconsistent with account history', '2026-06-12 02:46:34', 1),
(7, 'Unusually large cash deposit', '2026-06-14 09:04:26', 1),
(8, 'Unusually large cash deposit', '2026-06-15 05:54:10', 1),
(9, 'Deposit inconsistent with account history', '2026-06-17 15:37:26', 0),
(10, 'Withdrawal close to daily limit', '2026-06-18 15:58:06', 1),
(11, 'Deposit inconsistent with account history', '2026-06-25 22:36:51', 1),
(12, 'Unusual withdrawal pattern', '2026-07-02 23:36:52', 1),
(13, 'Deposit inconsistent with account history', '2026-07-03 07:32:57', 1),
(14, 'Large withdrawal from savings account', '2026-07-05 16:39:10', 0),
(15, 'Transfer to newly added account', '2026-07-07 22:42:15', 1),
(18, 'Deposit inconsistent with account history', '2026-07-18 04:31:57', 1),
(19, 'Unusual withdrawal pattern', '2026-07-19 12:28:56', 1),
(20, 'Unusually large cash deposit', '2026-07-21 15:28:22', 1),
(21, 'Withdrawal close to daily limit', '2026-07-23 21:30:04', 1),
(22, 'Unusually large cash deposit', '2026-07-25 02:09:53', 1),
(23, 'Deposit inconsistent with account history', '2026-07-26 09:43:27', 1),
(25, 'Deposit inconsistent with account history', '2026-08-03 18:15:41', 1),
(26, 'Large withdrawal from savings account', '2026-08-07 21:57:34', 1),
(27, 'Withdrawal close to daily limit', '2026-08-08 19:10:46', 1),
(28, 'Large withdrawal from savings account', '2026-08-09 11:52:42', 1),
(29, 'Deposit inconsistent with account history', '2026-08-10 11:43:46', 0),
(30, 'Unusual withdrawal pattern', '2026-08-10 17:47:42', 1),
(31, 'Unusually large cash deposit', '2026-08-20 01:30:52', 0),
(32, 'Transfer to newly added account', '2026-08-25 01:51:39', 1),
(33, 'Large transfer above threshold', '2026-08-28 19:18:15', 1),
(34, 'Large transfer above threshold', '2026-09-07 03:52:36', 1),
(35, 'Large transfer above threshold', '2026-09-13 18:04:18', 1),
(36, 'Deposit inconsistent with account history', '2026-09-14 22:58:06', 0),
(37, 'Large withdrawal from savings account', '2026-09-16 10:43:10', 1),
(38, 'Unusually large cash deposit', '2026-09-17 22:09:55', 1),
(39, 'Unusual withdrawal pattern', '2026-09-20 23:18:42', 1),
(40, 'Withdrawal close to daily limit', '2026-09-21 10:02:30', 1),
(41, 'Large transfer above threshold', '2026-09-22 07:45:37', 1),
(42, 'Unusually large cash deposit', '2026-09-24 19:43:03', 1),
(43, 'Withdrawal close to daily limit', '2026-09-27 18:40:29', 0),
(44, 'Large transfer above threshold', '2026-09-29 12:32:32', 1),
(45, 'Unusual withdrawal pattern', '2026-10-02 04:00:47', 1),
(46, 'Withdrawal close to daily limit', '2026-10-02 17:34:48', 1),
(47, 'Rapid repeated transfers within two minutes', '2026-10-07 10:01:30', 0),
(48, 'Rapid repeated transfers within two minutes', '2026-10-07 10:01:30', 0),
(49, 'Rapid repeated transfers within two minutes', '2026-10-07 10:01:30', 0),
(50, 'Rapid repeated transfers within two minutes', '2026-10-07 10:01:30', 0),
(51, 'Rapid repeated transfers within two minutes', '2026-10-07 10:01:30', 0),
(52, 'Deposit inconsistent with account history', '2026-10-10 03:06:06', 1),
(53, 'Deposit inconsistent with account history', '2026-10-10 23:09:02', 1),
(54, 'Deposit inconsistent with account history', '2026-10-19 05:37:34', 0),
(55, 'Withdrawal close to daily limit', '2026-10-20 11:30:57', 0),
(58, 'Transfer to newly added account', '2026-11-11 10:42:48', 0);

GO

SELECT 'Customer' AS TableName, COUNT(*) AS TotalRows FROM Customer
UNION ALL SELECT 'Branch', COUNT(*) FROM Branch
UNION ALL SELECT 'Account', COUNT(*) FROM Account
UNION ALL SELECT 'Transaction', COUNT(*) FROM [Transaction]
UNION ALL SELECT 'Card', COUNT(*) FROM Card
UNION ALL SELECT 'FraudFlag', COUNT(*) FROM FraudFlag;
GO


select * from Customer;
select * from Branch;
select * from Account;
select * from [Transaction];
select * from Card
select * from FraudFlag























/* CREATE TABLE #Tests (
    TestID INT IDENTITY(1,1),
    ConstraintTested NVARCHAR(60),
    Expected VARCHAR(10),
    TestSQL NVARCHAR(500),
    Actual VARCHAR(10)
);

INSERT INTO #Tests (ConstraintTested, Expected, TestSQL) VALUES
('Customer.Email UNIQUE - new value', 'Accepted', 'INSERT INTO Customer (FirstName, LastName, Email, NationalID) VALUES (''Test'', ''One'', ''test.one@mail.com'', ''NID-999001'')'),
('Customer.Email UNIQUE - duplicate', 'Rejected', 'INSERT INTO Customer (FirstName, LastName, Email, NationalID) VALUES (''Test'', ''Two'', ''arjun.mehta@mail.com'', ''NID-999002'')'),
('Customer.NationalID UNIQUE - new value', 'Accepted', 'INSERT INTO Customer (FirstName, LastName, Email, NationalID) VALUES (''Test'', ''Three'', ''test.three@mail.com'', ''NID-999003'')'),
('Customer.NationalID UNIQUE - duplicate', 'Rejected', 'INSERT INTO Customer (FirstName, LastName, Email, NationalID) VALUES (''Test'', ''Four'', ''test.four@mail.com'', ''NID-100001'')'),
('Account.Balance CHECK - positive', 'Accepted', 'INSERT INTO Account (CustomerID, AccountType, Balance, OpenedDate, Status) VALUES (1, ''Savings'', 100, ''2026-11-01'', ''Active'')'),
('Account.Balance CHECK - negative', 'Rejected', 'INSERT INTO Account (CustomerID, AccountType, Balance, OpenedDate, Status) VALUES (1, ''Savings'', -50, ''2026-11-01'', ''Active'')'),
('Account.Status DEFAULT - omitted', 'Accepted', 'INSERT INTO Account (CustomerID, AccountType, Balance, OpenedDate) VALUES (1, ''Checking'', 0, ''2026-11-01'')'),
('Account.Status DEFAULT - explicit NULL', 'Rejected', 'INSERT INTO Account (CustomerID, AccountType, Balance, OpenedDate, Status) VALUES (1, ''Checking'', 0, ''2026-11-01'', NULL)'),
('Account.CustomerID FK - existing customer', 'Accepted', 'INSERT INTO Account (CustomerID, AccountType, Balance, OpenedDate, Status) VALUES (2, ''Savings'', 100, ''2026-11-01'', ''Active'')'),
('Account.CustomerID FK - missing customer', 'Rejected', 'INSERT INTO Account (CustomerID, AccountType, Balance, OpenedDate, Status) VALUES (9999, ''Savings'', 100, ''2026-11-01'', ''Active'')'),
('Transaction.Amount CHECK - positive', 'Accepted', 'INSERT INTO [Transaction] (AccountID, TransactionType, Amount, TransactionDate, RelatedAccountID) VALUES (1, ''Deposit'', 100, ''2026-11-01 10:00:00'', NULL)'),
('Transaction.Amount CHECK - zero', 'Rejected', 'INSERT INTO [Transaction] (AccountID, TransactionType, Amount, TransactionDate, RelatedAccountID) VALUES (1, ''Deposit'', 0, ''2026-11-01 10:00:00'', NULL)'),
('Transaction.Amount CHECK - negative', 'Rejected', 'INSERT INTO [Transaction] (AccountID, TransactionType, Amount, TransactionDate, RelatedAccountID) VALUES (1, ''Deposit'', -100, ''2026-11-01 10:00:00'', NULL)'),
('Transaction.AccountID FK - existing account', 'Accepted', 'INSERT INTO [Transaction] (AccountID, TransactionType, Amount, TransactionDate, RelatedAccountID) VALUES (2, ''Withdrawal'', 100, ''2026-11-01 10:00:00'', NULL)'),
('Transaction.AccountID FK - missing account', 'Rejected', 'INSERT INTO [Transaction] (AccountID, TransactionType, Amount, TransactionDate, RelatedAccountID) VALUES (9999, ''Withdrawal'', 100, ''2026-11-01 10:00:00'', NULL)'),
('Card.AccountID FK - existing account', 'Accepted', 'INSERT INTO Card (AccountID, CardNumberMasked, ExpiryDate, Status) VALUES (1, ''**** **** **** 1111'', ''2030-12-31'', ''Active'')'),
('Card.AccountID FK - missing account', 'Rejected', 'INSERT INTO Card (AccountID, CardNumberMasked, ExpiryDate, Status) VALUES (9999, ''**** **** **** 1111'', ''2030-12-31'', ''Active'')'),
('FraudFlag.Reviewed DEFAULT - omitted', 'Accepted', 'INSERT INTO FraudFlag (TransactionID, Reason, FlaggedOn) VALUES (1, ''Test reason'', ''2026-11-01 10:00:00'')'),
('FraudFlag.Reviewed DEFAULT - explicit NULL', 'Rejected', 'INSERT INTO FraudFlag (TransactionID, Reason, FlaggedOn, Reviewed) VALUES (1, ''Test reason'', ''2026-11-01 10:00:00'', NULL)'),
('FraudFlag.TransactionID FK - existing transaction', 'Accepted', 'INSERT INTO FraudFlag (TransactionID, Reason, FlaggedOn, Reviewed) VALUES (1, ''Test reason'', ''2026-11-01 10:00:00'', 0)'),
('FraudFlag.TransactionID FK - missing transaction', 'Rejected', 'INSERT INTO FraudFlag (TransactionID, Reason, FlaggedOn, Reviewed) VALUES (9999, ''Test reason'', ''2026-11-01 10:00:00'', 0)');

DECLARE @id INT = 1;
DECLARE @max INT = (SELECT MAX(TestID) FROM #Tests);
DECLARE @sql NVARCHAR(500);
DECLARE @result VARCHAR(10);

WHILE @id <= @max
BEGIN
    SELECT @sql = TestSQL FROM #Tests WHERE TestID = @id;
    BEGIN TRY
        BEGIN TRAN;
        EXEC (@sql);
        SET @result = 'Accepted';
    END TRY
    BEGIN CATCH
        SET @result = 'Rejected';
    END CATCH
    IF @@TRANCOUNT > 0 ROLLBACK;
    UPDATE #Tests SET Actual = @result WHERE TestID = @id;
    SET @id += 1;
END

SELECT TestID, ConstraintTested, Expected, Actual,
       CASE WHEN Expected = Actual THEN 'PASS' ELSE 'FAIL' END AS Result
FROM #Tests;

DROP TABLE #Tests;
GO

BEGIN TRAN;
INSERT INTO Account (CustomerID, AccountType, Balance, OpenedDate) VALUES (1, 'Savings', 0, '2026-11-01');
INSERT INTO FraudFlag (TransactionID, Reason, FlaggedOn) VALUES (1, 'Default check', '2026-11-01 10:00:00');
SELECT TOP 1 AccountID, Status AS DefaultStatus FROM Account ORDER BY AccountID DESC;
SELECT TOP 1 FlagID, Reviewed AS DefaultReviewed FROM FraudFlag ORDER BY FlagID DESC;
ROLLBACK;
GO

SELECT t.name AS TableName, c.name AS ConstraintName, c.type_desc AS ConstraintType
FROM sys.objects c
JOIN sys.tables t ON c.parent_object_id = t.object_id
WHERE c.type IN ('PK', 'UQ', 'C', 'D', 'F')
ORDER BY t.name, c.type_desc;
GO

*/