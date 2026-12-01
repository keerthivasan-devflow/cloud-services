## 1. Can we store data directly on a server?

- A server is essentially a computer, so it has persistent storage and volatile memory. Therefore it is possible to store data on a server instead of a database. However, the important question is where and how the server stores that data. There are two ways to store data in a server.

1. RAM
   - Data is stored temporarily in the server's RAM.
   - Read-Write operation is very fast.
   - If the server restarts or shuts down, the data in RAM is lost.
2. Storage SSD (HDD)
   - Data is stored permanently on the server's storage.
   - It's usually called file-based storage. The data sits in files such as JSON or CSV.
   - Challenges with file-based storage mechanism.
     - Data duplication
     - Data searching or filtering
     - Data consistency
     - Security
     - Concurrent access

## 2. Why did databases become necessary?

Databases also store their data in files internally. The difference is that a Database Management System (DBMS) manages those files and provides a structured way to access and manipulate the data. They provide also querying, indexing, transactions, backups, and other important capabilities using query language such as PostgreSQL or MySQL etc.

## 3. Why do we nedd a centeralized database instead of local storage?

Consider these problems if each server stores its own data.

1. A customer registers through Server 1. The user information is stored only on Server 1.
2. Later, the same customer sends a login request.
3. The load balancer forwards the request to Server 2.
4. Server 2 doesn't have that customer's information.

This creates a data consistency problem.

Note: To store common application data in a centralized database that all backend server instances can access it.

## 4. Does every application need a database?

No! Not every application requires a database. It depends on the application's requirements and whether it needs to store and retrieve data persistently.

Example: Applications that don't necessarily require a database include static websites such as portfolios, blogs and articles, as well as simple applications such as online calculators and unit converters.

## 5. Is a Database a Server Computer, or Is It Something Different?

A database is not necessarily a separate physical server. It is software application that can run on the same server or on a completely dedicated server.

## 6. If your application has two servers, one running in India and another running in the USA, where the database runs depends on the system architecture.

1. Singe database in a particular region. Either in india or USA

- Application Server 1 runs in India.
- Application Server 2 runs in the USA.
- A common database runs in India.
- Both application servers communicate with the same database.

Problem: The USA server may experience higher latency when communicating with the database in India because of the geographical distance.

2. Multiple databases in different regions.

- Application Server 1 connects to the database in India.
- Application Server 2 connects to the database in the USA.
- Both databases synchronize data through database replication.

Now problem solved that lower latency for users in each region has been improved drastically.

Challenges:

- Data synchronization.
- Handling conflicting updates.
- Maintaining data consistency.

## Important Points

1. Single server → Local storage is possible.
2. Multiple servers → Shared storage is generally needed for common application data.
3. Large-scale systems → Distributed databases, replication, partitioning, and other techniques may be required.

## Database Scaling Techniques (Insta - codeamour)

- Indexing - Fast Lookups via index pointers
- Vertical Scaling - Add more power to one server
- Caching - Server hot data from memory
- Sharding - Split data across many servers or nodes
- Replication - replicas
- Query Optimization - rewrite queries to run faster
- Connection Pooling - Reuse open DB connections
- Vertical Partitioning - Split columns into different tables
- Denormalization - precompute joins into one table
- Materialized Views - Cache query results as tables