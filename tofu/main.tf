module "squadplay" {
  source = "git::https://github.com/R0bert-BLN/infra.git//tofu/modules/project?ref=v1.0.0"

  name         = "squadplay"
  env          = var.env
  keycloak_url = local.keycloak_url
  postgres     = local.postgres
  smtp         = local.smtp

  database = {}

  auth = {
    display_name = "Squadplay"
    locales      = { default = "ro", supported = ["ro", "en"] }
    api          = {}

    mobile = {
      redirect_uris             = ["com.squadplay.app:/callback"]
      post_logout_redirect_uris = ["com.squadplay.app:/logout"]
    }
  }
}
