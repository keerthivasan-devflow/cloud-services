## 1. Consistency – Every read operation should return the latest successfully written data.

Imagine a banking application with one primary database and two replica databases.

- Your bank account balance is ₹50,000.
- You transfer ₹10,000 to another account.
- The primary database updates your balance to ₹40,000.
- However, due to replication delay, Replica 1 and Replica 2 still show ₹50,000.

Now, imagine another user checks your account balance through Replica 1. If the application returns ₹50,000, it is returning stale data.

A consistent system should ensure that the read returns ₹40,000, or temporarily reject or delay the read until the latest update is available.

## 2. Availability – The system should continue responding to requests even when individual nodes fail.

Imagine a social media application like Instagram with three database nodes.

- Replica 1 is running in India.
- Replica 2 is running in the USA.
- Replica 3 is running in Europe.

Now, imagine Replica 2 goes down due to a server failure.

The application can still process requests using Replica 1 and Replica 3.

## 3. Partition Tolerance – The distributed database system should continue operating even when network communication between some database nodes is interrupted.

Now, imagine a network failure occurs between India and the USA.

- Node A can no longer communicate with Node B.
- Node B can no longer communicate with Node A.
- Both database nodes are still running.
- However, they cannot exchange data.

This situation is called a Network Partition.

## At most two of three properties - Combination

- You'll have to do some trade-offs inorder to keep running your application

- CA - This works w/ only a single database - Partition cannot be done. (Works for small applications)
- CP - Banking Transaction
- AP - Instagram Post Upload

Remember this simple rule:

- Banking transactions → Consistency is critical.
- Social media feeds → Availability is often prioritized.
- Distributed systems → Partition tolerance must be considered.

## Scenario Based Interview Question: You are designing a banking application that handles millions of transactions daily. Would you prefer CP or AP architecture? Why?

I would generally prefer CP for critical banking transactions because maintaining accurate account balances and preventing incorrect transactions is more important than accepting every request during a network partition.

However, for non-critical features such as transaction history display or notifications, an AP-style approach may be acceptable.
