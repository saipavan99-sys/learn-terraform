variable "ingress_rules" {
    type = map
    default = {
        ssh = {
            port = 22
            cidr_blocks = ["0.0.0.0/0"]
        },
        http = {
            port = 80
            cidr_blocks = ["0.0.0.0/0"]
        },
        mysql = {
            port = 3306
            cidr_blocks = ["0.0.0.0/0"]
        },
        redis = {
            port = 6379
            cidr_blocks = ["0.0.0.0/0"]
        },
        mongodb = {
            port = 27017
            cidr_blocks = ["0.0.0.0/0"]
        },
        rebbitmq = {
            port = 5672
            cidr_blocks = ["0.0.0.0/0"]
        },
        catalogue = {
            port = 8080
            cidr_blocks = ["0.0.0.0/0"]     
        },
        user = {
            port = 8080
            cidr_blocks = ["0.0.0.0/0"]
        },            

    }
  
}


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
        rabbitmq = {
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
            port_no = 80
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