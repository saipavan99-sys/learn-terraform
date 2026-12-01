resource "aws_instance" "functions" {
    ami =  var.ami_id
    instance_type = var.instance_type
    vpc_security_group_ids = [
       aws_security_group.functions_sg.id, 
       aws_security_group.common.id
    ]
        

    tags = merge(
      var.common_tags,
      {
        Name = "functions-sg"
        Component = "poc"
      }
    )  
  
}

resource "aws_security_group" "functions_sg" {
    name        = "functions-sg"
    description = "Allow all inbound traffic"
   

    ingress {
        from_port   = var.from_port
        to_port     = var.from_port
        protocol    = "-1"
        cidr_blocks = var.cidr
    }

    egress {
        from_port   = 0
        to_port     = 0
        protocol    = "-1"
        cidr_blocks = var.cidr
    }

    tags = merge(
      var.common_tags,
      {
        Name = "functions-sg"
        Component = "poc"
      }
    )    
}

resource "aws_security_group" "common" {
    name        = "common-sg"
    description = "Allow all inbound traffic"
   

    ingress {
        from_port   = var.from_port
        to_port     = var.from_port
        protocol    = "-1"
        cidr_blocks = var.cidr
    }

    egress {
        from_port   = 0
        to_port     = 0
        protocol    = "-1"
        cidr_blocks = var.cidr
    }

    tags = merge(
      var.common_tags,
      {
        Name = "functions-sg"
        Component = "poc"
      }
    )  
}