resource "aws_route53_record" "roboshop" {
  zone_id = var.zone_id
  count   = length(var.instances)
  name    = "${var.instances[count.index]}.${var.domain_name}"
  type    = "A"
  ttl     = 1
  records = [aws_instance.roboshop[count.index].private_ip]
  allow_overwrite = true
}   

resource "aws_route53_record" "frontend" {
  zone_id = var.zone_id
  count   = contains(var.instances, "frontend") ? 1 : 0
  name    = "${var.domain_name}"
  type    = "A"
  ttl     = 1
  records = [aws_instance.roboshop[index(var.instances, "frontend")].public_ip] # findout frontend in the list using index
  allow_overwrite = true
}   