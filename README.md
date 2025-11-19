# Terraform Azure ACR and AKS Deployment

This repository contains Terraform code to deploy an Azure Container Registry (ACR) and an Azure Kubernetes Service (AKS) cluster.

# Azure Architecture 

<img width="2443" height="1021" alt="Screenshot 2025-11-17 at 1 17 37 PM" src="https://github.com/user-attachments/assets/96c2e0b3-1bc7-4ba6-b62f-b36d4ad78666" />


## Prerequisites

- [Terraform](https://www.terraform.io/downloads.html) installed.
- Azure CLI installed and authenticated.
- Sufficient permissions to create resources in the target Azure subscription.
- Use an Azure Storage account as a Terraform backend is recommended.

## Usage

1. Clone this repository:
    ```bash
    git clone https://github.com/your-repo/ACR-AKS-terraform.git
    cd ACR-AKS-terraform
    ```

2. Initialize Terraform:
    ```bash
    terraform init
    ```

3. Review and customize `variables.tf` to match your requirements.

4. Plan the deployment:
    ```bash
    terraform plan
    ```

5. Apply the configuration:
    ```bash
    terraform apply
    ```

6. Confirm the resources are created successfully.

## Files

- `main.tf`: Contains the main Terraform configuration.
- `variables.tf`: Defines input variables for customization.
- `outputs.tf`: Specifies outputs for the deployed resources.

## Outputs

- ACR Name
- AKS Cluster Name
- Resource Group Name

## Cleanup

To destroy the resources created by this Terraform configuration:
```bash
terraform destroy
```

## Notes

- Ensure you manage sensitive data like secrets and credentials securely.
- Follow best practices for Terraform state management.

## License

This project is licensed under the MIT License. See the [LICENSE](LICENSE) file for details.

