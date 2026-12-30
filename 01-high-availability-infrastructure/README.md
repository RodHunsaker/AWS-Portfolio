
# Project 01 — High Availability Infrastructure on AWS

## Project Overview

This project demonstrates the design, deployment, testing, and
operational management of a highly available AWS infrastructure
environment using Terraform and Infrastructure as Code (IaC).

The architecture distributes application workloads across two
Availability Zones, provides automated scaling, isolates compute
resources within private subnets, and incorporates security and
cost-management practices.

**Author:** Rod Hunsaker

**Project Status:** Infrastructure built, tested, validated, and
decommissioned.

**Completion Date:** December 28, 2026

## Project Objectives

- Design a highly available, multi-AZ AWS environment.
- Provision infrastructure using modular Terraform.
- Separate public-facing services from private compute resources.
- Implement Application Load Balancing and dynamic EC2 Auto Scaling.
- Apply least-privilege IAM and layered network security.
- Establish secure remote Terraform state management.
- Validate deployment, scaling, configuration consistency,
  and resource cleanup.

## Architecture
![AWS High Availability Architecture](./docs/images/01_AWS_HA_Architecture.png)

```mermaid
flowchart TD
    Internet[Internet Clients]
    ALB[Application Load Balancer]
    IGW[Internet Gateway]

    subgraph VPC["VPC — 10.0.0.0/16"]
        ALB
        IGW

        subgraph AZ1["us-west-2a"]
            subgraph PUB1["Public Subnet — 10.0.1.0/24"]
                NAT1[NAT Gateway 1]
            end
            subgraph PRIV1["Private Subnet — 10.0.11.0/24"]
                EC1[EC2 Instance]
            end
        end

        subgraph AZ2["us-west-2b"]
            subgraph PUB2["Public Subnet — 10.0.2.0/24"]
                NAT2[NAT Gateway 2]
            end
            subgraph PRIV2["Private Subnet — 10.0.12.0/24"]
                EC2[EC2 Instance]
            end
        end
    end

    Internet --> ALB
    ALB --> EC1
    ALB --> EC2
    EC1 -. Outbound access .-> NAT1
    EC2 -. Outbound access .-> NAT2
    NAT1 --> IGW
    NAT2 --> IGW
    IGW --> Internet

    ASG["EC2 Auto Scaling Group — Min 2 / Max 4"]
    ASG -. Manages .-> EC1
    ASG -. Manages .-> EC2
```

The Application Load Balancer spans both public subnets.
EC2 instances are deployed into private subnets without
public IP addresses.

Each private subnet routes outbound internet traffic through
a dedicated NAT Gateway in the same Availability Zone.

## Technologies

| Technology | Purpose |
|---|---|
| Amazon VPC | Network isolation and segmentation |
| Amazon EC2 | Application compute |
| Application Load Balancer | Traffic distribution and health checks |
| EC2 Auto Scaling | Automated capacity management |
| NAT Gateway | Outbound internet access |
| Amazon S3 | Remote Terraform state |
| AWS IAM | Identity and access management |
| AWS Systems Manager | Administrative instance access and AMI discovery |
| Amazon CloudWatch | Scaling metrics and alarms |
| Terraform | Infrastructure as Code |
| Apache HTTP Server | Demonstration web application |
| PowerShell and Bash | Automation and configuration |
| Git and GitHub | Version control |

## Network Configuration

| Component | Configuration |
|---|---|
| Region | us-west-2 (Oregon) |
| VPC | 10.0.0.0/16 |
| Public subnet 1 | 10.0.1.0/24 — us-west-2a |
| Public subnet 2 | 10.0.2.0/24 — us-west-2b |
| Private subnet 1 | 10.0.11.0/24 — us-west-2a |
| Private subnet 2 | 10.0.12.0/24 — us-west-2b |
| NAT Gateways | 2 |
| Elastic IP addresses | 2 |
| Route tables | 3 custom route tables |
| Internet Gateway | 1 |

## Compute Configuration

| Component | Configuration |
|---|---|
| Operating system | Amazon Linux 2023 |
| Instance type | t3.micro |
| CPU credit mode | Standard |
| EBS root volume | 8 GiB gp3 |
| EBS encryption | Enabled |
| Public IP addresses | Disabled |
| Instance metadata | IMDSv2 required |
| Application | Apache HTTP Server |
| Administrative access | AWS Systems Manager |

