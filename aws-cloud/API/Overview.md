## What is an Application Programming Interface? - Communication Mechanism

An API (Application Programming Interface) is a contract that allows two software systems to talk to each other in a structured way.

- Reference - https://github.com/Iam-mithran/LWM-APIGateway

- But why do both application needs to be communicated?
  - Facebook Frontend (Client) needs to communicate with the Facebook Backend (Server).
- An API is a set of rules and protocols that allows two applications to communicate and exchange data.
- An API acts as an interface or bridge between two applications.
- How does an API look like?
  - To whom should I send the request? - https://facebook.com/
  - What information or resource am I requesting? - https://facebook.com/user-details/174640
  - How does the backend know what response to send?
    - As developers, we need to write backend code using a programming language.

## REST vs RESTful

- Representational State Transfer
- REST is also a set of rules and guidelines (Exactly 6 rules) - If any API follows these rules then it is a restful API.
  - Client-Server Architecture
  - Stateless - The server should not store any client context between requests.
  - Uniform Interface - HTTP mehods will be useful here
  - Caching - Responses must be explicitly or implicitly define themselves as cacheable or non-cacheable
  - Layered System - It follows an intermediate servers like proxies, load balancers to be introduced between the client and server without affecting their interaction
  - Code on demand (optional) - Server can temporarily extend or customize client functionality by transfering executable code.

## The most important point

Two applications don't need to be written in the same programming language or run on the same computer to communicate. They just need to follow a mutually supported communication protocol and agree on the API contract.

All of them can communicate using HTTP/HTTPS APIs.

## What happens behind the scenes?

- URL Identifies the server/resource to communicate with
- DNS Converts domain names into IP addresses
- HTTP/HTTPS Defines how requests and responses are exchanged
- TCP Provides reliable data transport
- TLS Encrypts HTTPS communication
- API Defines how applications interact with each other

## Enterprise APIs

- Balance Check - Transaction Limit - Account Status - Fraud Check - Notification (SMS)

## Types of APIs

- Public vs Private APIs

## API Analogy

API: The restaurant's complete menu of available services.
Endpoint: A specific item or service that can be ordered from that menu.
