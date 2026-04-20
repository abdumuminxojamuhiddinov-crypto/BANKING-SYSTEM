--1.
select top 3 c.FullName,
	sum(a.Balance) total_balance
from Customers c
join Accounts a
	on c.CustomerID = a.CustomerID
group by c.FullName
order by total_balance desc

--2.
;with cte as (
	select CustomerID,Status, count(Status) over(partition by CustomerID order by CustomerID) loans_number
	from Loans
	where Status = 'Active'
)
select distinct FullName,loans_number
from cte 
join Customers c
	on cte.CustomerID = c.CustomerID
where loans_number > 1

--3.
select *
from Transactions t
join FraudDetection fd
	on fd.TransactionID = t.TransactionID

--4.
SELECT
    b.BranchName,
    SUM(l.Amount) AS JamiKreditMiqdori
FROM Branches b
JOIN Accounts a  
	ON a.BranchID = b.BranchID
JOIN Customers c  
	ON c.CustomerID = a.CustomerID
JOIN Loans l  
	ON l.CustomerID = c.CustomerID
WHERE l.Status IN ('Active', 'Paid Off')
GROUP BY b.BranchName

--5.
;with cte as (
	select 
		TransactionID,
		AccountID,
		Amount,
		Date,
		lag(date) over(partition by accountid order by date) nextActionDate
	from Transactions
), cte2 as (
	select *,DATEDIFF(HOUR,nextActionDate,Date) datediff from cte
	where nextActionDate is not null
	and DATEDIFF(HOUR,nextActionDate,Date) < 1 
)
select distinct c.FullName
from Customers c
join Accounts a
	on c.CustomerID = a.CustomerID
join cte2
	on a.AccountID = cte2.AccountID
where Amount > 10000

--6
;with cte as(
	select
		AccountID,
		Date,
		lag(date) over(partition by AccountID order by date) nextTrans,
		datediff(MINUTE,lag(date) over(partition by AccountID order by date),date) interval
	from Transactions
)
select 
	c.FullName,
	cte.interval
from cte
join Accounts a
	on cte.AccountID = a.AccountID
join Customers c
	on a.CustomerID = c.CustomerID
where interval < 10
