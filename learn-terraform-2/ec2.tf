resource "aws_instance" "roboshop" {
    ami = var.ami_id
    instance_type = var.environment == "dev" ? "t3.micro" : "t3.small"
    count = length(var.instances)
    vpc_security_group_ids = [
        aws_security_group.common.id,
        aws_security_group.roboshop[count.index].id
    ] 
    tags = {
      Name = "${var.project}-${var.environment}-${var.instances[count.index]}"
    }
}

resource "aws_security_group" "common" {
    name = "${var.project}-${var.environment}-common"
    description = "creating common SG for All instances"


    ingress {
        description = "anyware"
        from_port   = var.from_port
        to_port     = 0
        protocol    = "-1"
        cidr_blocks = var.cidr
    }

    egress {
        description = "anyware"
        from_port   = 0
        to_port     = 0
        protocol    = "-1"
        cidr_blocks = var.cidr
    }
    tags = {
        Name = "${var.project}-${var.environment}-common"
    }
}

resource "aws_security_group" "roboshop" {
    name = "${var.project}-${var.environment}-${var.instances[count.index]}"
    description = "creating SG for All instances"
    count = length(var.instances)


    ingress {
        description = "anyware"
        from_port   = var.from_port
        to_port     = 0
        protocol    = "-1"
        cidr_blocks = var.cidr
    }

    egress {
        description = "anyware"
        from_port   = 0
        to_port     = 0
        protocol    = "-1"
        cidr_blocks = var.cidr
    }

    tags = {
        Name = "${var.project}-${var.environment}-${var.instances[count.index]}"
    }
}
