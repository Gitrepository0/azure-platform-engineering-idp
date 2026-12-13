# Azure Platform Engineering & Self-Service IDP

[![Terraform](https://img.shields.io/badge/Terraform-%3E%3D1.8-623CE4?style=for-the-badge&logo=terraform&logoColor=white)](https://www.terraform.io/)
[![Azure](https://img.shields.io/badge/Microsoft_Azure-Platform_Engineering-0078D4?style=for-the-badge&logo=microsoftazure&logoColor=white)](https://azure.microsoft.com/)
[![Azure Policy](https://img.shields.io/badge/Governance-Azure_Policy-10B981?style=for-the-badge)](https://learn.microsoft.com/azure/governance/policy/)

An **Internal Developer Platform (IDP)** blueprint enabling self-service Azure infrastructure provisioning, automated subscription/resource-group vending, standardized Terraform module catalogs, and Azure Policy guardrails.

---

## Architecture Overview

```mermaid
flowchart LR
    DEV["Developer / App Team"] -->|Self-Service Request| PORTAL["IDP Portal / GitHub Dispatch"]
    PORTAL -->|Triggers| GHA["GitHub Actions Provisioner"]
    GHA -->|Validates| POLICY["Azure Policy & OPA Guardrails"]
    POLICY -->|Approved| TF["Terraform Module Catalog"]
    TF -->|Vends| SUB["Azure Subscription & RG"]
    TF -->|Deploys| WORKLOAD["AKS / App Service / Key Vault"]
    WORKLOAD -->|TTL / Decommission| CLEANUP["Automated Deprovisioning"]
```

## Repository Structure

```text
azure-platform-engineering-idp/
├── modules/
│   └── subscription-vending/
│       └── main.tf
├── policies/
│   └── require-mandatory-tags.json
├── workflows/
│   └── self-service-provision.yml
├── .gitignore
└── README.md
```

## Key Capabilities
- **Self-Service Provisioning:** Standardized GitHub Actions workflow dispatch for dev/uat/prod environments.
- **Subscription & RG Vending:** Automated RBAC, budget alerts, and diagnostic settings at creation time.
- **Policy-as-Code Guardrails:** Enforces mandatory FinOps tags (`cost-center`, `owner`, `environment`) and allowed regions.
- **Automated Decommissioning:** Ephemeral environments include TTL metadata for scheduled teardown.

## Quick Start
```bash
cd modules/subscription-vending
terraform init
terraform plan -var="environment=dev" -var="cost_center=CC-1042"
```
