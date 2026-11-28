## Functional Requirements – describe the features and functionalities that a system must provide to its users.

Example: Flipkart

- user can register or login
- user can see products
- user can search the products
- user can filter the products
- user can add products to cart
- user can apply coupon code
- user can place order
- user can make payment
- user can track the order

## Non-Functional Requirements – describe how well the system should perform while providing its features. It defines the quality, performance, security, and reliability of the system.

- How can the system handle 10 million users per day?
- Response time should be less than 200 milliseconds
- Availability – The system should maintain 99.99999% availability, allowing a maximum downtime of approximately 0.316 seconds per year.
  - Service Level Agreement (SLA) – The commitment made by the service provider to the customer regarding service availability and performance.
  - Service Level Objective (SLO) – The internal target set to achieve the desired service availability and performance.
- Data Encryption – All sensitive data must be encrypted both at rest and in transit.
- During a special sale day, the system should be capable of handling up to 10X times the normal user traffic.
- Fault tolerance – The system should continue operating even if individual application components, servers, or other system components fail.

## Generic Terms of Non-Functional Requirements

- Low latency → Faster response time.
- High throughput → Ability to process more requests per second.
- High availability → Application remains accessible with minimal downtime.
- High reliability → Application consistently works correctly.

## Non-Functional Requirements Attributes

- Latency – How quickly can the system respond to a request?
- Throughput – How many requests can the system process per second?
- Availability – How much time should the system remain accessible to users?
- Reliability – How consistently should the system perform its intended functions correctly?
- Scalability – How can the system handle increasing numbers of users and requests?
- Performance – The response time should be less than 200 milliseconds.
- Fault Tolerance – How can the system continue operating even when some components fail?
- Resilience – How can the system recover from failures and return to normal operation?
- Consistency – How can we ensure users see accurate and consistent data across distributed servers?
- Durability – How can we ensure that stored data is not lost, even after system failures?
- Maintainability – How easily can developers modify, debug, and maintain the system?
- Security – Authentication and Authorization.
- Data Encryption – Sensitive user data should be encrypted.
- Observability - Monitoring tools to track user's beaviour or components failure
