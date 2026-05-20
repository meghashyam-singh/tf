resource "aws_route53_record" "demo_record" {
    count = length(var.instances)
    zone_id = var.zone_id
    type = "A"
    ttl = 1
    name = "${var.instances[count.index]}.${var.domain_name}"
    records = [aws_instance.demo_instance[count.index].private_ip]
    allow_overwrite = true
    
}