locals {
  subscription_id = data.azapi_client_config.current.subscription_id
  live_locations_list = [
    for location in data.azapi_resource_action.locations.output.value : {
      display_name       = location.displayName
      geography          = location.metadata.geography
      geography_group    = lookup(location.metadata, "geographyGroup", null)
      name               = location.name
      paired_region_name = try(one(location.metadata.pairedRegion).name, null)
      recommended        = location.metadata.regionCategory == "Recommended"
      zones              = try([for zone in location.availabilityZoneMappings : tonumber(zone.logicalZone)], tolist(null))
    } if location.metadata.regionType == "Physical"
  ]
  recommended_locations_only = {
    for item in local.live_locations_list :
    item.name => item
    if item.recommended == true
  }
}