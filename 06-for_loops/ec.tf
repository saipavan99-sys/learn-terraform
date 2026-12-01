resource "aws_instance" "roboshop" {
    for_each = var.instances
    ami = var.ami_id
    instance_type = each.value.instance_type
    vpc_security_group_ids = [
         aws_security_group.roboshop[each.key].id, 
         aws_security_group.common.id
    ]
    tags = {
        Name = "${var.project}-${var.environment}-${each.key}"
        
    }
}


resource "aws_security_group" "roboshop" {
    name        = "${var.project}-${var.environment}-${each.key}"
    for_each = var.instances
    description = "Allow all inbound traffic"
   

    ingress {
        from_port   = each.value.port_no
        to_port     = each.value.port_no
        protocol    = "-1"
        cidr_blocks = var.cidr
    }

    egress {
        from_port   = 0
        to_port     = 0
        protocol    = "-1"
        cidr_blocks = var.cidr
    }

    tags = {
        Name = "${var.project}-${var.environment}-${each.key}"
    }
  
}

resource "aws_security_group" "common" {
    name        = "${var.project}-${var.environment}-common"
    description = "Allow all inbound traffic"
   

    ingress {
        from_port   = 0
        to_port     = 0
        protocol    = "-1"
        cidr_blocks = var.cidr
    }

    egress {
        from_port   = 0
        to_port     = 0
        protocol    = "-1"
        cidr_blocks = var.cidr
    }

    tags = {
        Name = "${var.project}-${var.environment}-common"
    }
  
}