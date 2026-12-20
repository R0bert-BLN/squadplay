locals {
  keycloak_url          = "${var.public_scheme}://auth.${var.domain}"
  keycloak_internal_url = "http://keycloak:8080"

  postgres = {
    host = "postgres"
    port = 5432
  }

  smtp = {
    host        = "mailpit"
    port        = 1025
    from_domain = var.domain
  }
}
