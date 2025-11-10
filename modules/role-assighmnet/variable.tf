variable "rbac_policies" {
  description = "List of RBAC policies for role assignments."
  type = list(object({
    display_name = string
    role         = string
    scope        = string
    object_id    = string
  }))

  default = []
  
}










# variable "scope" {
#   description = "The scope at which the role assignment applies."
#   type        = string
  
# }

# variable "principal_id" {
#     description = "The principal ID of the user, group, or service principal to assign the role to."
#     type        = string

# }

# variable "role_definition_name" {
#   description = "The name of the role definition to assign."
#   type        = string
# }