The launch template dynamically retrieves the Amazon Linux 2023
AMI through an AWS Systems Manager public parameter.

A Bash user-data script installs and starts Apache, generates
a demonstration web page, and creates a dedicated health
check endpoint.

The application displays the serving instance hostname,
Availability Zone, project name, and deployment version.

## High Availability and Auto Scaling

| Setting | Value |
|---|---|
| Minimum capacity | 2 instances |
| Initial desired capacity | 2 instances |
| Maximum capacity | 4 instances |
| Scaling policy | Target tracking |
| Scaling metric | ALBRequestCountPerTarget |
| Target value | 60 |
| Instance warmup | 300 seconds |
| Health check grace period | 300 seconds |
| Health check type | ELB |
| Scale-in | Enabled |

Terraform is configured to ignore subsequent changes to
the Auto Scaling Group's desired capacity, allowing the
scaling policy to manage capacity independently without
Terraform resetting it during routine operations.

## Application Load Balancer

| Setting | Value |
|---|---|
| Load balancer type | Application |
| Scheme | Internet-facing |
| IP address type | IPv4 |
| Listener | HTTP — port 80 |
| Target type | EC2 instance |
| Health check path | /health |
| Expected response | HTTP 200 |
| Health check interval | 30 seconds |
| Health check timeout | 5 seconds |
| Healthy threshold | 2 |
| Unhealthy threshold | 2 |
| Deregistration delay | 30 seconds |

## Security Implementation

Security controls include:

- Private EC2 instances without public IP addresses.
- No inbound SSH security group rules.
- Administrative access through AWS Systems Manager.
- Public HTTP access restricted to the Application Load Balancer.
- EC2 inbound HTTP restricted to the ALB security group.
- ALB outbound HTTP restricted to the EC2 security group.
- EC2 outbound traffic restricted to HTTPS by its configured
  security group rule.
- Encrypted EBS root volumes.
- IMDSv2 session tokens required for instance metadata access.
- Dedicated EC2 IAM role and instance profile.
- Resource-scoped and tag-based deployment permissions.
- Multi-factor authentication and temporary AWS credentials
  for the engineering identity.
- Encrypted remote Terraform state and state locking.
- Git exclusion rules for credentials, state files, and
  account-specific IAM policies.

### Deployment IAM Policies

Eleven sanitized IAM policy templates are included in the
`iam-policy-templates/` directory.

The templates preserve the original permission structure
while replacing account-specific identifiers with placeholders.

These placeholders must be populated with appropriate values
before deployment. Some permissions depend on resource identifiers
that become available during staged provisioning.

The original working policies are retained privately and are
not included in the repository.

### Security Scope

This project is an educational sandbox rather than a
production-ready application environment.

The public listener uses HTTP for demonstration purposes.
A production implementation should incorporate HTTPS, appropriate
certificate management, additional monitoring, and security
controls based on workload requirements.

## Terraform Repository Structure

```text
01-high-availability-infrastructure/
├── README.md
├── .gitattributes
├── .terraform.lock.hcl
├── backend.tf
├── main.tf
├── moved.tf
├── outputs.tf
├── variables.tf
├── docs/
│   └── images/
│       └── 5 architecture and validation images
├── iam-policy-templates/
│   └── 11 sanitized IAM policy templates
└── modules/
    ├── network/
    │   ├── main.tf
    │   ├── outputs.tf
    │   └── variables.tf
    └── compute/
        ├── autoscaling.tf
        ├── compute.tf
        ├── iam.tf
        ├── loadbalancer.tf
        ├── security.tf
        ├── user-data.sh
        └── variables.tf
```

The network module manages the VPC, subnets, gateways,
route tables, and routing associations.

The compute module manages security groups, IAM roles,
launch templates, load balancing, and Auto Scaling.

The root configuration connects the modules through
defined inputs and outputs.

## Remote State Management

Terraform uses an Amazon S3 backend with:

- Server-side encryption.
- S3 bucket versioning.
- State locking using an S3 lock file.
- A dedicated project state object.
- Partial backend configuration.

The account-specific state bucket name is supplied during
initialization rather than hardcoded into source control.

