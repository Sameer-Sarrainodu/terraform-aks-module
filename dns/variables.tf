variable "zone_id" {}

variable "records" {

  type = map(object({

    type = string

    ttl = number

    records = list(string)
  }))
}