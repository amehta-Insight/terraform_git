project_name         = "appfound"
environment          = "dev"
location             = "centralindia"
storage_account_name = "stappfounddevaditi01"

vnet_address_space = ["10.10.0.0/16"]

subnets = {
  web-subnet  = { address_prefixes = ["10.10.1.0/24"] }
  app-subnet  = { address_prefixes = ["10.10.2.0/24"] }
  data-subnet = { address_prefixes = ["10.10.3.0/24"] }
}

storage_containers = ["app-logs", "uploads", "backups"]

extra_tags = {
  Owner = "PlatformTeam"
}