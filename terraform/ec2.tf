resource "aws_instance" "demo_instance" {
    count = length(var.instances)
    ami = locals.ami_id
    instance_type = locals.instance_type
    vpc_security_group_ids = [aws_security_group.demo_sg.id]
    tags = {
        Name = "${var.instances[count.index]}-${var.project}-${var.environment}-instance"
    }
}