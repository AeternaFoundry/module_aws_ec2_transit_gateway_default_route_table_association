resource "aws_ec2_transit_gateway_default_route_table_association" "ec2_transit_gateway_default_route_table_associations" {
  for_each = var.ec2_transit_gateway_default_route_table_associations

  transit_gateway_id             = each.value.transit_gateway_id
  transit_gateway_route_table_id = each.value.transit_gateway_route_table_id
  region                         = each.value.region

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      update = timeouts.value.update
    }
  }
}

