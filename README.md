# 🏗️ B18 Test Infra | Azure Infrastructure with Terraform 🚀

![Terraform](https://img.shields.io/badge/Terraform-1.0+-623CE4?style=flat&logo=terraform&logoColor=white)
![Azure](https://img.shields.io/badge/Microsoft%20Azure-0089D6?style=flat&logo=microsoft-azure&logoColor=white)
![IaC](https://img.shields.io/badge/IaC-Infrastructure_as_Code-brightgreen?style=flat)

Welcome to the **B18 Test Infra** repository! 🌟 This project provides modular **Infrastructure as Code (IaC)** using **Terraform** to provision and manage enterprise cloud infrastructure on **Microsoft Azure** ☁️ across isolated environments (`preprod`, `prod`).

---

## 📌 Overview

- 🧩 **Modular Architecture**: Reusable infrastructure modules for Azure Resource Groups & Storage Accounts.
- 🌍 **Multi-Environment Support**: Clean segregation between `preprod` and `prod` environments.
- ⚡ **Dynamic Resource Provisioning**: Uses Terraform `for_each` maps for flexible resource management.

---

## 📁 Repository Structure

```text
b18-test-infra/
├── 📂 envirnoments/                     # 🌐 Environment-specific configurations
│   ├── 🛠️ preprod/                      # 🧪 Pre-production environment setup
│   │   ├── 📄 main.tf                   # ⚙️ Pre-prod module calls
│   │   ├── 📄 provider.tf               # 🔌 Azure provider configuration
│   │   └── 📄 terraform.tfvars          # 📝 Pre-prod variable values
│   └── 🏭 prod/                         # 🚀 Production environment setup (staging/stub)
│       ├── 📄 main.tf                   # ⚙️ Prod module calls
│       ├── 📄 provider.tf               # 🔌 Azure provider configuration
│       ├── 📄 terraform.tfvars          # 📝 Prod variable values
│       └── 📄 variable.tf               # 📋 Prod variable definitions
└── 📂 modules/                          # 🧩 Reusable Terraform modules
    ├── 📦 azurerm_resource_group/       # 🏢 Azure Resource Group module
    │   ├── 📄 main.tf                   # 🧱 Resource definitions
    │   └── 📄 variable.tf               # 📋 Input variables
    └── 📦 azurerm_storage_account/      # 💾 Azure Storage Account module
        ├── 📄 main.tf                   # 🧱 Resource definitions
        ├── 📄 terraform.tfvars          # 📝 Module default vars
        └── 📄 variable.tf               # 📋 Input variables
```

---

## 📦 Reusable Terraform Modules

| Module Name 📦 | Description 📝 | Resources Managed 🧱 |
| :--- | :--- | :--- |
| `azurerm_resource_group` | 🏢 Dynamically provisions Azure Resource Groups using `for_each` maps. | `azurerm_resource_group` |
| `azurerm_storage_account` | 💾 Provision Azure Storage Accounts with customizable tier, replication, and resource group linkage. | `azurerm_storage_account` |

---

## 🛠️ Prerequisites & Setup

Before deploying infrastructure, ensure you have the following tools installed and configured:

- 🧰 **Terraform CLI** (`v1.0+`): [Download Terraform](https://developer.hashicorp.com/terraform/downloads) ⚙️
- 💻 **Azure CLI**: [Download Azure CLI](https://learn.microsoft.com/en-us/cli/azure/install-azure-cli) 🔑
- ☁️ **Azure Subscription**: Active subscription with permissions (`Contributor` or `Owner`) 💳

---

## 🚀 Deployment & Usage Workflow

Follow these steps to deploy infrastructure to an environment:

### 🔑 1. Authenticate to Azure
Log in to your Azure CLI account:
```bash
az login
```
Set your active subscription ID:
```bash
az account set --subscription "<YOUR_SUBSCRIPTION_ID>"
```

---

### 📂 2. Navigate to Desired Environment
Move to the environment directory you wish to deploy (e.g. `preprod`):
```bash
cd envirnoments/preprod
```

---

### ⚙️ 3. Initialize Terraform
Download provider plugins and initialize module backends:
```bash
terraform init
```

---

### 🔍 4. Generate & Inspect Plan
Preview the resources that Terraform will create, update, or delete:
```bash
terraform plan
```

---

### ✅ 5. Apply Infrastructure
Provision resources in Azure:
```bash
terraform apply
```
> 💡 *Type `yes` when prompted to confirm execution.*

---

### 🧹 6. Destroy Infrastructure (Cleanup)
To remove all provisioned resources from Azure when no longer needed:
```bash
terraform destroy
```

---

## 🔐 Best Practices & Security Guidelines

- 🔒 **Remote State Storage**: For team environments, use an Azure Blob Storage backend with state locking (`azurerm` backend) in `main.tf`.
- 🔑 **Secrets Management**: Never commit credentials or secrets into `terraform.tfvars`. Use environment variables or Azure Key Vault.
- 📐 **Format & Validate**: Always format code before committing:
  ```bash
  terraform fmt -recursive
  terraform validate
  ```