## Bank Application – Evolution of a Cash Counter Service

Consider a bank application with a single service called Cash Counter, handled by a cashier.

## Customer Flow

1. Customer arrives at the cash counter.
2. Requests a deposit or withdrawal.
3. Cashier processes the transaction.
4. Customer receives the receipt.
5. Transaction is completed.

## Issue 1 – Slow Processing (10 minutes per customer) - "Improve the code quality via Datastructures and Algorithms"

- Cashier takes time to understand whether the customer wants to deposit or withdraw money.
- Cashier counts the money manually
- Takes time to prepare the receipt

Solution: (5 minutes per person) - Improved Cashier Performance

- Train cashiers to increase typing speed and count money faster.

## Issue 2 - Increasing Customer Load - "Vertical Scaling"

No longer improve the cashier's individual performance because they are already operating at their maximum efficiency after optimizing typing speed and cash-counting speed.

Solution: (3 minutes per person)

- Introduce digital cash-counting machines.
- Provide separate forms for deposits and withdrawals.

## Issue 3 – Long Customer Waiting Time - "Horizontal Scaling"

- Even if each transaction takes only 3 minutes, customers still have to wait in a queue.
- For example, if 10 customers arrive, the 10th customer must wait approximately 27 minutes before their transaction begins.

Solution:

- Introduce multiple cash counters and maintain their own database.
- Reduce waiting time and increase overall transaction-processing capacity.

## Issue 4 – Data Discrepancy - "Centralized Database"

- Each cash counter maintains its own separate database.
- When a customer withdraws money at Counter 1, the transaction is updated only in Counter 1's database and is not reflected in Counter 2's database.
- Similarly, transactions performed at Counter 2 are not reflected in Counter 1's database.
- This leads to data inconsistency across counters.
- Potential Security Issue - A customer could exploit this inconsistency by withdrawing money at Counter 1 and then attempting another withdrawal at Counter 2, since the second counter is unaware of the previous transaction.

Solution: Centralized Database

## Issue 5 – Over-Utilized Counter / Under-Utilized Counter - "Load Balancer"

- Cash Counter 1 may be overloaded with customers.
- Cash Counter 2 may remain underutilized.
- This results in inefficient resource utilization and unnecessary waiting time.

Solution – Introduce a Load Balancer (Middleman)

- Introduce a load balancer between customers and cash counters.
- Distribute incoming customer requests across available counters.
- Ensure that no single counter is unnecessarily overloaded while others remain idle.
