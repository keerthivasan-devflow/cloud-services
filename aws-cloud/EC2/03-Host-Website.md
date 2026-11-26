## Website - A website is a collection of web pages primarily designed to display information to users.

1. Static Website
   - There will be no login section → `[Portfolios - Blogs - Articles]`
   - Content of the webpage will be the same for everyone. Users mainly read, view, or consume information.
   - No need of backend technologies and databases. Incase a website includes contact-us page, then a database may be needed.

2. Dynamic Website → `[BBC News - Google Search]`

- A dynamic website retrieves or generates content based on different conditions, such as user search input or location etc.

## Web Application - It is a software application that runs inside a web browser and allows users to perform tasks and interact with data.

- Users can perform different operations.
- It usually involves more user interaction.
- Backend technologies and databases are commonly required.

- Satic Web Applications - `[Online Calculator - Timer Watch]`
- Dynamic Web Applications - `[Facebook - Flipkart - Banking Applications]`

## Port and Protocols

Port Range from 0 to 65535. There are certain reserved port numbers.

RDP - 3389
SSH - 22
HTTP - 80
HTTPS - 443

What is meaning of 0.0.0.0/0?

## To host a website on an EC2 Instance (Windows Machine)

Windows - Internet Information Services (It's a software which will be running 24/7 until the instance is running)

1. Install the above software
2. Go to C drive → inetpub → wwwroot (where paste all the project folders and files) → then finally take the IP address of cloud server windows machine and paste it in the chrome browser so that you will be able to see the website

Incase if we delete/terminate the windows based cloud server, we will stop the cloud server along with all of its website code and softwares which have been installed on the server would have been deleted. So wesbite will be unreachable so we will maintain multiple cloud servers inorder to avoid such scenario. (will see later)

## To host a website on a cloud server based on linux machine

sudo su - root
exit
yum install httpd -y (For Ubuntu, apt)
cd /var/www/html/
ls -l
vi index.html
:q!
chmod -Rf 777 /var/www/html/
service httpd status
top
service httpd start

Tasks

- File Transfer from Windows to Linux (Need of winscp software)

Linux - Apache Httpd (It's software which should be installed)

- connect to linux cloud server using putty
- file transfer (WinScp software needs to be installed)

## Make It perfect

Absolutely, yes — you can launch **multiple EC2 instances within the same Availability Zone (AZ)** in AWS. In fact, this is a common practice for many workloads that require:

- 🧠 **Low-latency communication** between instances (since they're in the same AZ)
- 🛠️ **Simplified architecture** when high availability across zones isn't a priority
- 💰 **Cost efficiency**, as cross-AZ data transfer can incur additional charges

You can manually launch several EC2 instances in the same AZ by selecting the same subnet (each subnet is mapped to a specific AZ). Or, if you're using an **Auto Scaling Group**, you can configure it to launch all instances in a single AZ by specifying only one subnet in the group’s configuration.

Just keep in mind: while this setup works well for performance, it does create a **single point of failure**. If that AZ experiences an outage, all your instances in that zone could go down. For critical applications, AWS recommends distributing instances across multiple AZs for better fault tolerance.

Want help designing a setup that balances performance and resilience?
