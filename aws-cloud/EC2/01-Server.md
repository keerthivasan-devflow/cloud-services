## AWS Availability Regions

- 39 Geographic regions (Data centers availability)
- Splitted into availability zones in each region (Totally 124)
- 7 more geographical regions are going to come in Saudi Arabia.
- Each Region has at least 3 Availability Zones, connected by low-latency, high-bandwidth, highly redundant networking.
- What is a, b, c region category?

## Server

A server is also a computer, just like your personal laptop or desktop, but it is designed to provide services, resources, or data to other computers (clients).

## On-Premise Server

- Physical server (Hardware Component) w/ high specification such as - physically placed at premises for employees
- 512GB RAM
- 1024TB Storage
- Server Processor and etc

- Now I am going to split the entire physical server into multiple virtual machines with specification for each machine
- Each machine may have specification like
- 6GB RAM
- 2TB Storage
- Some part Virtual Core CPU
- Each virtual machine may have different OS

- Disadvantages of server
  - Even when there are no customers or users, the investment cannot easily be recovered by reselling the server.
  - A dedicated server administrator is needed to manage, monitor, and maintain the physical server.
  - In case of hardware failure or unexpected issues, there is a risk of losing stored data if proper backups are not maintained.
  - Servers generate heat during operation and require proper cooling systems, such as air conditioning, to prevent overheating. This adds extra electricity and maintenance costs.

## Hypervisor

- Hypervisor is software, firmware, or hardware that creates and runs virtual machines (VMs) on a single physical host machine.

# What is cloud server?

- You can create your own virual machine through user interface
- Advantages
  - Cost Effective (pay as you go)
  - You can remove it whenever you dont want
  - Scale up and down can be done easily based on your requirements
- Create a temporary email - https://temp-mail.org/en/

## Steps to Get Started with AWS

1. Sign Up for an AWS Account

- The Root User is the original account owner with unrestricted access. It's primarily used for initial setup and critical administrative tasks.
- An IAM (Identity and Access Management) User is created under the root account and assigned specific permissions. It's recommended for everyday operations to enhance security.

2. Select the Nearest AWS Region  
   Choosing a region closest to your location or users helps reduce latency, improves performance, and ensures faster data access.

## Two Types of AWS Access

- GUI Access (AWS Management Console): Access and manage AWS services through a web browser.
- CLI Access (AWS Command Line Interface): Access and manage AWS services using command-line commands.

## Questions

- What is AWS?
- What is on-premise server vs cloud server?
- What is physical server vs data center?
- What are the advantages and disadvantages of cloud server over datacenter and server?
- What is hypervisor?
- What is geographical region and availability zone?
- What is virtual machine?
