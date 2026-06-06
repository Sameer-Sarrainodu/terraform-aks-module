output "record_fqdns" {

  value = {

    for k, v in aws_route53_record.records :

    k => v.fqdn
  }
}