
variable "subnet_ids" {
  
  description = "The Subnet IDs to deploy to "
  type = list(string)
}

variable "target_group_arns" {
  type = list(string)
  description = "The ARNs of the ELB  target group to which to register instances"
  default = []

}

variable "health_check_type" {
  description = "The type of Health Check to Perform. Must  beeither EC2, ELB."
  type = string
  default = "EC2"
}


variable "user_data" {
  type = string
  description = "User Data String"
}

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

