## Database Replication

Database Replication is the process of copying data from one database server to one or more other database servers so that multiple copies of the same data are available.

Consider an application that has a single database running. This can create several problems.

1. High Read Load – A single database may struggle to handle millions of read requests.
2. Single Point of Failure – If the database server goes down, the application may become unavailable.
3. High Latency – Users located far away from the database may experience slower response times.

## How Database Replication Works

- Let's understand how database replication works and how database servers communicate with each other using a simple example.
- Suppose a customer registers on an e-commerce website.
- The frontend application sends an HTTP request to the backend application through the `/register` endpoint.
- The backend communicates with the Leader database over the private network and sends the SQL query.
- The Leader executes the `INSERT` query and stores the new user record.
- The Leader communicates with Follower 1 and Follower 2 over the network and sends the `WAL records`.
- Each follower receives the WAL records and replays them to update its own database.
- Now all three databases contain the same user record.

- The WAL records describe the database changes that need to be recovered or replicated.

Important Note: Database replication primarily helps with read scalability and availability.

## Replication Algorithms

1. Single Leader Algorithm

- Primary-Replica Architecture (or) Leader-Follower Node Architecture (or) Master-Slave Architecture
  - Synchronous vs Asynchronous Replication – Follower nodes stay synchronized with the leader node, so if the leader node fails, one of the follower nodes can be promoted to become the new leader. However, ensure that the most up-to-date follower node is identified by checking the latest replication timestamp, and promote that follower node to become the new leader node.
  - The challenge with synchronous replication is that – Longer response time and block resources due to ACID principles.

Note: The primary database handles write operations such as INSERT, UPDATE, and DELETE, while the replica database can be used to distribute the read workload and reduce traffic on the primary database. This is the basic Primary–Replica architecture. However, replicas can also support write operations (CRUD) – provided additional configuration and mechanisms are implemented to handle data consistency and conflicting updates.

**Scenario – Suppose there are already two follower nodes, and a new follower node needs to be added to the replication configuration.**

- To initialize the new follower node, we can take a snapshot of either the leader node or an existing follower node.
- For example, assume a snapshot of Follower-2 is initiated at 12:30 AM.
- The snapshot process may take 2–3 hours to complete.
- During this time, new updates may occur in Follower-2.
- We cannot simply ignore these updates, as the new follower node would miss the latest changes.
- Therefore, instead of taking another complete snapshot, we only need to capture and apply the incremental changes (changes made after the initial snapshot) to the new follower node.

2. Multi-Leader Algorithm

## Important Interview Questions

1. What is database replication, and why do we need it?
2. What is the difference between synchronous and asynchronous replication?
3. What happens if the primary database goes down?
4. How do we promote a replica database to become the primary database?
5. What happens if a replica database is temporarily unavailable?
6. How do we handle data inconsistency between primary and replica databases?
7. What is replication lag?
8. Can multiple replica databases handle write operations?
9. What is the difference between database replication and database sharding?
10. What is FS Image and added logs in replication process?

- An FS Image is a snapshot of the database's existing state at a particular point in time.
- Added Logs are the changes that occur in the database after the FS Image snapshot is taken.
