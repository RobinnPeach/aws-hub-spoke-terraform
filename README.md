\# AWS Hub-and-Spoke Network with Transit Gateway (Terraform)



A hub-and-spoke network on AWS, built entirely with Terraform. Three VPCs are joined through a Transit Gateway, and Reachability Analyzer proves that the two spokes can reach each other through the hub.



\## Architecture



\- \*\*Hub VPC\*\* (10.0.0.0/16): one public subnet, one private subnet, and an internet gateway

\- \*\*Spoke 1 VPC\*\* (10.1.0.0/16): one private subnet

\- \*\*Spoke 2 VPC\*\* (10.2.0.0/16): one private subnet

\- \*\*Transit Gateway\*\*: all three VPCs attach to it, so every VPC connects once instead of peering with every other

\- \*\*Route tables\*\*: each VPC sends traffic for the other ranges to the Transit Gateway

\- \*\*Security groups\*\*: allow traffic from the internal 10.0.0.0/8 range to the test interfaces



The VPC ranges do not overlap, which the Transit Gateway needs in order to route between them.



\## Files



| File | Purpose |

| --- | --- |

| providers.tf | Terraform and AWS provider settings |

| vpc.tf | VPCs, subnets, and the internet gateway |

| transit-gateway.tf | Transit Gateway and VPC attachments |

| routes.tf | Route tables and subnet associations |

| test.tf | Security groups and test network interfaces |



\## How to run it



1\. Configure AWS credentials for your account

2\. Run `terraform init`

3\. Run `terraform plan` to see what will be created

4\. Run `terraform apply`

5\. Run `terraform destroy` when you are done



\## Cost warning



The Transit Gateway charges per attachment per hour, about $0.05 each in us-east-1, plus a per-GB data processing fee. Destroy the stack when you finish testing.



\## Testing



I used VPC Reachability Analyzer to check the path from a test network interface in Spoke 1 to one in Spoke 2. It returns Reachable, through the Transit Gateway.



\## What I ran into



\- \*\*CLI region set to a bad value.\*\* The AWS CLI couldn't connect because the region was set to a made-up name. Fixed by setting it to us-east-1.

\- \*\*Terraform could not find credentials.\*\* The CLI used a console login session that Terraform didn't read. Fixed by exporting the session as environment variables.

\- \*\*Reachability Analyzer said not reachable.\*\* The destination interface's security group had no rule allowing the traffic. Fixed by adding an ingress rule for the internal range.



\## What I would add next



\- A central inspection firewall in the hub

\- Automated isolation tests between spokes

\- A site-to-site VPN to a local lab, making it a hybrid network

\- Reusable Terraform modules



\## Screenshots



Add your screenshots here: the Reachable result, the VPC list, and the Transit Gateway attachments.

