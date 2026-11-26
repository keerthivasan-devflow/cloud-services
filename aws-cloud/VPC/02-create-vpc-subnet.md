## Create a VPC

- While creating a VPC - CIDR range must be determined as per requirements.
- In Amazon VPC, the allowed IPv4 CIDR block size for both VPCs and subnets is between /28 (minimum: 16 IP addresses) and /16 (maximum: 65,536 IP addresses)

## Reserved IP Addresses per Subnet

AWS reserves 5 IP addresses in every IPv4 subnet, so they cannot be assigned to resources.

- First 4 IPs: Network address (.0), VPC router (.1), AWS DNS server (.2), and future use (.3).
- Last IP: Network broadcast address (.255 in a /24)
- By default whatever the subnets are created, it will be private. How to make it public?
- So We need to create an Internet Gateway

## Interview Questions

By default there will be a VPC. If suppose it got deleted accidentally then we will be unable to launch or access EC2 instance servers in AWS Cloud.

In AWS, a VPC (Virtual Private Cloud) is required to launch EC2 instances because every EC2 instance must be associated with a VPC.

However, if you accidentally delete a VPC, the impact depends on which VPC was deleted.

## 1. If the default VPC is deleted

You cannot launch EC2 instances into that deleted default VPC.

Existing EC2 instances associated with that VPC may be terminated or otherwise affected depending on the deletion process. AWS generally prevents VPC deletion while dependent resources remain.

You may lose access to resources that depended on that VPC.

Other VPCs in your AWS account will continue working normally.

## 2. Can we recover from this?

Yes! AWS allows you to recreate the default VPC along with its default subnets and associated networking components.

Remember that deleting a default VPC does not mean you can no longer use EC2. VPC is a networking foundation for EC2, not a prerequisite for the entire AWS account to function. Deleting one VPC does not affect EC2 instances running in other VPCs.

You can always:

- Create a new custom VPC.
- Create public and private subnets.
- Configure Internet Gateway and attact it to VPC.
- Now Create a Route Table and Attach it to a Subnet.
- Launch EC2 instances inside the newly created VPC.

## Frequently Asked Interview Questions

1. Difference between private subnet vs public subnet.
2. Route Table and Route Table Association.
   - Attaching the route table to a particular subnet so that the private subnet becomes public subnet.
3. Bastion Host
   - A Bastion Host is a specially configured EC2 instance in a public subnet that allows administrators to securely connect to EC2 instances in private subnets.
   - Why do we use it?
     - To securely access private EC2 instances.
     - To avoid exposing private servers directly to the internet.
     - To provide a controlled entry point for server administration.
4. Nat Gateway
   - Imagine you have an EC2 instance in a private subnet. It needs to download software updates from the internet. But because it is in a private subnet, it cannot directly access the internet because there will no public IP address. Here, we use a NAT Gateway.
   - Now, we will create a NAT Gateway and associate it with an Elastic IP (static public IP address). This allows EC2 instances in the private subnet to access the internet for outbound communication.
