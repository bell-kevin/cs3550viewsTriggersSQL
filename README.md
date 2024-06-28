<a name="readme-top"></a>

# Assignment 7 - Views and Triggers
Due: Mon Jul 1, 2024 11:59pm7/1/2024
Ungraded, 200 Possible Points
200 Points Possible
Attempt
Attempt 1

In Progress
NEXT UP: Submit Assignment

Unlimited Attempts Allowed
Available until Aug 23, 2024 11:59pm8/23/2024
All the problems are on the Northwind database.  Create backup at the beginning and restore it at the end as usual. 

 

Note on Assignment 7, Question 3.
If you keep multiple triggers on the same field, they can generate circular dependency.  One trigger may fire the second one and the second one may fire the first one. 

when such triggers are executed by updating the value of the field, it may give you unexpected behavior. 

For assignment 7, Create a trigger, demonstrate it and then remove the trigger. Make sure that you use screenshot and/or SQL to demonstrate your work. 

Use only views to achieve the following queries.  You can use any of the existing views in the Northwind DB. For problem 1, I expect you not to write any new views. 
Current products are the products with discontinued= 0. Find all the current products that are shipped between 1997-01-01 to 1997-03-31 ordered by category name. (20 points)
Write and test the following view.  Write a view called [Order Details Extended Above Average] that returns details like OrderId, ProductId, ProductName, UnitPrice, Quantity, Discount, and ExtendedPrice. It calculates extended price just like [Order Details Extended] view but returns rows only if the ExtendedPrice is above the average extended price.  You can use [Order Details Extended] view as an example. [Order Details Extended] build extended price using this formula:                                                                                                                                      CONVERT(money, (dbo.[Order Details].UnitPrice * dbo.[Order Details].Quantity) * (1 - dbo.[Order Details].Discount) / 100) * 100 AS ExtendedPrice.  (40 points) Warning: Do Not use [Order Details Extended] view as part of the new view. Generate the view from tables. Once you finish writing the view, demonstrate the view by querying against the view. 
Trigger creation and testing.
Create an audit trail table for [Order Details] table and name it [Order Details Audit Trail]. The audit trail consists of the following information: OrderID, ProductID, User (who changed the value), TimeStamp (when the value is changed),  OldUnitPrice and NewUnitPrice. Write an update trigger on [Order Details] table such that whenever the unit price is updated, it creates an entry in the [Order Details Audit Trail] table.  (40 points)
Write triggers that will achieve the same functionality as following foreign keys. FK_Orders_Customers and FK_Orders_Shippers. Delete/Disable the foreign key temporarily. Currently, the Northwind database has "No Action" delete and update rule specified on these foreign keys. Write triggers that also implement "Cascade" update rules.  I expect you to write 4 triggers in total.  fk_order_customers_on_update_no_action, fk_orders_customers_on_update_cascade, fk_orders_shippers_on_update_no_action and fk_orders_shippers_on_update_cascade. (80 points)
Demonstrate all the 5 triggers that you wrote as part of 3.1 and 3.2. For some of the trigger rules to work correctly, you may need to delete/disable the corresponding foreign key temporarily.  (20 points)
 

