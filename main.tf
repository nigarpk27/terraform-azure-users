terraform {
  required_providers {
    azuread = {
      source  = "hashicorp/azuread"
      version = "~> 2.0"
    }
  }
}

provider "azuread" {}

variable "users" {
  default = [
    "atique",
    "noman",
    "aleena",
    "amaira",
    "addu",
    "nahid"
  ]
}

resource "azuread_user" "users" {
  for_each = toset(var.users)

  user_principal_name = "${each.value}@nigarparweengmail.onmicrosoft.com"
  display_name        = title(each.value)
  mail_nickname       = each.value

  password = "P@ssw0rd123!"
}