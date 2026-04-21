# Threat Model

## Overview

This document identifies potential threats and mitigation strategies.

---

## Threats & Mitigations

### 1. Public Database Exposure
- Risk: Unauthorized access to data
- Mitigation: RDS in private subnet

---

### 2. Credential Leakage
- Risk: Hardcoded secrets in code
- Mitigation: Secrets Manager

---

### 3. Unauthorized Access to EC2
- Risk: Direct internet access
- Mitigation: No public IP, ALB-only access

---

### 4. Open Network Access
- Risk: Wide-open ports
- Mitigation: Strict security group rules

---

### 5. Insider Misuse
- Risk: Excessive IAM permissions
- Mitigation: Least privilege roles

---

### 6. Lack of Visibility
- Risk: Undetected attacks
- Mitigation: CloudWatch + CloudTrail logging

---

## Residual Risks

- Misconfigured IAM policies
- Delayed detection without alerting

---

## Future Enhancements

- WAF for application-level protection
- Intrusion detection systems
- Automated compliance checks
