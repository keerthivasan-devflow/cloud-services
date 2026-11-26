## Public / Private Key

- To generate a public / private key pair → use PuttyGen Software Application.
- "Please generate some randomness by moving the mouse over the blank area".
- It's like lock-key mechanism where public key is a lock and private key is an actual key to unlock.

## Human → Machine | Machine → Machine Connectivity

- Public IP Address → Username → Password (Human to Machine Connectivity)
- Slave IP Address → Username → Password (Machine to Machine Connectivity)

Master machine
ssh-keygen
cp filename1 filename2
cd dir/
chmod 400 \*
rm -rf filename1 filename2 ...
mkdir dirname1 dirname2 ...
touch filename1 filename2 ...
vi filename.txt

Slave machine
mkdir ytslave
cd ytslave/
pwd - get the path and save it for

## Timeline

00.00.00 - Create and Launch EC2 Instance → Master-Slave VMs
00.12.00 - Public / Private Key Explanation
00.54.00 - EC2 Instance Jenkins Slave - Amazon Linux
00.56.00 - Scripted vs Declarative Pipeline Introduction
