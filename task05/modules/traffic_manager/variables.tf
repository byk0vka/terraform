variable "name" { type = string }
variable "resource_group_name" { type = string }
variable "routing_method" { type = string }
variable "ttl" { type = number }
variable "tags" { type = map(string) }
variable "endpoints" { type = map(object({ name = string, target_resource_id = string, endpoint_location = string })) }
