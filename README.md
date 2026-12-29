# Azure Public IP Terraform Module

<p align="center">
  <img src="https://img.shields.io/badge/Terraform-Infrastructure-7B42BC?logo=terraform&logoColor=white" />
  <img src="https://img.shields.io/badge/Cloud-Microsoft%20Azure-0078D4?logo=microsoftazure&logoColor=white" />
  <img src="https://img.shields.io/badge/Environment-DEV%20%7C%20UAT%20%7C%20PROD-success" />
</p>

## Overview

Reusable Terraform module to create and manage Azure Public IP addresses using dynamic configuration with `for_each`.

The module supports environment-based naming, Azure Resource Group data sources, configurable allocation methods, SKU, IP versions, availability zones, tags, lifecycle protection, and resource timeouts.

## Features

- Dynamic resource creation using `for_each`
- Environment-based naming convention
- Azure Resource Group lookup using Data Block
- Static and Dynamic allocation methods (SKU dependent)
- Standard SKU support
- IPv4 and IPv6 support
- Availability Zones
- DNS domain name label
- Configurable idle timeout
- Custom resource tags
- Lifecycle `prevent_destroy`
- Configurable resource timeouts
- Separate DEV, UAT and PROD environments

## Repository Structure

```text
Public-IP/
│
├── main.tf
├── data.tf
├── variable.tf
├── README.md
│
└── environments/
    ├── dev/
    │   ├── main.tf
    │   ├── variable.tf
    │   └── terraform.tfvars
    │
    ├── uat/
    │   ├── main.tf
    │   ├── variable.tf
    │   └── terraform.tfvars
    │
    └── prod/
        ├── main.tf
        ├── variable.tf
        └── terraform.tfvars
```

## Naming Convention

The module follows environment-based naming.

**Resource Group:**

```hcl
"${lower(var.environment)}-rg-${each.value.resource_group_name}"
```

**Public IP:**

```hcl
"${lower(var.environment)}-pip-${each.value.name}"
```

### Naming Examples

| Environment | Resource Group | Public IP |
|---|---|---|
| DEV | dev-rg-india | dev-pip-app1 |
| UAT | uat-rg-india | uat-pip-app1 |
| PROD | prod-rg-india | prod-pip-app1 |

## Prerequisites

- Terraform CLI
- Azure CLI
- Active Azure Subscription
- AzureRM Provider
- Existing Azure Resource Group
- Appropriate Azure permissions

## Module Usage

```hcl
module "public_ip" {
  source = "../../"

  environment = var.environment
  public_ips  = var.public_ips
}
```

## Configuration Example

```hcl
environment = "dev"

public_ips = {
  app1 = {
    name                = "app1"
    resource_group_name = "india"

    allocation_method = "Static"
    sku               = "Standard"

    ip_version = "IPv4"

    zones = ["1", "2", "3"]

    domain_name_label = "dev-app1-public"

    tags = {
      Environment = "DEV"
      Project     = "Azure-Terraform"
      Owner       = "CTO-Dev-Team"
    }
  }
}
```

## Data Source

The module uses the Azure Resource Group data source to retrieve existing Resource Group information.

```hcl
data "azurerm_resource_group" "rg" {
  for_each = var.public_ips

  name = "${lower(var.environment)}-rg-${each.value.resource_group_name}"
}
```

The Public IP resource uses the Resource Group name and location retrieved from Azure.

## Outputs

| Output | Description |
|---|---|
| public_ip_ids | Public IP resource IDs |
| public_ip_addresses | Allocated Public IP addresses |
| public_ip_names | Public IP resource names |

## Deployment

### Development

```powershell
cd environments/dev

terraform init
terraform fmt -recursive
terraform validate
terraform plan
terraform apply
```

### UAT

```powershell
cd environments/uat

terraform init
terraform fmt -recursive
terraform validate
terraform plan
terraform apply
```

### Production

```powershell
cd environments/prod

terraform init
terraform fmt -recursive
terraform validate
terraform plan
terraform apply
```

## Important Notes

- Resource Groups must exist before Public IP creation.
- Standard SKU requires Static allocation.
- Availability Zone configuration must be supported by the selected Azure region.
- Use separate Terraform state files for DEV, UAT and PROD.
- Review Terraform plans before applying production changes.
- Configure remote state storage for team collaboration.

## Technology Stack

- Terraform
- Microsoft Azure
- AzureRM Provider
- HCL

---

**Infrastructure as Code | Azure Cloud | Terraform**
