provider "aws" {

  region = "eu-west-2"

}

module "asg" {
    
  source = "git::https://github.com/JediArvindSchools/small-modules.git//modules/cluster/asg-rolling-deploy?ref=main"
  min_size = 1
  max_size = 1
  cluster_name = var.cluster_name
  enable_autoscaling = true
  instance_type = "t3.micro"
  custom_tags = {}

}