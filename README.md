# DevSecOps Pipeline Framework

[![Azure DevOps](https://img.shields.io/badge/Azure_DevOps-Reusable_Templates-0078D7?style=for-the-badge&logo=azuredevops&logoColor=white)](https://dev.azure.com/)
[![tfsec](https://img.shields.io/badge/tfsec-SAST-00D2FF?style=for-the-badge)](https://github.com/aquasecurity/tfsec)
[![Checkov](https://img.shields.io/badge/Checkov-Policy_as_Code-7C3AED?style=for-the-badge)](https://www.checkov.io/)
[![Infracost](https://img.shields.io/badge/Infracost-FinOps_Gate-10B981?style=for-the-badge)](https://www.infracost.io/)

Reusable **Azure DevOps YAML templates** for multi-environment Terraform delivery featuring static security scanning (`tfsec` & `Checkov`), FinOps cost estimation, manual governance approval, `main`-branch deployment gating, and scheduled drift detection.

## Pipeline Flow

```mermaid
flowchart LR
    PUSH["Git Push (main / develop / feature/*)"] --> S1["Stage 1: Validate and Scan (fmt, tfsec, Checkov)"]
    S1 --> S2["Stage 2: Plan and Cost (Infracost + tfplan)"]
    S2 --> S3["Stage 3: Manual Validation (Approval Gate)"]
    S3 -->|main branch only| S4["Stage 4: Terraform Apply (AzureCLI Service Connection)"]
    CRON["Scheduled Trigger"] --> DRIFT["Drift Detection (plan -detailed-exitcode)"]
```

## Repository Structure

```text
devsecops-pipeline-framework/
├── templates/
│   ├── validate/
│   │   └── terraform-validate.yml
│   ├── security-scan/
│   │   └── iac-security-scan.yml
│   ├── cost-estimation/
│   │   └── infracost-estimate.yml
│   ├── apply/
│   │   └── terraform-apply.yml
│   └── drift-detection/
│       └── terraform-drift.yml
├── scripts/
│   └── run-iac-checks.ps1
├── azure-pipelines.yml
├── .gitignore
├── LICENSE
└── README.md
```

## Quick Start

```powershell
# Run local pre-commit validation (fmt, tfsec, Checkov)
.\scripts\run-iac-checks.ps1 -TargetDir "..\azure-cloud-foundation"
```

Reference any template from your target workload repo's `azure-pipelines.yml`:

```yaml
resources:
  repositories:
    - repository: pipeline-templates
      type: github
      name: HAPPY-BANSAL/devsecops-pipeline-framework
```
