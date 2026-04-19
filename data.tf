## Get subscription details
data "azurerm_subscription" "current" {}

## get client config for api call
data "azapi_client_config" "current" {}

## query to get all locations available
data "azapi_resource_action" "locations" {
  action                 = "locations"
  method                 = "GET"
  resource_id            = "/subscriptions/${local.subscription_id}"
  type                   = "Microsoft.Resources/subscriptions@2023-07-01"
  response_export_values = ["value"]
}