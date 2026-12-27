variable "server_port" {

  type = number
  description = "The port the server will use for HTTP Requests"
  default =8080

}

variable "cluster_name" {
  type = string 
  description = "Name of Asg cluster "
}

variable "alb_name" {
description = "The name to use for this ALB"
type = string
}

variable "vpc_id" {
  type = string
  description = "VPC ID to be supplied"
}

variable "subnet_ids" {

  type = list(string)
  description = "Subnets in which load balancer needs to be launched"
  
}