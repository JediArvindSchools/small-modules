provider "aws" {

  region = "eu-west-2"

}

module "asg" {
  source = "git::https://github.com/JediArvindSchools/small-modules.git//modules/cluster/asg-rolling-deploy?ref=v0.1.0"
}