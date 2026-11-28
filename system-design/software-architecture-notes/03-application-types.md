## 1. Data Intensive Application

- Challenges - Focus on large datasets
  - Rapid database growth due to large datasets.
  - Slow database response due to heavy data processing.
  - Increased network traffic.
  - Inadequate server resources or configuration.
- Issues
  - How fastly can we read the data?
  - How safely are we going to store the large datasets?
  - How many users can access the datasets simultaneously?
  - What happens if a server or database goes down or becomes unavailable?
- To address the above issues — we need to consider and implement the following components.
  - Multiple Databases
  - Caching
  - Partitioning
  - Replication
  - Sharding
  - Data Consistency
  - Content Delivery Network

## 2. Compute Intensive Application

- Challenges - Heavy Computation
  - Image Processing
  - Video Rendering
  - Cryptography
- Issues
  - How can we improve computational speed?
  - How can we achieve parallel processing?
  - How can we reduce computational costs? — Good DSA Algorithm needs to be picked.
  - Can we use GPUs instead of CPUs?

## Latency vs Throughput vs Bandwidth

- Time taken to receive a response for a request. Typically measured in milliseconds (ms)
- Number of requests processed per unit of time.
- Maximum data transfer capacity per unit of time.

## Content Delivery Network

It is generally not recommended to store large media files such as images and videos direcly in database. External Storage (Recommended) via Content Delivery Network or AWS S3 Bucket and store only their URLs or file references in the database.
