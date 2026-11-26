## Amazon EBS (Elastic Block Store) Usage

- This is designed primarily for single-instance attachment. A standard EBS volume can only be attached to one EC2 instance at a time.

Analogy: Imagine you have a USB drive with important files. You plug it into your laptop to access the data. Now, if you want to use that USB drive on another computer, you first safely eject it from your laptop, then plug it into the other machine. You can’t use it on both computers at the same time.

That’s exactly how an EBS volume works with EC2 instances—it can only be attached to one instance at a time, but you can detach it and reattach it to another.

- When it says "EBS isn't ideal" for shared access.
  - If you need multiple EC2 instances to read or write to the same storage simultaneously, EBS Multi-Attach is preferred but only works with Provisioned IOPS SSD volumes (io1/io2). All instances must be in the same Availability Zone (upto 16 instances)

## EBS Features

- Scalability
- Backup and Recovery
- Data Protection
- Data Encryption
- Data Durability and Data Availability
- Data Archiving

## EBS Volume Types

SSD-backed storage for transactional workloads, and HDD-backed storage for throughput intensive workloads.

1. Solid state drive (SSD)
   - Amazon EBS General Purpose SSD volumes
   - Amazon EBS Provisioned IOPS SSD volumes
2. Hard disk drive (HDD)
3. Previous generation volumes

## Types of EC2 Volume

1. Root Volume → Automatically created when launching an EC2 instance. It contains the operating system and boot files
   - For Windows - 30 GB
   - For Linux - 8 GB
2. Data Volume → Optional additional storage that can be attached to an EC2 instance.

## 1. EBS Volume Attachment in Windows-Based Virtual Machine

EBS Volume and EC2 instace must be created at the same region or availability zone.

- By default, an EBS volume is attached to an EC2 instance as its root volume, which contains the operating system. The default storage size may be around 30 GB, depending on the AMI and launch configuration. A significant portion of this storage may already be occupied by the OS and its related files.
- If additional storage is required, you can create a new EBS volume and attach it to an existing EC2 instance.
- You can increase the size of an existing EBS volume whenever required. However, EBS volumes cannot be directly decreased in size.
- To use a smaller volume, you need to create a new volume and migrate the data.
- Once the new EBS volume is created, attach it to the appropriate EC2 instance.
- After attaching the volume, log in to the EC2 instance (Windows VM), open Disk Management, and initialize and configure the newly attached disk. You can then create a partition, format it, and assign a drive letter to start using it.

Important: Attaching an EBS volume through AWS Console does not automatically make it usable inside the operating system. You must initialize and configure it within the VM (for Windows) or format and mount it (for Linux).

## EBS Volume – Termination and Snapshot

When terminating an EC2 instance, its root volume is deleted by default. However, additional EBS volume that was created and attached separately will remain intact and move to the "Available" state. You can then attach that volume to another EC2 instance and reuse its data.

## Creating an EC2 Instance Using an Existing Snapshot

When creating a new EC2 instance, a root volume is attached by default. Under Configure storage, expand Advanced options to configure the storage settings and use an existing EBS snapshot.

You can select the snapshot that you want to use to create a new EBS volume for the EC2 instance.

The size of the newly created EBS volume must be equal to or greater than the snapshot's original volume size. Otherwise, the operation cannot be performed.

## 2. EBS Volume Attachment in Linux-Based Virtual Machine

- Reference for Linux Directory Structure: https://www.thegeekstuff.com/2010/09/linux-file-system-structure/

Since `nvme1n1` is your newly attached 4 GB EBS volume, you need to partition it optionally but format and mount it before you can use it in your Linux EC2 instance.

- Create a new mountpoint
- What is mountpoint?

- `ec2-user`
- `sudo su - root`
- List Blocks → `lsblk`
- `file -s /dev/nvme1n1/` → Not working
- `sudo blkid`

## Steps to format and mount EBS Volume

1. Create a filesystem (format the volume) → `sudo mkfs -t ext4 /dev/nvme1n1`
2. Create a mount directory → `sudo mkdir /data`
3. Mount the EBS volume → `sudo mount /dev/nvme1n1 /data` → Now the EBS volume is accessible through /data and now ready to use.
4. Verify the mount → `df -h`
5. Make the mount permanent (Optional)
   - By default, manually mounting a volume does not guarantee that it will be mounted again after a reboot.
   - First, get the UUID → `sudo blkid /dev/nvme1n1`
   - Then edit /etc/fstab → `sudo nano /etc/fstab`
   - Add an entry using the UUID returned by the previous command → `UUID=your-volume-uuid /data ext4 defaults,nofail 0 2`
   - Save the file and test it → `sudo mount -a` → If there are no errors, the configuration is valid.

One thing to remember: Formatting creates a filesystem, whereas mounting makes that filesystem accessible through a directory. Both are required before you can use a newly attached EBS volume.

## To Extend the Volume

- `sudo resize2fs /dev/nvme1n1`

## To Create an Image | EC2 Instance and EBS Volume Backup

- It will backup a EC2 instance along with an attached EBS volume. You can add or ignore EBS Volume.
- Now if you create a new instance, you choose My AMIs.
- Whatever the softwares are installed before backup and this will be available again when you attach it with newly created instance but you will need to start your apache server and run it.

## When EBS is useful

- You're upgrading or replacing your EC2 instance.
- You want to move data across environments (e.g., staging to production)
- You need to troubleshoot or recover data.
  - In case your current EC2 instance is stopped or terminated, then independently can be taken EBS volume and attach it to new instance to recover the data.

## Related Services

- Amazon EBS works with the following services
  - Amazon Elastic Compute Cloud (EC2)
  - Amazon Key Management Service (KMS)
  - Amazon Data Lifecycle Manager (DLM)
  - Recycle Bin

## Questions

- What is an EBS volume?
- In AWS, what does "volume" mean in the context of EBS? It refers to a virtual hard disk.
- What are the different types of EBS volumes?
- Why doesn't EBS support shared access? What alternatives are available for shared storage?
- Can we create and attach multiple volumes to a single EC2 instance? Is this useful in real-world scenarios?
- Can multiple EC2 instances share the same EBS volume?
- When an EC2 instance is terminated, is its associated EBS volume also deleted?
- What is an AWS snapshot?
- What does "point-in-time backup" mean?
- What is an incremental-backup in EBS?
- What is IOPS in the context of AWS storage?
- Why would you choose EBS over S3 for certain use cases?
- Why would you choose EBS over EFS for certain use cases?
  1. Use Amazon EFS if you want a simple, scalable, shared file system across multiple EC2s.
  2. Use EBS Multi-Attach only if your app is designed to handle concurrent block-level access and you need low-latency block storage.
- What is throughput, and how much data can be transferred at a given Mbps rate?
- What is latency? how quickly it transfers the data
- Yes, you can create a new EBS volume from a snapshot, and it can be in a different Availability Zone than the original.

- Typically, EBS volumes must be created in the same Availability Zone as the EC2 instance they’re attached to.
  If you need the volume in a different zone, first create a snapshot of the existing volume. Then, use that snapshot to launch a new volume in your desired zone and attach it to an EC2 instance located in that zone.
