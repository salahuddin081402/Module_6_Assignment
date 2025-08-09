/*
   Salahuddin Ahmed
   Course:  PHP, Laravel, VUE.js
   Batch:   09
   Module:  06 (Project)
*/
Question-A. find 3 second lowest salary from employee table
------------------------------------------------------------

Ans.

SELECT DISTINCT salary
FROM employee
ORDER BY salary ASC
LIMIT 3
OFFSET 1

Question-B.  find second lowest salary from employee table using sub query
------------------------------------------------------------------- 

Ans. 

SELECT MIN(salary) AS second_lowest_salary
FROM employee
WHERE salary > (
    SELECT MIN(salary)
    FROM employee
);

Question-C.  find pending balance from account table where result fulfill following conditions 
-----------------------------------------------------------------------------------------------
    i.   show average pending balance 
    ii.  account should be active 
    iii. grouping should be on open branch id 
    iv.  the branches on where PENDING_BALANCE is bellow 4300 

Ans.  

SELECT 
    open_branch_id,
    AVG(pending_balance) AS avg_pending_balance
FROM account
WHERE status = 'ACTIVE'          
GROUP BY open_branch_id                   
HAVING AVG(pending_balance) < 4300;  

Question-D. Write a pagination query and explain it.
-----------------------------------------------------

Ans.

SELECT *
FROM table_name
ORDER BY column_name
LIMIT page_size OFFSET (page_number - 1) * page_size;

For Example:

SELECT *
FROM employees
ORDER BY employee_id
LIMIT 10 OFFSET 20;

In dynamic PHP Pagination Implementation we can write it as -

SELECT *
FROM employees
ORDER BY employee_id
LIMIT 10 OFFSET (3-1) * 10;

Explanation:
------------
 Here, Page Size = 10,
       Target Page Number = 3,
       Offset = (Skip Last 2 pages )  * Page Size 
              = (Target Page Number - 1) * 10
              = (3 - 1) * 10
              = 2 * 10
              = 20

Question-E. Think you have a bank and many branches . You have a account table where multiple 
account from multiple branch. Table contains OPEN_BRANCH_ID . Write a query to find total number of branch 
including head branch
-------------------------------------------------------------------------------------------------------------

Ans.

SELECT COUNT(DISTINCT open_branch_id) AS total_branches
FROM account;