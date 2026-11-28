variable "ami_id" {
   type        = string
   default     = "ami-0055977a6e828a4f4"
   description = "Ami is of instance"
}

variable "instance_id" {
   type        = string
   default     = "t3.micro"
   description = "Ami is of instance"
}

variable "ec2_tags" {
   type        = map
   default     = {
     Name = "roboshop-mongodb"
     environment = "Dev"
     Terraform = "true"
     project = "roboshop"
     component = "mongodb"
   }
}

variable "cidr" {
    type = list
    default = ["0.0.0.0/0"]
}

variable "from_port" {
    type = number
    default = 0
}