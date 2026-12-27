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