Terraform Azure VM Template:
A reusable Terraform template to deploy a Windows Virtual Machine in Microsoft Azure.

Overview - This repository provides a ready-to-use Terraform configuration for provisioning:
  -A Resource Group
  -A Virtual Network
  -A Subnet
  -A Windows VM (with configurable properties)
  -Related networking (e.g., Network Interface, Public IP)
All within one module/template for quick deployment of a Windows VM environment on Azure.

What’s included:
1. variables.tf — Definitions of variables for controlling the deployment (e.g., rgname).
2. main.tf — The core Terraform configuration that uses the defined variables to create the Azure resources.
3. terraform.tfvars — Sample values for the variables (you should override with your own values).
4. .gitignore — To ignore Terraform state files, plan files, etc.

Why use this template:
Time-saver — Get up and running quickly with minimal modifications.
Best practices — Uses parameterised variables, modular naming conventions, and keeps things clean and maintainable.
Customisable — Easily tweak VM size, OS image, network settings, region, tags, etc.
Consistent deployments — Ensures you deploy the VM and its associated networking/capabilities in a repeatable, version-controlled way.