Submission:
A7_first_last_Views.sql consists of
A query to demonstrate 1.1
Create View statement to create the view in 2.1
And a query to demonstrate the view in 2.1
A7_first_last_audit_triggers.sql consists of 
Creat table statement to create the audit trail table
Create Trigger statement to create the trigger
update statement to demonstrate the trigger
select query on audit trail table to demonstrate the update trigger is working correctly
A7_first_last_fk_triggers.sql consists of
4 update triggers imitating 2 foreign key update actions
update statements to demonstrate the triggers that imitate fk_orders_customers foreign key only (fk_order_customers_on_update_no_action, fk_orders_customers_on_update_cascade). 
You may not be able to easily write update statements to test other foreign key triggers. You do not need to submit update statements for these triggers. (fk_orders_shippers_on_update_no_action and fk_orders_shippers_on_update_cascade)
Assignment 7 - Views and Triggers
Assignment 7 - Views and Triggers
Criteria	Ratings	Pts
1.1 The Correct view is selected for the query.
10 to >0 pts
Full Marks
0 pts
No Marks
/ 10 pts
1.2 Query uses the view and the correct where conditions to produce the results.
10 to >0 pts
Full Marks
0 pts
No Marks
/ 10 pts
2.1 The extended price is calculated using the correct formula.
10 to >0 pts
Full Marks
0 pts
No Marks
/ 10 pts
2.2 Rows are generated only if the extended price is above the average extended price.
10 to >0 pts
Full Marks
0 pts
No Marks
/ 10 pts
2.3 Create/Alter view syntax is correct.
5 to >0 pts
Full Marks
0 pts
No Marks
/ 5 pts
2.4 Correct columns are projected from the view query.
5 to >0 pts
Full Marks
0 pts
No Marks
/ 5 pts
2.5 An example query is written against the view to demonstrate the view.
10 to >0 pts
Full Marks
0 pts
No Marks
/ 10 pts
3.1.1 The audit trail table is created with correct attributes.
5 to >0 pts
Full Marks
0 pts
No Marks
/ 5 pts
3.1.2 The audit trail table attributes have correct domain types.
5 to >0 pts
Full Marks
0 pts
No Marks
/ 5 pts
3.1.3 Create trigger statement syntax is correct.
5 to >0 pts
Full Marks
0 pts
No Marks
/ 5 pts
3.1.4 Trigger is created on update on correct column on the correct table.
5 to >0 pts
Full Marks
0 pts
No Marks
/ 5 pts
3.1.5. Trigger logic is correct. Correct use of inserted and deleted tables.
10 to >0 pts
Full Marks
0 pts
No Marks
/ 10 pts
3.1.6 The correct update statement provided to trigger the trigger.
5 to >0 pts
Full Marks
0 pts
No Marks
/ 5 pts
3.1.7 Select statement provided on audit trail table to show that trigger worked correctly.
5 to >0 pts
Full Marks
0 pts
No Marks
/ 5 pts
3.2.1 fk_order_customers_on_update_no_action trigger syntax is correct.
10 to >0 pts
Full Marks
0 pts
No Marks
/ 10 pts
3.2.2 fk_order_customers_on_update_no_action logic is correct.
10 to >0 pts
Full Marks
0 pts
No Marks
/ 10 pts
3.2.3 fk_orders_customers_on_update_cascade trigger syntax is correct.
10 to >0 pts
Full Marks
0 pts
No Marks
/ 10 pts
3.2.4 fk_orders_customers_on_update_cascade trigger logic is correct. Correct use of inserted and deleted tables. Correct use of inserted and deleted tables.
10 to >0 pts
Full Marks
0 pts
No Marks
/ 10 pts
3.2.5 fk_orders_shippers_on_update_no_action trigger syntax is correct.
10 to >0 pts
Full Marks
0 pts
No Marks
/ 10 pts
3.2.6 fk_orders_shippers_on_update_no_action trigger logic is correct. Correct use of inserted and deleted tables.
10 to >0 pts
Full Marks
0 pts
No Marks
/ 10 pts
3.2.7 fk_orders_shippers_on_update_cascade trigger syntax is correct.
10 to >0 pts
Full Marks
0 pts
No Marks
/ 10 pts
3.2.8 fk_orders_shippers_on_update_cascade trigger logic is correct. Correct use of inserted and deleted tables. Correct use of inserted and deleted tables.
10 to >0 pts
Full Marks
0 pts
No Marks
/ 10 pts
3.3.1 Update statement to demonstrate fk_order_customers_on_update_no_action trigger.
10 to >0 pts
Full Marks
0 pts
No Marks
/ 10 pts
3.3.2 update statement to demonstrate fk_orders_customers_on_update_cascade.
10 to >0 pts
Full Marks
0 pts
No Marks
/ 10 pts
Total Points: 0

--------------------------------------------------------------------------------------------------------------------------
== We're Using GitHub Under Protest ==

This project is currently hosted on GitHub.  This is not ideal; GitHub is a
proprietary, trade-secret system that is not Free and Open Souce Software
(FOSS).  We are deeply concerned about using a proprietary system like GitHub
to develop our FOSS project. I have a [website](https://bellKevin.me) where the
project contributors are actively discussing how we can move away from GitHub
in the long term.  We urge you to read about the [Give up GitHub](https://GiveUpGitHub.org) campaign 
from [the Software Freedom Conservancy](https://sfconservancy.org) to understand some of the reasons why GitHub is not 
a good place to host FOSS projects.

If you are a contributor who personally has already quit using GitHub, please
email me at **bellKevin@pm.me** for how to send us contributions without
using GitHub directly.

Any use of this project's code by GitHub Copilot, past or present, is done
without our permission.  We do not consent to GitHub's use of this project's
code in Copilot.

![Logo of the GiveUpGitHub campaign](https://sfconservancy.org/img/GiveUpGitHub.png)

<p align="right">(<a href="#readme-top">back to top</a>)</p>
