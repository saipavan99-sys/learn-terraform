resource "aws_security_group" "dynamic" {
    name        = "${var.project}-${var.environment}-${each.key}"
    for_each = var.instances
    description = "Allow all inbound traffic"
   

    dynamic ingress { #by default terraform will give block name as a special variable
      for_each= var.ingress_rules
      content { 
        from_port   = ingress.value.port
        to_port     = ingress.value.port
        protocol    = "-1"
        cidr_blocks = ingress.value.cidr_blocks
      }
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