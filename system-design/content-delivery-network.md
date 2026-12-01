## Content Delivery Network (CDN)

- It is a network of geographically distributed servers that deliver website content to users from a server located closer to them.
- The main purpose of a CDN is to reduce loading time, improve website performance, and handle heavy traffic.
- Other purposes – High Availability, built-in security like DDoS Mitigation, WAFs, Bot Protection and SSL(TLS) Encryption.
- Popular CDN providers – Cloudflare | AWS Cloudfront | Google Cloud Content Delivery Network

1. User requests a website.
2. CDN directs the request to a nearby edge server.
3. If the requested content is already cached there, the CDN delivers it immediately.
4. If the content is not cached, the CDN retrieves it from the origin server.
5. The CDN can cache that content for future requests.
6. A CDN commonly delivers static resources such as images, videos, css files, javascript files.

## Cache hit vs Cache miss

- While deploying a server, a geographical region needs to be selected for the EC2 instance. For example, if the server is hosted in the USA, users accessing it from the USA will experience lower latency, whereas users accessing it from India may experience higher latency due to the geographical distance between the server and the users.
- To overcome this issue, a **Content Delivery Network (CDN)** is introduced. It maintains multiple geographically distributed **Edge Servers** across the world, which cache copies of website content.
- Whenever a user visits a website, the request is first directed to a nearby Edge Server. The Edge Server checks whether the requested content is available in its cache.
  - **Cache Hit** – If the requested content is available in the cache, it is directly delivered to the user.
  - **Cache Miss** – If the requested content is not available in the cache, the Edge Server fetches it from the origin server, caches a copy for future requests, and delivers it to the user.

## Manual invalidation (Cache Invalidation)

- When content is updated on the origin server, an administrator or application can trigger cache invalidation.
- The outdated cached content is removed before its TTL expires.
- The next request fetches the updated content from the origin server.

## Automatic expiration (TTL)

- A TTL (Time To Live) is configured for cached content.
- Once the specified duration expires, the cached content becomes stale.
- When the next request arrives, the CDN fetches fresh content from the origin server.

## Let's take a scenario – Suppose an Edge Server has cached some content with a TTL of 1 hour. After 1 hour, the TTL expires, but no users are requesting that content. Will the Edge Server automatically contact the Origin Server to fetch the latest content and update its cache, or will it wait until a new user requests that content before fetching and caching the updated version?

- TTL expires → wait for next request → fetch or revalidate from origin server → update cache → deliver content now.

Some CDNs support features such as background cache refresh, scheduled prefetching, or stale-while-revalidate. These can refresh content without making the user wait for the origin fetch.

1. Background Cache Refresh – CDN refreshes expired content in the background while continuing to serve the existing stale content.
2. Schedule Prefetching – CDN fetches content from the Origin Server in advance, before users request it.
3. Stale-While-Revalidate (SWR) – This is a caching strategy where the CDN can serve expired (stale) content immediately while simultaneously checking with the origin server for fresh content.
