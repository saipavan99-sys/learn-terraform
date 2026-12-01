variable "instances" {
    type = map
    default = {
        mongodb = {
            instance_type = "t3.micro"
            port_no = 27017
        },
        redis = {
            instance_type = "t3.micro"
            port_no = 6379
        },
        mysql = {
            instance_type = "t3.micro"
            port_no = 3306
        },
        rebbitmq = {
            instance_type = "t3.micro"
            port_no = 5672
        },
        catalogue = {
            instance_type = "t3.micro"
            port_no = 8080
        },
        user = {
            instance_type = "t3.micro"
            port_no = 8080
        },
        cart = {
            instance_type = "t3.micro"
            port_no = 8080
        },
        shipping = {
            instance_type = "t3.micro"
            port_no = 8080
        },
        payment = {
            instance_type = "t3.micro"
            port_no = 8080
        },
        frontend = {
            instance_type = "t3.micro"
            port_no = 8080
        }
    }
  
}

variable "environment" {
    type = string
    default ="Dev"
}

variable "project" {
    type = string
    default ="roboshop"
}

variable "cidr" {
    type = list
    default = ["0.0.0.0/0"]
}

variable "ami_id" {
   type        = string
   default     = "ami-0055977a6e828a4f4"
   description = "Ami is of instance"
}

variable "zone_id" {
    type = string
    default ="Z02885542LU4LAGB483WQ"
}

variable "domain_name" {
    type = string
    default = "saipavan.store"
}