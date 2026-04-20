# Terraform + Azure Demo
Here is example of using Terraform in Azure

# Getting started
## Open a free subscription to Azure
- https://azure.microsoft.com/en-us/free/%20?msockid=26b540f59f2967042c9c57b59ebe6662

## Download Azure CLI
- https://learn.microsoft.com/en-us/cli/azure/install-azure-cli-windows?view=azure-cli-latest&pivots=winget

## Download Terraform CLI
- https://developer.hashicorp.com/terraform/tutorials/aws-get-started/install-cli

## Sign up for HCP Terraform
- https://app.terraform.io/login

## Create Service Principal
A Service Principal is an application within Azure Active Directory with the authentication tokens Terraform needs to perform actions on your behalf

1. Log into your Azure tenant:
`az login --tenant xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx`
2. Select your subscription (if you have more than 1):
`az account set --subscription xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx`
3. Create your Service Principal
`az ad sp create-for-rbac --role="Contributor" --scopes="/subscriptions/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"`
4. Assign the returned value to your environment variable
```json
{
  "appId": "xxxxxxxxxxx",
  "displayName": "azure-cli-2026-04-19-14-45-11",
  "password": "xxxxxxxxxxxxx",
  "tenant": "xxxxxxxxxxx"
}
```
Into following
```powershell
$Env:ARM_CLIENT_ID = "<APPID_VALUE>"
$Env:ARM_CLIENT_SECRET = "<PASSWORD_VALUE>"
$Env:ARM_SUBSCRIPTION_ID = "<SUBSCRIPTION_ID>"
$Env:ARM_TENANT_ID = "<TENANT_VALUE>"
```
