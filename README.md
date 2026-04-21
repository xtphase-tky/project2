# 🔐 Secure AWS Infrastructure with Terraform

## 📌 Overview

This project implements a production-style secure cloud infrastructure on AWS using Terraform.

It focuses on enforcing strong security principles such as:
- Network isolation
- Least privilege access
- Secret management
- Defense in depth

---

## ❗ Problem Statement

Typical cloud setups expose critical resources due to:
- Public databases
- Hardcoded credentials
- Overly permissive access

This creates major security risks.

---

## ✅ Solution

A secure architecture that:
- Restricts access at every layer
- Eliminates public exposure of sensitive systems
- Uses managed secret storage
- Monitors and audits activity

---

## 🏗️ Architecture

Internet → ALB → EC2 (Private) → RDS (Private)

Secrets Manager → Credentials  
CloudWatch + CloudTrail → Monitoring & Auditing  

> See `/docs/architecture.md` for detailed breakdown

---

## ⚙️ Tech Stack

- AWS (VPC, EC2, RDS, IAM, Secrets Manager)
- Terraform (Infrastructure as Code)
- CloudWatch + CloudTrail (Monitoring & Auditing)

---

## 🔐 Security Features

- Private subnets for compute and database
- No public access to EC2 or RDS
- IAM roles with least privilege
- Secrets stored in AWS Secrets Manager
- Security Groups controlling traffic flow
- Network ACLs for additional filtering
- Monitoring and logging enabled

---

## 🧱 Key Components

- VPC with segmented subnets
- Application Load Balancer (public entry point)
- EC2 instances (private)
- RDS (private, multi-AZ)
- Secrets Manager for credentials
- CloudWatch & CloudTrail for observability

---

## 🚀 Deployment

```bash
terraform init
terraform plan
terraform apply
