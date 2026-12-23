# AWS VPC with a public web server

My first AWS networking project. I built a custom VPC in the AWS Console and hosted a web page on an EC2 instance inside it.

![VPC resource map](screenshots/2-vpc-resource-map.png)

## Architecture

```mermaid
flowchart TD
    U[Visitor's browser] -->|HTTP request| IGW[Internet gateway<br/>mohan-igw]
    subgraph VPC["mohan-vpc (10.0.0.0/16), London eu-west-2"]
        IGW --> RT[Route table<br/>mohan-public-rt]
        subgraph SUB["mohan-public-subnet (10.0.1.0/24), eu-west-2a"]
            SG[Security group<br/>mohan-web-sg, port 80 only] --> EC2[EC2 web server<br/>mohan-web-server]
        end
        RT --> SG
    end
```

## What I built

| Resource | Name | Settings |
|---|---|---|
| VPC | mohan-vpc | 10.0.0.0/16 |
| Subnet | mohan-public-subnet | 10.0.1.0/24, eu-west-2a |
| Internet gateway | mohan-igw | Attached to mohan-vpc |
| Route table | mohan-public-rt | 0.0.0.0/0 to the internet gateway |
| Security group | mohan-web-sg | Inbound HTTP (port 80) only |
| EC2 instance | mohan-web-server | t3.micro, Amazon Linux 2023 |

## Steps

1. Created the VPC and a public subnet inside it.
2. Created an internet gateway and attached it to the VPC.
3. Created a route table, added a route from `0.0.0.0/0` to the internet gateway, and associated it with the subnet.
4. Created a security group that allows inbound HTTP on port 80. I did not open SSH.
5. Launched the EC2 instance with a public IP. The [user data script](user-data.sh) installs Apache and creates the web page on first boot.
6. Opened the public IP in a browser to test the page.
7. Terminated the instance after testing so it would not keep using credits.

## Screenshots

**Web page opened in the browser**

![Web page](screenshots/1-web-page.png)

**Routes in the public route table**

![Route table](screenshots/3-route-table.png)

**Security group inbound rule**

![Security group](screenshots/4-security-group.png)

**EC2 instance running**

![EC2 instance](screenshots/5-ec2-instance.png)

Resource IDs and the public IP are covered in the screenshots.

## What I learned

- A subnet is public when its route table sends internet traffic to an internet gateway.
- A security group controls which traffic can reach an instance.
- User data can set up a server automatically when it first starts.

## Limits

This is a learning project. The page uses HTTP, not HTTPS, and there is one server in one Availability Zone. The server is no longer running.
