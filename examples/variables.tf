variable "cluster_name" {
  type = string 
  default = "terraform-asg-example"
}

variable "alb_name" {
  type = string
  default = "my-alb"
}

variable "environment" {
  type = string 
  default = "stage"
}