USE BANK_ANALYTICS;
select * from credit_table;
select * from payment_table;
SELECT * FROM member_detail;
SELECT * FROM LOAN_TABLE;

#1-year wise loan amount
SELECT 
    YEAR(issue_d) AS year, 
    COUNT(*) AS loan_count, 
    SUM(loan_amnt) AS total_loan_amount, 
    AVG(loan_amnt) AS avg_loan_amount, 
    MAX(loan_amnt) AS max_loan_amount, 
    MIN(loan_amnt) AS min_loan_amount
FROM loan_table
GROUP BY YEAR(issue_d)
ORDER BY year;



#2-Grade and Sub-grade wise Revolving Balance
SELECT 
    grade, 
    sub_grade, 
    SUM(revol_bal) AS total_revol_bal
FROM loan_table l
JOIN credit_table c ON l.member_id = c.member_id
GROUP BY grade, sub_grade
ORDER BY  total_revol_bal desc;



#3-Total Payment for Verified Status vs Non-Verified Status
SELECT 
    m.verification_status, 
    SUM(p.total_pymnt) AS total_payment
FROM member_detail as m inner join loan_table as l 
on m.member_id=l.member_id 
inner join payment_table as  p 
on l.id=p.id
where verification_status in ( "verified","not verified")
GROUP BY m.verification_status;




#4 state wise month wise loan status
select
 m.addr_state as state,
 monthname(l.issue_d) as month,
 l.loan_status as loan_status,
 COUNT(*) AS loan_count
from loan_table as l inner join member_detail as m 
on l.member_id=m.member_id
group by addr_state,month,loan_status
ORDER BY loan_count desc;



#5-Home Ownership vs Last Payment Date Status
SELECT 
    m.home_ownership, 
    p.last_pymnt_d, 
    COUNT(*) AS count
FROM member_detail as m inner join loan_table as l 
on m.member_id=l.member_id 
inner join payment_table as  p 
on l.id=p.id
GROUP BY m.home_ownership, p.last_pymnt_d
ORDER BY count desc;








use bank_analytics;

create view total_customers as
select count(member_id) from loan_table;

create view total_loan_amount as 
select sum(loan_amnt) from loan_table;

create view total_revol_balance as 
select  sum(revol_bal) from member_detail;

create view avg_int_rate as 
select round(avg(int_rate)*100,2) from loan_table;

create view avg_monthly_income as 
select avg(monthly_income) from member_detail;

create view verfied_customers as 
select verification_status,count(member_id) from member_detail
where verification_status in ('verified','not verified')
group by verification_status;

create view home_ownership_count as 
select home_ownership,count(member_id)
from member_detail
group by home_ownership;

select 


