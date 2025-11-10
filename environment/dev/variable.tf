variable "environment" {
    description = "The environment for the deployment (e.g., dev, prod)"
    type        = string
  
}

variable "resource_group_name" {
    description = "The name of the resource group"
    type        = string
  
}

variable "location" {
    description = "The Azure location for the resources"
    type        = string
  
}


#NOTE IMPORTANT: The following variables not required since we are using a all this values from module. calling like this and thr the data block and hardcode role.
# variable "role_definition_name" {
#   description = "The name of the role definition to assign."
#   type        = string
  
# }


# variable "scope" {
#   description = "The scope at which the role assignment applies."
#   type        = string
  
# }

# variable "principal_id" {
#     description = "The principal ID of the user, group, or service principal to assign the role to."
#     type        = string

# }

