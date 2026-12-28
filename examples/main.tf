provider "aws" {

  region = "eu-west-2"

}


module "alb" {
  source = "git::https://github.com/JediArvindSchools/small-modules.git//modules/networking/alb?ref=main"
  cluster_name = "terraform-ag-example"
  alb_name = "hello-world-${var.environment}"
  vpc_id = data.aws_vpc.default.id 
  subnet_ids = data.aws_subnets.default.ids

} 

module "asg" {
  
    
  source = "git::https://github.com/JediArvindSchools/small-modules.git//modules/cluster/asg-rolling-deploy?ref=main"
  min_size = 1
  max_size = 1
  cluster_name = var.cluster_name
  enable_autoscaling = true
  instance_type = "t3.micro"
  custom_tags = {}
  user_data = ""
  subnet_ids = data.aws_subnets.default.ids


}

data "aws_vpc" "default" {
  default = true
}

data "aws_subnets" "default" {
  filter {
    name = "vpc-id"
    values = [data.aws_vpc.default.id]
  }
}

