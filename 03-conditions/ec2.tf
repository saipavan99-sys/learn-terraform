resource "aws_instance" "mongodb" {
  ami = var.ami_id
  instance_type = var.environment == "dev" ? "t3.micro" : "t3.medium"   #condition 
  vpc_security_group_ids = [ aws_security_group.mongodb.id ]

  tags = var.ec2_tags
}

resource "aws_security_group" "mongodb" {
  name        = "mongodb"
  description = "Allow HTTPS and SSH"
  

  ingress {
    description = "anyware"
    from_port   = var.from_port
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

  tags = var.ec2_tags
}
   
