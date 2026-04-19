output "about_subscription" {
  value = data.azurerm_subscription.current
}

output "about_client_config" {
  value = data.azapi_client_config.current
}