
output "database_url" {
  value     = module.squadplay.database_url
  sensitive = true
}

output "issuer_url" {
  value = module.squadplay.issuer_url
}

output "mobile_client_id" {
  value = module.squadplay.mobile_client_id
}

output "api_client_id" {
  value = module.squadplay.api_client_id
}

output "api_client_secret" {
  value     = module.squadplay.api_client_secret
  sensitive = true
}
