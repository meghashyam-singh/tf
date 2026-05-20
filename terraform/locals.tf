locals {
    ami_id = data.aws_ami.demo.id
    sg_tags = "${var.project}-${var.environment}-sg"
    instance_type = var.environment == "dev" ? "t3.micro" : "t3.medium"
}