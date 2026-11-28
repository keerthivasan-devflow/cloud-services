## Health-Checks

Health checks in a load balancer are periodic checks performed by the load balancer to determine whether backend servers are healthy and capable of handling incoming requests.

## How does the load balancer check server health?

- Usually, it sends an HTTP request to a specific endpoint → `GET /health`
- 200 → Healthy Server
- 500 → Unhealthy Server
- The backend application might have an endpoint like this

```js
app.get("/health", (req, res) => {
  res.status(200).json({
    status: "OK",
  });
});
```

- Note that the load balancer performs these checks independently, even when no users are accessing the application. It just checks whether they are healthy and ready to handle incoming requests.

## How often does an active health check happen?

There is no universal fixed interval. It depends on the load balancer and its configuration.

## Health-Checks Types

1. Active Health-Check - periodically sends requests to check server health.
2. Passive Health-Check - observes actual traffic and detects failures based on unsuccessful requests.

## Scenario 1 - What happens if all three instances running the same backend application go down simultaneously? How does the load balancer handle this situation?

The load balancer's health checks detect that all instances are unhealthy and stops routing requests to those unhealthy instances. If there are any incoming client requests may receive an "HTTP 503 Service Unavailable Response."

## Scenario 2 - Can a load balancer go down?

A load balancer itself can fail or become overloaded. If that happens, even though all your backend instances are healthy, users might not be able to access your application.

- High traffic → The number of incoming requests exceeds the load balancer's processing capacity.
- Hardware failure → The underlying infrastructure experiences a failure.
- Software failure → A bug or unexpected error causes the load balancer to stop functioning.
- Network failure → Network connectivity to or from the load balancer is interrupted.

Note that the main solution is High Availability (HA) Load Balancing. Generally don't need to manually create two separate load balancers in AWS just to achieve high availability.

1. Cloud-Based Load Balancer - AWS Application Load Balancer (ALB) is itself a highly available managed service. It automatically increase their capacity as traffic increases.

2. Self-managed Load Balancer (Nginx or HAProxy) - A Self-managed Load Balancer is a load balancer that you install, configure, maintain, and manage yourself instead of relying on a cloud provider to manage the underlying load-balancing infrastructure.

## Load Balancer Algorithm

- Round Robin Algorithm
- Weighted Round Robin Algorithm
- Least Connection Algorithm
- Weighted Least Connection Algorithm
- Least Reponse Time Algorithm
- Session Based Algorithm
  - Sticky Session Routing - Based on Session ID vs Client's IP Address
  - Path Based Routing

## Load Balancer Types

- L4 Load Balancer (Faster) - 4th Layer of OSI → IP address and port information
- L7 Load Balancer (Slower) - 7th Layer of OSI → Header such as Cookies, Content-Type, Host etc

## Load Balancer Status Code

- 502 Bad Gateway Load balancer/reverse proxy receives an invalid response from the backend server.
- 504 Gateway Timeout Load balancer/reverse proxy does not receive a response from the backend server within the allowed time.
- 503 Service Unavailable - Server is temporarily unable to handle requests, possibly because it is down or overloaded.
