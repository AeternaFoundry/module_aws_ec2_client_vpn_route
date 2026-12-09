variable "ec2_client_vpn_routes" {
  description = <<EOT
Map of ec2_client_vpn_routes, attributes below
Required:
    - client_vpn_endpoint_id
    - destination_cidr_block
Optional:
    - description
    - region
    - target_vpc_subnet_id
    - timeouts (block):
        - create (optional)
        - delete (optional)
EOT

  type = map(object({
    client_vpn_endpoint_id = string
    destination_cidr_block = string
    description            = optional(string)
    region                 = optional(string)
    target_vpc_subnet_id   = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
    }))
  }))
  # Note: 1 additional provider-side validator is enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

