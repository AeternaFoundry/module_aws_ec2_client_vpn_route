resource "aws_ec2_client_vpn_route" "ec2_client_vpn_routes" {
  for_each = var.ec2_client_vpn_routes

  client_vpn_endpoint_id = each.value.client_vpn_endpoint_id
  destination_cidr_block = each.value.destination_cidr_block
  description            = each.value.description
  region                 = each.value.region
  target_vpc_subnet_id   = each.value.target_vpc_subnet_id

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
    }
  }
}