Terraform state files, saved execution plans, and local
backend working files are excluded from Git.

## Deployment Requirements

- Terraform 1.10 or newer.
- HashiCorp AWS provider compatible with version 6.x.
- AWS CLI v2.
- An authorized AWS account and configured AWS CLI profile.
- An existing, appropriately secured Terraform state bucket.
- Deployment permissions appropriate for the target account.
- Populated IAM policy templates and staged permission setup.

### Default Variables

| Variable | Default |
|---|---|
| aws_region | us-west-2 |
| aws_profile | portfolio |
| name_prefix | portfolio-ha |
| project_tag | AWS-Portfolio |
| environment | Sandbox |

Deployment into another account or region requires reviewing
the backend configuration, Availability Zones, IAM policies,
and resource identifiers.

A staged deployment and teardown runbook will document the
complete provisioning sequence.

## Testing and Validation

The following activities were successfully performed during
project development.

| Validation activity | Result |
|---|---|
| Terraform configuration validation | Passed |
| Infrastructure deployment | Passed |
| Application accessibility through ALB | Passed |
| Private EC2 connectivity through Systems Manager | Passed |
| Application target health | Passed |
| Multi-AZ application deployment | Passed |
| Auto Scaling under load | Passed |
| Scaling from 2 to 4 instances | Passed |
| Scale-in to baseline capacity | Passed |
| Infrastructure destruction and redeployment | Passed |
| Post-deployment configuration consistency | Passed |
| Final workload resource cleanup | Passed |
| Final Terraform state resource count | 0 |

### Deployment and Validation Evidence

#### Terraform Infrastructure Deployment

![Terraform Infrastructure Deployment](./docs/images/02_AWS_Terraform_Deployment.png)

#### Auto Scaling Validation

![Auto Scaling Validation](./docs/images/03_AWS_Auto_Scaling_Validation.png)

#### Final Infrastructure Validation

![Final Infrastructure Validation](./docs/images/04_AWS_Final_Validation.png)

#### Working Application

![Working Application](./docs/images/05_AWS_Working_Application.png)

### Future Resilience Testing

Auto Scaling and multi-Availability Zone deployment were
validated. Controlled instance failure under load has not
yet been tested.

Future testing will measure application availability,
instance replacement, and recovery time during a
simulated EC2 instance failure.

Configuration consistency was evaluated against the declared
Terraform configuration and its lifecycle settings.

These tests demonstrate the behavior observed in the sandbox
environment and do not constitute a production availability
or performance guarantee.

## Troubleshooting and Engineering Decisions

Project development included troubleshooting and resolving
issues involving:

- IAM authorization and resource-scoped permissions.
- Infrastructure provisioning dependencies.
- Network connectivity and routing.
- EC2 instance initialization and application health checks.
- Auto Scaling behavior.
- Terraform state management and module refactoring.
- Elastic IP recovery during infrastructure teardown.
- Linux and Windows line-ending compatibility.

The project also includes Terraform `moved` blocks to retain
resource address mappings introduced during module refactoring.

## Cost Management and Resource Cleanup

Cost governance included AWS budget monitoring, controlled
instance capacity, and destruction of infrastructure when
testing was completed.

The two NAT Gateways, public IPv4 addresses, load balancer,
and EC2 resources were treated as ongoing cost considerations.

Following final teardown, AWS CLI queries verified that the
project VPC, NAT Gateways, Elastic IP addresses, Application
Load Balancer, Auto Scaling Group, and non-terminated EC2
instances were no longer present.

The remote Terraform state backend was intentionally retained.

No continuously running application endpoint is maintained.

## Lessons Learned

- High availability requires coordinated networking,
  compute, and application health management.
- Least-privilege permissions require understanding AWS
  service dependencies and resource authorization.
- Modular Terraform improves organization and reusability.
- Automated provisioning must be accompanied by validation.
- Dynamic scaling behavior must be considered in state management.
- Infrastructure cleanup is an essential operational responsibility.
- Public source code requires careful security review and
  separation of account-specific configuration.

## Author

**Rod Hunsaker**

AWS Certified Cloud Practitioner

AWS Certified Solutions Architect – Associate

This project is part of an ongoing AWS Cloud Engineering
Portfolio focused on practical infrastructure engineering,
automation, security, and cloud operations.