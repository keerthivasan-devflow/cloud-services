## Frequently Asked Interview Questions

1. Imagine an e-commerce application that normally handles user traffic smoothly using a single web application server. However, during a major sale day, the traffic suddenly increases by 10 times compared to normal days.

- How can we handle this sudden increase in traffic?
  - We simply increase the hardware resources (CPU, RAM, storage, etc.) of the single existing server — "Vertical Scaling".

- What if the server has already reached its maximum hardware capacity, such as 256 GB of RAM, and traffic increases even further?
  - Introduce the concept of "Horizontal Scaling".

1. Advantages – Just a minimal set up or configuration of hardware resources.

2. Disadvatages

- Single point of failure – If the server crashes due to hardware failure, high traffic, or any other issue, the entire application becomes unavailable. There is no alternative server to handle incoming requests.
- Potential downtime during upgrades – The application may become temporarily unavailable while upgrading the hardware resources of the existing server.
- Increase cost – Purchasing and upgrading to a powerful server with higher hardware specifications can become very expensive.

## Limitations of Vertical Scaling (Scale-up)

1. Hardware Limitation – Every server has a maximum hardware capacity. Once the maximum capacity is reached, further hardware resource upgrades are not possible.

2. Resource Underutilization – Traffic may not remain consistently high every day. Increasing hardware resources to handle peak traffic can lead to underutilization of resources during normal traffic periods.

## Horizontal Scaling (Scale-out)

- Horizontal Scaling is typically implemented with a "Load Balancer", which distributes incoming user requests across multiple server instances to prevent any single server from becoming overloaded.

1. Advantages

- High Availability
- Fault Tolerance

2. Disadvantages

- Complex Hierarchy Architectural Design
