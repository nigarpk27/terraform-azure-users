terraform {
  required_providers {
    azuread = {
      source  = "hashicorp/azuread"
      version = "~> 2.0"
    }
  }
}

provider "azuread" {}

# ---------------- USERS + ROLES ----------------

variable "users" {
  default = {
    atique = "admin"
    noman  = "dev"
    aleena = "dev"
    amaira = "readonly"
    addu   = "readonly"
    nida   = "dev"
    sadia  = "readonly"
    maria  = "dev"
    nishat = "readonly"
    hamza  = "admin"
    khirad = "dev"
    nahid  = "readonly"
  }
}

# ---------------- GROUPS ----------------

resource "azuread_group" "admin" {
  display_name     = "Admin-Group"
  security_enabled = true
}

resource "azuread_group" "dev" {
  display_name     = "Dev-Group"
  security_enabled = true
}

resource "azuread_group" "readonly" {
  display_name     = "ReadOnly-Group"
  security_enabled = true
}

# ---------------- USERS ----------------

resource "azuread_user" "users" {
  for_each = var.users

  user_principal_name = "${each.key}@nigarparweengmail.onmicrosoft.com"
  display_name        = title(each.key)
  mail_nickname       = each.key

  password = "P@ssw0rd123!"
}

# ---------------- ADMIN GROUP MEMBERS ----------------

resource "azuread_group_member" "admin_members" {
  for_each = {
    for k, v in var.users : k => v if v == "admin"
  }

  group_object_id  = azuread_group.admin.id
  member_object_id = azuread_user.users[each.key].id
}

# ---------------- DEV GROUP MEMBERS ----------------

resource "azuread_group_member" "dev_members" {
  for_each = {
    for k, v in var.users : k => v if v == "dev"
  }

  group_object_id  = azuread_group.dev.id
  member_object_id = azuread_user.users[each.key].id
}

# ---------------- READONLY GROUP MEMBERS ----------------

resource "azuread_group_member" "readonly_members" {
  for_each = {
    for k, v in var.users : k => v if v == "readonly"
  }

  group_object_id  = azuread_group.readonly.id
  member_object_id = azuread_user.users[each.key].id
}