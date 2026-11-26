## What is an IP address?

- Internet Protocol → IPV4 (32-bit address) vs IPV6 (128-bit address)
- It's an address to locate or connect to the particular computer or a server
- IP address should contain 0 to 255 → ranges from 0.0.0.0 to 255.255.255.255
- cannot use the IP address ends with .0(Network IP) and .255 (Broadcast IP)
- Classes of IP Address (Older) - To calculate the range of IP address
  - A → B → C → D → E
- Classless Inter Domain Routing (CIDR) - (Advanced)
  - 10.0.0.0/16 - 65536 IPs
  - 10.0.0.0/24 - 256 IPs

## Public IP vs Private IP Address

- Public IP - Accessible over the internet worldwide, commonly used for web servers, public-facing applications, and load balancers. This can be accessed from your laptop or mobile over the internet, subject to firewall or security rules.

- Private IP - Generally accessible only within a private network, commonly used for application servers, databases so on.

How communication works?

1. A user accesses the Web Server through its Public IP.
2. The Web Server communicates with the App Server using its Private IP.
3. The App Server communicates with the Database using its Private IP.
4. The database is not directly exposed to the internet.

## Amazon Virtual Private Cloud (VPC)

- The primary private IPv4 CIDR ranges defined by RFC 1918 are
  - 10.0.0.0/8 (16,777,216 addresses - often used for large enterprise or cloud networks)
  - 172.16.0.0/12 (1,048,576 addresses - often used for medium-sized networks or virtual private clouds)
  - 192.168.0.0/16 (65,536 addresses - common in home and small office networks)
- VPCs vs Subnets
- To create a VPC
  - How to calculate a CIDR
  - Now divide this VPC into different subnets as per requirements like 5
  - While creating subnets also CIDR range should be maintained
    - https://www.davidc.net/sites/default/subnets/subnets.html