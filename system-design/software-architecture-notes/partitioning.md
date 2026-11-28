## Why Partitioning?

- Datasets can grow to huge volumes.
- Searches and other operations can become very slow – even with indexing and other database optimizations.

## Partitioning Rule

1. When all the partitions are combined, they must reproduce the complete dataset with no data lost.
2. Data should be distributed evenly across partitions so that no single partition is overloaded or under-utilized.

## We already create separate tables for different entities such as orders, payments, and customer. Isn't that partitioning or is it a completely different concept?

- The process of creating separate tables for different entities is not necessarily database partitioning. This is called database schema design or logical data modeling whereas `partitioning` means dividing a large table into multiple smaller, manageable parts based on a particular rule.

## Partitioning Methods

1. Horizontal Partitioning
2. Vertical Partitioning
3. Range Partitioning
4. Hash Partitioning
5. List Partitioning
6. Composite Partitioning

## Partition Strategies

1. Based-on Key Partition

- Problem 1 – One partition can receive data from two different geographical region like US customer's or India customer's data.
- Problem 2 – If each partition stores data based geographical region. Either one can be overloaded and the corresponding node become hotspot and needed to avoid it.

2. Based-on Hash Value of a Key
3. Based-on Secondary Indexes - Cassandra and Elastic Search
4. By having global common index

## "Hotspot" Problem

A database hotspot occurs when a specific part of a database—such as a single node, shard, partition, or row—handles a disproportionately high volume of read or write requests compared to the rest of the system. This uneven load creates performance bottlenecks, high latency, lock contention, and potential outages.

The major problem can leads to the node or partition table failure.
