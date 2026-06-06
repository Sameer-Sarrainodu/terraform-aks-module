resource "aws_route53_record" "records" {

  for_each = var.records

  zone_id = var.zone_id

  name = each.key

  type = each.value.type

  ttl = each.value.ttl

  records = each.value.records
}