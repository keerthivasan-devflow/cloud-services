## Components of a System Design

1. Databases - SQL vs NoSQL
2. Backend Application - APIs → Endpoint URLs
3. Frontend Application
4. Caching - Temporary Storage
5. Load Balancer - Load Distribution and High Availabilty → Health-Checks
6. Messaging Queue - Synchronous vs Asynchronous Calls
7. Monitoring Tools and Logs

## Frontend → Backend → Database

To make our backend application accessible to clients worldwide, it needs to be deployed on a server that can be accessed over the internet.

## Frontend → Backend → Cache → Database

One of the important use cases of a website or web application is retrieving information or data from a database. However, executing database queries can be time-consuming. To improve performance and reduce database load, introduce a "Cache Layer" between the server and the database. It temporarily stores frequently accessed data so that the server can retrieve it from the cache instead of querying the database every time.

## Frontend → Load Balancer → Backend → Cache → Database

When multiple server instances are running in the cloud, clients need a way to reach the appropriate server to get the requested information. Therefore, "Load Balancer" is introduced between the client and the servers to distribute incoming requests among the available servers.

## Order Service → SMS Notification

A. Synchronous Calls

1. Order Service places the order.
2. Order Service → Sends a request to SMS Service to notify the customer.
3. SMS Service → Sends an SMS notification to the customer.
4. SMS Service → Sends a confirmation back to Order Service (SMS sent successfully).
5. Order Service → Proceeds to process the next order.

B. Asynchronou Calls

1. Order Service → Places the order.
2. Order Service → Sends a notification request to a Message Broker (Queue) and Proceeds to process the next order without waiting for the SMS to be sent.
3. Message Broker → Stores the notification request.
4. SMS Service → Retrieves the notification request from the Message Broker.
5. SMS Service → Sends an SMS notification to the customer.
6. SMS Service → (Optional) Sends a confirmation or status update back to Order Service.

Why is this asynchronous?

- Order Service does not wait for the SMS Service to complete its task.
- Both services can work independently.
- Even if SMS Service is temporarily unavailable, the message remains in the queue until it can be processed.
