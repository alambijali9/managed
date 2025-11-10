# -------------------------------
# Storage Account Configuration
# -------------------------------

variable "storage_account_name" {
  description = "The name of the Storage Account. Must be globally unique."
  type        = string
}

variable "resource_group_name" {
  description = "The name of the Resource Group where the Storage Account will be created."
  type        = string
}

variable "location" {
  description = "The Azure region where the Storage Account will be deployed."
  type        = string
}

variable "account_tier" {
  description = "The performance tier for the Storage Account. Possible values: Standard or Premium."
  type        = string
  default     = "Standard"
}

variable "account_replication_type" {
  description = "The replication strategy for the Storage Account. Possible values: LRS, GRS, RAGRS, ZRS."
  type        = string
  default     = "LRS"
}

# -------------------------------
# Managed Identity Configuration
# -------------------------------

# variable "enable_managed_identity" {
#   description = "Whether to enable a User Assigned Managed Identity for this Storage Account."
#   type        = bool
#   default     = false
# }

# variable "identity_ids" {
#   description = <<EOT
# List of User Assigned Managed Identity IDs to attach.
# Required only if enable_managed_identity = true.
# EOT
#   type        = list(string)
#   default     = []
# }
