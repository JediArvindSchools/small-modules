variable "server_port" {
  type = number
  description = "The Port the server will use for HTTP Requests"
  default = 8080

}

variable "instance_type" {
  type = string
  description = "The type of ec2 instance to run on"
}

variable "min_size" {
  type = number
  description = "The Min number of ec2 instances"

}

variable "max_size" {
  type = number
  description = "The max number of ec2 instances"

}


variable "cluster_name" {
  type =  string
  description = "The name to use for all the cluster resources"

}

variable "custom_tags" {
  type = map(string)
  description = "custom tags to set on instances in ASG"
  
}


variable "enable_autoscaling" {
  type = bool
  description = "If set to true, enable  auto scaling"
}

variable "enable_autoscaling" {
  type = bool
  description = "Enable Auto Scaling"
}