
# AWS EC2 Web Hosting with S3, IAM, CloudWatch & SNS

## 📌 Project Overview

This project demonstrates how to deploy and host a static website on an Amazon EC2 instance using Apache HTTP Server.

The project integrates Amazon S3 for object storage, IAM roles for secure AWS service access, EC2 User Data for automated server configuration, CloudWatch for infrastructure monitoring, and SNS for email-based alerts.

The objective is to gain practical hands-on experience with AWS compute, storage, identity and access management, automation, monitoring, and alerting.

## 🛠️ AWS Services & Technologies

| Service / Technology | Purpose |
|---|---|
| Amazon EC2 | Hosts the website |
| Amazon S3 | Stores website image assets |
| AWS IAM | Provides secure access from EC2 to S3 using IAM roles |
| EC2 User Data | Automates server configuration and Apache installation |
| Amazon CloudWatch | Monitors EC2 CPU utilization and generates alarms |
| Amazon SNS | Sends email notifications when CloudWatch alarms are triggered |
| Apache HTTP Server | Serves the static website |
| Amazon Linux | Operating system for the EC2 instance |
| HTML & CSS | Website development |

## 🏗️ Architecture

**Architecture diagram:** To be added after implementation.

## ⚙️ Implementation Steps

1. Create an S3 bucket and upload website image assets.
2. Create an IAM role with appropriate S3 read permissions.
3. Prepare an EC2 User Data script to install Apache and configure the website.
4. Launch and configure an EC2 instance.
5. Deploy and test the website.
6. Configure CloudWatch CPU utilization monitoring.
7. Create an SNS topic and configure email notifications.
8. Connect the CloudWatch alarm to the SNS topic.
9. Generate CPU load and test alert notifications.

## 📊 Monitoring & Alerting

- Monitor EC2 CPU utilization using Amazon CloudWatch.
- Configure a CPU utilization threshold alarm.
- Integrate CloudWatch alarms with an SNS topic.
- Receive email notifications when the configured alarm condition is met.

## 📸 Screenshots

Screenshots of AWS configurations, successful website deployment, CloudWatch alarms, and SNS notifications will be added during implementation.

## 📚 Key Learnings

- EC2 instance provisioning and Linux server administration.
- S3 object storage and IAM-based access control.
- Automated server configuration using EC2 User Data.
- CloudWatch metrics and alarm configuration.
- SNS email notification integration.
- AWS infrastructure troubleshooting.

## 🧹 Resource Cleanup

All AWS resources will be reviewed and cleaned up after project validation to avoid unnecessary ongoing costs.

## 🚧 Project Status

**In Progress**
