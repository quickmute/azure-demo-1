## deploy resource group to every recommended region
resource "azurerm_resource_group" "rg" {
  for_each = local.recommended_locations_only

  name     = "myTFResourceGroup_${each.key}"
  location = each.key
}

## example of location agnostic resource that can be deployed to multiple subscriptions
resource "azurerm_management_group" "example_management_group" {
  display_name     = "Example"
  ## this is list of subscription id
  ## to undeploy, remove it from this list
  subscription_ids = [local.subscription_id]
}

resource "azurerm_service_plan" "app_plan" {
  for_each = local.recommended_locations_only

  name                = "appServicePlan_${each.key}"
  ## service plan has to be defined in a specific location
  location            = lookup(azurerm_resource_group.rg, each.key).location
  ## add it to the resource group deployed to the same region
  resource_group_name = lookup(azurerm_resource_group.rg, each.key).name
  ## use Linux as OS
  os_type             = "Linux"
  ## free tier
  sku_name            = "F1"
}