resource "aws_instance" "demo_instance" {
    count = length(var.instances)
    ami = local.ami_id
    instance_type = local.instance_type
    vpc_security_group_ids = [aws_security_group.demo_sg.id]
    tags = {
        Name = "${var.instances[count.index]}-${var.project}-${var.environment}-instance"
    }
}