resource "aws_security_group" "demo_sg" {
    name = locals.sg_tags
    description = "this security allows few ports"

    egress {
        from_port = var.egress_from_port
        to_port = var.egress_to_port
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }

    dynamic "ingress" {
        for_each = toset(var.ingress_ports)
        content {
            from_port = ingress.value
            to_port = ingress.value
            protocol = "tcp"
            cidr_blocks = ["0.0.0.0/0"]
        }
    }

    tags = {
        Name = locals.sg_tags
    }
}