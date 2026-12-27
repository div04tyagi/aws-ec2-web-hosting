
# AWS EC2 Web Hosting with S3, IAM, CloudWatch & SNS

## Project Overview

Built and deployed a static website on Amazon EC2 using Apache HTTP Server and Amazon Linux 2023.

The project uses Amazon S3 to store website assets, an IAM role to provide secure access from EC2 to S3, and EC2 User Data to automate server configuration and website deployment.

Amazon CloudWatch monitors EC2 CPU utilization, while Amazon SNS delivers email notifications when the configured CPU alarm is triggered.

## AWS Services & Technologies

| Service / Technology | Implementation |
|---|---|
| Amazon EC2 | Hosted the static website |
| Amazon S3 | Stored website image assets |
| AWS IAM | Provided role-based S3 access to EC2 |
| EC2 User Data | Automated Apache installation and website deployment |
| Amazon CloudWatch | Monitored CPU utilization and triggered alarms |
| Amazon SNS | Delivered CPU alarm notifications through email |
| Apache HTTP Server | Served website content |
| Amazon Linux 2023 | EC2 operating system |
| Bash, HTML, CSS, AWS CLI | Automation and website technologies |

## Implementation

1. Created an S3 bucket and uploaded the website image.
2. Configured an IAM role with restricted `s3:GetObject` permission.
3. Created an EC2 User Data script to install Apache and deploy the website.
4. Launched an EC2 instance and attached the IAM role.
5. Verified website accessibility through the EC2 public IP.
6. Configured a CloudWatch CPU utilization alarm.
7. Created an SNS topic and confirmed an email subscription.
8. Integrated CloudWatch with SNS and tested notifications by generating CPU load.

## Monitoring & Alerting

Configured a CloudWatch alarm with the following conditions:

- **Metric:** `CPUUtilization`
- **Statistic:** Average
- **Period:** 5 minutes
- **Threshold:** Greater than 70%
- **Evaluation:** 2 out of 2 datapoints

The alarm publishes notifications to an SNS topic when it enters the ALARM state. Email delivery was successfully tested using CPU load generation.

## Project Files

- [`user-data.sh`](scripts/user-data.sh): EC2 initialization and website deployment script.
- [Architecture Diagram](documentation/architecture-image.png): AWS infrastructure architecture.
- [Screenshots](screenshots/): AWS configuration and implementation evidence.

## Key Learnings

- Provisioning and configuring EC2 instances.
- Hosting websites using Apache on Amazon Linux.
- Using IAM roles for secure AWS service access.
- Automating server configuration through EC2 User Data.
- Configuring CloudWatch metrics and alarms.
- Integrating SNS for automated email notifications.
- Troubleshooting AWS infrastructure and validating deployments.

## Resource Cleanup

Review and delete project resources when they are no longer required to avoid unnecessary AWS charges.

## Project Status

**Core implementation and functional testing completed.**
