# Elastic Compute Cloud (EC2)

- Before EC2 - AWS Cloud
  - Rent | Buy Physical Server
  - Install necessary softwares
  - Capacity to handle more traffic effectively (should be scalable) so we need a high specification of server
  - Storage of website content and files (Hard Disk on local machine)
  - Manage technical issues
    - May be crashed due to system failure
    - May be hosting issue or hosting environment issue
    - May be Denial of Service attack

## How to create an EC2 instance

- Search for EC2 → Launch Instance
  1. Name & Tag
  2. Choose Amazon Machine Image (AMI) → [Quick Start AMIs] or [Browse More AMIs] → (Optional: Create Your Own AMI Later)
  3. Instance Types - Choose the appropriate "Instance Type" based on your workload.
  - **vCPUs** (e.g., 1 vCPU)
  - **Architecture**
  - **RAM** (e.g., 1 GB)
  - **Storage options**
  - **Network performance**

  - Reference: https://aws.amazon.com/ec2/instance-types/
  - Categories include:
    - **General Purpose** CPU : Memory 1:1
    - **Compute Optimized** 2:1
    - **Memory Optimized** 1:2
    - **Storage Optimized**
    - **Accelerated Computing**
  4. Key Pair
  - To securely connect your local machine to the EC2 instance over the internet, AWS uses a **lock-and-key mechanism**.
  - Provide a **Key Pair Name**
  - Choose an **Encryption Algorithm**
  - Select the **Private Key File Format**:
    - `.pem` (recommended for Windows)
    - `.ppk` (used with PuTTY)
  5. Network Settings
  - Enable **RDP (Remote Desktop Protocol)** traffic to allow remote access.
  - This is essential for connecting to Windows-based instances from your local machine.
  6. Storage Settings
  - upto 30GB Free-Tier
  7. Advanced Details (will see later)

## 1. What does 2/2 status checks mean?

1. System Status Check

- Checks the health of the physical AWS infrastructure where your EC2 instance is running.
- For example, whether the physical server, network, and power supply are working properly.
- If there is a problem with the underlying AWS infrastructure, this check may fail.

2. Instance Status Check

- Checks whether your EC2 instance itself is working properly.
- For example, whether the operating system is responding and whether the instance can communicate over its network.
- If your operating system hangs or has network configuration issues, this check may fail.

## 3. What does 3/3 status checks mean?

AWS EC2 now also has a third health check for instances that support it.

3. Attached EBS Status Check

- Checks whether the EBS storage volumes attached to your EC2 instance are reachable.
- Also checks whether those volumes can perform read/write operations.
- If there is a storage connectivity or infrastructure problem, this check may fail.
- 2/2 system process check - means it has passed instance check(OS level ) and and system check(Hardware Level)

One important point: 3/3 does not necessarily mean your application (Node.js, React, etc.) is working correctly. It means these three infrastructure-level health checks have passed.

AWS performs these checks every minute.

## How to connect your machine to cloud server which is actually created using EC2 instance in the AWS Cloud?

- EC2 Instance Public IP Address
- EC2 Username
- EC2 Password (key pair)

## Secret Key-Pair

- You can easily connect to a cloud server from a Windows machine using built-in remote desktop software. For Linux-based servers, use PuTTY along with PuTTYgen to convert your `.pem` key to `.ppk` format, enabling secure SSH access.
- PuTTYgen is a tool for generating SSH key pairs and converting private key formats.
- Generates a public key and a private key. These keys are used for SSH authentication. For example, you can generate an SSH key pair to securely connect to an AWS EC2 instance.

## Connect w/ "windows-ec2-swiggyclone" EC2 Instance Server

- Public IP address - 3.25.196.176
- username - Administrator
- password - 7LXJH1Ym6zrtYM1?-rn6SkP-iZO?jv!X

## Connect w/ "windows-ec2-swiggyclone" EC2 Instance Server

- Public IP address - 3.106.208.27
- username - ec2-user
- password - swiggyclone.ppk

## Instance States

1. Stop (Like shutting down your computer) - When you shut down your laptop:

- All running applications are closed.
- RAM (temporary memory) is cleared.
- When you turn it on again, you need to open Chrome, VS Code and your PDF again.
- Any unsaved work may be lost.

2. Hibernate (Save your current working state) - Instead of shutting down normally, you choose Hibernate.

- Your laptop saves everything currently stored in RAM to the hard disk.
- The laptop shuts down.
- When you turn it on again, it restores the saved data from the hard disk into RAM.
- You can continue your work from where you left off.

Important Note:

When you stop or hibernate your EC2 instance, AWS stops charging you for its compute usage. Even if you stop or hibernate your EC2 instance, the EBS volume still exists. Therefore, AWS continues charging you for its storage.

EBS is like the hard disk attached to your EC2 instance.

Stopping an EC2 instance saves money on computing resources, but you still pay for the storage space occupied by its EBS volume. So, even if you stop or terminate an EC2 instance, an EBS volume can continue costing you money as long as it exists. EBS storage charges depend on whether the volume exists, not whether it is attached to an EC2 instance.

## Remember these points - Lock vs Hibernate

1. Lock - You leave your laptop for 10 minutes. Everything continues running in the background. You just need your password to access it again. _(Keep the computer running but protect access.)_

2. Hibernate - You leave your laptop for 2 hours. The laptop saves your current working state to disk and completely powers down. When you turn it on, your previous session is restored. _(Save the current working state and shut down.)_

| Feature           | Lock (Windows + L) | Hibernate            |
| ----------------- | ------------------ | -------------------- |
| Computer running? | Yes                | No                   |
| RAM contents      | Remain in RAM      | Saved to disk        |
| Applications      | Continue running   | Paused until resumed |
| Power consumption | Uses power         | Almost no power      |

## Hibernate is supported only for eligible EC2 instance types and configurations.

It means not every EC2 instance supports the Hibernate feature. AWS allows hibernation only when certain requirements are satisfied.

- The EC2 instance type must support hibernation.
- The operating system must be supported.
- The root EBS volume must be encrypted.
- The instance must have sufficient root EBS storage to save its RAM contents.
