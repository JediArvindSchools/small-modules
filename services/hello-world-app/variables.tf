variable "server_port" {
  type = string
  default = "8080"

}

variable "environment" {
  
  type = string
  description = "The name of the environment we're deploying to "
  default = "staging"

}