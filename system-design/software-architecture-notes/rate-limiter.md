## Rate Limiter

- A rate limiter is not a reverse proxy, but they can work together.
- How do they work together? `Refer — rate-limiter.jpg`
- A reverse proxy can have built-in rate-limiting functionality.

## Rule Engine vs Rule Cache

A Rule Engine is a component that evaluates predefined rate-limiting rules and decides whether an incoming request should be allowed or rejected whereas a Rule Cache stores frequently accessed rate-limiting rules in memory so that the system doesn't need to fetch them from the database every time because this creates unnecessary database load and increases response time.

- Rate-limiting rules are stored in a database.
- Frequently accessed rules are loaded into the Rule Cache (e.g., Redis or an in-memory cache).
- When a request arrives, the system retrieves the required rule from the cache.
- The Rule Engine evaluates the rule.
- If the rule is not available in the cache, the system can fetch it from the database and populate the cache.

In real-world applications, common blocking durations include the following:

- Temporary Rate Limit (1-5 seconds)
- Strict Rate Limit (1 hour) — A user repeatedly requests OTPs for login or password reset beyond the allowed limit. The system blocks further OTP requests for an hour.
- Suspicious or abusive activity (For several hours) — A user continuously attempts to log in using different passwords, indicating a possible brute-force attack. The system temporarily blocks further login attempts.

## 1. Same data center with multiple server instances

- All backend server instances are hosted in the same data center. It's easy to manage and maintain.
- A load balancer distributes incoming requests among these instances.
- If one server instance goes down, other instances can continue handling requests.
- The disadvantage is that — If the entire data center goes down due to a power failure, network failure, or natural disaster, all server instances in that data center may become unavailable.

## 2. Different data centers with multiple server instances

- Backend server instances are distributed across multiple data centers.
- Each data center can have multiple server instances.
- Traffic can be distributed between data centers.
- If one entire data center goes down, another data center can continue serving requests.
- Advantages
  - Higher availability.
  - Protection against entire data center failure.
- Disadvantages
  - More expensive infrastructure.
  - More complex architecture.
  - Requires handling data synchronization and replication between data centers.

- Distributed Environment Hierarchy
  `Multiple Regions → Multiple Availability Zones → Multiple Server Instances → Load Balancers.`

## Frequently Asked Interview Questions

1. What is a Rate Limiter?
2. Why do we need a Rate Limiter? What are the two major types of attacks that can be prevented using rate limiting?
3. How does the client know when to retry? (or) Which HTTP status code is returned when a user exceeds the rate limit?
4. Can rate limiting be implemented on the client side, server side, or both?
5. How does the server identify and block users who exceed the configured rate limit?
6. What are the different algorithms used to implement rate limiting? Explain each algorithm with examples.
7. How can we implement a rate limiter in a distributed environment where multiple server instances are running across different data centers?
8. Should rate-limiting rules be configured separately for different geographical regions, or should we maintain a consistent set of rules across all regions to simplify management and maintenance?

## Scenario Based Questions

1. If a legitimate user unintentionally sends too many requests, the rate limiter will still block their requests, even though they have no malicious intent. How to circumvent that scenario without negatively affecting the user experience?

2. A user is continuously sending too many requests to the following endpoint: `https://www.facebook.com/user/details/101`. Then the user exceeds the rate limit for a particular endpoint, will the restriction apply only to that endpoint, or will the user be blocked from accessing the entire Facebook application?

3. Will the servers be hosted in the same data center with multiple instances, or will they be distributed across different data centers, each running multiple instances?
